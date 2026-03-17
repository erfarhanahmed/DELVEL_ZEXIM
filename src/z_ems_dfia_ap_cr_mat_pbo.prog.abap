*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_AP_CR_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3000 OUTPUT.
  SET CURSOR FIELD 'WA_ADVH-MATNR'.
  SET PF-STATUS 'Z_EMS_ADV_AP_CR'.
  SET TITLEBAR 'Z_EMS_ADV_AP_CR'.

  WA_ADVH-ZWITHN = 'X'.

*--Incrementing the application number--*
  IF wa_advh-zapno IS INITIAL.
*--Obtaining the Maxium Application Number from Database
    SELECT MAX( zapno )
      INTO v_appno
      FROM zadvmh.
*--For the first Application the Application number will be 5000
    IF v_appno = 0.
      MOVE '5000' TO v_appno.
    ENDIF.
*--Inceimenting the Application Number
    v_appno = v_appno + 1.
    MOVE v_appno TO wa_advh-zapno.

  ENDIF.

*--setting table lines--*
  DESCRIBE TABLE i_advi LINES advitab-lines.
  IF advitab-lines > 0.
    IF wa_advh-zwithn = ' '.
      advitab-lines = advitab-lines + 1.
    ENDIF.
  ENDIF.
*--getting the company profile
  SELECT SINGLE *
           FROM zprofile
           INTO CORRESPONDING FIELDS OF wa_profile
          WHERE bukrs EQ v_bukrs.

  IF NOT wa_advh-matnr IS INITIAL.
*--picking the base unit of the material from material master
    SELECT SINGLE meins
             FROM mara
             INTO wa_advh-zmeins
            WHERE matnr EQ wa_advh-matnr.
*--Obtaining the Material Description
    SELECT SINGLE maktx
             INTO wa_advh-maktx
             FROM makt
            WHERE matnr EQ wa_advh-matnr.
  ENDIF.
*-- changing the attributes of the screen elements
  LOOP AT SCREEN.
*--if with norms that sion number is mandatory,material number
*-- should be fetched based on sion number so input is not allowed
*--quanity is fetched based on export material
    IF wa_advh-zwithn = 'X'.
*--Making the Sion Number field as Required
      IF screen-name = 'WA_ADVH-ZSION'.
        screen-required = '1'.
        MODIFY SCREEN.
      ENDIF.
*--Making the Material Group field as Display Only
      IF screen-name = 'WA_ADVH-MATGRP'.
        screen-input = '0'.
        MODIFY SCREEN.
      ENDIF.
*--Making the With Norms field as Display Only
      IF screen-name = 'WA_ADVH-ZWITHN'.
        screen-input = '0'.
        MODIFY SCREEN.
      ENDIF.

    ELSE.
*--if not with norms than check box is deactivated.
      IF screen-name = 'WA_ADVH-ZWITHN'.
        IF wa_advh-zwithn = ' '
          AND wa_advh-matnr NE ' '.
          screen-input = '0'.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.
*--If With our SION norms, Making the SION Number field as Display Only
      IF screen-name = 'WA_ADVH-ZSION'.
        screen-input = '0'.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
*--If Mateiral Group Or SION Number not equal to Initial
    IF wa_advh-zsion NE space OR wa_advh-matgrp NE space.
*--Making Export Quantity Field as Mandatory
      IF screen-name = 'WA_ADVH-FKIMG'.
        screen-required = '1'.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
*--If Export Quantity is not Initial
    IF NOT wa_advh-fkimg IS INITIAL.
*--Making Unit Of Measure Field as Mandatory
      IF screen-name = 'WA_ADVH-ZMEINS'.
        screen-required = '1'.
        MODIFY SCREEN.
      ENDIF.
*--Making Rate/UOM Field as Mandatory
      IF screen-name = 'WA_ADVH-ZRATE'.
        screen-required = '1'.
        MODIFY SCREEN.
      ENDIF.
*--Making Currency Field as Mandatory
      IF screen-name = 'WA_ADVH-ZCURR'.
        screen-required = '1'.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.

*--If DOCUMENT CURRENCY Not equal to Empty Then
*--Making Port Field as Mandatory
    IF NOT wa_advh-zCURR IS INITIAL.
*--Making Exchange Rate Field as Mandatory
      IF screen-name = 'WA_ADVH-ZERATE'.
        screen-required = '1'.
        MODIFY SCREEN.
      ENDIF.
