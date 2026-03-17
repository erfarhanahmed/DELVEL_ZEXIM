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
    WHEN 'SAVE'.
      v_question = 'Do you Really Want to Update the Application'.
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
        IF wa_advh-zwithn = c_space.
          MOVE ' ' TO wa_advh-zsion.
        ENDIF.    "if wa_advh-zwith = c_space
*--looping and appending final item data into internal table
        IF i_advifinal IS INITIAL.

          LOOP AT i_advi INTO wa_advi.

            MOVE-CORRESPONDING wa_advi TO wa_advifinal.
            MOVE : wa_advh-bukrs TO wa_advifinal-bukrs,
                   wa_advh-zapno TO wa_advifinal-zapno,
                   wa_advh-zflno TO wa_advifinal-zflno.
            APPEND wa_advifinal TO i_advifinal.
            CLEAR : wa_advifinal,
                    wa_advi.

          ENDLOOP.

*--if rate of the material import material is changed than--*
*--value addition is changed accordingly.
*-- to get total cif value in inr and usd
          CLEAR: wa_advh-zcifusd,
                 wa_advh-zcifinr.

          LOOP AT i_advi INTO wa_advit WHERE zutil EQ 'X'.
            wa_advh-zcifusd = wa_advh-zcifusd + wa_advit-zcifusd.
            wa_advh-zcifinr = wa_advh-zcifinr + wa_advit-zcifinr.
            CLEAR wa_advit.
          ENDLOOP.
          wa_advh-zfobusd = wa_advh-fkimg * wa_advh-zrate.
          wa_advh-zfobinr = wa_advh-zfobusd * wa_advh-zerate.

          IF wa_advh-zfobinr NE ' ' AND
             wa_advh-zcifinr NE ' '.
            wa_advh-zvaladd = ( wa_advh-zfobinr - wa_advh-zcifinr ) /
            wa_advh-zcifinr  * 100.
          ENDIF.


        ENDIF.      "IF i_advifinal IS INITIAL.

        IF NOT i_advifinal[] IS INITIAL.

          IF NOT i_aplant1[] IS INITIAL.
*            IF wa_advh-zvaladd GT 0.
            IF wa_advh-zvaladd GE wa_advh-zvaladp.
              MODIFY zadvmh FROM wa_advh.

              IF sy-subrc IS INITIAL.

                DELETE zadvmi FROM TABLE i_advi1.
                MODIFY zadvmi FROM TABLE i_advifinal.

                IF v_delflag = 1.
*--if already present plants differ from the plants selected now
*--than they r deleted and new plants are inserted
                  IF i_aplant[] NE i_aplant1[].

                    DELETE zaplant FROM TABLE i_aplant.
                    MODIFY zaplant FROM TABLE i_aplant1.

                  ENDIF. "if i_aplant ne i_aplant1

                ENDIF.  "if v_delflag = 1

                IF sy-subrc IS INITIAL.

                  MESSAGE s009(zems) WITH wa_advh-zapno.
                  CLEAR : i_advifinal,
                          WA_advifinal.
*--releasing the lock
                  CALL FUNCTION 'DEQUEUE_EYAPNOM'
                    EXPORTING
                      mode_zadvmh = 'E'
                      mandt       = sy-mandt
                      bukrs       = wa_advh-bukrs
                      zapno       = wa_advh-zapno.

                  LEAVE TO SCREEN 0.

                ENDIF.    "IF sy-subrc IS INITIAL

              ENDIF.      "IF sy-subrc IS INITIAL
            ELSE.
              CLEAR : i_advifinal,
                      WA_advifinal.
              MESSAGE s037(zems) WITH
           'Value Addition Should Be Greater Than Specified %'.
            ENDIF.    "if wa_advh-zvaladd ge 0

          ELSE.
            CLEAR : i_advifinal,
                    WA_advifinal.
            MESSAGE s001(zems).
          ENDIF.    "if not i_aplant1[] is initial
        ELSE.
          CLEAR : i_advifinal,
                  WA_advifinal.
          MESSAGE s002(zems).

        ENDIF.      "if not i_advifinal is initial

      ENDIF.        "IF v_answer = c_one

    WHEN 'ENTER'.
      CLEAR ok_code.
      IF NOT wa_advh-zapno IS INITIAL.
*-- when application number is entered and pressed ENTER than all
*--details of that application number are displayed
        IF v_flag = c_0.
          v_flag = c_1.
          SELECT SINGLE *
                   FROM zadvmh
                   INTO CORRESPONDING FIELDS OF wa_advh
                  WHERE zapno EQ wa_advh-zapno
                    AND bukrs EQ v_bukrs.

          IF sy-subrc IS INITIAL.
            SELECT *
              FROM zadvmi
              INTO CORRESPONDING FIELDS OF TABLE i_advi
             WHERE zapno EQ wa_advh-zapno
               AND bukrs EQ v_bukrs.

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

          ENDIF.        "IF sy-subrc IS INITIAL

*--Selecting plant details for the application
          SELECT *
            FROM zaplant
            INTO TABLE i_aplant
           WHERE zapno EQ wa_advh-zapno.
