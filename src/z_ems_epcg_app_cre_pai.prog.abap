*&---------------------------------------------------------------------*
*&  Include           Z_EMS_EPCG_RC_CRE_PAI                            *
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
*&      Module  exit_screen  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_screen INPUT.
  LEAVE TO SCREEN 0.
ENDMODULE.                 " exit_screen  INPUT
*&---------------------------------------------------------------------*
*&      Module  update_tc  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_tc INPUT.
  DESCRIBE TABLE itab LINES v_lines.
  IF v_lines >= tc-current_line.
    MODIFY itab INDEX tc-current_line.
  ELSE.

**    SELECT SINGLE MAKT~MAKTX
**                  MARA~MEINS
**             INTO (ITAB-MAKTX, ITAB-ZMEINS)
**             FROM MARA
**            INNER JOIN MAKT
**               ON MARA~MATNR = MAKT~MATNR
**            WHERE MARA~MATNR = ITAB-MATNR
**              AND SPRAS = 'EN'.

    itab-posnr = v_posnr + 10.
    MOVE itab-posnr TO v_posnr.
    MOVE sy-mandt TO itab-mandt.
    MOVE v_bukrs  TO itab-bukrs.
    MOVE zepcgh-zapno TO itab-zapno.
    APPEND itab.
  ENDIF.
ENDMODULE.                 " update_tc  INPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_1000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_1000 INPUT.
  CASE ok_code.
    WHEN 'REFR'.
      CLEAR : ZEPCGH,
              ITAB,
              ITAB[],
              OK_CODE,
              V_CURR,
              V_ZDESC,
              V_LINES,
              V_POSNR,
              V_ZAPNO,
              TC_CURSOR,
              TC_LINES,
              TC_CURSOR_LINE.
*--WHEN BACK BUTTON IS CLICKED
    WHEN 'BACK'.
      LEAVE TO SCREEN 0.
*--WHEN SAVE BUTTON IS CLICKED
*--header data will be saved in ZEPCGH &
*--item data will be saved in ZEPCGI.
    WHEN 'SAVE'.
      IF NOT zepcgh-zapno IS INITIAL.
        MOVE v_bukrs TO zepcgh-bukrs.
*        MOVE 'USD'   TO zepcgh-zcurr.
        MOVE sy-mandt TO zepcgh-mandt.
        MOVE SY-DATUM TO ZEPCGH-ZDATE.
v_question = 'Do you Want to save the EPCG Lic. Receipt ?'.
*--function module to get the confirmation whether to
*--update the application or not
        CALL FUNCTION 'POPUP_TO_CONFIRM'
          EXPORTING
            titlebar       = 'Confirmation'
            text_question  = v_question
            text_button_1  = 'Yes'(001)
            text_button_2  = 'No'(002)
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
          INSERT zepcgh.
          IF sy-subrc IS INITIAL.
*            MOVE '00000' TO itab-posnr.
            LOOP AT itab.
*              itab-posnr = v_posnr + 10.
              INSERT INTO zepcgi VALUES itab.
*              MOVE itab-posnr TO v_posnr.
              CLEAR itab.
            ENDLOOP.
          ENDIF.
        ENDIF.
      ENDIF.

      IF sy-subrc IS INITIAL.
        MESSAGE S069(zems) WITH ZEPCGH-ZAPNO. "zepcgh-zalno.
        CLEAR zepcgh.
        CLEAR itab[].
        REFRESH itab[].
        CLEAR itab.
        REFRESH itab.
        LEAVE TO SCREEN 0.
      ENDIF.

*--WHEN DELETE BUTTON IS CLICKED
    WHEN 'DELE'.
      CLEAR ok_code.
      LOOP AT itab.
        IF itab-sel EQ 'X'.
          DELETE itab INDEX sy-tabix.
          CLEAR itab.
        ENDIF.
      ENDLOOP.
      MOVE '00000' TO ITAB-POSNR.
      CLEAR v_posnr.
      LOOP AT ITAB.
        itab-posnr = v_posnr + 10.
        MOVE itab-posnr TO v_posnr.
        MODIFY itab index sy-tabix.
      ENDLOOP.

*--WHEN ENTER BUTTON IS CLICKED
    WHEN 'ENTER'.
      CLEAR ok_code.
      if ZEPCGH-EAMOUNT is not initial.
        MOVE 'INR' TO v_curr.
      endif.
      IF NOT zepcgh-zport IS INITIAL.
        SELECT SINGLE zdesc
                 FROM zetport
                 INTO v_zdesc
                WHERE zport = zepcgh-zport.
      ENDIF.
*--For Obtaining Licence Expiry Date
      IF NOT zepcgh-zlsdt IS INITIAL.
        CALL FUNCTION 'HR_PSD_DATES_ADD_MONTHS'
          EXPORTING
            v_date       = zepcgh-zlsdt
            v_months     = 24
          IMPORTING
            e_date       = zepcgh-zexdat
          EXCEPTIONS
            not_positive = 1
            OTHERS       = 2.
        IF sy-subrc <> 0.
          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        ENDIF.
      ENDIF.
      CLEAR ZEPCGH-EAMOUNT.
      LOOP AT ITAB.
        ZEPCGH-EAMOUNT = ZEPCGH-EAMOUNT + ITAB-ZDYSAVE.
        IF ITAB-MAKTX IS INITIAL.
          SELECT SINGLE MAKT~MAKTX
                        MARA~MEINS
                   INTO (ITAB-MAKTX, ITAB-ZMEINS)
                   FROM MARA
                  INNER JOIN MAKT
                     ON MARA~MATNR = MAKT~MATNR
                  WHERE MARA~MATNR = ITAB-MATNR
                    AND SPRAS = 'EN'.
          MODIFY ITAB INDEX SY-TABIX.
        ENDIF.
      ENDLOOP.
      ZEPCGH-EAMOUNT = ZEPCGH-EAMOUNT * 8.
  ENDCASE.
ENDMODULE.                 " USER_COMMAND_1000  INPUT
*&---------------------------------------------------------------------*
*&      Module  check_port  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_port INPUT.
  IF NOT zepcgh-zport IS INITIAL.
    SELECT SINGLE *
      FROM zetport
     WHERE zport = zepcgh-zport.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e061(zems) WITH zepcgh-zport.
    ENDIF.
  ENDIF.
ENDMODULE.                 " check_port  INPUT
*&---------------------------------------------------------------------*
*&      Module  check_apno  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_apno INPUT.
  IF NOT zepcgh-zapno IS INITIAL.
    SELECT SINGLE zapno
             FROM zepcgh
             INTO v_zapno
            WHERE zapno = zepcgh-zapno.
    IF sy-subrc IS INITIAL.
      MESSAGE e063(zems) WITH zepcgh-zapno.
    ENDIF.
  ENDIF.
ENDMODULE.                 " check_apno  INPUT
