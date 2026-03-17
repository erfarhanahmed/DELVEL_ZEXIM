*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_RV_CR_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  licno_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE licno_help INPUT.
  SELECT zalno
         zlsdt
         maktx
         fkimg
    FROM zadvmrh
    INTO TABLE i_licno
   WHERE bukrs EQ v_bukrs
     and zlity eq 'DFIA'
     AND ZALNO NE ' '
     AND ZRADAT IS NOT NULL.


  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZALNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_ADVRH-ZALNO'
      window_title    = 'Licences Received'
      value_org       = 'S'
    TABLES
      value_tab       = i_licno
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.


ENDMODULE.                 " licno_help  INPUT
*&---------------------------------------------------------------------*
*&      Module  sion_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE sion_help INPUT.
  SELECT zsion
         maktx
    FROM zsionh
    INTO CORRESPONDING FIELDS OF TABLE i_sion.
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZSION'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_ADVH-ZSION'
      window_title    = 'Sion Numbers'
      value_org       = 'S'
    TABLES
      value_tab       = i_sion
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDMODULE.                 " sion_help  INPUT
