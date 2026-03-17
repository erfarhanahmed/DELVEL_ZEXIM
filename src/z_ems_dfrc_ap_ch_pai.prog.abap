*----------------------------------------------------------------------*
***INCLUDE Z_EMS_DFRC_AP_CT_PAI .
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
             wa_dfaphi,
             zdfaph-zfobusd,
             zdfaph-zfobinr,
             zdfaph-zcifusd,
             zdfaph-zcifinr,
             zdfaph-zvaladd.


      REFRESH : i_dfaphi1.
      LOOP AT i_dfaphi INTO wa_dfaphi WHERE fkimg NE 0.
        MOVE v_bukrs TO wa_dfaphi-bukrs.
        MOVE zdfaph-zapno TO wa_dfaphi-zapno.
        zdfaph-zfobusd = wa_dfaphi-zfobusd + zdfaph-zfobusd.
        zdfaph-zfobinr = wa_dfaphi-zfobinr + zdfaph-zfobinr.
        APPEND wa_dfaphi TO i_dfaphi1.
        CLEAR wa_dfaphi.
      ENDLOOP.

      LOOP AT i_dfapi INTO wa_dfapi WHERE zutil = 'X'.
        zdfaph-zcifusd = wa_dfapi-zcifusd + zdfaph-zcifusd.
        zdfaph-zcifinr = wa_dfapi-zcifinr + zdfaph-zcifinr.
        CLEAR wa_dfapi.
      ENDLOOP.
*--moving system date, company code and licence type

      MOVE sy-datum TO zdfaph-zdate.
      MOVE v_bukrs TO zdfaph-bukrs.
      MOVE 'DFRC' TO zdfaph-zlity.
      IF zdfaph-zfobusd NE 0 AND
         zdfaph-zcifusd NE 0.

        zdfaph-zvaladd = ( ( zdfaph-zfobusd - zdfaph-zcifusd ) /
                         zdfaph-zcifusd ) * 100.
      ENDIF.

      IF NOT i_dfaphi1 IS INITIAL.
        IF zdfaph-zvaladd > 0.
          update zdfaph FROM zdfaph.
          IF sy-subrc IS INITIAL.
            update zdfaphi FROM TABLE i_dfaphi1.
            IF sy-subrc IS INITIAL.
              update zdfapi FROM TABLE i_dfapi.
              IF sy-subrc IS INITIAL.
                MESSAGE s037 WITH zdfaph-zapno
                'Licence Created Successfully'.
                CLEAR : zdfaph,
                        zdfaphi,
                        zdfapi.
                REFRESH : i_dfaphi,
                          i_dfapi.
                LEAVE TO SCREEN 0.

              ELSE.
                MESSAGE a037 WITH
                'Licence Not Created'.
              ENDIF.
            ELSE.
              MESSAGE a037 WITH
              'Licence Not Created'.
            ENDIF.
          ELSE.
            MESSAGE a037 WITH
            'Licence Not Created'.
          ENDIF.
        ELSE.
          MESSAGE s037 WITH
          'Value Addition Should Be Greater Than Zero'.
        ENDIF.          "if zdfaph-zvaladd > 0.
      ELSE.
        MESSAGE s037 WITH
        'Export Material Not Assigned'.
      ENDIF.      "if not i_dfaphi1 is initial
*----------------------------------------------------------------------*
*--enter
*----------------------------------------------------------------------*
    WHEN 'ENTER'.
*--calculate total fob values
      move 0 to zdfaph-zfobusd.
      move 0 to zdfaph-zfobinr.
      LOOP AT i_dfaphi INTO wa_dfaphi WHERE fkimg NE 0.
        zdfaph-zfobusd = wa_dfaphi-zfobusd + zdfaph-zfobusd.
        zdfaph-zfobinr = wa_dfaphi-zfobinr + zdfaph-zfobinr.
        CLEAR wa_dfaphi.
      ENDLOOP.

      move 0 to zdfaph-zcifusd.
      move 0 to zdfaph-zcifinr.
      LOOP AT i_dfapi INTO wa_dfapi WHERE zutil = 'X'.
        zdfaph-zcifusd = wa_dfapi-zcifusd + zdfaph-zcifusd.
        zdfaph-zcifinr = wa_dfapi-zcifinr + zdfaph-zcifinr.
        CLEAR wa_dfapi.
      ENDLOOP.

      IF zdfaph-zfobusd NE 0 AND
         zdfaph-zcifusd NE 0.
        zdfaph-zvaladd = ( ( zdfaph-zfobusd - zdfaph-zcifusd ) /
                             zdfaph-zcifusd ) * 100.
      ENDIF.

