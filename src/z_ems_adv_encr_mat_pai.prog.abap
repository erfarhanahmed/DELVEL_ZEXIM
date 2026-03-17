*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_AP_CH_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3000 INPUT.
  CASE ok_code.
*-- When user press SAVE
    WHEN 'SAVE'.
      IF wa_advh-zapno IS INITIAL.
        MESSAGE i043(zems).
      ELSE.
*--If it is Already enhanced we should not save it.
        IF v_already = 1.
*--Displaying the Message that Enhancement is possible only once.
          MESSAGE e041(zems).
        ELSE.
*--If Enhancement Not yet Done
*--Asking the Confirmation from the User
v_question = 'Do you Really Want to Update the Enhancement Receipt ?'.
          CLEAR ok_code.
          REFRESH i_advifinal.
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
*--updating data into database--
*--Getting the Only Utilized Materials
            IF i_advifinal IS INITIAL.
              SELECT *
                FROM zadvmri
                INTO CORRESPONDING FIELDS OF TABLE i_advi1
               WHERE zapno = wa_advh-zapno
                 AND zutil = 'X'.

              LOOP AT i_advi INTO wa_advi.
                MOVE-CORRESPONDING wa_advi TO wa_advifinal.
                APPEND wa_advifinal TO i_advifinal.
                CLEAR : wa_advifinal,
                        wa_advi.
              ENDLOOP.
*--Looping and Moving the Old Values to Old Variables (Item Data).
              LOOP AT i_advifinal INTO wa_advifinal.
*-- Reading the Table I_ADVI1 for old Values
                READ TABLE i_advi1 INTO wa_advi1 WITH KEY
                               zflno = wa_advifinal-zflno
                               matgrp = wa_advifinal-matgrp
                               matnr = wa_advifinal-matnr.
                IF sy-subrc IS INITIAL.
*-- Moving the Old Values to Corresponding variables
                  MOVE wa_advi1-fkimg TO wa_advifinal-zofkimg.
                  IF wa_advh-zwithn NE 'X'.
                    MOVE wa_advi1-zapqty TO wa_advifinal-zoapqty.
                  ENDIF.
                  MOVE wa_advi1-zrate TO wa_advifinal-zorate.
                  MOVE wa_advi1-zerate TO wa_advifinal-zoerate.
                  MOVE wa_advi1-zcifinr TO wa_advifinal-zocifinr.
                  MOVE wa_advi1-zcifusd TO wa_advifinal-zocifusd.
                  MOVE 'E' TO wa_advifinal-ztype.
                ENDIF.
*-- Modifying the Internal table I_ADVIFINAL
                MODIFY i_advifinal FROM wa_advifinal.
*-- Clearing the WorkAreas
                CLEAR: wa_advifinal.
                CLEAR: wa_advi1.
              ENDLOOP.

            ENDIF.      "IF i_advifinal IS INITIAL.
*-- If i_advifinal is not empty
            IF NOT i_advifinal[] IS INITIAL.
*-- Getting the Data from License Application Header
              SELECT SINGLE *
                FROM zadvmrh
                INTO CORRESPONDING FIELDS OF wa_advh1
               WHERE zapno EQ wa_advh-zapno
                 AND bukrs EQ v_bukrs.
              IF sy-subrc IS INITIAL.
*-- Moving the Old Values to Corresponding variables
                MOVE wa_advh1-fkimg TO wa_advh-zofkimg.
                MOVE wa_advh1-zrate TO wa_advh-zorate.
                MOVE wa_advh1-zerate TO wa_advh-zoerate.
                MOVE wa_advh1-zfobusd TO wa_advh-zofobusd.
                MOVE wa_advh1-zfobinr TO wa_advh-zofobinr.
                MOVE wa_advh1-zcifusd TO wa_advh-zocifusd.
                MOVE wa_advh1-zcifinr TO wa_advh-zocifinr.
                MOVE wa_advh1-zvaladd TO wa_advh-zovaladd.
                MOVE 'E' TO wa_advh-ztype.
                CLEAR wa_advh1.
              ENDIF.
              MODIFY zadvmri FROM TABLE i_advifinal.
              IF sy-subrc IS INITIAL.
