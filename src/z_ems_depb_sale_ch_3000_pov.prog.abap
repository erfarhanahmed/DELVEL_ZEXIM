*----------------------------------------------------------------------*
***INCLUDE Z_EMS_DEPB_AP_CT_3000_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  document_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
***MODULE document_help INPUT.
***
***  SELECT vbeln
***         maktx
***         fkimg
***         meins
***         netwr
***    FROM zadvmuth
***    INTO CORRESPONDING FIELDS OF TABLE i_vbeln
***   WHERE zlity = 'DEPB'
***     AND bukrs EQ v_bukrs.
***
***
***  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
***    EXPORTING
***      retfield        = 'VBELN'
***      dynpprog        = v_repid
***      dynpnr          = v_dynum
***      dynprofield     = 'ZDBTAB-VBELN'
***      window_title    = 'Billing Documents Numbers'
***      value_org       = 'S'
***    TABLES
***      value_tab       = i_vbeln
***    EXCEPTIONS
***      parameter_error = 1
***      no_values_found = 2
***      OTHERS          = 3.
***  IF sy-subrc <> 0.
***    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
***            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
***  ENDIF.
***
***
***ENDMODULE.                 " document_help  INPUT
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
    FROM zdepbrvh
    INTO TABLE i_alno
   WHERE bukrs EQ v_bukrs
     AND zsold EQ 'X'.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZALNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZDEPBRVH-ZALNO'
      window_title    = 'DEPB Licence Number'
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