*----------------------------------------------------------------------*
*--back
*----------------------------------------------------------------------*
    WHEN 'BACK'.
      CALL FUNCTION 'DEQUEUE_EZDFAPNO'
        EXPORTING
          mode_zdfaph = 'E'
          mandt       = sy-mandt
          zapno       = zdfaph-zapno.

      CLEAR : ok_code,
              zdfaph,
              zdfapi,
              zdfaphi,
              v_flag.
      REFRESH : i_dfaphi,
                i_dfapi.
      LEAVE TO SCREEN 0.

*----------------------------------------------------------------------*
*--clear
*----------------------------------------------------------------------*
    WHEN 'CLEAR'.
      CALL FUNCTION 'DEQUEUE_EZDFAPNO'
        EXPORTING
          mode_zdfaph = 'E'
          mandt       = sy-mandt
          zapno       = zdfaph-zapno.

      CLEAR : ok_code,
              zdfaph,
              zdfapi,
              zdfaphi,
              v_flag.
      REFRESH : i_dfaphi,
                i_apno,
                i_item1,
                i_item,
                i_f4help,
                i_dfapi.


  ENDCASE.
ENDMODULE.                 " USER_COMMAND_3000  INPUT

*&---------------------------------------------------------------------*
*&      Module  exit_command  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_command INPUT.
  CALL FUNCTION 'DEQUEUE_EZDFAPNO'
    EXPORTING
      mode_zdfaph = 'E'
      mandt       = sy-mandt
      zapno       = zdfaph-zapno.

  LEAVE TO SCREEN 0.

ENDMODULE.                 " exit_command  INPUT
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
*&      Module  update_export_tab_control  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_export_tab_control INPUT.

  zdfaphi-zfobusd = zdfaphi-fkimg * zdfaphi-zrate.
  zdfaphi-zfobinr = zdfaphi-zfobusd * zdfaphi-zerate.
  MODIFY i_dfaphi FROM zdfaphi INDEX zextab-current_line.

ENDMODULE.                 " update_export_tab_control  INPUT
*&---------------------------------------------------------------------*
*&      Module  application_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE application_chk INPUT.

*--getting details from main header table
  SELECT SINGLE *
           FROM zdfaph
           INTO zdfaph
          WHERE zapno EQ zdfaph-zapno
            AND bukrs EQ v_bukrs.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdfaph-zapno
    'Invalid Application Number'.
  ELSE.
    v_flag = c_1.
*--getting from export table
    SELECT *
      FROM zdfaphi
      INTO TABLE i_dfaphi
     WHERE zapno EQ zdfaph-zapno
       AND bukrs EQ v_bukrs.

*--getting from imports table
    CHECK sy-subrc IS INITIAL.
    SELECT *
      FROM zdfapi
      INTO TABLE i_dfapi
     WHERE zapno EQ zdfaph-zapno.

    CALL FUNCTION 'ENQUEUE_EZDFAPNO'
      EXPORTING
        mode_zdfaph    = 'E'
        mandt          = sy-mandt
        zapno          = zdfaph-zapno
      EXCEPTIONS
        foreign_lock   = 1
        system_failure = 2
        OTHERS         = 3.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.
  ENDIF.
ENDMODULE.                 " application_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  file_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE file_chk INPUT.
  SELECT SINGLE zflno
           INTO v_flno
           FROM zdfaph
          WHERE zflno EQ zdfaph-zflno.
  IF sy-subrc IS INITIAL.
    CLEAR v_flno.
    MESSAGE e037 WITH zdfaph-zflno
    'File Number Already Exists'.
  ENDIF.

ENDMODULE.                 " file_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  update_export_tab  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module update_export_tab input.

*-- this is for updating i_dfaphi when user changes ZRATE other than
*default value.
***********

  zdfaphi-zfobusd = zdfaphi-fkimg * zdfaphi-zrate.
  zdfaphi-zfobinr = zdfaphi-zfobusd * zdfaphi-zerate.
  MODIFY i_dfaphi FROM zdfaphi INDEX zextab-current_line.

***********

endmodule.                 " update_export_tab  INPUT
*&---------------------------------------------------------------------*
*&      Module  update_import_tab_control  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module update_import_tab_control input.

  MODIFY i_dfapi FROM zdfapi INDEX zimtab-current_line.

endmodule.                 " update_import_tab_control  INPUT
*&---------------------------------------------------------------------*
*&      Module  update_import_tab  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module update_import_tab input.
*-- this is for updating i_dfaphi when user changes ZRATE other than
*default value.
***********

  ZDFAPI-ZCIFUSD = ZDFAPI-FKIMG * ZDFAPI-ZRATE.
  ZDFAPI-ZCIFINR = ZDFAPI-ZCIFUSD * ZDFAPI-ZERATE.

  MODIFY i_dfapi FROM zdfapi INDEX zimtab-current_line.

***********

endmodule.                 " update_import_tab  INPUT
