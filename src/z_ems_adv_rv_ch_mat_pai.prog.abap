*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_RV_CR_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3000 INPUT.
  CASE ok_code.
*--when select plants button is pressed--*
    WHEN 'PLANT'.
      CLEAR ok_code.
      CALL SCREEN '3001' STARTING AT 20 5 ENDING AT 95 18.
*--when save is pressed
    WHEN 'SAVE'.
      CLEAR ok_code.
      CLEAR : wa_advrifinal,
              I_advrifinal.
      LOOP AT i_advri INTO wa_advri.
        MOVE-CORRESPONDING wa_advri TO wa_advrifinal.
        MOVE wa_advrh-bukrs TO wa_advrifinal-bukrs.
        MOVE wa_advrh-zalno TO wa_advrifinal-zalno.
        APPEND wa_advrifinal TO i_advrifinal.
        CLEAR : wa_advrifinal,
                wa_advri.
      ENDLOOP.
*{   INSERT         APDK902315                                        2
      CLEAR : wa_deladvrifinal,
              I_deladvrifinal.
      LOOP AT i_deladvri INTO wa_deladvri.
        MOVE-CORRESPONDING wa_deladvri TO wa_deladvrifinal.
        MOVE wa_advrh-bukrs TO wa_deladvrifinal-bukrs.
        MOVE wa_advrh-zalno TO wa_deladvrifinal-zalno.
        APPEND wa_deladvrifinal TO i_deladvrifinal.
        CLEAR : wa_deladvrifinal,
                wa_deladvri.
      ENDLOOP.
*}   INSERT
*--Checking Weather value Addition > 0 Or Not
*--If value Addition > 0 then only Insert Details into DB
      IF wa_advRh-zvaladd GT wa_advRh-zvaladP.
        UPDATE zadvmrh FROM wa_advrh.
        IF sy-subrc IS INITIAL.
          MODIFY zadvmri FROM TABLE i_advrifinal.
          IF sy-subrc IS INITIAL.
*{   INSERT         APDK902315                                        3
if i_deladvrifinal[] is not INITIAL.
  delete zadvmri from TABLE i_deladvrifinal.
  endif.
*}   INSERT
            MESSAGE s031(zems) WITH wa_advrh-zalno.
            v_flag = 0.
            LEAVE TO SCREEN 0.
          ENDIF.
        ENDIF.
      ELSE.
*--If value Addition < 0 Displaying the Appropriate Error Message
        CLEAR : wa_advrifinal,
                I_advrifinal.
        MESSAGE s037(zems) WITH 'Value Addition Should Greater'
                        'Than 0'.
      ENDIF.    "IF wa_advRh-zvaladd GT 0.
*--when enter is pressed
    WHEN 'ENTER'.
*--initialy when is licence number is entered than
*--all fields are selected from database
      IF NOT WA_ADVRH-ZALNO IS INITIAL.
      IF v_flag = 0.
        v_flag = 1.
        SELECT SINGLE *
                 FROM zadvmrh
                 INTO CORRESPONDING FIELDS OF wa_advrh
                WHERE zalno EQ wa_advrh-zalno
                  AND bukrs EQ v_bukrs.

        IF sy-subrc IS INITIAL.
          SELECT *
            FROM zadvmri
            INTO TABLE i_advri
           WHERE zalno EQ wa_advrh-zalno
             AND bukrs EQ v_bukrs.

          SELECT SINGLE zdesc
                   FROM zetport
                   INTO v_zdesc
                  WHERE zport EQ wa_advrh-zport.

        ENDIF.

      ENDIF.

*--added on 07.05.2004--*
      IF v_sionflag = c_1.

        REFRESH i_advri1.
        i_advri1[] = i_advri[].
        REFRESH i_advri.
        v_sionflag = c_0.

*--selecting material and description related to sion number entered
        SELECT SINGLE matgrp
                      matnr
                      maktx
                 INTO (wa_advrh-matgrp,
                       wa_advrh-matnr,
                       wa_advrh-maktx)
                 FROM zsionh
                WHERE zsion EQ wa_advrh-zsion.

*--selecting item material for the related sion number
        SELECT *
          FROM zsioni
          INTO TABLE i_sioni
         WHERE zsion = wa_advrh-zsion.

        IF NOT i_sioni IS INITIAL.
