

*----------------------------------------------------------------------*
***INCLUDE Z_EMS_DEPB_AP_CT_3000_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  FILE_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE licence_help INPUT.
*--getting the file numbers from application table
  SELECT zalno
         zlsdt
         zexdat
         zfobrv
         zsold
    FROM zdepbrvh
    INTO TABLE i_alno1
   WHERE bukrs EQ v_bukrs
     and zlity eq 'FMS'.

  LOOP AT i_alno1 INTO wa_alno2.
    DELETE i_alno1 WHERE zsold = 'X'.
    CLEAR wa_alno2.
  ENDLOOP.

  LOOP AT i_alno1 INTO wa_alno2.
    MOVE-CORRESPONDING wa_alno2 TO wa_alno.
    APPEND wa_alno TO i_alno.
  ENDLOOP.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZALNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZDEPBRVH-ZALNO'
      window_title    = 'FMS Licence Number'
      value_org       = 'S'
    TABLES
      value_tab       = i_alno
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.



ENDMODULE.                 " FILE_HELP  INPUT
