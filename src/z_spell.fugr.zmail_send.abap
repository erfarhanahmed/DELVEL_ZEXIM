FUNCTION zmail_send.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(EBELN) LIKE  NAST-OBJKY
*"----------------------------------------------------------------------

  .TABLES:nast,
           lfa1,
           ekko.
*---Internal Table declarations
  DATA: i_otf       TYPE itcoo OCCURS 0       WITH HEADER LINE,
        i_tline     TYPE TABLE OF tline       WITH HEADER LINE,
        i_receivers TYPE TABLE OF somlreci1   WITH HEADER LINE,
        i_record    LIKE solisti1   OCCURS 0  WITH HEADER LINE,
*---Objects to send mail.
        i_objpack   LIKE sopcklsti1 OCCURS 0  WITH HEADER LINE,
        i_objtxt    LIKE solisti1   OCCURS 0  WITH HEADER LINE,
        i_objbin    LIKE solisti1   OCCURS 0  WITH HEADER LINE,
        i_reclist   LIKE somlreci1  OCCURS 0  WITH HEADER LINE,
*---Work Area declarations
        wa_objhead  TYPE soli_tab,
        w_ctrlop    TYPE ssfctrlop,
        w_compop    TYPE ssfcompop,
        w_return    TYPE ssfcrescl,
        wa_doc_chng TYPE sodocchgi1,
        w_data      TYPE sodocchgi1,
        wa_buffer   TYPE string, "To convert from 132 to 255
*--- Variables declarations


        v_form_name  TYPE rs38l_fnam,
        v_len_in     LIKE sood-objlen,
        v_len_out    LIKE sood-objlen,
        v_len_outn   TYPE i,
        v_lines_txt  TYPE i,
        v_lines_bin  TYPE i,
        v_ebeln      TYPE ekko-ebeln.


  DATA:BEGIN OF i_adr6 OCCURS 0,
       addrnumber LIKE adr6-addrnumber,
       consnumber LIKE adr6-consnumber,
       smtp_addr  LIKE adr6-smtp_addr,
       END OF i_adr6.



  v_ebeln = ebeln.

  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname           = 'Z_MM_SSF_PO'
    IMPORTING
      fm_name            = v_form_name
    EXCEPTIONS
      no_form            = 1
      no_function_module = 2
      OTHERS             = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
    WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

  w_compop-tddest         = 'LP01'.
  w_ctrlop-device        = 'PRINTER'.
  w_ctrlop-getotf        = 'X'.
  w_ctrlop-no_dialog     = 'X'.
  w_compop-tdnoprev      = 'X'.


  CALL FUNCTION v_form_name
    EXPORTING
      control_parameters = w_ctrlop
      output_options     = w_compop
      user_settings      = ' '
      v_ebeln            = v_ebeln
    IMPORTING
      job_output_info    = w_return
    EXCEPTIONS
      formatting_error   = 1
      internal_error     = 2
      send_error         = 3
      user_canceled      = 4
      OTHERS             = 5.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
    WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

*  CALL FUNCTION v_form_name
*    EXPORTING
*      control_parameters = w_ctrlop
*      output_options     = w_compop
*      user_settings      = ' '
*
*    IMPORTING
*      job_output_info    = w_return
*    EXCEPTIONS
*      formatting_error   = 1
*      internal_error     = 2
*      send_error         = 3
*      user_canceled      = 4
*      OTHERS             = 5.
*  IF sy-subrc <> 0.
*    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*    WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
*  ENDIF.

  i_otf[] = w_return-otfdata[].

  CALL FUNCTION 'CONVERT_OTF'
    EXPORTING
      format                = 'PDF'
      max_linewidth         = 132
    IMPORTING
      bin_filesize          = v_len_in
    TABLES
      otf                   = i_otf
      lines                 = i_tline
    EXCEPTIONS
      err_max_linewidth     = 1
      err_format            = 2
      err_conv_not_possible = 3
      OTHERS                = 4.
  IF sy-subrc <> 0.
  ENDIF.

  LOOP AT i_tline.
    TRANSLATE i_tline USING '~'.
    CONCATENATE wa_buffer i_tline INTO wa_buffer.
  ENDLOOP.
  TRANSLATE wa_buffer USING '~'.
  DO.
    i_record = wa_buffer.
    APPEND i_record.
    SHIFT wa_buffer LEFT BY 255 PLACES.
    IF wa_buffer IS INITIAL.
      EXIT.
    ENDIF.
  ENDDO.
