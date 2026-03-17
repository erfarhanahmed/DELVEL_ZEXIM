*&---------------------------------------------------------------------*
*&  Include           Z_FPS_RECEIPTI01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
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
          MESSAGE e037 WITH 'FPS Entitlement Recieved should'
                            'be less than FPS Entitlement claimed'.
        ENDIF.

        LOOP AT i_dbtab INTO wa_dbtab.
          MOVE-CORRESPONDING wa_dbtab TO wa_depbrvi.
          MOVE v_bukrs TO wa_depbrvi-bukrs.
          MOVE zdepbrvh-zflno TO wa_depbrvi-zflno.
          MOVE zdepbrvh-zalno TO wa_depbrvi-zalno.
          MOVE zdepbrvh-zlsdt TO wa_depbrvi-zlsdt.
          wa_depbrvi-zlity = 'FPS'.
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
          zdepbrvh-zlity = 'FPS'.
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
                WHERE zflno EQ zdepbrvh-zflno
                  AND zlity = 'FPS'.

        IF sy-subrc IS INITIAL.
          SELECT *
            FROM zdepbapi
            INTO CORRESPONDING FIELDS OF TABLE i_dbtab
           WHERE zapno EQ zdepbrvh-zapno
             AND zlity EQ 'FPS'.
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

** Refreshing the screen
    WHEN 'REFRESH'.
      LEAVE TO CURRENT TRANSACTION.
*
  ENDCASE.


ENDMODULE.                 " USER_COMMAND_0100  INPUT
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
*&      Module  FILE_CHK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE file_chk INPUT.
  IF NOT zdepbrvh-zflno IS INITIAL.
    SELECT SINGLE zflno
             INTO zdepbrvh-zflno
             FROM zdepbaph
            WHERE zflno EQ zdepbrvh-zflno
              AND zlity EQ 'FPS'.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037 WITH zdepbrvh-zflno
      'Is Not A Valid File Number'.
    ELSE.
      SELECT SINGLE zflno
               FROM zdepbrvh
               INTO zdepbrvh-zflno
              WHERE zflno EQ zdepbrvh-zflno
                AND zlity EQ 'FPS'.
      IF sy-subrc IS INITIAL.
        MESSAGE e037 WITH
         'Licence Already Attached to'
         zdepbrvh-zflno.

      ENDIF.
    ENDIF.
  ENDIF.


ENDMODULE.                 " FILE_CHK  INPUT
*&---------------------------------------------------------------------*
*&      Module  SET_EXPIRY_DATE  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE   set_expiry_date INPUT.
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

ENDMODULE.                 " SET_EXPIRY_DATE  INPUT
*&---------------------------------------------------------------------*
*&      Module  LICENCE_CHK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE licence_chk INPUT.
  SELECT SINGLE zalno
          FROM zdepbrvh
          INTO zdepbrvh-zalno
         WHERE zalno EQ zdepbrvh-zalno
           AND zlity EQ 'FPS'.
  IF sy-subrc IS INITIAL.
*    MESSAGE e037 WITH zdepbrvh-zalno
*    'Licence Number Already Exists'.
  ENDIF.

ENDMODULE.                 " LICENCE_CHK  INPUT
*&---------------------------------------------------------------------*
*&      Module  FOB_REC_CHK  INPUT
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

ENDMODULE.                 " FOB_REC_CHK  INPUT
*&---------------------------------------------------------------------*
*&      Module  DEPB_ENT_CHK  INPUT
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

ENDMODULE.                 " DEPB_ENT_CHK  INPUT
*&---------------------------------------------------------------------*
*&      Module  UPDATE_DBTAB  INPUT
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
    IF NOT zdbtab-fkimg IS INITIAL.
      zdbtab-zfobuom = zdbtab-zfobinr / zdbtab-fkimg.
    ENDIF.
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

ENDMODULE.                 " UPDATE_DBTAB  INPUT
*&---------------------------------------------------------------------*
*&      Module  EXIT_COMMAND  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_command INPUT.
  LEAVE TO SCREEN 0.

ENDMODULE.                 " EXIT_COMMAND  INPUT
*&---------------------------------------------------------------------*
*&      Module  DOCUMENT_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE document_help INPUT.
  SELECT vbeln
         maktx
         fkimg
         meins
         netwr
    FROM zadvmuth
    INTO CORRESPONDING FIELDS OF TABLE i_vbeln
   WHERE zlity = 'FPS'
     AND bukrs EQ v_bukrs.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'VBELN'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZDBTAB-VBELN'
      window_title    = 'Billing Documents Numbers'
      value_org       = 'S'
    TABLES
      value_tab       = i_vbeln
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDMODULE.                 " DOCUMENT_HELP  INPUT


*&---------------------------------------------------------------------*
*&      Module  FILE_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE licence_help INPUT.
*--getting the file numbers from application table
  SELECT zalno
         zlsdt
         zexdat
*         zfobrv
    FROM zdepbrvh
    INTO TABLE i_alno
   WHERE bukrs EQ v_bukrs
   AND   zlity EQ 'FPS'.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZALNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZDEPBRVH-ZALNO'
      window_title    = 'FPS Licence Number'
      value_org       = 'S'
    TABLES
      value_tab       = i_alno
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.



