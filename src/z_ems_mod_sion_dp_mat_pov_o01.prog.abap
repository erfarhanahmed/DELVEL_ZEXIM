*&---------------------------------------------------------------------*
*&  Include           Z_EMS_MOD_SION_DP_MAT_POV_O01
*&---------------------------------------------------------------------*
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
    WHERE bukrs EQ wa_sion-bukrs.
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'MATGRP'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_SION-MATGRP'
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
*&      Module  MATGRP1-HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE matgrp1-help INPUT.
  SELECT matgrp
         zdesc
    FROM zmgrp
    INTO TABLE i_matgrp
    WHERE bukrs EQ wa_sion-bukrs.
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'MATGRP'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_SIONI-MATGRP'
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


ENDMODULE.                 " MATGRP1-HELP  INPUT
*&---------------------------------------------------------------------*
*&      Module  SION_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE sion_help INPUT.
  DATA lt_dynpfields TYPE TABLE OF dynpread WITH HEADER LINE.

  lt_dynpfields-fieldname = 'WA_SION-BUKRS'.
  APPEND lt_dynpfields.
  CLEAR lt_dynpfields.

*function module to read values entered in the screen before any PAI
  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
      dyname               = 'Z_EMS_MOD_SION_DP_MAT'
      dynumb               = '3000'
    TABLES
      dynpfields           = lt_dynpfields
    EXCEPTIONS
      invalid_abapworkarea = 1
      invalid_dynprofield  = 2
      invalid_dynproname   = 3
      invalid_dynpronummer = 4
      invalid_request      = 5
      no_fielddescription  = 6
      invalid_parameter    = 7
      undefind_error       = 8
      double_conversion    = 9
      stepl_not_found      = 10
      OTHERS               = 11.
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

  READ TABLE lt_dynpfields WITH KEY fieldname = 'WA_SION-BUKRS'.
  IF sy-subrc EQ 0.
    MOVE lt_dynpfields-fieldvalue TO wa_sion-bukrs.
  ENDIF.
******************end of red dymp


  IF sy-tcode EQ 'ZSNDP'.

*    DATA lt_dynpfields TYPE TABLE OF DYNPREAD WITH HEADER LINE.

    lt_dynpfields-fieldname = 'WA_SION-BUKRS'.
    APPEND lt_dynpfields.
    CLEAR lt_dynpfields.

*function module to read values entered in the screen before any PAI
    CALL FUNCTION 'DYNP_VALUES_READ'
      EXPORTING
        dyname               = 'Z_EMS_MOD_SION_CR_MAT'
        dynumb               = '3000'
      TABLES
        dynpfields           = lt_dynpfields
      EXCEPTIONS
        invalid_abapworkarea = 1
        invalid_dynprofield  = 2
        invalid_dynproname   = 3
        invalid_dynpronummer = 4
        invalid_request      = 5
        no_fielddescription  = 6
        invalid_parameter    = 7
        undefind_error       = 8
        double_conversion    = 9
        stepl_not_found      = 10
        OTHERS               = 11.
    IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.

    READ TABLE lt_dynpfields WITH KEY fieldname = 'WA_SION-BUKRS'.
    IF sy-subrc EQ 0.
      MOVE lt_dynpfields-fieldvalue TO wa_sion-bukrs.
    ENDIF.
******************end of red dymp

    SELECT *
      FROM zsionh
      INTO CORRESPONDING FIELDS OF TABLE i_sion
      WHERE bukrs EQ wa_sion-bukrs.

    CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
      EXPORTING
        retfield        = 'ZSION'
        dynpprog        = v_repid
        dynpnr          = v_dynum
        dynprofield     = 'WA_SION-ZSION'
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

  ENDIF.
ENDMODULE.                 " SION_HELP  INPUT
