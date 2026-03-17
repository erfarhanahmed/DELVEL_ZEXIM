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
      v_question = text-001.
      CLEAR: ok_code.
*--function module to get the confirmation whether to
*--update the application or not
      CALL FUNCTION 'POPUP_TO_CONFIRM'
        EXPORTING
          titlebar       = 'Confirmation'
          text_question  = v_question
          text_button_1  = 'Yes'(002)
          text_button_2  = 'No'(003)
          default_button = '1'
          start_column   = 25
          start_row      = 6
          popup_type     = 'ICON_MESSAGE_QUESTION'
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

        IF zdepbrvh-zexrv GT zdepbrvh-zfobusd.
          MESSAGE e037 WITH 'FOB value of Exports Recieved should'
                            'be less than FOB value of Exports claimed'.
        ENDIF.

        IF zdepbrvh-zfobrv GT zdepbrvh-zdpent.
          MESSAGE e037 WITH 'DEPB Entitlement Recieved should'
                            'be less than DEPB Entitlement claimed'.
        ENDIF.

        LOOP AT i_dbtab INTO wa_dbtab.
          MOVE-CORRESPONDING wa_dbtab TO wa_depbrvi.
          MOVE v_bukrs TO wa_depbrvi-bukrs.
          MOVE zdepbrvh-zflno TO wa_depbrvi-zflno.
          MOVE zdepbrvh-zalno TO wa_depbrvi-zalno.
          MOVE zdepbrvh-zlsdt TO wa_depbrvi-zlsdt.
          APPEND wa_depbrvi TO i_depbrvi.
          CLEAR : wa_depbrvi,
                  wa_dbtab.
        ENDLOOP.
        CLEAR:    zdepbrvh-zfobusd,
                  zdepbrvh-zdpent.


        LOOP AT i_dbtab INTO wa_dbtab.
          zdepbrvh-zfobusd = zdepbrvh-zfobusd + wa_dbtab-zfobinr.
          zdepbrvh-zdpent = zdepbrvh-zdpent + wa_dbtab-zdpent.
        ENDLOOP.
*--Document Date
        MOVE sy-datum TO zdepbrvh-zdocdt.

        IF NOT i_dbtab IS INITIAL.
          INSERT zdepbrvh.
          IF sy-subrc IS INITIAL.
            INSERT zdepbrvi FROM TABLE i_depbrvi.
            IF sy-subrc IS INITIAL.
              MESSAGE s037 WITH zdepbrvh-zflno
              'Licence Received Successfully'.
              CLEAR :zdepbrvh,
                     zdepbrvi,
                     zetport-zdesc,
                     v_flag.
              REFRESH : i_dbtab,
                        i_depbrvi.
**--releasing the lock
              CALL FUNCTION 'DEQUEUE_EYDAPNO'
                EXPORTING
                  mode_zdepbaph = 'E'
                  mandt         = sy-mandt
                  zapno         = zdepbrvh-zapno.

            ELSE.
              MESSAGE a037 WITH zdepbrvh-zflno
              'Failed to Receive Licence'.
            ENDIF.
          ELSE.
            MESSAGE a037 WITH zdepbrvh-zflno
              'Failed to Receive Licence'.
          ENDIF.
        ELSE.
          MESSAGE s037 WITH
          'Attach Billing Documnt'.
        ENDIF.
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
          zapno         = zdepbrvh-zapno.

      LEAVE TO SCREEN 0.


*----------------------------------------------------------------------*
*--enter
*----------------------------------------------------------------------*

    WHEN 'ENTER'.
      IF v_flag = c_0.
        v_flag = c_1.

        SELECT SINGLE *
                 FROM zdepbaph
                 INTO CORRESPONDING FIELDS OF zdepbrvh
                WHERE zflno EQ zdepbrvh-zflno.

        IF sy-subrc IS INITIAL.
          SELECT *
            FROM zdepbapi
            INTO CORRESPONDING FIELDS OF TABLE i_dbtab
           WHERE zapno EQ zdepbrvh-zapno.
**
          SELECT SINGLE zdesc
                   INTO zetport-zdesc
                   FROM zetport
                  WHERE zport EQ zdepbrvh-zport.

*          DESCRIBE TABLE i_dbtab LINES v_tlines.
**--seting the lock
          CALL FUNCTION 'ENQUEUE_EYDAPNO'
            EXPORTING
              mode_zdepbaph  = 'E'
              mandt          = sy-mandt
              zapno          = zdepbrvh-zapno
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
*
      CLEAR: zdepbrvh-zfobusd,
             zdepbrvh-zdpent.
