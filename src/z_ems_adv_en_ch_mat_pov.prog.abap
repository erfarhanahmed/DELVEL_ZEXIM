*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_AP_CH_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  APNO_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE apno_help INPUT.

**  SELECT zapno
**  FROM zadvmh
**  INTO CORRESPONDING FIELDS OF TABLE i_apno
** WHERE bukrs = v_bukrs
**   AND ZTYPE = 'E'.
** IF sy-subrc IS INITIAL.
    SELECT zalno
         zapno
         zdate
         maktx
         fkimg
    FROM zadveh
    INTO TABLE i_alno
*     FOR ALL ENTRIES IN i_apno
   WHERE bukrs EQ v_bukrs
   and zlity eq 'ADVL'.
*     AND zapno = i_apno-zapno.
* ENDIF.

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
*&      Module  bukrs_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module bukrs_help input.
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

endmodule.                 " bukrs_help  INPUT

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
*&      Module  already_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module already_chk input.
IF NOT wa_zadvmrh-zalno IS INITIAL.
  SELECT SINGLE ztype
           FROM zadvmrh
           INTO v_ztype
    WHERE zalno = wa_zadvmrh-zalno
      and zlity eq 'ADVL'
      AND ztype = 'E'.

  IF NOT v_ztype IS INITIAL.
     MESSAGE E048(zems) WITH wa_zadvmrh-zalno.
  ENDIF.
ENDIF.
endmodule.                 " already_chk  INPUT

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
