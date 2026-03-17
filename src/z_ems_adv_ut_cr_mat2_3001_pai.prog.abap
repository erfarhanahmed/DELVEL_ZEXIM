*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT2_3001_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  get_desc2  INPUT
*&---------------------------------------------------------------------*
MODULE get_desc2 INPUT.
  IF NOT zadvmuth-zsland1 IS INITIAL.
*  -- validation land
    READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zsland1.
    IF sy-subrc EQ 0.
      MOVE wa_land-landx TO v_landl2.
    ELSE.
      CLEAR v_landl2.
      MESSAGE e001(zems_msg).
    ENDIF.
  ENDIF.

*--validationg region
  IF zadvmuth-zsland1 IS NOT INITIAL AND
     zadvmuth-zsregio IS NOT INITIAL.

    READ TABLE i_region INTO wa_region
            WITH KEY  land1 = zadvmuth-zsland1
                      bland = zadvmuth-zsregio.

    IF sy-subrc EQ 0.
      MOVE wa_region-bezei TO v_landl1.
    ELSE.
      CLEAR v_landl1.
      MESSAGE e001(zems_msg).
    ENDIF.
  ENDIF.

ENDMODULE.                 " get_desc2  INPUT
*&---------------------------------------------------------------------*
*&      Module  get_desc4  INPUT
*&---------------------------------------------------------------------*
MODULE get_desc4 INPUT.
  IF NOT zadvmuth-zbland1 IS INITIAL.
*--validationg Country
    READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zbland1.
    IF sy-subrc EQ 0.
      MOVE wa_land-landx TO v_landl4.
    ELSE.
      CLEAR v_landl4.
      MESSAGE e001(zems_msg).
    ENDIF.
  ENDIF.

*--validating region
  IF zadvmuth-zbland1 IS NOT INITIAL AND
     zadvmuth-zbregio IS NOT INITIAL.

    READ TABLE i_region INTO wa_region
            WITH KEY  land1 = zadvmuth-zbland1
                      bland = zadvmuth-zbregio.

    IF sy-subrc EQ 0.
      MOVE wa_region-bezei TO v_landl3.
    ELSE.
      CLEAR v_landl3.
      MESSAGE e001(zems_msg).
    ENDIF.
  ENDIF.
ENDMODULE.                 " get_desc4  INPUT
*&---------------------------------------------------------------------*
*&      Module  get_desc6  INPUT
*&---------------------------------------------------------------------*
MODULE get_desc6 INPUT.
  IF NOT zadvmuth-znland1 IS INITIAL.
*--validating country
    READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-znland1.
    IF sy-subrc EQ 0.
      MOVE wa_land-landx TO v_landl6.
    ELSE.
      CLEAR v_landl6.
      MESSAGE e001(zems_msg).
    ENDIF.
  ENDIF.
*  --validating region
  IF zadvmuth-znland1 IS NOT INITIAL AND
     zadvmuth-znregio IS NOT INITIAL.

    READ TABLE i_region INTO wa_region
            WITH KEY  land1 = zadvmuth-znland1
                      bland = zadvmuth-znregio.

    IF sy-subrc EQ 0.
      MOVE wa_region-bezei TO v_landl5.
    ELSE.
      CLEAR v_landl5.
      MESSAGE e001(zems_msg).
    ENDIF.

  ENDIF.

ENDMODULE.                 " get_desc6  INPUT
*&---------------------------------------------------------------------*
*&      Module  get_desc8  INPUT
*&---------------------------------------------------------------------*
MODULE get_desc8 INPUT.
  IF NOT zadvmuth-zcland1 IS INITIAL.
*--Validating country
    READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zcland1.
    IF sy-subrc EQ 0.
      MOVE wa_land-landx TO v_landl8.
    ELSE.
      CLEAR v_landl8.
      MESSAGE e001(zems_msg).
    ENDIF.
  ENDIF.

*--validating region
  IF zadvmuth-zcland1 IS NOT INITIAL AND
     zadvmuth-zcregio IS NOT INITIAL.

    READ TABLE i_region INTO wa_region
            WITH KEY  land1 = zadvmuth-zcland1
                      bland = zadvmuth-zcregio.

    IF sy-subrc EQ 0.
      MOVE wa_region-bezei TO v_landl7.
    ELSE.
      CLEAR v_landl7.
      MESSAGE e001(zems_msg).
    ENDIF.

  ENDIF.
ENDMODULE.                 " get_desc8  INPUT
*&---------------------------------------------------------------------*
*&      Module  get_desc10  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_desc10 INPUT.
  IF NOT zadvmuth-zaland1 IS INITIAL.
*--validating country
    READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zaland1.
    IF sy-subrc EQ 0.
      MOVE wa_land-landx TO v_landl10.
    ELSE.
      CLEAR v_landl10.
      MESSAGE e001(zems_msg).
    ENDIF.
  ENDIF.

*--validating region
  IF zadvmuth-zaland1 IS NOT INITIAL AND
     zadvmuth-zaregio IS NOT INITIAL.

    READ TABLE i_region INTO wa_region
            WITH KEY  land1 = zadvmuth-zaland1
                      bland = zadvmuth-zaregio.

    IF sy-subrc EQ 0.
      MOVE wa_region-bezei TO v_landl9.
    ELSE.
      CLEAR v_landl9.
      MESSAGE e001(zems_msg).
    ENDIF.
  ENDIF.
ENDMODULE.                    "get_desc10 INPUT

*&---------------------------------------------------------------------*
*&      Module  get_desc11  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_desc11 INPUT.
  IF NOT zadvmuth1-znbland1 IS INITIAL.
