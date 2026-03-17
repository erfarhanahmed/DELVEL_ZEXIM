*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_IM_CR_MAT_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  boe_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module boe_help input.
*--for f4 help on internal bill of entry number
SELECT ZINBOE
       VBELN
       EBELN
       ZEXBOE
  FROM ZADVIMH
  INTO TABLE I_ZINBOE.

**--function module to display f4 help for billing documents
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZINBOE'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZADVIMH-ZINBOE'
      window_title    = 'Internal Bill of Entry Numbers'(024)
      value_org       = 'S'(025)
    TABLES
      value_tab       = i_zinboe
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

endmodule.                 " boe_help  INPUT