*--selecting material description--*
          SELECT matnr
                 maktx
            FROM makt
            INTO TABLE i_maktx
             FOR ALL ENTRIES IN i_sioni
           WHERE matnr EQ i_sioni-matnr.

*--selecting base unit of measurement
          SELECT matnr
                 meins
            FROM mara
            INTO TABLE i_meins
             FOR ALL ENTRIES IN i_sioni
           WHERE matnr EQ i_sioni-matnr.
        ENDIF.   "  IF NOT i_sioni IS INITIAL.

*If it is with sion than the quantity is calculated automatically
        IF i_advri[] IS INITIAL.
          LOOP AT i_sioni INTO wa_sioni.

            MOVE wa_sioni-matnr TO wa_advri-matnr.
            MOVE wa_sioni-matgrp TO wa_advri-matgrp.
            MOVE wa_sioni-maktx TO wa_advri-maktx.

            wa_advri-fkimg = wa_advrh-fkimg * wa_sioni-fkimg.
            MOVE wa_advrh-zerate TO wa_advri-zerate.
            MOVE wa_advrh-zcurr  TO wa_advri-zcurr.
            APPEND wa_advri TO i_advri.
            CLEAR : wa_advri,
                    wa_sioni.

          ENDLOOP.      "LOOP AT i_sioni INTO wa_sioni
        ENDIF.          "IF i_advi[] IS INITIAL

      ENDIF.            "IF v_sionflag = c_1

      IF v_matflag EQ c_1.

        v_matflag = c_0.
        REFRESH i_advri1.
        i_advri1[] = i_advri[].
*        REFRESH i_advi.

*--if export material is changed than its corresponding
*-- description is fetched
        SELECT SINGLE maktx
                 FROM makt
                 INTO wa_advrh-maktx
                WHERE matnr EQ wa_advrh-matnr.


      ENDIF.      "IF v_matflag EQ c_1

*-- to get total cif value in inr and usd
      CLEAR: wa_advrh-zcifusd,
             wa_advrh-zcifinr.
      LOOP AT i_advri INTO wa_advrit WHERE zutil EQ 'X'.
        wa_advrh-zcifusd = wa_advrh-zcifusd + wa_advrit-zcifusd.
        wa_advrh-zcifinr = wa_advrh-zcifinr + wa_advrit-zcifinr.
      ENDLOOP.

      wa_advrh-zfobusd = wa_advrh-fkimg * wa_advrh-zrate.
      wa_advrh-zfobinr = wa_advrh-zfobusd * wa_advrh-zerate.

      IF wa_advrh-zfobinr NE ' ' AND
         wa_advrh-zcifinr NE ' '.
        wa_advrh-zvaladd = ( wa_advrh-zfobinr - wa_advrh-zcifinr ) /
        wa_advrh-zcifinr  * 100.
      ENDIF.
    ENDIF.
*------end of addition---
*--when back is pressed
    WHEN 'BACK'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.
*--when refresh is pressed
    WHEN 'CLEAR'.
      CLEAR : v_flag,
              ok_code,
              wa_advrh,
              v_zdesc,
              wa_advri,
              wa_advrifinal.

      REFRESH : i_advri,
                i_advrifinal.

*{   INSERT         APDK902315                                        1
when 'DEL'.
  break pmg-abap02.
  refresh : i_deladvri.
  LOOP AT i_advri where sel eq 'X'.
  append i_advri to i_deladvri.
  clear : i_advri,i_deladvri.
  ENDLOOP.
delete i_advri where sel eq 'X'.
*}   INSERT

  ENDCASE.

ENDMODULE.                 " USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*&      Module  EXIT_SCREEN  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_screen INPUT.
  LEAVE TO SCREEN 0.
ENDMODULE.                 " EXIT_SCREEN  INPUT
*&---------------------------------------------------------------------*
*&      Module  FILENO_CHK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE licno_chk INPUT.
  IF NOT wa_advrh-zalno IS INITIAL.
    SELECT SINGLE zalno
                  ztype
                  zradat
             FROM zadvmrh
             INTO (v_alno,
                   v_ztype,
                   v_radat)
            WHERE zalno EQ wa_advrh-zalno
              AND bukrs EQ v_bukrs.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e030(zems) WITH wa_advrh-zalno.
    ELSE.
      IF v_ztype = 'E'.
        MESSAGE e037(zems) WITH wa_advrh-zalno
        'Licence Already Enhanced, Change Not Allowed'.
      ELSE.
        IF NOT v_radat IS INITIAL.
          MESSAGE e037(zems) WITH wa_advrh-zalno
            'Licence Already Redeemed, Change Not Allowed'.
        ENDIF.  "IF NOT v_radat IS INITIAL.
      ENDIF.
    ENDIF.
  ENDIF.
