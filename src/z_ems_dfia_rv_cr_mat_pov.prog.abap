*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_RV_CR_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  file_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE file_help INPUT.
  SELECT zflno
         zfldt
         maktx
         fkimg
    FROM zadvmh
    INTO CORRESPONDING FIELDS OF TABLE i_zflno
   WHERE bukrs EQ v_bukrs
     AND zflno NE ' '
     and zlity eq 'DFIA'.

  SELECT zflno
         zfldt
         maktx
    FROM zadvmrh
    INTO TABLE i_zflno1
   WHERE bukrs EQ v_bukrs
   and zlity eq 'DFIA'.
  LOOP AT i_zflno1 INTO wa_zflno1.
    READ TABLE i_zflno INTO wa_zflno WITH KEY
                            zflno = wa_zflno1-zflno.
    IF sy-subrc IS INITIAL.
      DELETE i_zflno INDEX sy-tabix.
    ENDIF.
  ENDLOOP.


  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZFLNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_ADVRH-ZFLNO'
      window_title    = 'File Numbers'
      value_org       = 'S'
    TABLES
      value_tab       = i_zflno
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
      dynprofield     = 'WA_ADVRH-ZSION'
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
