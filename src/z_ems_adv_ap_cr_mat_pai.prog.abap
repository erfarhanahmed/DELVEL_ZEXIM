*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_AP_CR_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  EXIT_SCREEN  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_screen INPUT.
  LEAVE TO SCREEN 0.
ENDMODULE.                 " EXIT_SCREEN  INPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3000 INPUT.
  CASE ok_code.
*--When SAVE is Clicked
    WHEN 'SAVE'.
      CLEAR ok_code.
*--saving data into database
      MOVE v_bukrs TO wa_advh-bukrs.
      MOVE sy-datum TO wa_advh-zdate.
      MOVE 'ADVL'  TO wa_advh-zlity.

      IF i_advifinal IS INITIAL.
        LOOP AT i_advi INTO wa_advi.
          MOVE-CORRESPONDING wa_advi TO wa_advifinal.
          MOVE : wa_advh-bukrs TO wa_advifinal-bukrs,
                 wa_advh-zapno TO wa_advifinal-zapno.
          APPEND wa_advifinal TO i_advifinal.
          CLEAR : wa_advifinal,
                  wa_advi.
        ENDLOOP.
      ENDIF.
*--if rate of the material import material is changed than--*
*--value addition is changed accordingly.
*-- to get total cif value in inr and usd
      CLEAR: wa_advh-zcifusd,
             wa_advh-zcifinr.
*--Calculating the CIF values in USD & INR based on the Import
*--Quantities
      LOOP AT i_advi INTO wa_advi1 WHERE zutil EQ 'X'.
        wa_advh-zcifusd = wa_advh-zcifusd + wa_advi1-zcifusd.
        wa_advh-zcifinr = wa_advh-zcifinr + wa_advi1-zcifinr.
        CLEAR wa_advi1.
      ENDLOOP.
*--Calculating the FOB values in USD & INR
      wa_advh-zfobusd = wa_advh-fkimg * wa_advh-zrate.
      wa_advh-zfobinr = wa_advh-zfobusd * wa_advh-zerate.
*--Calculating the Value Addition
      IF wa_advh-zfobinr NE ' ' AND
         wa_advh-zcifinr NE ' '.
        wa_advh-zvaladd = ( wa_advh-zfobinr - wa_advh-zcifinr ) /
        wa_advh-zcifinr  * 100.
      ENDIF.
*----------------------------------------------------------
      PERFORM database_insert.

    WHEN 'BACK'.
*-- when back button is pressed than the control is passed back to
*--calling program
      CLEAR ok_code.
      LEAVE TO SCREEN 0.

    WHEN 'ENTER'.
      CLEAR ok_code.
*--If the Application is with SION Norms
      IF wa_advh-zwithn EQ 'X'.
*--On entering the SION number fetching the Material number and
*--Material Description from ZSIONH table
        SELECT SINGLE matgrp
                      matnr
                      maktx
                 FROM zsionh
                 INTO (wa_advh-matgrp,
                       wa_advh-matnr,
                       wa_advh-maktx)
                WHERE zsion EQ wa_advh-zsion.
        IF wa_advh-zmeins IS INITIAL.
*--Obtaining the Export Material Unit of Measure from Material Master
* commented and asked to make as mandatory field
*          SELECT SINGLE zmeins
*                   FROM zmmast
*                   INTO wa_advh-zmeins
*                  WHERE matgrp EQ wa_advh-matgrp.
        ENDIF.

*--picking the import item details from sion item based on the sion
*-- number
        SELECT *
          FROM zsioni
          INTO TABLE i_sioni
         WHERE zsion = wa_advh-zsion.
        IF NOT i_sioni IS INITIAL.
*--selecting port description
          SELECT SINGLE zdesc
                   FROM zetport
                   INTO v_portdesc
                  WHERE zport EQ wa_advh-zport.

          SELECT matgrp
                 matnr
                 zmeins
            FROM zmmast
            INTO TABLE i_meins
             FOR ALL ENTRIES IN i_sioni
            WHERE matgrp EQ i_sioni-matgrp.

        ENDIF.   "  IF NOT i_sioni IS INITIAL.
*--If the Application is without SION norms
      ELSE.