**--change plant button is not pressed
          i_aplant1[] = i_aplant[].

        ENDIF.          "IF v_flag = c_0

*--If sion number is changed..than corresponding details r
*--filled in interanal table and old values r populated into
*--temporary internal table
        IF v_sionflag = c_1.

          REFRESH i_advi1.
          i_advi1[] = i_advi[].
          REFRESH i_advi.
          v_sionflag = c_0.

          SELECT SINGLE matgrp
                        maktx
                   INTO (wa_advh-matgrp,
                         wa_advh-maktx)
                   FROM zsionh
                  WHERE zsion EQ wa_advh-zsion.

          SELECT *
            FROM zsioni
            INTO TABLE i_sioni
           WHERE zsion = wa_advh-zsion.

*If it is with sion than the quantity is calculated automatically
          IF i_advi[] IS INITIAL.
            LOOP AT i_sioni INTO wa_sioni.

              MOVE wa_sioni-matgrp TO wa_advi-matgrp.
              MOVE wa_sioni-maktx TO wa_advi-maktx.

              wa_advi-fkimg = wa_advh-fkimg * wa_sioni-fkimg.
              MOVE wa_advh-zerate TO wa_advi-zerate.

              APPEND wa_advi TO i_advi.
              CLEAR : wa_advi,
                      wa_sioni.

            ENDLOOP.      "LOOP AT i_sioni INTO wa_sioni
          ENDIF.          "IF i_advi[] IS INITIAL

        ENDIF.            "IF v_sionflag = c_1

        IF v_matflag EQ c_1.

          v_matflag = c_0.
          REFRESH i_advi1.
          i_advi1[] = i_advi[].
*        REFRESH i_advi.

*--if export material is changed than its corresponding
*-- description is fetched
          SELECT SINGLE zdesc
                   FROM zmgrp
                   INTO wa_advh-maktx
*{   REPLACE        APDK902315                                        1
*\                  WHERE matgrp EQ wa_advh-matgrp.
                  WHERE matgrp EQ wa_advh-matgrp
                    and bukrs  eq v_bukrs.
*}   REPLACE


        ENDIF.      "IF v_matflag EQ c_1

*--getting the port description---*
        SELECT SINGLE zdesc
                 FROM zetport
                 INTO v_portdesc
                WHERE zport EQ wa_advh-zport.
*-- to get total cif value in inr and usd
        CLEAR: wa_advh-zcifusd,
               wa_advh-zcifinr.
        LOOP AT i_advi INTO wa_advit WHERE zutil EQ 'X'.
          wa_advh-zcifusd = wa_advh-zcifusd + wa_advit-zcifusd.
          wa_advh-zcifinr = wa_advh-zcifinr + wa_advit-zcifinr.
          CLEAR wa_advit.
        ENDLOOP.

        wa_advh-zfobusd = wa_advh-fkimg * wa_advh-zrate.
        wa_advh-zfobinr = wa_advh-zfobusd * wa_advh-zerate.
        IF wa_advh-zfobinr NE ' ' AND
           wa_advh-zcifinr NE ' '.
          wa_advh-zvaladd = ( wa_advh-zfobinr - wa_advh-zcifinr ) /
                 wa_advh-zcifinr  * 100.
        ENDIF.
      ENDIF.

    WHEN 'BACK'.
      CLEAR ok_code.
      CLEAR v_flag.
*--releasing the lock
      CALL FUNCTION 'DEQUEUE_EYAPNOM'
        EXPORTING
          mode_zadvmh = 'E'
          mandt       = sy-mandt
          bukrs       = wa_advh-bukrs
          zapno       = wa_advh-zapno.

      LEAVE TO SCREEN 0.
    WHEN 'PLANT'.
      v_delflag = c_1.
      REFRESH i_aplant1.
      CLEAR ok_code.
      CALL SCREEN '3001' STARTING AT 20 5 ENDING AT 95 18.

    WHEN 'CLEAR'.

      CALL FUNCTION 'DEQUEUE_EYAPNOM'
        EXPORTING
          mode_zadvmh = 'E'
          mandt       = sy-mandt
          bukrs       = wa_advh-bukrs
          zapno       = wa_advh-zapno.

      CLEAR: ok_code,
             wa_advh,
             wa_advi,
             wa_advit,
             wa_plant,
             wa_advifinal,
             wa_maktx,
             wa_meins,
             wa_aplant,
             wa_aplant1,
             wa_sionh,
             wa_sioni,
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
    WHEN 'PICK'.


    WHEN OTHERS.
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*&      Module  exit_screen  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_screen INPUT.
  CALL FUNCTION 'DEQUEUE_EYAPNOM'
    EXPORTING
      mode_zadvmh = 'E'
      mandt       = sy-mandt
      bukrs       = wa_advh-bukrs
      zapno       = wa_advh-zapno.

  LEAVE TO SCREEN 0.
