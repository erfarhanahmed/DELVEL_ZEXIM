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
    WHEN 'ENTER'.
      CLEAR ok_code.
*-- when application number is entered and pressed ENTER than all
*--details of that application number are displayed
      IF NOT wa_advh-zapno IS INITIAL.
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

          SELECT SINGLE zdesc
                   FROM zetport
                   INTO v_zdesc
                  WHERE zport EQ wa_advh-zport.

        ENDIF.        "IF sy-subrc IS INITIAL

*--Selecting plant details for the application
        SELECT *
          FROM zaplant
          INTO TABLE i_aplant
         WHERE zapno EQ wa_advh-zapno.
**--change plant button is not pressed
        i_aplant1[] = i_aplant[].

      ENDIF.          "IF v_flag = c_0


*If it is with sion than the quantity is calculated automatically
      IF i_advi[] IS INITIAL.
        LOOP AT i_sioni INTO wa_sioni.

          MOVE wa_sioni-matnr TO wa_advi-matnr.
*--Moving material description
          READ TABLE i_maktx INTO wa_maktx WITH KEY
                                      matgrp = wa_sioni-matgrp.
          IF sy-subrc IS INITIAL.
            MOVE wa_maktx-maktx TO wa_advi-maktx.
          ENDIF.        "IF sy-subrc IS INITIAL

          wa_advi-fkimg = wa_advh-fkimg * wa_sioni-fkimg.
          MOVE wa_advh-zerate TO wa_advi-zerate.

          APPEND wa_advi TO i_advi.
          CLEAR : wa_advi,
                  wa_sioni.

        ENDLOOP.      "LOOP AT i_sioni INTO wa_sioni
      ENDIF.          "IF i_advi[] IS INITIAL



      IF v_matflag EQ c_1.

        v_matflag = c_0.
        REFRESH i_advi1.
        i_advi1[] = i_advi[].
*        REFRESH i_advi.

*--if export material is changed than its corresponding
*-- description is fetched
        SELECT SINGLE matgrp
                 FROM zmmast
                 INTO wa_advh-matgrp
                WHERE matgrp EQ wa_advh-matgrp.


      ENDIF.      "IF v_matflag EQ c_1
*-- to get total cif value in inr and usd
      CLEAR: wa_advh-zcifusd,
             wa_advh-zcifinr.
      LOOP AT i_advi INTO wa_advit WHERE zutil EQ 'X'.
        wa_advh-zcifusd = wa_advh-zcifusd + wa_advit-zcifusd.
        wa_advh-zcifinr = wa_advh-zcifinr + wa_advit-zcifinr.
      ENDLOOP.

      wa_advh-zfobusd = wa_advh-fkimg * wa_advh-zrate.
      wa_advh-zfobinr = wa_advh-zfobusd * wa_advh-zerate.
      ENDIF.

    WHEN 'BACK'.
      CLEAR ok_code.
      CLEAR v_flag.

      LEAVE TO SCREEN 0.
    WHEN 'PLANT'.
      v_delflag = c_1.
      REFRESH i_aplant1.
      CLEAR ok_code.
      CALL SCREEN '3001' STARTING AT 20 5 ENDING AT 95 18.

    WHEN 'CLEAR'.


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
             V_ZDESC,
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
               AREA  tc_cursor-area.


ENDMODULE.                 " GET_CURSOR  INPUT
*&---------------------------------------------------------------------*
*&      Module  sion_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*MODULE sion_chk INPUT.
*  SELECT SINGLE zsion
*           FROM zsionh
*           INTO v_sion
*           WHERE zsion EQ wa_advh-zsion.
*
*  IF NOT sy-subrc IS INITIAL.
*    MESSAGE e008(zems) WITH wa_advh-zsion.
*  ELSE.
*    v_sionflag = c_1.
**    REFRESH i_advi.
**    CLEAR wa_advi.
*  ENDIF.

*ENDMODULE.                 " sion_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  update_advitab  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_advitab INPUT.
  IF wa_advh-zwithn EQ c_space.
    SELECT SINGLE matgrp
             INTO wa_advi-matgrp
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
                              matnr = wa_advi-matnr.

      IF sy-subrc IS INITIAL.
        wa_advi-fkimg = wa_advh-fkimg * wa_sioni-fkimg.
      ENDIF.      "IF sy-subrc IS INITIAL.

    ENDIF.        "IF wa_advh-zwithn = 'X'

    wa_advi-zcifusd = wa_advi-fkimg * wa_advi-zrate.
    wa_advi-zcifinr = wa_advi-zcifusd * wa_advi-zerate.
*    MOVE wa_advh-zerate TO wa_advi-zerate.

    MODIFY i_advi FROM wa_advi INDEX advitab-current_line.
    CLEAR wa_advi.

  ENDIF.      "v_tlines < advitab-current_line


ENDMODULE.                 " update_advitab  INPUT
*&---------------------------------------------------------------------*
*&      Module  material_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*MODULE material_chk INPUT.
*  SELECT SINGLE matnr
*           FROM mara
*           INTO v_ematnr
*          WHERE matnr EQ wa_advh-matnr.
*  IF NOT sy-subrc IS INITIAL.
*    MESSAGE e010(zems) WITH wa_advh-matnr.
*  ELSE.
*    v_matflag = c_1.
*  ENDIF.
*
*
*ENDMODULE.                 " material_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  fileno_chk  INPUT
*&---------------------------------------------------------------------*
*MODULE fileno_chk INPUT.
*  IF NOT wa_advh-zflno IS INITIAL.
*
*    SELECT SINGLE zflno
*             INTO v_fileno
*             FROM zadvh
*            WHERE zflno EQ wa_advh-zflno
*              AND bukrs EQ v_bukrs.
*
*    IF sy-subrc IS INITIAL.
*      MESSAGE e011(zems) WITH wa_advh-zflno.
*    ENDIF.          "if sy-subrc is initial
*
*  ENDIF.          "if not wa_advh-zflno is initial.
*
*
*ENDMODULE.                 " fileno_chk  INPUT