*--Obtaining the Export Material Description
        SELECT SINGLE zdesc
                 FROM zmgrp
                 INTO wa_advh-maktx
                WHERE matgrp EQ wa_advh-matgrp
                  AND bukrs  EQ v_bukrs.

*--selecting port description
        SELECT SINGLE zdesc
                 FROM zetport
                 INTO v_portdesc
                WHERE zport EQ wa_advh-zport.

      ENDIF.    "      IF wa_advh-zwithn EQ 'X'.

*If it is with sion than the quantity is calculated automatically
      IF i_advi[] IS INITIAL.
        LOOP AT i_sioni INTO wa_sioni.
          MOVE wa_sioni-matgrp TO wa_advi-matgrp.
          MOVE wa_sioni-matnr  TO wa_advi-matnr.
          MOVE wa_sioni-maktx  TO wa_advi-maktx.
          MOVE wa_sioni-zmeins TO wa_advi-zmeins.
*          MOVE 'KG' TO wa_advi-zmeins.

*--moving unit of measurement
          READ TABLE i_meins INTO wa_meins WITH KEY
                                      matgrp = wa_sioni-matgrp.
          IF sy-subrc IS INITIAL.
            IF wa_advi-zmeins IS INITIAL.
              MOVE wa_meins-meins TO wa_advi-zmeins.
            ENDIF.
          ENDIF.
*--Calculating the Import Quantity based on the
*--Export material Quantity as per the SION Norms
          wa_advi-fkimg = wa_advh-fkimg * wa_sioni-fkimg.
*--Automatically populating the Header Exchange Rate to Line Items
          MOVE wa_advh-zerate TO wa_advi-zerate.

          APPEND wa_advi TO i_advi.
          CLEAR : wa_advi,
                  wa_sioni.

        ENDLOOP.
      ENDIF.

      DATA idx TYPE sy-tabix.
      CLEAR idx.
*--added on 24 to get exchange rate
      IF NOT i_advi[] IS INITIAL.
        LOOP AT i_advi INTO wa_advi.
          idx = sy-tabix.
          IF wa_advi-zerate IS INITIAL.
            MOVE wa_advh-zerate TO wa_advi-zerate.
            MODIFY i_advi FROM wa_advi INDEX idx.
            CLEAR wa_advi.
          ENDIF.
        ENDLOOP.
      ENDIF.

      LOOP AT i_advi INTO wa_advi.
        idx = sy-tabix.
*--Get Material Group Desc.
        SELECT SINGLE zdesc
                 FROM zmgrp
                 INTO wa_advi-maktx
                 WHERE matgrp EQ wa_advi-matgrp
                   AND bukrs  EQ v_bukrs.
        IF sy-subrc IS INITIAL.
          MODIFY i_advi FROM wa_advi INDEX idx.
          CLEAR wa_advi.
        ENDIF.
      ENDLOOP.

*-- To get total CIF value in INR and USD
      CLEAR: wa_advh-zcifusd,
             wa_advh-zcifinr.
      LOOP AT i_advi INTO wa_advi1 WHERE zutil EQ 'X'.
        wa_advh-zcifusd = wa_advh-zcifusd + wa_advi1-zcifusd.
        wa_advh-zcifinr = wa_advh-zcifinr + wa_advi1-zcifinr.
        CLEAR wa_advi1.
      ENDLOOP.
*-- To get total FOB value in INR and USD
      wa_advh-zfobusd = wa_advh-fkimg * wa_advh-zrate.
      wa_advh-zfobinr = wa_advh-zfobusd * wa_advh-zerate.
***--Calculating the Value Addition
**      IF wa_advh-zfobusd NE ' ' AND
**         wa_advh-zcifusd NE ' '.
**        wa_advh-zvaladd = ( wa_advh-zfobusd - wa_advh-zcifusd ) /
**        wa_advh-zcifusd  * 100.
**      ENDIF.
*--CHANGE OF FORMULE BY DURGA PRATAP
*--Calculating the Value Addition
      IF wa_advh-zfobinr NE ' ' AND
         wa_advh-zcifinr NE ' '.
        wa_advh-zvaladd = ( wa_advh-zfobinr - wa_advh-zcifinr ) /
        wa_advh-zcifinr  * 100.
      ENDIF.