*--calculating total fob in usd and entitlement
      LOOP AT i_dbtab INTO wa_dbtab.
*--removed the comments for these statements on 18.08.2004.
*--by yogi
        zdepbrvh-zfobusd = zdepbrvh-zfobusd + wa_dbtab-zfobinr.
        zdepbrvh-zdpent  = zdepbrvh-zdpent + wa_dbtab-zdpent.
*--end of removing the comments

*--commented by yogi on 18.08.2004
*        zdepbrvh-zfobusd =  wa_dbtab-zfobinr.
*        zdepbrvh-zdpent =  wa_dbtab-zdpent.
*--end of comments
      ENDLOOP.

*      IF zdepbrvh-zexrv GT zdepbrvh-zfobusd.
*        MESSAGE e037 WITH 'FOB value of Exports Recieved should'
*                          'be less than FOB value of Exports claimed'.
*      ENDIF.
*
*      IF zdepbrvh-zfobrv GT zdepbrvh-zdpent.
*        MESSAGE e037 WITH 'DEPB Entitlement Recieved should'
*                          'be less than DEPB Entitlement claimed'.
*      ENDIF.
*----------------------------------------------------------------------*
*--clear
*----------------------------------------------------------------------*

    WHEN 'CLEAR'.
*--releasing the lock
      CALL FUNCTION 'DEQUEUE_EYDAPNO'
        EXPORTING
          mode_zdepbaph = 'E'
          mandt         = sy-mandt
          zapno         = zdepbrvh-zapno.

*--clearing work areas and internal table and any variables
      CLEAR : zdepbrvh,
              zdepbrvi,
              v_flag,
              v_question,
              v_answer,
              zetport-zdesc.
      REFRESH : i_dbtab,
                i_depbrvi.

*----------------------------------------------------------------------*
*--cut
*----------------------------------------------------------------------*
    WHEN 'CUT'.

*      CALL FUNCTION 'POPUP_TO_CONFIRM'
*        EXPORTING
*         titlebar                    = 'Confirmation'
*         text_question               =
*         'Are You Sure Want to Delete the Record From Database'
*         text_button_1               = 'Yes'(001)
*         text_button_2               = 'No'(002)
*       IMPORTING
*         answer                      = v_answer
*       EXCEPTIONS
*         text_not_found              = 1
*         OTHERS                      = 2
*                .
*      IF sy-subrc <> 0.
*        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
*      ENDIF.
*      IF v_answer = c_one.
*        LOOP AT i_dbtab INTO wa_dbtab WHERE sel = 'X'.
*          MOVE-CORRESPONDING wa_dbtab TO wa_depbapi.
*          APPEND wa_depbapi TO i_deltab.
*          DELETE i_dbtab.
*          CLEAR wa_dbtab.
*          CLEAR wa_depbapi.
*        ENDLOOP.
*
*        DELETE  zdepbapi FROM TABLE i_deltab.
*        REFRESH i_deltab.
*
*      ENDIF.          "IF v_answer = 'X'
*
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_3000  INPUT

*&---------------------------------------------------------------------*
*&      Module  EXIT_COMMAND  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_command INPUT.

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
    zdbtab-posnr = v_lines + 1.
    APPEND zdbtab TO i_dbtab.
    CLEAR zdbtab.
  ELSE.
    zdbtab-zfobinr = zdbtab-zbfob * zdbtab-kurrf.
    zdbtab-zfobuom = zdbtab-zfobinr / zdbtab-fkimg.
*--if value cap is less than fob per uom it is moved to capped value
*--if not fob per uom is moved to capped value
    IF NOT zdbtab-zvalcap IS INITIAL.
      IF zdbtab-zvalcap < zdbtab-zfobuom.
        zdbtab-zcapval = zdbtab-zvalcap.
      ELSE.
        zdbtab-zcapval = zdbtab-zfobuom.
      ENDIF.
    ENDIF.        "if not zdbtab-valcap is initial
*zdbtab-zdpent = ( zdbtab-zfobinr * zdbtab-zdbrate ) / 100. " sanjay
*dasari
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
          WHERE vbeln EQ zdbtab-vbeln.
*--error message if yes
  IF sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdbtab-vbeln
    'Already used for DEPB Licence'.
  ELSE.
