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
      CLEAR : zepcgh,
              itab,
              itab[],
              ok_code,
              v_curr,
              v_zdesc,
*{   INSERT         SBDK901589                                        3
              v_flag,
*}   INSERT
              v_lines,
              v_posnr,
              v_zapno,
              tc_cursor,
              tc_lines,
              tc_cursor_line.
*--WHEN BACK BUTTON IS CLICKED
    WHEN 'BACK'.
      LEAVE TO SCREEN 0.
*--WHEN SAVE BUTTON IS CLICKED
*--header data will be saved in ZEPCGH &
*--item data will be saved in ZEPCGI.
    WHEN 'SAVE'.
      IF NOT zepcgh-zapno IS INITIAL.
*{   DELETE         SBDK901589                                        4
*\        MOVE v_bukrs TO zepcgh-bukrs.
*\        MOVE 'USD'   TO zepcgh-zcurr.
*\        MOVE sy-mandt TO zepcgh-mandt.
*}   DELETE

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
          UPDATE zepcgh.
          IF sy-subrc IS INITIAL.
            DELETE zepcgi FROM TABLE i_temp.
            INSERT zepcgi FROM TABLE itab.
            IF sy-subrc IS INITIAL.
              COMMIT WORK.
              MESSAGE s075(zems) WITH zepcgh-zalno.
              CLEAR zepcgh.
              CLEAR itab[].
              REFRESH itab[].
              CLEAR itab.
              REFRESH itab.
              LEAVE TO SCREEN 0.
            ELSE.
              ROLLBACK WORK.
              MESSAGE i065(zems) WITH zepcgh-zalno.
            ENDIF.
          ENDIF.
        ENDIF.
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
      MOVE '00000' TO itab-posnr.
      CLEAR : v_posnr,
              zepcgh-todts,
              zepcgh-eamount.
      LOOP AT itab.
        zepcgh-eamount = zepcgh-eamount + itab-zdysave.
        itab-posnr = v_posnr + 10.
        MOVE itab-posnr TO v_posnr.
        MODIFY itab INDEX sy-tabix.
        MOVE zepcgh-eamount TO zepcgh-todts.
        zepcgh-eamount = zepcgh-eamount * 8.
        CLEAR itab.
      ENDLOOP.

*--WHEN ENTER BUTTON IS CLICKED
    WHEN 'ENTER'.
      CLEAR ok_code.
      IF zepcgh-eamount IS NOT INITIAL.
        MOVE 'INR' TO v_curr.
      ENDIF.
      IF NOT zepcgh-zport IS INITIAL.
        SELECT SINGLE zdesc
                 FROM zetport
                 INTO v_zdesc
                WHERE zport = zepcgh-zport.
      ENDIF.
*--For Obtaining Licence Expiry Date
      IF NOT zepcgh-zlsdt IS INITIAL.
        IF NOT zepcgh-noyrs IS INITIAL.
          v_noyrs = zepcgh-noyrs * 12.
          CALL FUNCTION 'HR_PSD_DATES_ADD_MONTHS'
            EXPORTING
              v_date       = zepcgh-zlsdt
              v_months     = v_noyrs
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
*{   INSERT         SBDK901589                                        2


      IF NOT zepcgh-zflno IS INITIAL.
        IF v_flag = 0.
          SELECT SINGLE * FROM zepcgh WHERE zflno = zepcgh-zflno.
          zepcgh-noyrs = 2.
          SELECT MAX( posnr )
            FROM zepcgi
            INTO v_posnr
           WHERE zapno = zepcgh-zapno.

          IF sy-subrc IS INITIAL.
            SELECT *
              FROM zepcgi
              INTO CORRESPONDING FIELDS OF TABLE itab
             WHERE zapno = zepcgh-zapno.

            SELECT *
              FROM zepcgi
              INTO CORRESPONDING FIELDS OF TABLE i_temp
             WHERE zapno = zepcgh-zapno.

          ENDIF.
          MOVE '08' TO zepcgh-zexpd.
          v_flag = 1.
        ENDIF.
      ENDIF.

      CLEAR zepcgh-eamount.
      LOOP AT itab.
        zepcgh-eamount = zepcgh-eamount + itab-zdysave.
        IF itab-maktx IS INITIAL.
          SELECT SINGLE makt~maktx
                        mara~meins
                   INTO (itab-maktx, itab-zmeins)
                   FROM mara
                  INNER JOIN makt
                     ON mara~matnr = makt~matnr
                  WHERE mara~matnr = itab-matnr
                    AND spras = 'EN'.
          MODIFY itab INDEX sy-tabix.
        ENDIF.
      ENDLOOP.
      MOVE zepcgh-eamount TO zepcgh-todts.
      zepcgh-eamount = zepcgh-eamount * 8.

*}   INSERT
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
*&---------------------------------------------------------------------*
*&      Module  CHEK_FLNO  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE chek_flno INPUT.
  DATA v_flno TYPE zepcgh-zflno VALUE IS INITIAL.
  DATA t_alno TYPE zepcgh-zalno VALUE IS INITIAL.
  IF NOT zepcgh-zflno IS INITIAL.
    SELECT SINGLE zflno
      FROM zepcgh
      INTO v_flno
     WHERE zflno = zepcgh-zflno
       AND zalno = t_alno.
    IF sy-subrc NE 0.
      MESSAGE 'Licence Already Received. Go to Change Mode' TYPE 'E'.
    ENDIF.
  ENDIF.
ENDMODULE.                 " CHEK_FLNO  INPUT
