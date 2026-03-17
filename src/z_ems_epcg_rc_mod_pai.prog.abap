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
*&      Module  USER_COMMAND_1000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_1000 INPUT.
  CASE ok_code.
*--WHEN SAVE BUTTON IS CLICKED.
    WHEN 'SAVE'.
      IF NOT zepcgh-zapno IS INITIAL.
        v_question = 'Do you Really Want to Update the Application'.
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
*{   REPLACE        SBDK901589                                        8
*\          MODIFY ZEPCGH.
          UPDATE ZEPCGH.
*}   REPLACE
          IF SY-SUBRC IS INITIAL.
            DELETE ZEPCGI FROM TABLE I_TEMP.
            INSERT ZEPCGI FROM TABLE ITAB.
            IF SY-SUBRC IS INITIAL.
              COMMIT WORK.
              MESSAGE I064(ZEMS) WITH ZEPCGH-ZAPNO.
              LEAVE TO SCREEN 0.
            ELSE.
              ROLLBACK WORK.
              MESSAGE I065(ZEMS) WITH ZEPCGH-ZAPNO.
            ENDIF. "IF SY-SUBRC IS INITIAL.
          ENDIF.   "IF SY-SUBRC IS INITIAL.
        ENDIF.     "IF v_answer = c_one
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
      CLEAR : v_posnr,
              ZEPCGH-TODTS,
              ZEPCGH-EAMOUNT.
      LOOP AT ITAB.
        ZEPCGH-EAMOUNT = ZEPCGH-EAMOUNT + ITAB-ZDYSAVE.
        itab-posnr = v_posnr + 10.
        MOVE itab-posnr TO v_posnr.
        MODIFY itab index sy-tabix.
        MOVE ZEPCGH-EAMOUNT TO ZEPCGH-TODTS.
        ZEPCGH-EAMOUNT = ZEPCGH-EAMOUNT * 8.
        CLEAR ITAB.
      ENDLOOP.
*--WHEN REFRESH BUTTON IS CLICKED
    WHEN 'REFR'.
      CLEAR : zepcgh,
              itab,
              itab[],
              ok_code,
              v_curr,
              v_zdesc,
              v_lines,
              v_posnr,
              v_flag,
              v_zapno,
              tc_cursor,
              tc_lines,
              tc_cursor_line.
    WHEN 'BACK'.
      LEAVE TO SCREEN 0.
*--WHEN ENTER BUTTON IS CLICKED
    WHEN 'ENTER'.
      IF NOT zepcgh-zaLno IS INITIAL.
        IF v_flag EQ 0.
          v_flag = 1.
          SELECT SINGLE *
                   FROM zepcgh
                  WHERE bukrs = v_bukrs
                    AND zalno = zepcgh-zalno.

              SELECT MAX( POSNR )
                FROM ZEPCGI
                INTO V_POSNR
               WHERE zapno = zepcgh-zapno.

          SELECT *
            FROM zepcgi
            INTO CORRESPONDING FIELDS OF TABLE itab
           WHERE bukrs = v_bukrs
             AND zapno = zepcgh-zapno.

          SELECT *
            FROM zepcgi
            INTO CORRESPONDING FIELDS OF TABLE i_temp
           WHERE bukrs = v_bukrs
             AND zapno = zepcgh-zapno.
        ENDIF.
      ENDIF.

      IF NOT zepcgh-zport IS INITIAL.
        SELECT SINGLE zdesc
                 FROM zetport
                 INTO v_zdesc
                WHERE zport = zepcgh-zport.
      ENDIF.
*--For Obtaining Licence Expiry Date
*--For Obtaining Licence Expiry Date
      IF NOT zepcgh-zlsdt IS INITIAL.
        IF NOT ZEPCGH-NOYRS IS INITIAL.
          V_NOYRS = ZEPCGH-NOYRS * 12.
          CALL FUNCTION 'HR_PSD_DATES_ADD_MONTHS'
            EXPORTING
              v_date       = zepcgh-zlsdt
              v_months     = V_NOYRS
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
      ENDIF.
      CLEAR : ZEPCGH-EAMOUNT,
              ZEPCGH-TODTS.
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
      MOVE ZEPCGH-EAMOUNT TO ZEPCGH-TODTS.
      ZEPCGH-EAMOUNT = ZEPCGH-EAMOUNT * 8.
  ENDCASE.
ENDMODULE.                 " USER_COMMAND_1000  INPUT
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
    itab-posnr = v_posnr + 10.
    MOVE itab-posnr TO v_posnr.
    MOVE sy-mandt TO itab-mandt.
    MOVE v_bukrs  TO itab-bukrs.
    MOVE zepcgh-zapno TO itab-zapno.
    APPEND itab.
  ENDIF.
ENDMODULE.                 " update_tc  INPUT

*&---------------------------------------------------------------------*
*&      Module  check_apno  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*{   DELETE         SBDK901589                                        1
*\module check_apno input.
*\  IF NOT zepcgh-zapno IS INITIAL.
*\    SELECT SINGLE ZAPNO
*\      FROM ZEPCGH
*\      INTO V_ZAPNO
*\     WHERE ZAPNO = zepcgh-zapno.
*\    IF NOT SY-SUBRC IS INITIAL.
*\      MESSAGE E066(ZEMS) WITH ZEPCGH-ZAPNO.
*\    ENDIF.
*\  ENDIF.
*\endmodule.                 " check_apno  INPUT
*}   DELETE

*{   INSERT         SBDK901589                                        1
*&---------------------------------------------------------------------*
*&      Module  check_aLno  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module check_aLno input.
  DATA V_ZALNO TYPE ZEPCGH-ZALNO.
  CLEAR V_ZALNO.
  IF NOT zepcgh-zaLno IS INITIAL.
    SELECT SINGLE ZALNO
             FROM ZEPCGH
             INTO V_ZALNO
            WHERE ZALNO = ZEPCGH-ZALNO.
    IF NOT SY-SUBRC IS INITIAL.
      MESSAGE E030(ZEMS) WITH ZEPCGH-ZAPNO.
    ENDIF.
  ENDIF.

endmodule.                 " check_aLno  INPUT

*}   INSERT