*-- Modifying ZADVMH table from workarea WA_ADVH.
                MODIFY zadvmrh FROM wa_advh.
                IF sy-subrc IS INITIAL.
*-- Displaying the Success if both updations done
                  MESSAGE s046(zems) WITH wa_zadvmrh-zalno.
                  CLEAR : ok_code ,
                          v_flag ,
                          v_sionflag ,
                          v_already,
                          v_portdesc,
                          wa_zadvmrh-zalno,
                          wa_adve,
                          wa_advi ,
                          wa_advh ,
                          wa_sioni,
                          wa_plant,
                          wa_advi1.
                  REFRESH : i_advi,
                            i_alno,
                            i_apno,
                            i_sioni,
                            i_plant,
                            i_advi1.
                ENDIF.
              ENDIF.

*-- Unlocking the Application
              CALL FUNCTION 'DEQUEUE_EYAPNOM'
                EXPORTING
                  mode_zadvmh = 'E'
                  mandt       = sy-mandt
                  bukrs       = wa_advh-bukrs
                  zapno       = wa_advh-zapno.

              LEAVE TO SCREEN 0.
            ENDIF.      "if not i_advifinal is initial
          ENDIF.        "IF v_answer = c_one
        ENDIF.        "IF v_already = 1
      ENDIF.
*-- When user press ENTER
    WHEN 'ENTER'.
      CLEAR ok_code.
      IF NOT wa_zadvmrh-zalno IS INITIAL.
*-- when application number is entered and pressed ENTER than all
*--details of that application number are displayed
        IF v_flag = c_0.
          v_flag = c_1.
*-- Checking whether Enhancement is Done already or not
          SELECT SINGLE zapno
            FROM zadveh
            INTO v_apno1
           WHERE zalno = wa_zadvmrh-zalno.

          SELECT SINGLE zapno
            FROM zadvmrh
            INTO v_apno
           WHERE zalno = wa_zadvmrh-zalno
             AND ztype = 'E'.

*-- If Enhancement is Done
          IF NOT v_apno IS INITIAL.
*-- Displaying the Information Message
            MESSAGE i047(zems).
            wa_advh-zapno = v_apno.
*-- Setting the flag V_ALREADY to 1.
            v_already = 1.
            CLEAR v_apno.
          ELSE.
            wa_advh-zapno = v_apno1.
            CLEAR v_apno1.
          ENDIF.
          IF v_already EQ 1.
            MOVE sy-datum TO wa_adve-zapdat.
            SELECT SINGLE *
                   FROM zadvmrh
                   INTO CORRESPONDING FIELDS OF wa_advh
                  WHERE zapno EQ wa_advh-zapno
                    AND bukrs EQ v_bukrs.
            MOVE wa_advh-zfee TO wa_adve-zfee.
            MOVE wa_advh-zddno TO wa_adve-zddno.
            MOVE wa_advh-zddat TO wa_adve-zddat.
            MOVE wa_advh-zissue TO wa_adve-zissue.
            MOVE wa_advh-zreason TO wa_adve-zreason.
            MOVE wa_advh-zapdat TO wa_adve-zapdat.
            IF sy-subrc IS INITIAL.
              IF wa_advh-zwithn EQ 'X'.
                v_sionflag = c_1.
              ENDIF.
*-- Obtaining the Item Data from ZADVMI table
              SELECT *
                FROM zadvmri
                INTO CORRESPONDING FIELDS OF TABLE i_advi
               WHERE zapno EQ wa_advh-zapno
                 AND bukrs EQ v_bukrs
                 AND zutil EQ 'X'.
            ENDIF.
          ELSE.
            SELECT SINGLE *
                   FROM zadveh
                   INTO CORRESPONDING FIELDS OF wa_adve
                  WHERE zapno EQ wa_advh-zapno
                    AND bukrs EQ v_bukrs.
            MOVE-CORRESPONDING wa_adve TO wa_advh.
            IF sy-subrc IS INITIAL.
              IF wa_advh-zwithn EQ 'X'.
                v_sionflag = c_1.
              ENDIF.
