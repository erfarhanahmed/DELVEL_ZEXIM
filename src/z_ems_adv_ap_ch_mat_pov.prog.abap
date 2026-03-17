*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_AP_CH_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  APNO_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE apno_help INPUT.
  SELECT zapno
         zdate
         maktx
         fkimg
    FROM zadvmh
    INTO TABLE i_apno
   WHERE bukrs EQ v_bukrs
   AND zlity EQ 'ADVL'.
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZAPNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_ADVH-ZAPNO'
      window_title    = 'Applications'
      value_org       = 'S'
    TABLES
      value_tab       = i_apno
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
*&      Module  sion_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE sion_help INPUT.
  SELECT zsion
         matnr
         maktx
    FROM zsionh
    INTO CORRESPONDING FIELDS OF TABLE i_sion
*-- Added by Ramchander Rao.K to Filter based on Company Code on
*-- 08/01/2011
    WHERE bukrs = v_bukrs.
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
*&      Module  matgrp_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE matgrp_help INPUT.
  SELECT matgrp
         zdesc
    FROM zmgrp
    INTO TABLE i_matgrp
*-- Added by Ramchander Rao.K to filter based on Company Code
*-- On 08/01/2011
    WHERE bukrs = v_bukrs.
  .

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

ENDMODULE.                 " matgrp_help  INPUT
*&---------------------------------------------------------------------*
*&      Module  matgrpi_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE matgrpi_help INPUT.
  SELECT matgrp
         zdesc
    FROM zmgrp
    INTO TABLE i_matgrp
*-- Added by Ramchander Rao.K to filter based on Company Code
*-- On 08/01/2011
     WHERE bukrs = v_bukrs.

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

ENDMODULE.                 " matgrpi_help  INPUT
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