*---Attachment
  REFRESH:i_reclist,
          i_objtxt,
          i_objbin,
          i_objpack.

  CLEAR wa_objhead.

  i_objbin[] = i_record[].
*---Create Message Body Title and Description
  i_objtxt = 'PDF-Attachment Of PO!'.
  APPEND i_objtxt.

  DESCRIBE TABLE i_objtxt LINES v_lines_txt.

  READ TABLE i_objtxt INDEX v_lines_txt.
  DATA: v_str1 TYPE char12,
        v_str2 TYPE char50.

  CONCATENATE 'PO' '-' v_ebeln INTO v_str2 SEPARATED BY space.

  wa_doc_chng-obj_name   = 'smartform'.
  wa_doc_chng-expiry_dat = sy-datum + 10.
  wa_doc_chng-obj_descr  = v_str2.
  wa_doc_chng-sensitivty = 'F'.
  wa_doc_chng-doc_size   = v_lines_txt * 255.
*---Main Text
  CLEAR i_objpack-transf_bin.

  i_objpack-head_start = 1.
  i_objpack-head_num   = 0.
  i_objpack-body_start = 1.
  i_objpack-body_num   = v_lines_txt.
  i_objpack-doc_type   = 'RAW'.
  APPEND i_objpack.

*---Attachment (pdf-Attachment)

  i_objpack-transf_bin = 'X'.
  i_objpack-head_start = 1.
  i_objpack-head_num   = 0.
  i_objpack-body_start = 1.

  DESCRIBE TABLE i_objbin LINES v_lines_bin.

  READ TABLE i_objbin INDEX v_lines_bin.

  i_objpack-doc_size  = v_lines_bin * 255 .
  i_objpack-body_num  = v_lines_bin.
  i_objpack-doc_type  = 'PDF'.
  i_objpack-obj_name  = 'smart'.
  i_objpack-obj_descr = 'PO'.
  APPEND i_objpack.

  SELECT SINGLE * FROM ekko WHERE ebeln = v_ebeln.
  SELECT SINGLE * FROM lfa1 WHERE lifnr = ekko-lifnr.
*---Getting the Multiple MAIL ID'S in this Vendor
  SELECT addrnumber
         consnumber
         smtp_addr
         FROM adr6 INTO TABLE i_adr6
         WHERE addrnumber = lfa1-adrnr
         AND   flg_nouse  = space.
*---Adding the Multiple mail id into Receiptant list
  LOOP AT i_adr6.

    i_reclist-receiver = i_adr6-smtp_addr.
    i_reclist-rec_type = 'U'.

    APPEND i_reclist.
    CLEAR: i_reclist,i_adr6.

  ENDLOOP.

  CALL FUNCTION 'SO_NEW_DOCUMENT_ATT_SEND_API1'
    EXPORTING
      document_data              = wa_doc_chng
      put_in_outbox              = 'X'
      commit_work                = 'X'
    TABLES
      packing_list               = i_objpack
      object_header              = wa_objhead
      contents_bin               = i_objbin
      contents_txt               = i_objtxt
      receivers                  = i_reclist
    EXCEPTIONS
      too_many_receivers         = 1
      document_not_sent          = 2
      document_type_not_exist    = 3
      operation_no_authorization = 4
      parameter_error            = 5
      x_error                    = 6
      enqueue_error              = 7
      OTHERS                     = 8.



ENDFUNCTION.