*-- Obtaining the Item Data from ZADVMI table
              SELECT *
                FROM zadvei
                INTO CORRESPONDING FIELDS OF TABLE i_adei
               WHERE zapno EQ wa_advh-zapno
                 AND bukrs EQ v_bukrs
                 AND zutil EQ 'X'.
              LOOP AT i_adei INTO wa_adei.
                MOVE-CORRESPONDING wa_adei TO wa_advi.
                APPEND wa_advi TO i_advi.
                CLEAR wa_adei.
                CLEAR wa_advi.
              ENDLOOP.
              REFRESH i_adei.
            ENDIF.
          ENDIF.
*--locking the application number so that no other user can
*--change it at same time
          CALL FUNCTION 'ENQUEUE_EYAPNOM'
            EXPORTING
              mode_zadvmh    = 'E'
              mandt          = sy-mandt
              bukrs          = wa_advh-bukrs
              zapno          = wa_advh-zapno
            EXCEPTIONS
              foreign_lock   = 1
              system_failure = 2
              OTHERS         = 3.
          IF sy-subrc <> 0.
            MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                    WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
          ENDIF.      "IF sy-subrc <> 0

*          ENDIF.        "IF sy-subrc IS INITIAL
        ENDIF.          "IF v_flag = c_0

*--If sion number is changed..than corresponding details r
*--filled in interanal table and old values r populated into
*--temporary internal table
        IF v_sionflag = c_1.
          CLEAR v_sionflag.
          SELECT *
            FROM zsioni
            INTO TABLE i_sioni
           WHERE zsion = wa_advh-zsion.
        ENDIF.            "IF v_sionflag = c_1
*-- to get total cif value in inr and usd
        CLEAR: wa_advh-zcifusd,
               wa_advh-zcifinr.
*-- Calculating ZCIFUSD, ZCIFINR values
        LOOP AT i_advi INTO wa_advit WHERE zutil EQ 'X'.
          wa_advh-zcifusd = wa_advh-zcifusd + wa_advit-zcifusd.
          wa_advh-zcifinr = wa_advh-zcifinr + wa_advit-zcifinr.
          CLEAR wa_advit.
        ENDLOOP.
*-- Calculating ZFOBUSD, ZFOBINR values
        wa_advh-zfobusd = wa_advh-fkimg * wa_advh-zrate.
        wa_advh-zfobinr = wa_advh-zfobusd * wa_advh-zerate.
*-- Calculating ZVALADD value
        IF wa_advh-zfobusd NE ' ' AND
           wa_advh-zcifusd NE ' '.
          wa_advh-zvaladd =  ( wa_advh-zfobusd - wa_advh-zcifusd ) /
                  wa_advh-zcifusd   * 100 .

        ENDIF.
      ENDIF.
*-- When user clicks BACK
    WHEN 'BACK'.
      CLEAR : ok_code ,
              v_flag ,
              v_sionflag ,
              v_already,
              v_portdesc,
              wa_zadvmrh-zalno,
              wa_adve,
              wa_advi ,
              wa_advh ,
              wa_sioni,
              wa_plant,
              wa_advi1.
      REFRESH : i_advi,
                i_alno,
                i_apno,
                i_sioni,
                i_plant,
                i_advi1.


*--releasing the lock
      CALL FUNCTION 'DEQUEUE_EYAPNOM'
        EXPORTING
          mode_zadvmh = 'E'
          mandt       = sy-mandt
          bukrs       = wa_advh-bukrs
          zapno       = wa_advh-zapno.

      LEAVE TO SCREEN 0.
*-- When user clicks CLEAR(Refresh) button
    WHEN 'CLEAR'.

      CALL FUNCTION 'DEQUEUE_EYAPNOM'
        EXPORTING
          mode_zadvmh = 'E'
          mandt       = sy-mandt
          bukrs       = wa_advh-bukrs
          zapno       = wa_advh-zapno.
