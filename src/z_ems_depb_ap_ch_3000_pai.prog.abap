*----------------------------------------------------------------------*
***INCLUDE Z_EMS_DEPB_AP_CT_3000_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3000 INPUT.
  CASE ok_code.

*----------------------------------------------------------------------*
*--save
*----------------------------------------------------------------------*

    WHEN 'SAVE'.
      CLEAR: ok_code,
             wa_depbapi.


*--looping the records in table control and appending them into
*--final internal table to update the database
      LOOP AT i_dbtab INTO wa_dbtab.
        MOVE-CORRESPONDING wa_dbtab TO wa_depbapi.
        MOVE zdepbaph-zapno TO wa_depbapi-zapno.
        MOVE v_bukrs TO wa_depbapi-bukrs.
        APPEND wa_depbapi TO i_depbapi.
        CLEAR : wa_depbapi,
                wa_dbtab.
      ENDLOOP.
      CLEAR: zdepbaph-zfobusd,
                zdepbaph-zdpent.

*--calculating the total fob claimed and entitlment claimed
      LOOP AT i_dbtab INTO wa_dbtab.
        zdepbaph-zfobusd = zdepbaph-zfobusd + wa_dbtab-zfobinr.
        zdepbaph-zdpent = zdepbaph-zdpent + wa_dbtab-zdpent.
      ENDLOOP.

      IF NOT i_dbtab IS INITIAL.
        UPDATE zdepbaph.
        IF sy-subrc IS INITIAL.
          MODIFY zdepbapi FROM TABLE i_depbapi.
          IF sy-subrc IS INITIAL.
            MESSAGE s037 WITH zdepbaph-zapno
            'Application Updated Successfully'.
            CLEAR :zdepbaph,
                   zdepbapi,
                   zetport-zdesc,
                   v_flag.
            REFRESH : i_dbtab,
                      i_depbapi.
*--releasing the lock
            CALL FUNCTION 'DEQUEUE_EYDAPNO'
              EXPORTING
                mode_zdepbaph = 'E'
                mandt         = sy-mandt
                zapno         = zdepbaph-zapno.

          ELSE.
            MESSAGE a037 WITH zdepbaph-zapno
            'Application Not Updated'.
          ENDIF.
        ELSE.
          MESSAGE a037 WITH zdepbaph-zapno
            'Application Not Updated'.
        ENDIF.
      ELSE.
        MESSAGE s037 WITH
        'Attach Billing Document'.
      ENDIF.
*----------------------------------------------------------------------*
*--back
*----------------------------------------------------------------------*


    WHEN 'BACK'.
      CLEAR ok_code.
      v_flag = c_0.
*--releasing the lock
      CALL FUNCTION 'DEQUEUE_EYDAPNO'
        EXPORTING
          mode_zdepbaph = 'E'
          mandt         = sy-mandt
          zapno         = zdepbaph-zapno.

      LEAVE TO SCREEN 0.


*----------------------------------------------------------------------*
*--enter
*----------------------------------------------------------------------*

    WHEN 'ENTER'.

      IF v_flag = c_0.
        v_flag = c_1.
        SELECT SINGLE *
                 FROM zdepbaph
                 INTO zdepbaph
                WHERE zapno EQ zdepbaph-zapno
                  AND bukrs EQ v_bukrs.
        IF sy-subrc IS INITIAL.

          SELECT *
            FROM zdepbapi
            INTO CORRESPONDING FIELDS OF TABLE i_dbtab
           WHERE zapno EQ zdepbaph-zapno
             AND bukrs EQ v_bukrs.

          SELECT SINGLE zdesc
                   INTO zetport-zdesc
                   FROM zetport
                  WHERE zport EQ zdepbaph-zport.

          DESCRIBE TABLE i_dbtab LINES v_tlines.
*--seting the lock
          CALL FUNCTION 'ENQUEUE_EYDAPNO'
            EXPORTING
              mode_zdepbaph  = 'E'
              mandt          = sy-mandt
              zapno          = zdepbaph-zapno
            EXCEPTIONS
              foreign_lock   = 1
              system_failure = 2
              OTHERS         = 3.
          IF sy-subrc <> 0.
            MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                    WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
          ENDIF.

        ENDIF.
      ENDIF.

*--for port description
      CLEAR: zdepbaph-zfobusd,
             zdepbaph-zdpent.
*--calculating total fob in usd and entitlement

      LOOP AT i_dbtab INTO wa_dbtab.
        zdepbaph-zfobusd = zdepbaph-zfobusd + wa_dbtab-zfobinr.
        zdepbaph-zdpent = zdepbaph-zdpent + wa_dbtab-zdpent.
      ENDLOOP.


*----------------------------------------------------------------------*
*--clear
*----------------------------------------------------------------------*

    WHEN 'CLEAR'.