*--when select plants button is pressed--*
    WHEN 'PLANT'.
      CLEAR ok_code.
      CALL SCREEN '3001' STARTING AT 20 5 ENDING AT 95 18.
*--When Delete Button is Clicked
    WHEN 'DEL'.
      CLEAR ok_code.
      LOOP AT i_advi INTO wa_advi WHERE sel1 = 'X'.
        DELETE i_advi.
      ENDLOOP.
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_3000  INPUT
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
*&      Module  update_advitab  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_advitab INPUT.
*--If Without SION norms, The obtaining the Import Material Description
  IF wa_advh-zwithn EQ ' '.
    SELECT SINGLE matnr
                  maktx
             INTO (wa_advi-matnr,
                   wa_advi-maktx)
             FROM zmmast
            WHERE matgrp EQ wa_advi-matgrp.
  ENDIF.
*--Calculating the Number of Lines in the Table Control
  DESCRIBE TABLE i_advi LINES v_tlines.
  IF v_tlines < advitab-current_line.

    IF wa_advh-zwithn = 'X'.
      IF NOT i_advi[] IS INITIAL.
        wa_advi-zcifusd = wa_advi-fkimg * wa_advi-zrate.
        wa_advi-zcifinr = wa_advi-zcifusd * wa_advi-zerate.
        MOVE wa_advh-zerate TO wa_advi-zerate.
        MOVE wa_advh-zcurr  TO wa_advi-zcurr.
        APPEND wa_advi TO i_advi.
        CLEAR wa_advi.
      ENDIF.      "IF NOT i_advi[] IS INITIAL.

    ELSE.    "IF wa_advh-zwithn = 'X'

      wa_advi-zcifusd = wa_advi-fkimg * wa_advi-zrate.
      wa_advi-zcifinr = wa_advi-zcifusd * wa_advi-zerate.
      MOVE wa_advh-zerate TO wa_advi-zerate.
      MOVE wa_advh-zcurr  TO wa_advi-zcurr.
      APPEND wa_advi TO i_advi.
      CLEAR wa_advi.

    ENDIF.        "IF wa_advh-zwithn = 'X'

  ELSE.           "IF v_tlines < advitab-current_line

    IF wa_advh-zwithn = 'X'.

*      READ TABLE i_sioni INTO wa_sioni WITH KEY
*                              matgrp = wa_advi-matgrp.
** Changed by Ramchander Rao.K
      READ TABLE i_sioni INTO wa_sioni WITH KEY
                              matnr = wa_advi-matnr.

      IF sy-subrc IS INITIAL.
        wa_advi-fkimg = wa_advh-fkimg * wa_sioni-fkimg.
      ENDIF.      "IF sy-subrc IS INITIAL.

    ENDIF.        "IF wa_advh-zwithn = 'X'

    wa_advi-zcifusd = wa_advi-fkimg * wa_advi-zrate.
    wa_advi-zcifinr = wa_advi-zcifusd * wa_advi-zerate.
    MOVE wa_advh-zcurr  TO wa_advi-zcurr.

*    MOVE wa_advh-zerate TO wa_advi-zerate.

    MODIFY i_advi FROM wa_advi INDEX advitab-current_line.
    CLEAR wa_advi.

  ENDIF.      "v_tlines < advitab-current_line
ENDMODULE.                 " update_advitab  INPUT


*&---------------------------------------------------------------------*
*&      Form  database_insert
*&---------------------------------------------------------------------*
FORM database_insert .
*do not allow to save when none of lines of tabc field ZUTIL is checked
  READ TABLE i_advi INTO wa_advi WITH KEY zutil = 'X' TRANSPORTING NO
  FIELDS.
  IF sy-subrc IS INITIAL.
*  IF wa_advh-zvaladd GT 0.
*--Value Addition % should be greater than the % entered in the screen
    IF wa_advh-zvaladd GE wa_advh-zvaladp.
      IF NOT i_advifinal[] IS INITIAL.

        IF NOT i_aplant[] IS INITIAL.