*-- clearing all WorkAreas and Variable.
      CLEAR: ok_code,
             wa_advh,
             wa_advi,
             wa_advit,
             wa_plant,
             wa_advifinal,
             wa_adve,
             wa_maktx,
             wa_meins,
             wa_aplant,
             wa_aplant1,
             wa_sionh,
             wa_sioni,
             v_already,
             v_portdesc,
             wa_zadvmrh,
             v_flag.

      REFRESH : i_apno,
                i_sionh,
                i_sion,
                i_maktx,
                i_aplant,
                i_advi,
                i_aplant1,
                i_advifinal,
                i_meins,
                i_sioni.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.                 " USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*&      Module  exit_screen  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_screen INPUT.
  LEAVE TO SCREEN 0.
ENDMODULE.                 " exit_screen  INPUT
*&---------------------------------------------------------------------*
*&      Module  GET_CURSOR  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE  get_cursor INPUT.
*--to get the cursor position--*
  GET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line
               AREA  tc_cursor-area.


ENDMODULE.                 " GET_CURSOR  INPUT
*&---------------------------------------------------------------------*
*&      Module  update_advitab  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_advitab INPUT.
  IF wa_advh-zwithn EQ c_space.
    SELECT SINGLE maktx
             INTO wa_advi-maktx
             FROM zmmast
            WHERE matgrp EQ wa_advi-matgrp.
  ENDIF.
  DESCRIBE TABLE i_advi LINES v_tlines.
  IF v_tlines < advitab-current_line.


    IF wa_advh-zwithn = c_x.

      IF NOT i_advi[] IS INITIAL.
        wa_advi-zcifusd = wa_advi-fkimg * wa_advi-zrate.
        wa_advi-zcifinr = wa_advi-zcifusd * wa_advi-zerate.
        MOVE wa_advh-zerate TO wa_advi-zerate.
        APPEND wa_advi TO i_advi.
        CLEAR wa_advi.
      ENDIF.      "IF NOT i_advi[] IS INITIAL.


    ELSE.    "IF wa_advh-zwithn = 'X'

      wa_advi-zcifusd = wa_advi-fkimg * wa_advi-zrate.
      wa_advi-zcifinr = wa_advi-zcifusd * wa_advi-zerate.
      MOVE wa_advh-zerate TO wa_advi-zerate.
      APPEND wa_advi TO i_advi.
      CLEAR wa_advi.

    ENDIF.        "IF wa_advh-zwithn = 'X'

  ELSE.           "IF v_tlines < advitab-current_line

    IF wa_advh-zwithn = c_x.

      READ TABLE i_sioni INTO wa_sioni WITH KEY
                              matgrp = wa_advi-matgrp.

      IF sy-subrc IS INITIAL.
        wa_advi-fkimg = wa_advh-fkimg * wa_sioni-fkimg.
      ENDIF.      "IF sy-subrc IS INITIAL.

    ENDIF.        "IF wa_advh-zwithn = 'X'

    wa_advi-zcifusd = wa_advi-fkimg * wa_advi-zrate.
    wa_advi-zcifinr = wa_advi-zcifusd * wa_advi-zerate.

    MODIFY i_advi FROM wa_advi INDEX advitab-current_line.
    CLEAR wa_advi.

  ENDIF.      "v_tlines < advitab-current_line


ENDMODULE.                 " update_advitab  INPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_1000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_1000 INPUT.
  ok_code = sy-ucomm.

  CASE sy-ucomm.

    WHEN 'ENTER'.
      CLEAR : ok_code ,
              v_flag ,
              v_sionflag ,
              v_already,
              v_portdesc,
              wa_zadvmrh-zalno,
              wa_adve,
              wa_advi ,
              wa_advh ,
              wa_sioni,
              wa_plant,
              wa_advi1.
      REFRESH : i_advi,
                i_alno,
                i_apno,
                i_sioni,
                i_plant,
                i_advi1.
      CALL SCREEN 3000.

    WHEN 'BACK'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_1000  INPUT
