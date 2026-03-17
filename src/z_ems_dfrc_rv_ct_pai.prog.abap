*&---------------------------------------------------------------------*
*&  Include           Z_EMS_DFRC_RV_CT_PAI                             *
*&---------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*&      Module  get_cursor  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_cursor INPUT.
*--to get the cursor position--*
  GET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line
               AREA  tc_cursor-area.
ENDMODULE.                 " get_cursor  INPUT


*&---------------------------------------------------------------------*
*&      Module  set_expiry_date  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE set_expiry_date INPUT.
  IF NOT zdfrvh-zlsdt IS INITIAL .
*--if the licence is issued on 1st of the month..than last day
*--of the previous month should be used to caluculate the expirty
*--date
    IF zdfrvh-zlsdt < zdfrvh-zfldt.
      MESSAGE e037 WITH
      'Licence Cannot Be Before File Date'.
    ELSE.
      CLEAR v_lsdt.
      v_lsdt = zdfrvh-zlsdt.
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
          e_date       = zdfrvh-zexdat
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
          FROM zdfrvh
          INTO zdfrvh-zalno
         WHERE zalno EQ zdfrvh-zalno.
  IF sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdfrvh-zalno
    'Licence Number Already Exists'.
  ENDIF.
ENDMODULE.                 " licence_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  exit_command  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_command INPUT.
  LEAVE TO SCREEN 0.
ENDMODULE.                 " exit_command  INPUT
*&---------------------------------------------------------------------*
*&      Module  file_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE file_help INPUT.
*--getting the file numbers from application table
  SELECT zflno
         zfldt

    FROM zdfaph
    INTO TABLE i_flno
   WHERE zflno NE ' '
     AND bukrs EQ v_bukrs.

*--getting the file details from licence receive date
  SELECT zflno
         zfldt
    FROM zdfrvh
    INTO TABLE i_flno1
   WHERE bukrs EQ v_bukrs.
*--Commented by Rajesh
*  LOOP AT i_flno1 INTO wa_flno1.
*    READ TABLE i_flno INTO wa_flno WITH KEY zflno = wa_flno1-zflno.
*    IF sy-subrc IS INITIAL.
*      DELETE i_flno INDEX sy-tabix.
*    ENDIF.
*    CLEAR : wa_flno1,
*            wa_flno.
*  ENDLOOP.
*-- Added by Rajesh
  LOOP AT i_flno INTO wa_flno.
    READ TABLE i_flno1 INTO wa_flno1 WITH KEY zflno = wa_flno-zflno.
    IF sy-subrc IS INITIAL.
      DELETE i_flno1 INDEX sy-tabix.
    ENDIF.
    CLEAR : wa_flno1,
            wa_flno.
  ENDLOOP.



  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZFLNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZDfRVH-VBELN'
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
ENDMODULE.                 " file_help  INPUT

*&---------------------------------------------------------------------*
*&      Module  user_command_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3000 INPUT.
  CASE ok_code.

*----------------------------------------------------------------------*
*--SAVE
*----------------------------------------------------------------------*
    WHEN 'SAVE'.
      CLEAR: ok_code.
      v_question = text-001.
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
        LOOP AT i_dfrvhi INTO wa_dfrvhi.
          MOVE zdfrvh-zflno TO wa_dfrvhi-zflno.
          MOVE zdfrvh-zalno TO wa_dfrvhi-zalno.
          APPEND wa_dfrvhi TO i_dfrvhi1.
          CLEAR wa_dfrvhi.
        ENDLOOP.

        LOOP AT i_dfrvi INTO wa_dfrvi.
          MOVE zdfrvh-zflno TO wa_dfrvi-zflno.
          MOVE zdfrvh-zalno TO wa_dfrvi-zalno.
          APPEND wa_dfrvi TO i_dfrvi1.
          CLEAR wa_dfrvi.
        ENDLOOP.

        INSERT zdfrvh.
        IF sy-subrc IS INITIAL.
          INSERT zdfrvhi FROM TABLE i_dfrvhi1.
          IF sy-subrc IS INITIAL.
            INSERT zdfrvi FROM TABLE i_dfrvi1.

            IF sy-subrc IS INITIAL.
              MESSAGE s037 WITH zdfrvh-zflno
              'Licence Received Successfully'.
              CLEAR :zdfrvh, zdfrvhi,
                     zdfrvi.
              REFRESH : i_dfrvi, i_dfrvi1,
                        i_dfrvhi, i_dfrvhi1.
*  *--releasing the lock
              CALL FUNCTION 'DEQUEUE_EYDAPNO'
                EXPORTING
                  mode_zdepbaph = 'E'
                  mandt         = sy-mandt
                  zapno         = zdfrvh-zapno.
              LEAVE TO SCREEN 0.
            ELSE.
              MESSAGE a037 WITH zdfrvh-zflno
              'Failed to Receive Licence'.
            ENDIF.
          ELSE.
            MESSAGE a037 WITH zdfrvh-zflno
               'Failed to Receive Licence'.
          ENDIF.
        ELSE.
          MESSAGE a037 WITH zdfrvh-zflno
               'Failed to Receive Licence'.
        ENDIF.
      ENDIF.
