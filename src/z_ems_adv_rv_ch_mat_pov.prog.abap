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
     and zlity eq 'ADVL'
     AND ZALNO NE ' '.
*     AND ZRADAT EQ '00000000'.".IS NULL.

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
*&---------------------------------------------------------------------*
*&      Module  MATGRP_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE matgrp_help INPUT.
  SELECT matgrp
         matnr
         maktx
    FROM zmmast
    INTO TABLE i_matgrp.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'MATGRP'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_ADVH-MATGRP'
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

ENDMODULE.                 " MATGRP_HELP  INPUT
*&---------------------------------------------------------------------*
*&      Module  MATGRP1_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE matgrp1_help INPUT.
  SELECT matgrp
         matnr
         maktx
    FROM zmmast
    INTO TABLE i_matgrp.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'MATGRP'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_ADVI-MATGRP'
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

ENDMODULE.                 " MATGRP1_HELP  INPUT
