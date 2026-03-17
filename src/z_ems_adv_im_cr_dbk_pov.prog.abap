*&---------------------------------------------------------------------*
*&  Include           Z_EMS_ADV_IM_CR_DBK_POV
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  DOCUMENT_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE document_help INPUT.

  REFRESH : i_likp,
            i_doc_help,
            i_doc_help1,
            i_vbeln.
*--selecting the details of shiping notification document
*--from delivery tables both header and item details
  SELECT likp~vbeln
         likp~erdat
         lips~posnr
         lips~lfimg
         lips~vgbel
    INTO TABLE i_likp
    FROM likp AS likp
    JOIN lips AS lips
      ON likp~vbeln = lips~vbeln
   WHERE lfart EQ 'EL'.

*--selecting the shipping notification numbers for which
*--licence have already been assigned
  IF NOT i_likp IS INITIAL.
    SELECT vbeln
           zinboe
           posnr
           zrqty
      FROM zadvimi
      INTO TABLE i_doc_help
       FOR ALL ENTRIES IN i_likp
     WHERE vbeln EQ i_likp-vbeln.
  ENDIF.

*--looping to find out quantity that is already received and for
*--which licence already attached
  LOOP AT i_doc_help INTO wa_doc_help.
    MOVE wa_doc_help-vbeln TO wa_doc_help1-vbeln.
    MOVE wa_doc_help-posnr TO wa_doc_help1-posnr.
    MOVE wa_doc_help-zrqty TO wa_doc_help1-zrqty.
    COLLECT  wa_doc_help1 INTO i_doc_help1.
    CLEAR : wa_doc_help,
            wa_doc_help1.
  ENDLOOP.

*--looping to delete the i_likp and deleting the documents for
*--which licences have been attached for complete quantity
  LOOP AT i_likp INTO wa_likp.
    READ TABLE i_doc_help1 INTO wa_doc_help1 WITH KEY
                                             vbeln = wa_likp-vbeln
                                             posnr = wa_likp-posnr.
    IF sy-subrc IS INITIAL.
      IF wa_doc_help1-zrqty EQ wa_likp-lfimg.
        DELETE i_likp.
        CLEAR :  wa_doc_help1,
                 wa_likp.
        CONTINUE.
      ELSE.
        MOVE wa_likp-vbeln TO wa_vbeln-vbeln.
        MOVE wa_likp-erdat TO wa_vbeln-erdat.
        MOVE wa_likp-vgbel TO wa_vbeln-vgbel.
        COLLECT wa_vbeln INTO i_vbeln.
        CLEAR : wa_vbeln,
                wa_likp,
                wa_doc_help1.
        CONTINUE.
      ENDIF.
    ELSE.
      MOVE wa_likp-vbeln TO wa_vbeln-vbeln.
      MOVE wa_likp-erdat TO wa_vbeln-erdat.
      MOVE wa_likp-vgbel TO wa_vbeln-vgbel.
      COLLECT wa_vbeln INTO i_vbeln.
      CLEAR : wa_vbeln,
              wa_likp,
              wa_doc_help1.
      CONTINUE.
    ENDIF.
  ENDLOOP.

  SELECT ebeln
         aedat
    FROM ekko
    INTO TABLE i_ekko
     FOR ALL ENTRIES IN i_vbeln
   WHERE ebeln = i_vbeln-vgbel.
  IF sy-subrc IS INITIAL.
    LOOP AT i_vbeln INTO wa_vbeln.
      READ TABLE i_ekko INTO wa_ekko WITH KEY ebeln = wa_vbeln-vgbel.
      IF sy-subrc IS INITIAL.
        MOVE wa_ekko-aedat TO wa_vbeln-aedat.
        MODIFY i_vbeln FROM wa_vbeln INDEX sy-tabix.
      ENDIF.
      CLEAR : wa_vbeln,
              wa_ekko.
    ENDLOOP.
  ENDIF.
  CHECK sy-subrc IS INITIAL.
  v_dynum = sy-dynnr.
*--function module to display f4 help for billing documents
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'VBELN'
      dynpprog        = sy-repid
      dynpnr          = sy-dynnr
      dynprofield     = 'ZADVDDB-VBELN'
      window_title    = 'Inbound Delivery Documents'(018)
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


ENDMODULE.                 " DOCUMENT_HELP  INPUT