*----------------------------------------------------------------------*
*--Enter
*----------------------------------------------------------------------*
    WHEN 'ENTER'.
      IF  i_dfrvhi IS INITIAL.
        SELECT SINGLE * FROM zdfaph
                        INTO CORRESPONDING FIELDS OF zdfrvh
                        WHERE zflno EQ zdfrvh-zflno.

        IF sy-subrc IS INITIAL.
          SELECT *
            FROM zdfaphi
            INTO CORRESPONDING FIELDS OF TABLE i_dfrvhi
           WHERE zapno EQ zdfrvh-zapno.

          SELECT *
            FROM zdfapi
            INTO CORRESPONDING FIELDS OF TABLE i_dfrvi
           WHERE zapno EQ zdfrvh-zapno.
        ENDIF.
      ENDIF.
*--calculate total fob values
      MOVE 0 TO zdfrvh-zfobusd.
      MOVE 0 TO zdfrvh-zfobinr.
      LOOP AT i_dfrvhi INTO wa_dfrvhi WHERE fkimg NE 0.
        zdfrvh-zfobusd = wa_dfrvhi-zfobusd + zdfrvh-zfobusd.
        zdfrvh-zfobinr = wa_dfrvhi-zfobinr + zdfrvh-zfobinr.
        CLEAR wa_dfrvhi.
      ENDLOOP.

      MOVE 0 TO zdfrvh-zcifusd.
      MOVE 0 TO zdfrvh-zcifinr.
      LOOP AT i_dfrvi INTO wa_dfrvi WHERE zutil = 'X'.
        zdfrvh-zcifusd = wa_dfrvi-zcifusd + zdfrvh-zcifusd.
        zdfrvh-zcifinr = wa_dfrvi-zcifinr + zdfrvh-zcifinr.
        CLEAR wa_dfrvi.
      ENDLOOP.

      IF zdfrvh-zfobusd NE 0 AND
         zdfrvh-zcifusd NE 0.
        zdfrvh-zvaladd = ( ( zdfrvh-zfobusd - zdfrvh-zcifusd ) /
                             zdfrvh-zcifusd ) * 100.
      ENDIF.


**--seting the lock
      CALL FUNCTION 'ENQUEUE_EYDAPNO'
        EXPORTING
          mode_zdepbaph  = 'E'
          mandt          = sy-mandt
          zapno          = zdfrvh-zapno
        EXCEPTIONS
          foreign_lock   = 1
          system_failure = 2
          OTHERS         = 3.
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.
*----------------------------------------------------------------------*
*--back
*----------------------------------------------------------------------*
    WHEN 'BACK'.
      CALL FUNCTION 'DEQUEUE_EZDFAPNO'
        EXPORTING
          mode_zdfaph = 'E'
          mandt       = sy-mandt
          zapno       = zdfrvh-zapno.

      CLEAR : ok_code,
              zdfrvh,
              zdfrvi,
              v_question,
              v_answer,
              zdfrvhi.

      REFRESH : i_dfrvhi,
                i_dfrvi.
      LEAVE TO SCREEN 0.

*----------------------------------------------------------------------*
*--clear
*----------------------------------------------------------------------*
    WHEN 'CLEAR'.
      CALL FUNCTION 'DEQUEUE_EZDFAPNO'
        EXPORTING
          mode_zdfaph = 'E'
          mandt       = sy-mandt
          zapno       = zdfrvh-zapno.

      CLEAR : ok_code,
              zdfrvh,
              zdfrvi,
              zdfrvhi.
      REFRESH : i_dfrvhi,
                i_dfrvi.
  ENDCASE.
ENDMODULE.                 " user_command_3000  INPUT
*&---------------------------------------------------------------------*
*&      Module  file_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE file_chk INPUT.
  IF NOT zdfrvh-zflno IS INITIAL.
    SELECT SINGLE zflno
             INTO zdfrvh-zflno
             FROM zdfaph
            WHERE zflno EQ zdfrvh-zflno.

    IF NOT sy-subrc IS INITIAL.

      MESSAGE e037 WITH zdfrvh-zflno
      'Is Not A Valid File Number'.

    ELSE.

      SELECT SINGLE zflno
               FROM zdfrvh
               INTO zdfrvh-zflno
              WHERE zflno EQ zdfrvh-zflno.

      IF sy-subrc IS INITIAL.

        MESSAGE e037 WITH
         'Licence Already Attached to'
         zdfrvh-zflno.

      ENDIF.

    ENDIF.

  ENDIF.

ENDMODULE.                 " file_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  update_export_tab_control  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_export_tab_control INPUT.

  zdfrvhi-zfobusd = zdfrvhi-fkimg * zdfrvhi-zrate.
  zdfrvhi-zfobinr = zdfrvhi-zfobusd * zdfrvhi-zerate.
  MODIFY i_dfrvhi FROM zdfrvhi INDEX zextab-current_line.

ENDMODULE.                 " update_export_tab_control  INPUT
*&---------------------------------------------------------------------*
*&      Module  update_export_tab  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_export_tab INPUT.

  zdfrvhi-zfobusd = zdfrvhi-fkimg * zdfrvhi-zrate.
  zdfrvhi-zfobinr = zdfrvhi-zfobusd * zdfrvhi-zerate.
  MODIFY i_dfrvhi FROM zdfrvhi INDEX zextab-current_line.


ENDMODULE.                 " update_export_tab  INPUT
*&---------------------------------------------------------------------*
*&      Module  update_import_tab  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_import_tab INPUT.

  zdfrvi-zcifusd = zdfrvi-fkimg   * zdfrvi-zrate.
  zdfrvi-zcifinr = zdfrvi-zcifusd * zdfrvi-zerate.
  MODIFY i_dfrvi FROM zdfrvi INDEX zimtab-current_line.

ENDMODULE.                 " update_import_tab  INPUT
