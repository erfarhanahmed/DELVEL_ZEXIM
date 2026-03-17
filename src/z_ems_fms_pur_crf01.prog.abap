*----------------------------------------------------------------------*
***INCLUDE Z_EMS_DEPB_PUR_CR_3000_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  licence_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE licence_help INPUT.
*--getting the file numbers from application table
  SELECT zalno
         zlsdt
         zexdat
        zdepbamt
    FROM zdepbrvh
    INTO TABLE i_alno
   WHERE bukrs EQ v_bukrs
   and   zlity eq 'FMS'
   AND   zpurind = 'X'.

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

ENDMODULE.                 " licence_help  INPUT
