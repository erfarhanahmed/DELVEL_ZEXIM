*&---------------------------------------------------------------------*
*&  Include           Z_EMS_EPCG_RC_CRE_POV                            *
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  port_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module port_help input.
  SELECT *
    FROM zetport
    INTO CORRESPONDING FIELDS OF TABLE i_port.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZPORT'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZEPCGH-ZPORT'
      window_title    = 'Ports'
      value_org       = 'S'
    TABLES
      value_tab       = i_port
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
endmodule.                 " port_help  INPUT