ENDMODULE.                 " FILENO_CHK  INPUT
*&---------------------------------------------------------------------*
*&      Module  ex_datecal  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE ex_datecal INPUT.
*--If licence date is available than licence validity is calculated
  IF NOT wa_advrh-zlsdt IS INITIAL .
    CALL FUNCTION 'HR_PSD_DATES_ADD_MONTHS'
      EXPORTING
        v_date       = wa_advrh-zlsdt
        v_months     = '24'  " chng from 18 to 24 -Ramesh
      IMPORTING
        e_date       = wa_advrh-zexdat
      EXCEPTIONS
        not_positive = 1
        OTHERS       = 2.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.
  ENDIF.

ENDMODULE.                 " ex_datecal  INPUT

*&---------------------------------------------------------------------*
*&      Module  licence_date_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE licence_date_chk INPUT.
  IF NOT wa_advrh-zlsdt IS INITIAL.
    IF wa_advrh-zlsdt < wa_advrh-zfldt.
      MESSAGE e036(zems) WITH
        'Licence Date Cannot Be Prior to File Date'.
    elseif wa_advrh-zlsdt GT SY-DATUM.
      MESSAGE e036(zems) WITH
        'Licence Date Cannot Be Future Date'.
    ENDIF.    "if wa_advrh-zfldt > wa_advrh-zlsdt.
  ENDIF.    "if not wa_advrh-zlsdt is initial.


ENDMODULE.                 " licence_date_chk  INPUT

*&---------------------------------------------------------------------*
*&      Module  CHECK_DDDATE  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module CHECK_DDDATE input.
  IF NOT WA_ADVRH-ZDDAT IS INITIAL.
    IF NOT WA_ADVRH-ZDATE IS INITIAL.
      IF WA_ADVRH-ZDDAT < WA_ADVRH-ZDATE.
        MESSAGE E037(ZEMS) WITH
        'DD date should not be Before Application Date'.
      ENDIF.
    ENDIF.
  ENDIF.
endmodule.                 " CHECK_DDDATE  INPUT

*&---------------------------------------------------------------------*
*&      Module  update_advritab  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_advritab INPUT.
*{   DELETE         APDK902315                                        1
*\  IF wa_advrh-zwithn EQ c_space.
*}   DELETE
    SELECT SINGLE maktx
             INTO wa_advri-maktx
             FROM zmmast
*{   REPLACE        APDK902315                                        3
*\            WHERE matgrp EQ wa_advri-matgrp.
            WHERE matgrp EQ wa_advri-matgrp
              and bukrs  eq v_bukrs.
*}   REPLACE
*{   DELETE         APDK902315                                        2
*\  ENDIF.
*}   DELETE
  DESCRIBE TABLE i_advri LINES v_tlines.
  IF v_tlines < advritab-current_line.


    IF wa_advrh-zwithn = c_x.

      IF NOT i_advri[] IS INITIAL.
        wa_advri-zcifusd = wa_advri-fkimg * wa_advri-zrate.
        wa_advri-zcifinr = wa_advri-zcifusd * wa_advri-zerate.
        MOVE wa_advrh-zerate TO wa_advri-zerate.
        MOVE wa_advrh-zcurr  TO wa_advri-zcurr.
*{   INSERT         APDK902315                                        4
move : wa_advrh-ZFLNO to wa_advri-zflno,
       v_bukrs to wa_advri-bukrs,
       wa_advrh-ZALNO to wa_advri-ZALNO.
select single matnr
  from ZMMAST into wa_advri-matnr
  where matgrp eq wa_advri-matgrp
    and bukrs  eq v_bukrs.

wa_advrit-zcifinr = wa_advrit-FKIMG * wa_advrit-ZRATE
                      * wa_advrit-ZERATE.
*}   INSERT
        APPEND wa_advri TO i_advri.
        CLEAR wa_advri.
      ENDIF.      "IF NOT i_advri[] IS INITIAL.


    ELSE.    "IF wa_advrh-zwithn = 'X'

      wa_advri-zcifusd = wa_advri-fkimg * wa_advri-zrate.
      wa_advri-zcifinr = wa_advri-zcifusd * wa_advri-zerate.
      MOVE wa_advrh-zerate TO wa_advri-zerate.
      MOVE wa_advrh-zcurr  TO wa_advri-zcurr.
      APPEND wa_advri TO i_advri.
      CLEAR wa_advri.
