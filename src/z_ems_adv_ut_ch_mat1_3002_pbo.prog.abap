*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_3002_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0110_3002  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0110_3002 OUTPUT.
*  SET PF-STATUS 'xxxxxxxx'.
*  SET TITLEBAR 'xxx'.
  LOOP AT SCREEN.
    IF v_flag = c_1.
      IF screen-group1 = 'GP'.
        screen-input = c_one.
        MODIFY SCREEN.
      ENDIF.      "IF SCREEN-GROUP1 = 'GP'
    ENDIF.    "IF V_FLAG = C_1.
  ENDLOOP.
  IF NOT zadvmuth-length IS INITIAL.
    IF NOT zadvmuth-width IS INITIAL.
      IF NOT zadvmuth-height IS INITIAL.
        IF NOT zadvmuth-volum IS INITIAL.
          zadvmuth-cbm = zadvmuth-length *
                         zadvmuth-width  *
                         zadvmuth-height *
                         zadvmuth-volum.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.
  IF NOT zadvmuth-cbm IS INITIAL.
    zadvmuth-volwtin = zadvmuth-cbm / 366.
    zadvmuth-volwtcm = zadvmuth-cbm / 6000.
  ENDIF.
  DESCRIBE TABLE i_advitm LINES zinvtab-lines.

  delete ADJACENT DUPLICATES FROM i_advitm COMPARING matnr .  "+ added by rajesh_rathod on 03.01.2023
*  READ TABLE i_advitm INTO data(ADVITM_D) WITH KEY posnr = '10'.
*  WA_ADVITM-ARKTX = ADVITM_D-arktx..


*    "+ BOC added by Rajesh_Rathod on 04.12.2023
*    IF ZADVMUTH1-MODBDATE is INITIAL.
*
*     select SINGLE MODBDATE from ZADVMUTH1 INTO ZADVMUTH1-MODBDATE WHERE  vbeln = zadvmuth-vbeln
*          and  MODBDATE NE ' '.
**                                                                    and    ZLITY = 'DBK'.
*        ENDIF.
*   "+ EOC added by Rajesh_Rathod on 04.12.2023


SELECT SINGLE  VTEXT
    FROM tvzbt
    into ZADVMUTH1-VTEXT
   WHERE spras EQ 'EN' AND ZTERM = ZADVMUTH-ZTERM.

*--Details.
  SELECT SINGLE lcnum
                axdat
                aidat
                wrtak
               waers
         FROM akkp
         INTO wa_akkp
         WHERE lcnum = zadvmuth1-fdnum.
  IF sy-subrc = 0.
    SELECT SINGLE baanr
           FROM akkb
           INTO zadvmuth1-lcno
           WHERE lcnum = zadvmuth1-fdnum.
    zadvmuth1-lcvdt = wa_akkp-axdat+0(8).
    zadvmuth1-lcodt = wa_akkp-aidat+0(8).
  ENDIF.


  REFRESH it_akkd.
  SELECT lcnum
         exdkb
         edoaz
         edkaz
         INTO TABLE it_akkd
         FROM akkd
         WHERE lcnum = zadvmuth1-fdnum.
  DESCRIBE TABLE it_akkd LINES lc_docu-lines.

** Getting LC BANK DATA.
  REFRESH it_akkb.
  SELECT a~lcnum
         a~banks
         a~bankl
         a~bafkt
         b~banka
         INTO TABLE it_akkb
         FROM akkb AS a
         JOIN bnka AS b
         ON a~banks = b~banks
         AND a~bankl = b~bankl
         WHERE a~lcnum = zadvmuth1-fdnum.
** Getting country names
  SELECT land1
         landx50
         INTO TABLE it_country
         FROM t005t
         FOR ALL ENTRIES IN it_akkb
         WHERE land1 = it_akkb-banks
         AND spras = 'E'.
  CLEAR scr_bank.
  LOOP AT it_akkb INTO wa_akkb.
    CASE wa_akkb-bafkt.
      WHEN 'O'.
        MOVE: wa_akkb-banka TO scr_bank-open_banka.
        CLEAR wa_country.
        READ TABLE it_country INTO wa_country WITH KEY land1 = wa_akkb-banks.
        IF sy-subrc = 0 AND wa_country-landx50 IS NOT INITIAL.
          MOVE: wa_country-landx50 TO scr_bank-open_landx50.
        ENDIF.
      WHEN 'N'.
        MOVE: wa_akkb-banka TO scr_bank-nego_banka.
        CLEAR wa_country.
        READ TABLE it_country INTO wa_country WITH KEY land1 = wa_akkb-banks.
        IF sy-subrc = 0 AND wa_country-landx50 IS NOT INITIAL.
          MOVE: wa_country-landx50 TO scr_bank-nego_landx50.
        ENDIF.
      WHEN 'B'.
        MOVE: wa_akkb-banka TO scr_bank-conf_banka.
        CLEAR wa_country.
        READ TABLE it_country INTO wa_country WITH KEY land1 = wa_akkb-banks.
        IF sy-subrc = 0 AND wa_country-landx50 IS NOT INITIAL.
          MOVE: wa_country-landx50 TO scr_bank-conf_landx50.
        ENDIF.
      WHEN 'A'.
        MOVE: wa_akkb-banka TO scr_bank-noti_banka.
        CLEAR wa_country.
        READ TABLE it_country INTO wa_country WITH KEY land1 = wa_akkb-banks.
        IF sy-subrc = 0 AND wa_country-landx50 IS NOT INITIAL.
          MOVE: wa_country-landx50 TO scr_bank-noti_landx50.
        ENDIF.
      WHEN 'U'.
        MOVE: wa_akkb-banka TO scr_bank-inst_banka.
        CLEAR wa_country.
        READ TABLE it_country INTO wa_country WITH KEY land1 = wa_akkb-banks.
        IF sy-subrc = 0 AND wa_country-landx50 IS NOT INITIAL.
          MOVE: wa_country-landx50 TO scr_bank-inst_landx50.
        ENDIF.
    ENDCASE.

  ENDLOOP.

      "+ BOC added by Rajesh_Rathod on 04.12.2023
    IF ZADVMUTH1-MODBDATE is INITIAL.

     select SINGLE MODBDATE from ZADVMUTH1 INTO ZADVMUTH1-MODBDATE WHERE  vbeln = zadvmuth-vbeln
          and  MODBDATE NE '00000000'.
