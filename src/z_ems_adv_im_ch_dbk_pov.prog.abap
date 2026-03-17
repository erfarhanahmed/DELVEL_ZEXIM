*&---------------------------------------------------------------------*
*&  Include           Z_EMS_ADV_IM_CH_DBK_POV
*&---------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*&      Module  DOCUMENT_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE document_help INPUT.

  SELECT zinboe
         ebeln
         vbeln
         zdbkno
         FROM zadvddb
         INTO TABLE i_zadv.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'VBELN'
      dynpprog        = sy-repid
      dynpnr          = sy-dynnr
      dynprofield     = 'ZADVDDB-VBELN'
      window_title    = 'Inbound Delivery Documents'(018)
      value_org       = 'S'
    TABLES
      value_tab       = i_zadv
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.



ENDMODULE.                 " DOCUMENT_HELP  INPUT
