*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CH_MAT1_3002_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  update_matdesc  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_matdesc INPUT.
  zinvdet-value = zinvdet-rate * zinvdet-fkimg.
  MODIFY i_invdet FROM zinvdet INDEX zinvtab-current_line.
ENDMODULE.                 " update_matdesc  INPUT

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
*&      Module  DO_PAI  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE do_pai INPUT.
  DATA : v_temp TYPE c.
  IF rad1 = 'X'.
    zadvmuth-zpsel = 'D'.
  ELSEIF rad2 = 'X'.
    zadvmuth-zpsel = 'C'.
  ELSEIF rad3 = 'X'.
    zadvmuth-zpsel = 'T'.
  ENDIF.

  LOOP AT i_advitm INTO wa_advitm.
    IF wa_advitm-alt_value IS NOT INITIAL.
      v_modinvamt = v_modinvamt + wa_advitm-alt_value.
      v_temp = 'X'.
    ELSE.
      v_modinvamt = v_modinvamt + wa_advitm-bill_value.
    ENDIF.
  ENDLOOP.

  CLEAR zadvmuth1-modinvamt.
  IF v_temp = 'X'.
    zadvmuth1-modinvamt = v_modinvamt.
    CLEAR v_temp.
  ENDIF.
  CLEAR v_modinvamt.
ENDMODULE.                 " DO_PAI  INPUT
*&---------------------------------------------------------------------*
*&      Module  MODIFY_TC  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE modify_tc INPUT.
  IF wa_advitm-vbeln IS NOT INITIAL AND wa_advitm-posnr IS NOT INITIAL.
    wa_advitm-tarwt = wa_advitm-brgew - wa_advitm-ntgew.
    wa_advitm-alt_value = wa_advitm-alt_price * wa_advitm-fkimg.
    MODIFY i_advitm FROM wa_advitm INDEX zinvtab-current_line.
  ENDIF.

ENDMODULE.                 " MODIFY_TC  INPUT
*&---------------------------------------------------------------------*
*&      Module  CHECK_WT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_wt INPUT.
  IF wa_advitm-vbeln IS NOT INITIAL AND wa_advitm-posnr IS NOT INITIAL.
    IF wa_advitm-brgew IS NOT INITIAL AND wa_advitm-ntgew IS INITIAL.
      MESSAGE 'Enter Net Weight' TYPE 'E'.
    ENDIF.
    IF wa_advitm-brgew IS INITIAL AND wa_advitm-ntgew IS NOT INITIAL.
      MESSAGE 'Enter Gross Weight' TYPE 'E'.
    ENDIF.
    IF wa_advitm-brgew IS NOT INITIAL AND wa_advitm-ntgew IS NOT INITIAL.
      IF ( wa_advitm-brgew GE wa_advitm-ntgew ).
        wa_advitm-tarwt = wa_advitm-brgew - wa_advitm-ntgew.
      ELSE.
        MESSAGE 'Gross Weight is lesser than Net Weight' TYPE 'E'.
      ENDIF.
    ENDIF.
  ENDIF.

ENDMODULE.                 " CHECK_WT  INPUT
*&---------------------------------------------------------------------*
*&      Module  MOVE_DATA_BACK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE move_data_back INPUT.
  MOVE: rate_dec5 TO wa_advitm-bill_price,
        value_dec5 TO wa_advitm-bill_value.
ENDMODULE.                 " MOVE_DATA_BACK  INPUT
*&---------------------------------------------------------------------*
*&      Module  check_fetch_lc  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_fetch_lc INPUT.
  DATA: temp_kunnr TYPE kunnr.


  SELECT SINGLE kunag FROM vbrk INTO temp_kunnr
         WHERE vbeln = zadvmuth-vbeln.

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = zadvmuth1-fdnum
    IMPORTING
      output = zadvmuth1-fdnum.


  SELECT SINGLE lcnum
                axdat
                aidat
                wrtak
               waers

         FROM akkp
         INTO wa_akkp
         WHERE lcnum = zadvmuth1-fdnum
         AND kunnr = temp_kunnr.


  IF sy-subrc NE 0.
    MESSAGE 'Check LC number' TYPE 'E'.
  ELSE.
    SELECT SINGLE baanr
           FROM akkb
           INTO zadvmuth1-lcno
           WHERE lcnum = zadvmuth1-fdnum.

    zadvmuth1-lcvdt = wa_akkp-axdat+0(8).
    zadvmuth1-lcodt = wa_akkp-aidat+0(8).
    PERFORM get_lc_details.
  ENDIF.

ENDMODULE.                 " check_fetch_lc  INPUT
*&---------------------------------------------------------------------*
*&      Form  get_lc_details
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_lc_details .
  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = zadvmuth1-fdnum
    IMPORTING
      output = zadvmuth1-fdnum.

** Getting LC VALID DATE & Documents.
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