*                                                                    and    ZLITY = 'DBK'.
        ENDIF.

*        BREAK-POINT.
   "+ EOC added by Rajesh_Rathod on 04.12.2023


ENDMODULE.                 " STATUS_0110_3002  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  CALC_TOT  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE calc_tot OUTPUT.

  data : v_del TYPE likp-vbeln,
         v1 TYPE ZDELI-ZFPGW,
         v2 TYPE ZDELI-ZFPGW,
         v3 TYPE ZDELI-ZFPGW,
         v4 TYPE ZDELI-ZFPGW.

  CLEAR: wa_advitm.
*         zadvmuth-ntgew,
*         zadvmuth-brgew,
*         zadvmuth-nntgew,
*         zadvmuth-rtgew,
*         zadvmuth-volum.
  DATA : v_ntw TYPE zadvmuth-ntgew,
         v_brw TYPE zadvmuth-brgew,
         v_nntw TYPE zadvmuth-nntgew,
         v_rtw  TYPE zadvmuth-rtgew,
         v_volum TYPE zadvmuth-volum,
         v_voleh TYPE zadvmuth-voleh.
  CLEAR : v_ntw, v_brw, v_nntw, v_rtw, v_volum, v_voleh.


********************************************added on 04.02.2014
*BREAK pmg-bp.
if ZADVMUTH-NTGEW is INITIAL.
 SELECT SINGLE vgbel FROM vbrp INTO v_vgbel WHERE vbeln = zadvmuth-vbeln.

   SELECT sum( ZTW )
          sum( ZNW )
          sum( ZFPGW )

     INTO (v1, v2 , v3 ) FROM zdeli WHERE vbeln = v_vgbel.

ZADVMUTH-NTGEW = v2 . "" net weight
ZADVMUTH-BRGEW = v3. "" gross weight

v4 = v3 - v2.
ZADVMUTH-NNTGEW = v4. "" tare weight
endif.

"+ BOC added by Rajesh_rathod on 09/10/23
* SELECT SINGLE * from zadvmuth INTO zadvmuth WHERE vbeln =  zadvmuth-vbeln.

*****************************************end added

*** Commented On 17/01/2011. Required Manual Entries.
*  LOOP AT i_advitm INTO wa_advitm.
*    v_ntw =  v_ntw + wa_advitm-ntgew.
*    v_brw =  v_brw + wa_advitm-brgew.
*    v_nntw = v_nntw + wa_advitm-tarwt.
*    v_rtw = v_rtw + wa_advitm-rtgew.
*    v_volum = v_volum + wa_advitm-volum.
*    v_voleh = wa_advitm-voleh.
*    CLEAR: wa_advitm.
*  ENDLOOP.
*** Ended

  IF v_ntw IS NOT INITIAL.
    zadvmuth-ntgew = v_ntw.
  ENDIF.
  IF v_brw IS NOT INITIAL.
    zadvmuth-brgew = v_brw.
  ENDIF.
  IF v_nntw IS NOT INITIAL.
    zadvmuth-nntgew = v_nntw.
  ENDIF.
  IF v_rtw IS NOT INITIAL.
    zadvmuth-rtgew = v_rtw.
  ENDIF.
  IF v_volum IS NOT INITIAL.
    zadvmuth-volum = v_volum.
  ENDIF.
  IF v_voleh IS NOT INITIAL.
    zadvmuth-voleh = v_voleh.
  ENDIF.



*--commented 15.01.2010 to avoid sort dum and net weight will be entered manually
*  zadvmuth-nntgew = zadvmuth-brgew - zadvmuth-ntgew.
ENDMODULE.                 " CALC_TOT  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  MOVE_DATA  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE move_data OUTPUT.
  WRITE wa_advitm-bill_price TO rate_dec5 CURRENCY f_waerk.
  WRITE wa_advitm-bill_value TO value_dec5 CURRENCY f_waerk.

ENDMODULE.                 " MOVE_DATA  OUTPUT