*--releasing the lock
      CALL FUNCTION 'DEQUEUE_EYDAPNO'
        EXPORTING
          mode_zdepbaph = 'E'
          mandt         = sy-mandt
          zapno         = zdepbaph-zapno.

*--clearing work areas and internal table and any variables
      CLEAR : zdepbaph,
              zdepbapi,
              v_flag,
              zetport-zdesc.
      REFRESH : i_dbtab.


*----------------------------------------------------------------------*
*--cut
*----------------------------------------------------------------------*
    WHEN 'CUT'.

      CALL FUNCTION 'POPUP_TO_CONFIRM'
        EXPORTING
          titlebar       = 'Confirmation'
          text_question  = 'Are You Sure Want to Delete the Record From Database'
          text_button_1  = 'Yes'(001)
          text_button_2  = 'No'(002)
        IMPORTING
          answer         = v_answer
        EXCEPTIONS
          text_not_found = 1
          OTHERS         = 2.
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.
      IF v_answer = c_one.
        LOOP AT i_dbtab INTO wa_dbtab WHERE sel = 'X'.
          MOVE-CORRESPONDING wa_dbtab TO wa_depbapi.
          APPEND wa_depbapi TO i_deltab.
          DELETE i_dbtab.
          CLEAR wa_dbtab.
          CLEAR wa_depbapi.
        ENDLOOP.

        DELETE  zdepbapi FROM TABLE i_deltab.
        REFRESH i_deltab.

      ENDIF.          "IF v_answer = 'X'

  ENDCASE.

ENDMODULE.                 " USER_COMMAND_3000  INPUT

*&---------------------------------------------------------------------*
*&      Module  EXIT_COMMAND  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_command INPUT.
*--releasing the lock
  CALL FUNCTION 'DEQUEUE_EYDAPNO'
    EXPORTING
      mode_zdepbaph = 'E'
      mandt         = sy-mandt
      zapno         = zdepbaph-zapno.

  LEAVE TO SCREEN 0.

ENDMODULE.                 " EXIT_COMMAND  INPUT
*&---------------------------------------------------------------------*
*&      Module  update_dbtab  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_dbtab INPUT.
  DESCRIBE TABLE i_dbtab LINES v_lines.

  IF v_lines < depbtab-current_line.
    zdbtab-zitem = v_lines + 1.
    zdbtab-posnr = zdbtab-posnr / 10.
    APPEND zdbtab TO i_dbtab.
    CLEAR zdbtab.
  ELSE.
    zdbtab-zfobinr = zdbtab-zbfob * zdbtab-kurrf.
    IF zdbtab-fkimg IS NOT INITIAL.
      zdbtab-zfobuom = zdbtab-zfobinr / zdbtab-fkimg.
    ENDIF.
*--if value cap is less than fob per uom it is moved to capped value
*--if not fob per uom is moved to capped value
    IF NOT zdbtab-zvalcap IS INITIAL.
      IF zdbtab-zvalcap < zdbtab-zfobuom.
        zdbtab-zcapval = zdbtab-zvalcap.
        zdbtab-zdpent =
        ( zdbtab-zvalcap * zdbtab-fkimg * zdbtab-zdbrate ) / 100.
      ELSEIF zdbtab-zvalcap >= zdbtab-zfobuom.
        zdbtab-zcapval = zdbtab-zfobuom.
        zdbtab-zdpent =
        ( zdbtab-zfobuom * zdbtab-fkimg * zdbtab-zdbrate ) / 100.
      ENDIF.
      zdbtab-zacent =
        zdbtab-zdpent - ( zdbtab-zdpent * zdbtab-zcut ) / 100.
    ELSE.
      zdbtab-zcapval = zdbtab-zfobuom.
      zdbtab-zdpent = ( zdbtab-zfobinr * zdbtab-zdbrate ) / 100.
    ENDIF.        "if not zdbtab-valcap is initial

*--if value cap is not present than the formula for entitlement
*--claimed is different to that of when value cap is present
***    IF zdbtab-zvalcap IS INITIAL.
***      zdbtab-zdpent = ( zdbtab-zfobinr * zdbtab-zdbrate ) / 100.
***    ELSE.
***     zdbtab-zdpent = ( zdbtab-fkimg * zdbtab-zcapval * zdbtab-zdbrate
**)
***     / 100.
***    ENDIF.

    IF zdbtab-zcut IS INITIAL.
      zdbtab-zacent  = zdbtab-zdpent.
    ENDIF.

    MODIFY i_dbtab FROM zdbtab INDEX depbtab-current_line.
    CLEAR : zdbtab.

  ENDIF.
ENDMODULE.                 " update_dbtab  INPUT
*&---------------------------------------------------------------------*
*&      Module  document_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE document_chk INPUT.
*--checking whether entered document is already used by another
*--DEPB Licence application
  SELECT SINGLE vbeln
           INTO v_vbeln
           FROM zdepbapi
          WHERE vbeln EQ zdbtab-vbeln
            AND zapno EQ zdepbapi-zapno
            AND bukrs EQ v_bukrs.