ENDMODULE.                 " FILE_HELP  INPUT
*&---------------------------------------------------------------------*
*&      Module  FILE_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE file_help INPUT.
*--getting the file numbers from application table
  v_bukrs = '1000'.
  SELECT zflno
         zfldt
         zdpent
    FROM zdepbaph
    INTO TABLE i_flno
   WHERE zflno NE ' '
     AND zlity EQ 'FPS'
     AND bukrs EQ v_bukrs.

*--getting the file details from licence receive date
  SELECT zflno
         zfldt
    FROM zdepbrvh
    INTO TABLE i_flno1
   WHERE bukrs EQ v_bukrs
     AND zlity EQ 'FPS'.

  LOOP AT i_flno1 INTO wa_flno1.
    READ TABLE i_flno INTO wa_flno WITH KEY zflno = wa_flno1-zflno.
    IF sy-subrc IS INITIAL.
      DELETE i_flno INDEX sy-tabix.
    ENDIF.
    CLEAR : wa_flno1,
            wa_flno.
  ENDLOOP.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZFLNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZDEPBRVH-VBELN'
      window_title    = 'DEPB File Number'
      value_org       = 'S'
    TABLES
      value_tab       = i_flno
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
ENDMODULE.                 " FILE_HELP  INPUT
*&---------------------------------------------------------------------*
*&      Module  FILE_CHK_CH  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE file_chk_ch INPUT.
  IF NOT zdepbrvh-zflno IS INITIAL.
    SELECT SINGLE zflno
             FROM zdepbrvh
             INTO zdepbrvh-zflno
            WHERE zflno EQ zdepbrvh-zflno.
    IF sy-subrc IS INITIAL.
*      MESSAGE e037 WITH  zdepbrvh-zflno
*      'File Number Already Exists'.

    ENDIF.
  ENDIF.

ENDMODULE.                 " FILE_CHK_CH  INPUT
*&---------------------------------------------------------------------*
*&      Module  DOCUMENT_CHK  INPUT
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
            AND zlity EQ 'FPS'.
*--error message if yes
  IF sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdbtab-vbeln
    'Already used for FPS Licence'.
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
                  zairdat
                  zbldat
                  zbldat1
             INTO CORRESPONDING FIELDS OF zdbtab
             FROM zadvmuth
            WHERE vbeln EQ zdbtab-vbeln
              AND zlity EQ 'FPS'.

*--if not error message
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037 WITH zdbtab-vbeln
      'Does Not Come FPS Incentive Scheme'.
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



* Get the FPS rate from master
      IF NOT zdbtab-zairdat IS INITIAL.
        SELECT SINGLE FPSr
            FROM zFPS
            INTO zdbtab-zdbrate
          WHERE datab <= zdbtab-zairdat
            AND datbi >= zdbtab-zairdat .
        IF sy-subrc IS NOT INITIAL.
          MESSAGE e067(zems).
        ENDIF.
      ENDIF.
      IF zdbtab-zbldat IS NOT INITIAL.
        SELECT SINGLE FPSr
          FROM zFPS
          INTO zdbtab-zdbrate
        WHERE datab <= zdbtab-zbldat
          AND datbi >= zdbtab-zbldat.
        IF sy-subrc IS NOT INITIAL.
          MESSAGE e067(zems).
        ENDIF.
      ENDIF.


** Get the FPS rate from master
*      SELECT SINGLE FPSr
*        FROM ZFPS
*        INTO zdbtab-zdbrate
*      WHERE datab <= zdbtab-lexpdt
*        AND datbi >= zdbtab-lexpdt .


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


ENDMODULE.                 " DOCUMENT_CHK  INPUT
*&---------------------------------------------------------------------*
*&      Module  DOCUMENT_CHK_CH  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE document_chk_ch INPUT.
*--checking whether entered document is already used by another
*--DEPB Licence application
  SELECT SINGLE vbeln
           INTO v_vbeln
           FROM zdepbapi
          WHERE vbeln EQ zdbtab-vbeln
            AND zlity EQ 'FPS'.
*--error message if yes
  IF sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdbtab-vbeln
    'Already used for FPS Licence'.
  ELSE.
*--if not checking whether enter is valid in DEPB Scheme
    SELECT SINGLE vbeln
                  zsbno
                  zsbdat
                  zrvdat
                  matnr
                  maktx
                  fkimg
                  meins
                  netwr
                  zairdat
                  zbldat1
             INTO CORRESPONDING FIELDS OF zdbtab
             FROM zadvmuth
            WHERE vbeln EQ zdbtab-vbeln
              AND zlity EQ 'FPS'.

*--if not error message
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037 WITH zdbtab-vbeln
      'Does Not Come FPS Incentive Scheme'.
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

