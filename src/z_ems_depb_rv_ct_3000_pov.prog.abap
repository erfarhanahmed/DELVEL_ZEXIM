*----------------------------------------------------------------------*
***INCLUDE Z_EMS_DEPB_AP_CT_3000_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  document_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE document_help INPUT.

  SELECT vbeln
         maktx
         fkimg
         meins
         netwr
    FROM zadvmuth
    INTO CORRESPONDING FIELDS OF TABLE i_vbeln
   WHERE zlity = 'DEPB'
     AND bukrs EQ v_bukrs.


  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'VBELN'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZDBTAB-VBELN'
      window_title    = 'Billing Documents Numbers'
      value_org       = 'S'
    TABLES
      value_tab       = i_vbeln
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.


ENDMODULE.                 " document_help  INPUT
*&---------------------------------------------------------------------*
*&      Module  FILE_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE file_help INPUT.
*--getting the file numbers from application table
  SELECT zflno
         zfldt
         zdpent
    FROM zdepbaph
    INTO TABLE i_flno
   WHERE zflno NE ' '
     AND bukrs EQ v_bukrs.

*--getting the file details from licence receive date
  SELECT zflno
         zfldt
    FROM zdepbrvh
    INTO TABLE i_flno1
   WHERE bukrs EQ v_bukrs.

  LOOP AT i_flno1 INTO wa_flno1.
    READ TABLE i_flno INTO wa_flno WITH KEY zflno = wa_flno1-zflno.
    IF sy-subrc IS INITIAL.
      DELETE i_flno INDEX sy-tabix.
    ENDIF.
    CLEAR : wa_flno1,
            wa_flno.
  ENDLOOP.



  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZFLNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZDEPBRVH-VBELN'
      window_title    = 'DEPB File Number'
      value_org       = 'S'
    TABLES
      value_tab       = i_flno
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.



ENDMODULE.                 " FILE_HELP  INPUT
