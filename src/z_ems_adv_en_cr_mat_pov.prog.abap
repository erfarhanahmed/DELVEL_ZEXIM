*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_AP_CH_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  APNO_HELP  INPUT
*&---------------------------------------------------------------------*
MODULE apno_help INPUT.

  SELECT zalno
    FROM zadveh
    INTO TABLE i_del
   WHERE bukrs = v_bukrs.

  SELECT zAlno
         zflno
         zfldt
         zexdat
         maktx
         fkimg
         zradat
    FROM zadvmrh
    INTO CORRESPONDING FIELDS OF TABLE i_Alno
   WHERE zAlno NE SPACE
     AND bukrs EQ v_bukrs
     and zlity eq 'ADVL'.

  LOOP AT i_alno INTO wa_alno.
    DELETE I_ALNO WHERE ZRADAT NE '00000000'.
  ENDLOOP.

  LOOP AT i_alno INTO wa_alno.
     READ TABLE i_del INTO wa_del WITH KEY zalno = wa_alno-zalno.
     IF sy-subrc IS INITIAL.
        DELETE i_alno.
     ENDIF.
  ENDLOOP.

  LOOP AT i_alno INTO wa_alno.
    MOVE-CORRESPONDING wa_alno TO wa_help.
    APPEND wa_help TO i_help.
    CLEAR : wa_alno,
            wa_help.
  ENDLOOP.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZALNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_ZADVMRH-ZALNO'
      window_title    = 'Applications'
      value_org       = 'S'
    TABLES
      value_tab       = i_help
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
  free : i_help.
ENDMODULE.                 " APNO_HELP  INPUT
*&---------------------------------------------------------------------*
*&      Module  company_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module company_help input.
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
endmodule.                 " company_help  INPUT
*&---------------------------------------------------------------------*
*&      Module  licence_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module licence_chk input.
SELECT SINGLE zalno
           FROM ZADVMRH
           INTO v_zalno
          WHERE zalno EQ wa_zadvmrh-zalno
          and zlity eq 'ADVL'.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037(zems) WITH WA_ZADVMRH-ZALNO
    'Licence No does not Exist'.
  ENDIF.
endmodule.                 " licence_chk  INPUT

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
module fkimg_chk input.
SELECT SINGLE zapno
              fkimg
         FROM ZADVMRH
         INTO (v_zapno , v_fkimg)
        WHERE zalno EQ wa_zadvmrh-zalno
        and zlity eq 'ADVL'.

IF  WA_ADVH-FKIMG LE v_fkimg.
   CLEAR v_zapno.
   CLEAR v_fkimg.
   MESSAGE e037(zems) WITH wa_advh-fkimg
    'Enhanced quantity should be Greater than Original Quantity'.
ENDIF.
endmodule.                 " fkimg_chk  INPUT