*      IF wa_advh-matnr EQ ' '.
*        MESSAGE w034(zems).
*      ENDIF.
          INSERT zadvmh FROM wa_advh.

          IF sy-subrc IS INITIAL.

            INSERT zadvmi FROM TABLE i_advifinal.
            INSERT zaplant FROM TABLE i_aplant.
            CLEAR : wa_advi,
                    wa_advifinal,
                    wa_sioni,
                    wa_advi1,
                    wa_aplant,
                    wa_plant,
                    wa_advh-zwithn.

            REFRESH : i_advi,
                      i_advifinal,
                      i_aplant,
                      i_plant,
                      i_sioni.
            MESSAGE s003(zems) WITH wa_advh-zapno.
            LEAVE TO SCREEN 0.


          ENDIF.        "if sy-subrc is initial
        ELSE.
          CLEAR : i_advifinal,
                  wa_advifinal.
          MESSAGE s001(zems).
        ENDIF.           "if not i_aplant[] is initial.

      ELSE.
        CLEAR : i_advifinal,
                wa_advifinal.
        MESSAGE s002(zems).
      ENDIF.               "if not i_advifinal[] is initial.

    ELSE.
      CLEAR : i_advifinal,
              wa_advifinal.
      MESSAGE s037(zems) WITH 'Value Addition Should Greater'
                          'Than specified %'.
    ENDIF.              "if wa_advh-zvaladd ge 0.
  ELSE.
    CLEAR : i_advifinal,
             wa_advifinal.
    MESSAGE s037(zems) WITH 'Please select ant item from Import Details'.
  ENDIF. " if sy-subrc is initial.

ENDFORM.                    " database_insert
*&---------------------------------------------------------------------*
*&      Module  material_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE material_chk INPUT.

  IF NOT wa_advi-matgrp IS INITIAL.
    SELECT SINGLE matgrp
             INTO v_matgrp
             FROM zmgrp
            WHERE matgrp EQ wa_advi-matgrp.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e032(zems) WITH wa_advi-matgrp.
    ENDIF.
  ENDIF.

  DESCRIBE TABLE i_advi LINES v_tlines1.
  IF v_tlines1 < advitab-current_line.
    IF NOT i_advi[] IS INITIAL.
      READ TABLE i_advi INTO wa_advi WITH
                                 KEY matgrp = wa_advi-matgrp.
      IF sy-subrc IS INITIAL.
        MESSAGE e033(zems) WITH wa_advi-matgrp.
      ENDIF.
    ENDIF.
  ELSE.
    READ TABLE i_advi INTO wa_advi2 INDEX
                            advitab-current_line.
    IF wa_advi-matgrp NE wa_advi2-matgrp.
      READ TABLE i_advi INTO wa_advi WITH KEY
                                  matgrp = wa_advi-matgrp.
      IF sy-subrc IS INITIAL.
        MESSAGE e033(zems) WITH wa_advi-matgrp.
      ENDIF.
    ENDIF.

  ENDIF.

ENDMODULE.                 " material_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  sion_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE sion_chk INPUT.
  SELECT SINGLE zsion
                matgrp
                matnr
           FROM zsionh
           INTO (v_sion,
                 v_smatgrp,
                 v_smatnr)
          WHERE zsion EQ wa_advh-zsion.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e008(zems) WITH wa_advh-zsion.
  ENDIF.

  REFRESH i_advi.
  CLEAR wa_advi.

ENDMODULE.                 " sion_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  matnrgrp_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE matnrgrp_chk INPUT.
  IF NOT wa_advh-matnr IS INITIAL.
    SELECT SINGLE matgrp
             INTO v_matgrp
             FROM zmgrp
            WHERE matgrp EQ wa_advh-matgrp.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037(zems) WITH wa_advh-matgrp
       'Material Group Defined'.
    ENDIF.
  ENDIF.

    IF NOT wa_advh-matgrp IS INITIAL.
    SELECT SINGLE matgrp
             INTO v_matgrp
             FROM zmgrp
            WHERE matgrp EQ wa_advh-matgrp.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e032(zems) WITH wa_advi-matgrp.
    ENDIF.
  ENDIF.

ENDMODULE.                 " matnrgrp_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  port_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE port_chk INPUT.
  IF NOT wa_advh-zport IS INITIAL.
    SELECT SINGLE zport
             FROM zetport
             INTO v_port
            WHERE zport = wa_advh-zport.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e036(zems) WITH 'Not a Valid Port'.
    ENDIF.
  ENDIF.
ENDMODULE.                 " port_chk  INPUT
