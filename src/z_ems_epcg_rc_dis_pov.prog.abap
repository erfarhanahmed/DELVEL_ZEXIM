*&---------------------------------------------------------------------*
*&  Include           Z_EMS_EPCG_RC_CRE_POV                            *
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  port_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*{   DELETE         SBDK901589                                        1
*\MODULE port_help INPUT.
*\  SELECT *
*\    FROM zetport
*\    INTO CORRESPONDING FIELDS OF TABLE i_port.
*\
*\  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
*\    EXPORTING
*\      retfield        = 'ZPORT'
*\      dynpprog        = v_repid
*\      dynpnr          = v_dynum
*\      dynprofield     = 'ZEPCGH-ZPORT'
*\      window_title    = 'Ports'
*\      value_org       = 'S'
*\    TABLES
*\      value_tab       = i_port
*\    EXCEPTIONS
*\      parameter_error = 1
*\      no_values_found = 2
*\      OTHERS          = 3.
*\  IF sy-subrc <> 0.
*\    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*\            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
*\  ENDIF.
*\ENDMODULE.                 " port_help  INPUT
*}   DELETE
*&---------------------------------------------------------------------*
*&      Module  apno_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*{   DELETE         SBDK901589                                        1
*\MODULE apno_help INPUT.
*\  SELECT *
*\    FROM zepcgh
*\    INTO CORRESPONDING FIELDS OF TABLE i_apno.
*\
*\  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
*\    EXPORTING
*\      retfield        = 'ZAPNO'
*\      dynpprog        = v_repid
*\      dynpnr          = v_dynum
*\      dynprofield     = 'ZEPCGH-ZAPNO'
*\      window_title    = 'Application Numbers'
*\      value_org       = 'S'
*\    TABLES
*\      value_tab       = i_apno
*\    EXCEPTIONS
*\      parameter_error = 1
*\      no_values_found = 2
*\      OTHERS          = 3.
*\  IF sy-subrc <> 0.
*\    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*\            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
*\  ENDIF.
*\ENDMODULE.                 " apno_help  INPUT
*}   DELETE

*{   INSERT         SBDK901589                                        1
*&---------------------------------------------------------------------*
*&      Module  alno_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module alno_help input.
  CLEAR : IT_ALNO,
          IT_ALNO[].
  SELECT ZALNO
         ZLSDT
    FROM ZEPCGH
    INTO TABLE IT_ALNO.
  DELETE IT_ALNO WHERE ZALNO IS INITIAL.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZALNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZEPCGH-ZALNO'
      window_title    = 'Licence Numbers'
      value_org       = 'S'
    TABLES
      value_tab       = it_alno[]
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

endmodule.                 " alno_help  INPUT

*}   INSERT