*--if not checking whether enter is valid in DEPB Scheme
    SELECT SINGLE vbeln
                  zsbno
                  zsbdat
                  zrvdat
*--commented for acl changes on 20.03.2005
*                  matnr
*                  maktx
                  fkimg
                  meins
                  netwr
             INTO CORRESPONDING FIELDS OF zdbtab
             FROM zadvmuth
            WHERE vbeln EQ zdbtab-vbeln
              AND zlity EQ 'DEPB'.

*--if not error message
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037 WITH zdbtab-vbeln
      'Does Not Come DEPB Incentive Scheme'.
    ELSE.

*--selecting material and description
      SELECT SINGLE matnr
                    maktx
               FROM zmatdesc
               INTO (zdbtab-matnr, zdbtab-maktx)
              WHERE vbeln EQ zdbtab-vbeln.

*--if yes selecting other details
      SELECT SINGLE waerk
               FROM vbrk
               INTO zdbtab-waers
              WHERE vbeln EQ zdbtab-vbeln.

      SELECT SINGLE zpdgrp
                    zdbsno
                    zvalcap
                    matgrp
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
*&      Module  set_expiry_date  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE set_expiry_date INPUT.
  IF NOT zdepbrvh-zlsdt IS INITIAL .
*--if the licence is issued on 1st of the month..than last day
*--of the previous month should be used to caluculate the expirty
*--date
    IF zdepbrvh-zlsdt < zdepbrvh-zfldt.
      MESSAGE e037 WITH
      'Licence Cannot Be Before File Date'.
    ELSE.
      CLEAR v_lsdt.
      v_lsdt = zdepbrvh-zlsdt.
      IF v_lsdt+6(2) = '01'.
        v_lsdt+4(2) = v_lsdt+4(2) - 1.
        IF v_lsdt+4(2) = '11'.
          v_lsdt+2(2) = v_lsdt+2(2) - 1.
        ENDIF.
      ENDIF.

      CALL FUNCTION 'HR_PSD_DATES_ADD_MONTHS'
        EXPORTING
          v_date       = v_lsdt
          v_months     = '12'
        IMPORTING
          e_date       = zdepbrvh-zexdat
        EXCEPTIONS
          not_positive = 1
          OTHERS       = 2.
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.

    ENDIF.
  ENDIF.
ENDMODULE.                 " set_expiry_date  INPUT
*&---------------------------------------------------------------------*
*&      Module  licence_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE licence_chk INPUT.
  SELECT SINGLE zalno
          FROM zdepbrvh
          INTO zdepbrvh-zalno
         WHERE zalno EQ zdepbrvh-zalno.
  IF sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdepbrvh-zalno
    'Licence Number Already Exists'.
  ENDIF.

ENDMODULE.                 " licence_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  file_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE file_chk INPUT.
  IF NOT zdepbrvh-zflno IS INITIAL.
    SELECT SINGLE zflno
             INTO zdepbrvh-zflno
             FROM zdepbaph
            WHERE zflno EQ zdepbrvh-zflno.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037 WITH zdepbrvh-zflno
      'Is Not A Valid File Number'.
    ELSE.
      SELECT SINGLE zflno
               FROM zdepbrvh
               INTO zdepbrvh-zflno
              WHERE zflno EQ zdepbrvh-zflno.
      IF sy-subrc IS INITIAL.
        MESSAGE e037 WITH
         'Licence Already Attached to'
         zdepbrvh-zflno.

      ENDIF.
    ENDIF.
  ENDIF.

ENDMODULE.                 " file_chk  INPUT

*&---------------------------------------------------------------------*
*&      Module  fob_rec_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE fob_rec_chk INPUT.
*--Checking for FOB Value of Exports Received should not be greater than
*--FOB Value of Exports
  IF NOT zdepbrvh-zexrv IS INITIAL.
    IF zdepbrvh-zexrv GT zdepbrvh-zfobusd.
      MESSAGE e054(zems).
    ENDIF.
  ENDIF.
ENDMODULE.                 " fob_rec_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  depb_ent_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE depb_ent_chk INPUT.
*--Checking for DEPB Entitlement Received should not be greater than
*--DEPB Entitlement Claimed
  IF NOT zdepbrvh-zfobrv IS INITIAL.
    IF zdepbrvh-zfobrv GT zdepbrvh-zdpent.
      MESSAGE e055(zems).
    ENDIF.
  ENDIF.
ENDMODULE.                 " depb_ent_chk  INPUT
