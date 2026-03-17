*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_RV_CR_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  file_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE file_help INPUT.
  SELECT DISTINCT zAlno
    FROM zadlr
    INTO CORRESPONDING FIELDS OF TABLE i_zAlno
   WHERE bukrs EQ v_bukrs
     AND zAlno NE ' '.
  IF i_zalno IS NOT INITIAL.
     SELECT zalno
            zflno
            zfldt
            zexdat
            maktx
            fkimg
       FROM zadvmrh
       INTO CORRESPONDING FIELDS OF TABLE i_help
        FOR ALL ENTRIES IN i_zalno
      WHERE zalno = i_zalno-zalno
      and zlity eq 'DFIA'.
  ENDIF.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZALNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_ADVRH-ZALNO'
      window_title    = 'License Number'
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


ENDMODULE.                 " file_help  INPUT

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