*--error message if yes
  IF sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdbtab-vbeln
    'Already used for DEPB Licence'.
  ELSE.
*--if not checking whether enter is valid in DEPB Scheme
    SELECT SINGLE vbeln
                  posnr
                  fkdat
                  zsbno
                  zsbdat
                  zbrcno
                  zbrcdt
                  matnr
                  maktx
                  fkimg
                  meins
                  zbfob
             INTO CORRESPONDING FIELDS OF zdbtab
             FROM zadvmuth
            WHERE vbeln EQ zdbtab-vbeln
              AND zlity EQ 'DEPB'
              AND bukrs EQ v_bukrs.

*--if not error message
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037 WITH zdbtab-vbeln
      'Does Not Come DEPB Incentive Scheme'.
    ELSE.
*--if yes selecting other details
      SELECT SINGLE waerk
               FROM vbrk
               INTO zdbtab-waers
              WHERE vbeln EQ zdbtab-vbeln.

      SELECT SINGLE zpdgrp
                    zdbsno
                    zvalcap
               INTO CORRESPONDING FIELDS OF zdbtab
               FROM zmmast
              WHERE matnr EQ zdbtab-matnr.

      SELECT SINGLE zdbrate
               INTO zdbtab-zdbrate
               FROM zdepbsr
              WHERE zpdgrp EQ zdbtab-zpdgrp
                AND zdbsno EQ zdbtab-zdbsno.

    ENDIF.            "IF NOT sy-subrc IS INITIAL
  ENDIF.          "IF sy-subrc IS INITIAL



  DESCRIBE TABLE i_dbtab LINES v_lines.
  IF v_lines < depbtab-current_line.
    IF NOT i_dbtab[] IS INITIAL.
      READ TABLE i_dbtab INTO wa_dbtab WITH
                                 KEY vbeln  = zdbtab-vbeln.
      IF sy-subrc IS INITIAL.
        MESSAGE e037(zems) WITH zdbtab-vbeln
        'Billing Document Already Entered'.
      ENDIF.
    ENDIF.
  ELSE.
    READ TABLE i_dbtab INTO wa_dbtab INDEX
                            depbtab-current_line.
    IF zdbtab-vbeln NE wa_dbtab-vbeln.
      READ TABLE i_dbtab INTO zdbtab WITH KEY
                                  vbeln = zdbtab-vbeln.
      IF sy-subrc IS INITIAL.
        MESSAGE e037(zems) WITH zdbtab-vbeln
        'Billing Document Already Entered'.
      ENDIF.
    ENDIF.

  ENDIF.

ENDMODULE.                 " document_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  GET_CURSOR  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_cursor INPUT.
*--to get the cursor position--*
  GET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line
               AREA  tc_cursor-area.

ENDMODULE.                 " GET_CURSOR  INPUT
*&---------------------------------------------------------------------*
*&      Module  application_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE application_chk INPUT.
  SELECT SINGLE zapno
           FROM zdepbrvh
           INTO v_zapno
          WHERE zapno EQ zdepbaph-zapno
            AND bukrs EQ v_bukrs.
  IF sy-subrc IS INITIAL.
    MESSAGE e037 WITH v_zapno
    'Already Received Licence, So No Changes Allowed'.
  ELSE.
    SELECT SINGLE zapno
             INTO zdepbaph-zapno
             FROM zdepbaph
            WHERE zapno EQ zdepbaph-zapno
              AND bukrs EQ v_bukrs.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037 WITH zdepbaph-zapno
      'Application Does Not Exists'.
    ENDIF.
  ENDIF.
ENDMODULE.                 " application_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  get_port_desc  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_port_desc INPUT.
  SELECT SINGLE zdesc
           FROM zetport
           INTO zetport-zdesc
          WHERE zport EQ zdepbaph-zport.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdepbaph-zport
    'Please Enter a Valid Port'.
  ENDIF.

ENDMODULE.                 " get_port_desc  INPUT
*&---------------------------------------------------------------------*
*&      Module  file_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE file_chk INPUT.
  SELECT SINGLE zflno
           INTO zdepbaph-zflno
           FROM zdepbaph
          WHERE zflno EQ zdepbaph-zflno.
  IF sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdepbaph-zflno
    'File Number Aleady Exists'.
  ENDIF.
ENDMODULE.                 " file_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  shipping_bill_date_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE shipping_bill_date_chk INPUT.
  IF zdbtab-zsbdat LT zdbtab-fkdat.
    MESSAGE e037 WITH
    'SB Date Cannot Be Less Than Invoice Date'.
  ENDIF.
ENDMODULE.                 " shipping_bill_date_chk  INPUT