*--MAKING PORT AS MANDATORY FIELD
      IF screen-name = 'WA_ADVH-ZPORT'.
        screen-required = '1'.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
  ENDLOOP.

*--FOR OBTAINING EXCHANGE RATE FROM MASTER
  IF NOT WA_ADVH-ZCURR IS INITIAL.
    IF WA_ADVH-ZERATE IS INITIAL.
      CLEAR : it_exch,
              wa_exch.
       SELECT vfrdt
              exleo
         FROM zexmast
         INTO TABLE it_exch
        WHERE curr = WA_ADVH-ZCURR
          AND vfrdt LE SY-DATUM.

       IF sy-subrc IS INITIAL.
         IF NOT it_exch IS INITIAL.
           SORT it_exch BY vfrdt DESCENDING.
           READ TABLE it_exch INTO wa_exch INDEX 1.
           MOVE wa_exch-exleo TO WA_ADVH-ZERATE.
         ENDIF.
       ELSE.
*--TO GET EXCHANGE RATE FROM STANDARD SAP
         CLEAR : it_exch,
                 wa_exch.
         DATA v_date1(10).
         DATA V_FIN(8) TYPE C.
         DATA V_APDT TYPE SY-DATUM.

         MOVE SY-DATUM TO V_APDT.
         SELECT gdatu
                ukurs
           FROM tcurr
           INTO TABLE it_exch_t
          WHERE kurst = 'M'
            AND fcurr = WA_ADVH-ZCURR
            AND tcurr = 'INR'.
*           AND GDATU EQ V_DATE.

         LOOP AT it_exch_t INTO wa_exch_t.
           CALL FUNCTION 'CONVERSION_EXIT_INVDT_OUTPUT'
             EXPORTING
               input         = wa_exch_t-gdatu
             IMPORTING
               OUTPUT        = V_DATE1.

           CONCATENATE V_DATE1+6(4) V_DATE1+3(2) V_DATE1+0(2)
           INTO V_FIN.
           MOVE V_FIN TO wa_exch-VFRDT.
           MOVE wa_exch_t-ukurs TO wa_exch-exleo.
           APPEND wa_exch TO it_exch.
           CLEAR wa_exch.
         ENDLOOP.

         IF NOT it_exch IS INITIAL.
           DELETE IT_EXCH WHERE VFRDT GT V_APDT.
           SORT it_exch BY vfrdt DESCENDING.
           READ TABLE it_exch INTO wa_exch INDEX 1.
           MOVE wa_exch-exleo TO WA_ADVH-ZERATE.
         ENDIF.
       ENDIF.
    ENDIF.
  ENDIF.
ENDMODULE.                 " STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  set_cursor  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE set_cursor OUTPUT.

  if not WA_ADVH-MATGRP IS INITIAL and WA_ADVH-FKIMG is initial.
    SET CURSOR FIELD 'WA_ADVH-FKIMG'.
  elseIF NOT WA_ADVH-FKIMG IS INITIAL and WA_ADVH-ZMEINS is initial.
    SET CURSOR FIELD 'WA_ADVH-ZMEINS'.
  else.
    IF NOT tc_cursor-field IS INITIAL.
      SET CURSOR FIELD tc_cursor-field
                 LINE  tc_cursor-line.
    ENDIF.
  ENDIF.

ENDMODULE.                 " set_cursor  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  change_attrib  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE change_attrib OUTPUT.
  LOOP AT SCREEN.
    CASE screen-name.
      WHEN 'WA_ADVI-MATNR'    OR
           'WA_ADVI-FKIMG'.

        IF wa_advh-zwithn = 'X'.
          screen-input = '0'.
          MODIFY SCREEN.
        ENDIF.

      WHEN 'WA_ADVI-ZCIFINR' OR
           'WA_ADVI-ZCIFUSD'.
        screen-input = '0'.
        MODIFY SCREEN.
    ENDCASE.
*--If Utilined EQ 'X' Them UOM is Mandatory
    IF WA_ADVI-ZUTIL EQ 'X'.
      IF screen-name = 'WA_ADVI-ZMEINS'.
        screen-required = '1'.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
*--If Utilined EQ 'X' and UOM is not Initial
*--Then Rate/UOM in USD is mandatory
    IF WA_ADVI-ZUTIL EQ 'X' AND WA_ADVI-ZMEINS NE SPACE.
      IF screen-name = 'WA_ADVI-ZRATE'.
        screen-required = '1'.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
  ENDLOOP.

ENDMODULE.                 " change_attrib  OUTPUT