*{   INSERT         APDK902315                                        5
*-- to get total cif value in inr and usd
*        CLEAR: wa_advrh-zcifusd,
*               wa_advrh-zcifinr.
*  LOOP AT i_advri INTO wa_advrit WHERE zutil EQ 'X'.
*    wa_advrh-zcifusd = wa_advrh-zcifusd + wa_advrit-zcifusd.
*    wa_advrh-zcifinr = wa_advrh-zcifinr + wa_advrit-zcifinr.
*  ENDLOOP.
*
*    wa_advrh-zfobusd = wa_advrh-fkimg * wa_advrh-zrate.
*    wa_advrh-zfobinr = wa_advrh-zfobusd * wa_advrh-zerate.
*
*    IF wa_advrh-zfobinr NE ' ' AND
*       wa_advrh-zcifinr NE ' '.
*      wa_advrh-zvaladd = ( wa_advrh-zfobinr - wa_advrh-zcifinr ) /
*      wa_advrh-zcifinr  * 100.
*        ENDIF.
*}   INSERT

    ENDIF.        "IF wa_advrh-zwithn = 'X'

  ELSE.           "IF v_tlines < advitab-current_line

    IF wa_advrh-zwithn = c_x.

      READ TABLE i_sioni INTO wa_sioni WITH KEY
                              matgrp = wa_advri-matgrp.

      IF sy-subrc IS INITIAL.
        wa_advri-fkimg = wa_advrh-fkimg * wa_sioni-fkimg.
      ENDIF.      "IF sy-subrc IS INITIAL.

    ENDIF.        "IF wa_advh-zwithn = 'X'

    wa_advri-zcifusd = wa_advri-fkimg * wa_advri-zrate.
    wa_advri-zcifinr = wa_advri-zcifusd * wa_advri-zerate.
*    MOVE wa_advh-zerate TO wa_advi-zerate.
    MOVE wa_advrh-zcurr  TO wa_advri-zcurr.
    MODIFY i_advri FROM wa_advri INDEX advritab-current_line.
    CLEAR wa_advri.

  ENDIF.      "v_tlines < advitab-current_line


ENDMODULE.                 " update_advritab  INPUT
*&---------------------------------------------------------------------*
*&      Module  sion_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE sion_chk INPUT.
  SELECT SINGLE zsion
           FROM zsionh
           INTO v_sion
           WHERE zsion EQ wa_advrh-zsion.

  IF NOT sy-subrc IS INITIAL.
    MESSAGE e008(zems) WITH wa_advrh-zsion.
  ELSE.
    v_sionflag = c_1.
  ENDIF.
ENDMODULE.                 " sion_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  material_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE material_chk INPUT.
  IF NOT wa_advrh-matnr IS INITIAL.
    SELECT SINGLE matgrp
                  matnr
             INTO (v_matgrp, v_matnr)
             FROM zmmast
            WHERE matgrp EQ wa_advrh-matgrp.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e032(zems) WITH wa_advrh-matgrp.
    ELSE.
      v_matflag = 1.
    ENDIF.
  ENDIF.

ENDMODULE.                 " material_chk  INPUT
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
*&      Module  port_desc  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE port_desc INPUT.
  SELECT SINGLE zdesc
           INTO v_zdesc
           FROM zetport
          WHERE zport EQ wa_advrh-zport.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037(zems) WITH
    'Please Enter a Valid Port'.
  ENDIF.
ENDMODULE.                 " port_desc  INPUT
*&---------------------------------------------------------------------*
*&      Module  user_command_3001  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module user_command_3001 input.
  CASE ok_code.
    WHEN 'CANC'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.
    WHEN 'ENTE'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.
  ENDCASE.
endmodule.                 " user_command_3001  INPUT