*--validating country
    READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth1-znbland1.
    IF sy-subrc EQ 0.
      MOVE wa_land-landx TO v_nblandl2.
    ELSE.
      CLEAR v_nblandl2.
      MESSAGE e001(zems_msg).
    ENDIF.
  ENDIF.

*--validating region
  IF zadvmuth1-znbland1 IS NOT INITIAL AND
     zadvmuth1-znbregio IS NOT INITIAL.

    READ TABLE i_region INTO wa_region
            WITH KEY  land1 = zadvmuth1-znbland1
                      bland = zadvmuth1-znbregio.

    IF sy-subrc EQ 0.
      MOVE wa_region-bezei TO v_nblandl1.
    ELSE.
      CLEAR v_nblandl1.
      MESSAGE e001(zems_msg).
    ENDIF.
  ENDIF.
ENDMODULE.                    "get_desc11 INPUT

*&---------------------------------------------------------------------*
*&      Module  get_desc12  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_desc12 INPUT.
  IF NOT zadvmuth1-zialand1 IS INITIAL.
*--validating country
    READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth1-zialand1.
    IF sy-subrc EQ 0.
      MOVE wa_land-landx TO v_ialandl2.
    ELSE.
      CLEAR v_ialandl2.
      MESSAGE e001(zems_msg).
    ENDIF.
  ENDIF.

*--validating region
  IF zadvmuth1-zialand1 IS NOT INITIAL AND
     zadvmuth1-ziaregio IS NOT INITIAL.

    READ TABLE i_region INTO wa_region
            WITH KEY  land1 = zadvmuth1-zialand1
                      bland = zadvmuth1-ziaregio.

    IF sy-subrc EQ 0.
      MOVE wa_region-bezei TO v_ialandl1.
    ELSE.
      CLEAR v_ialandl1.
      MESSAGE e001(zems_msg).
    ENDIF.
  ENDIF.
ENDMODULE.                    "get_desc12 INPUT
*&---------------------------------------------------------------------*
*&      Module  zshytyp_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE zshytyp_help INPUT.

*CLEAR : it_shiptyp.
* Added by Raghuveer.N on 12.12.2005
  REFRESH it_shiptyp1.
* End
  LOOP AT it_shiptyp INTO wa_shiptyp.
    MOVE :
*           wa_shiptyp-vsart TO it_shiptyp1-vsart,
           wa_shiptyp-bezei TO it_shiptyp1-bezei.
    APPEND it_shiptyp1.
    CLEAR it_shiptyp1.
  ENDLOOP.


  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'BEZEI'
      dynpprog        = sy-repid
      dynpnr          = sy-dynnr
      dynprofield     = 'ZADVMUTH1-MODEOFTR'
      window_title    = 'Shiping Type'
      value_org       = 'S'
    TABLES
      value_tab       = it_shiptyp1[]
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.


ENDMODULE.                 " zshytyp_help  INPUT
*&---------------------------------------------------------------------*
*&      Module  MANDT_CNAME  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE mandt_cname INPUT.
  IF zadvmuth-vbeln IS NOT INITIAL AND zadvmuth-zcname IS INITIAL.
    MESSAGE 'Enter Name. Field is mandatory' TYPE 'E'.
  ENDIF.
ENDMODULE.                 " MANDT_CNAME  INPUT
*&---------------------------------------------------------------------*
*&      Module  CHK_TOBANK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE chk_tobank INPUT.
*  IF zadvmuth-to_bank IS NOT INITIAL.
*    IF zadvmuth-zcname IS INITIAL
*    OR zadvmuth-zcadd1 IS INITIAL
*    OR zadvmuth-zcadd2 IS INITIAL
*    OR zadvmuth-zcadd3 IS INITIAL.
**      OR zadvmuth-zCTEL IS INITIAL
**      OR zadvmuth-zcFAX IS INITIAL
**      OR zadvmuth-zcSWIFT IS INITIAL
**      OR zadvmuth-zcATTN_PER IS INITIAL
*      MESSAGE 'Fill up the Bank Details' TYPE 'E'.
*    ENDIF.
*  ENDIF.
ENDMODULE.                 " CHK_TOBANK  INPUT
*&---------------------------------------------------------------------*
*&      Form  get_lc_details
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_lc_details .

** Getting LC VALID DATE & Documents.
  REFRESH it_akkd.
  SELECT lcnum
         exdkb
         edoaz
         edkaz
         INTO TABLE it_akkd
         FROM akkd
         WHERE lcnum = v_lcnum.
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
         WHERE a~lcnum = v_lcnum.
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

ENDFORM.                    " get_lc_details
*&---------------------------------------------------------------------*
*&      Module  CHECK_LIC_FMS  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_lic_fms INPUT.
  IF  zadvmuth-zlity = 'FMS'.
    IF NOT zadvmuth-zairdat IS INITIAL.
      SELECT *
      FROM zcnty
      INTO wa_zcnty
      UP TO 1 ROWS
      WHERE land1 = zadvmuth-zsland1
      AND datab <= zadvmuth-zairdat
      AND datbi >= zadvmuth-zairdat.
      ENDSELECT.
      IF NOT sy-subrc IS INITIAL.
        MESSAGE e076(zems) WITH zadvmuth-zsland1.
      ENDIF.

    ELSEIF zadvmuth-zbldat1 IS NOT INITIAL.
      SELECT *
      FROM zcnty
      INTO wa_zcnty
      UP TO 1 ROWS
      WHERE land1 = zadvmuth-zsland1
      AND datab <= zadvmuth-zbldat1
      AND datbi >= zadvmuth-zbldat1.
      ENDSELECT.
      IF NOT sy-subrc IS INITIAL.
        MESSAGE e076(zems) WITH zadvmuth-zsland1.
      ENDIF.
    ENDIF.
  ENDIF.

ENDMODULE.                 " CHECK_LIC_FMS  INPUT
