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
         zbfob
    FROM zadvmuth
    INTO CORRESPONDING FIELDS OF TABLE i_vbeln
   WHERE zlity = 'DEPB'.

  SELECT vbeln
          maktx
          fkimg
          meins
          zbfob
     FROM zdepbapi
     INTO CORRESPONDING FIELDS OF TABLE i_vbeln1.

  LOOP AT i_vbeln1 INTO wa_vbeln1.
    READ TABLE i_vbeln INTO wa_vbeln WITH KEY vbeln = wa_vbeln1-vbeln.
    IF sy-subrc IS INITIAL.
      DELETE i_vbeln index sy-tabix.
    ENDIF.
  ENDLOOP.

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
