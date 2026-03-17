*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_AP_CR_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  sion_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE sion_help INPUT.
  SELECT zsion
         maktx
    FROM zsionh
    INTO CORRESPONDING FIELDS OF TABLE i_sion
*-- Added by Ramchander Rao.K to filter the SION numbers based on
*-- Company Codes
    where bukrs = V_BUKRS.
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
*&---------------------------------------------------------------------*
*&      Module  port_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE port_help INPUT.
  SELECT *
    FROM zetport
    INTO CORRESPONDING FIELDS OF TABLE i_port.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZPORT'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_ADVH-ZPORT'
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


ENDMODULE.                 " port_help  INPUT
*&---------------------------------------------------------------------*
*&      Module  MATGRP_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module MATGRP_HELP input.
select matgrp
       zdesc
  from zmgrp
  into table i_matgrp
  where bukrs = v_bukrs.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'MATGRP'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_ADVMH-MATGRP'
      window_title    = 'Material Groups'
      value_org       = 'S'
    TABLES
      value_tab       = i_matgrp
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.



endmodule.                 " MATGRP_HELP  INPUT
*&---------------------------------------------------------------------*
*&      Module  MATGRPI_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module MATGRPI_HELP input.
REFRESH I_MATGRP.
select matgrp
*       matnr
       zdesc
  from zmgrp
  into table i_matgrp
  where bukrs = v_bukrs.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'MATGRP'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_ADVMI-MATGRP'
      window_title    = 'Material Groups'
      value_org       = 'S'
    TABLES
      value_tab       = i_matgrp
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

endmodule.                 " MATGRPI_HELP  INPUT
