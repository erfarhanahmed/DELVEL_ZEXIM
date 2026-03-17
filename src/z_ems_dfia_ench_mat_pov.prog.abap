*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_AP_CH_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  APNO_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE apno_help INPUT.
  SELECT zalno
         zapno
         zdate
         maktx
         fkimg
    FROM zadvmrh
    INTO TABLE i_alno
   WHERE bukrs EQ v_bukrs
     AND zlity EQ 'DFIA'
     AND ztype EQ 'E'.
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZALNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_ZADVMRH-ZALNO'
      window_title    = 'Applications'
      value_org       = 'S'
    TABLES
      value_tab       = i_alno
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDMODULE.                 " APNO_HELP  INPUT
*&---------------------------------------------------------------------*
*&      Module  company_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE company_help INPUT.
  SELECT bukrs
      FROM zprofile
      INTO TABLE i_bukrs.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'V_BUKRS'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'V_BUKRS'
      window_title    = 'Company Profiles'
      value_org       = 'S'
    TABLES
      value_tab       = i_bukrs
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
ENDMODULE.                 " company_help  INPUT
*&---------------------------------------------------------------------*
*&      Module  licence_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE licence_chk INPUT.
  SELECT SINGLE zalno
             FROM zadvmrh
             INTO v_zalno
            WHERE zalno EQ wa_zadvmrh-zalno
            AND zlity EQ 'DFIA'.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037(zems) WITH wa_zadvmrh-zalno
    'Licence No does not Exist'.
  ENDIF.
ENDMODULE.                 " licence_chk  INPUT

*&---------------------------------------------------------------------*
*&      Module  bukrs_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE bukrs_chk INPUT.
  SELECT SINGLE bukrs
           FROM zprofile
           INTO v_bukrschk
          WHERE bukrs EQ v_bukrs.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037(zems) WITH v_bukrs
    'Company Code does not Exist'.
  ENDIF.
ENDMODULE.                 " bukrs_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  fkimg_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
***module fkimg_chk input.
***SELECT SINGLE zapno
***              fkimg
***           FROM ZADVMRH
***           INTO (v_zapno , v_fkimg)
***          WHERE zalno EQ wa_zadvmrh-zalno.
***
***IF  WA_ADVH-FKIMG LT v_fkimg.
***   CLEAR v_zapno.
***   CLEAR v_fkimg.
***   MESSAGE e037(zems) WITH wa_advh-fkimg
***    'Enhanced quantity should be Greater than Original Quantity'.
***ENDIF.
***endmodule.                 " fkimg_chk  INPUT