ENDMODULE.                 " exit_screen  INPUT
*&---------------------------------------------------------------------*
*&      Module  appno_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE appno_chk INPUT.
  SELECT SINGLE zapno
                zflno
           FROM zadvmh
           INTO (v_apno,v_flno)
          WHERE zapno EQ wa_advh-zapno
            AND bukrs EQ v_bukrs.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e007(zems) WITH wa_advh-zapno.
  ELSE.
*--if licence number is assigned to a application
*--than it is restricted for any modifications
    IF NOT v_flno IS INITIAL.
      SELECT SINGLE zalno
               INTO v_alno
               FROM zadvmrh
              WHERE zflno EQ v_flno.
      IF sy-subrc IS INITIAL.
        IF NOT v_alno IS INITIAL.
          MESSAGE e028(zems) WITH wa_advh-zapno.
        ENDIF.    "if not v_alno is initial
      ENDIF.      "if sy-subrc is initial.


    ENDIF.        "IF NOT v_flno IS INITIAL
  ENDIF.          "IF NOT sy-subrc IS INITIAL

ENDMODULE.                 " appno_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  GET_CURSOR  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_cursor INPUT.
*--to get the cursor position--*
  GET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line
               AREA  tc_cursor-area
               VALUE tc_cursor-value.


ENDMODULE.                 " GET_CURSOR  INPUT
*&---------------------------------------------------------------------*
*&      Module  sion_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE sion_chk INPUT.
  SELECT SINGLE zsion
           FROM zsionh
           INTO v_sion
           WHERE zsion EQ wa_advh-zsion.

  IF NOT sy-subrc IS INITIAL.
    MESSAGE e008(zems) WITH wa_advh-zsion.
  ELSE.
    v_sionflag = c_1.
*    REFRESH i_advi.
*    CLEAR wa_advi.
  ENDIF.

ENDMODULE.                 " sion_chk  INPUT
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
*{   REPLACE        APDK902315                                        1
*\            WHERE matgrp EQ wa_advi-matgrp.
            WHERE matgrp EQ wa_advi-matgrp
              and bukrs  eq v_bukrs.
*}   REPLACE
  ENDIF.
  DESCRIBE TABLE i_advi LINES v_tlines.
  IF v_tlines < advitab-current_line.


    IF wa_advh-zwithn = c_x.

      IF NOT i_advi[] IS INITIAL.
        wa_advi-zcifusd = wa_advi-fkimg * wa_advi-zrate.
        wa_advi-zcifinr = wa_advi-zcifusd * wa_advi-zerate.
        MOVE wa_advh-zerate TO wa_advi-zerate.
        MOVE WA_ADVH-ZCURR  TO WA_ADVI-ZCURR.
        APPEND wa_advi TO i_advi.
        CLEAR wa_advi.
      ENDIF.      "IF NOT i_advi[] IS INITIAL.


    ELSE.    "IF wa_advh-zwithn = 'X'

      wa_advi-zcifusd = wa_advi-fkimg * wa_advi-zrate.
      wa_advi-zcifinr = wa_advi-zcifusd * wa_advi-zerate.
      MOVE wa_advh-zerate TO wa_advi-zerate.
      MOVE WA_ADVH-ZCURR  TO WA_ADVI-ZCURR.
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
*    MOVE wa_advh-zerate TO wa_advi-zerate.
    MOVE WA_ADVH-ZCURR  TO WA_ADVI-ZCURR.
    MODIFY i_advi FROM wa_advi INDEX advitab-current_line.
    CLEAR wa_advi.

  ENDIF.      "v_tlines < advitab-current_line


ENDMODULE.                 " update_advitab  INPUT
*&---------------------------------------------------------------------*
*&      Module  material_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE material_chk INPUT.
  SELECT SINGLE matgrp
           FROM zmgrp
           INTO v_ematgrp
          WHERE matgrp EQ wa_advh-matgrp.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037(zems) WITH wa_advh-matgrp
                'is Not A Valid Material Group'.
  ELSE.
    v_matflag = c_1.
  ENDIF.


ENDMODULE.                 " material_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  fileno_chk  INPUT
*&---------------------------------------------------------------------*
MODULE fileno_chk INPUT.
  IF NOT wa_advh-zflno IS INITIAL.

    SELECT SINGLE zflno
             INTO v_fileno
             FROM zadvmh
            WHERE zflno EQ wa_advh-zflno
              AND bukrs EQ v_bukrs.

    IF sy-subrc IS INITIAL.
      MESSAGE e011(zems) WITH wa_advh-zflno.
    ENDIF.          "if sy-subrc is initial

  ENDIF.          "if not wa_advh-zflno is initial.


ENDMODULE.                 " fileno_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  port_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module port_chk input.
  IF NOT wa_advh-zPORT IS INITIAL.
    SELECT SINGLE ZPORT
             FROM ZETPORT
             INTO V_PORT
            WHERE ZPORT = wa_advh-ZPORT.
    IF NOT SY-SUBRC IS INITIAL.
      MESSAGE e036(zems) WITH 'Not a Valid Port'.
    ENDIF.
  ENDIF.
endmodule.                 " port_chk  INPUT