* Get the FPS rate from master
      IF NOT zdbtab-zairdat IS INITIAL.
        SELECT SINGLE FPSr
            FROM zFPS
            INTO zdbtab-zdbrate
          WHERE datab <= zdbtab-zairdat
            AND datbi >= zdbtab-zairdat .
        IF sy-subrc IS NOT INITIAL.
          MESSAGE e067(zems).
        ENDIF.
      ELSEIF zdbtab-zbldat1 IS NOT INITIAL.
        SELECT SINGLE FPSr
          FROM zFPS
          INTO zdbtab-zdbrate
        WHERE datab <= zdbtab-zbldat1
          AND datbi >= zdbtab-zbldat1.
        IF sy-subrc IS NOT INITIAL.
          MESSAGE e067(zems).
        ENDIF.
      ENDIF.

    ENDIF.            "IF NOT sy-subrc IS INITIAL
  ENDIF.          "IF sy-subrc IS INITIAL



  DESCRIBE TABLE i_dbtab LINES v_lines.
  IF v_lines < depbtab1-current_line.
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
                            depbtab1-current_line.
    IF zdbtab-vbeln NE wa_dbtab-vbeln.
      READ TABLE i_dbtab INTO zdbtab WITH KEY
                                  vbeln = zdbtab-vbeln.
      IF sy-subrc IS INITIAL.
        MESSAGE e037(zems) WITH zdbtab-vbeln
        'Billing Document Already Entered'.
      ENDIF.
    ENDIF.

  ENDIF.

ENDMODULE.                 " DOCUMENT_CHK_CH  INPUT
*&---------------------------------------------------------------------*
*&      Module  UPDATE_DBTAB_CH  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_dbtab_ch INPUT.
  DESCRIBE TABLE i_dbtab LINES v_lines.

  IF v_lines < depbtab1-current_line.
    zdbtab-posnr = v_lines + 1.
    APPEND zdbtab TO i_dbtab.
    CLEAR zdbtab.
  ELSE.
    zdbtab-zfobinr = zdbtab-zbfob * zdbtab-kurrf.
    IF NOT zdbtab-fkimg IS INITIAL.
      zdbtab-zfobuom = zdbtab-zfobinr / zdbtab-fkimg.
    ENDIF.
*--if value cap is less than fob per uom it is moved to capped value
*--if not fob per uom is moved to capped value
    IF NOT zdbtab-zvalcap IS INITIAL.
      IF zdbtab-zvalcap < zdbtab-zfobuom.
        zdbtab-zcapval = zdbtab-zvalcap.
      ELSE.
        zdbtab-zcapval = zdbtab-zfobuom.
      ENDIF.
    ENDIF.        "if not zdbtab-valcap is initial

* Commented by Sanjay Dasari
*    zdbtab-zdpent = ( zdbtab-zfobinr * zdbtab-zdbrate ) / 100.

    MODIFY i_dbtab FROM zdbtab INDEX depbtab1-current_line.
    CLEAR : zdbtab.

  ENDIF.

ENDMODULE.                 " UPDATE_DBTAB_CH  INPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0300  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0300 INPUT.
  CASE ok_code.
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
                 FROM zdepbrvh
                 INTO CORRESPONDING FIELDS OF zdepbrvh
                WHERE zalno EQ zdepbrvh-zalno
                  AND bukrs EQ v_bukrs.

        IF sy-subrc IS INITIAL.
          SELECT *
            FROM zdepbrvi
            INTO CORRESPONDING FIELDS OF TABLE i_dbtab
           WHERE zflno EQ zdepbrvh-zflno.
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
        zdepbrvh-zfobusd = zdepbrvh-zfobusd + wa_dbtab-zfobinr.
        zdepbrvh-zdpent = zdepbrvh-zdpent + wa_dbtab-zdpent.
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
          zapno         = zdepbrvh-zapno.

*--clearing work areas and internal table and any variables
      CLEAR : zdepbrvh,
              zdepbrvi,
              v_flag,
              zetport-zdesc.
      REFRESH : i_dbtab,
                i_depbrvi.

** Refreshing the screen
    WHEN 'REFRESH'.
      LEAVE TO CURRENT TRANSACTION.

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


ENDMODULE.                 " USER_COMMAND_0300  INPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0200  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0200 INPUT.
  CASE ok_code.
    WHEN 'ENTER'.
      IF v_flag = c_0.
        v_flag = c_1.

        SELECT SINGLE *
                 FROM zdepbrvh
                 INTO CORRESPONDING FIELDS OF zdepbrvh
                WHERE zalno EQ zdepbrvh-zalno
                  AND bukrs EQ v_bukrs.

        IF sy-subrc IS INITIAL.
          SELECT *
            FROM zdepbrvi
            INTO CORRESPONDING FIELDS OF TABLE i_dbtab
           WHERE zflno EQ zdepbrvh-zflno.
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
        zdepbrvh-zfobusd = zdepbrvh-zfobusd + wa_dbtab-zfobinr.
        zdepbrvh-zdpent = zdepbrvh-zdpent + wa_dbtab-zdpent.
      ENDLOOP.

*       ** refreshing the screen
    WHEN 'REFRESH'.
      LEAVE TO CURRENT TRANSACTION.

  ENDCASE.
ENDMODULE.                 " USER_COMMAND_0200  INPUT
