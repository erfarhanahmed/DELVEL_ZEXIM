*&---------------------------------------------------------------------*
*& Report  Z_FI_UPLOAD_ACC_DOCU_POST
*&
*&---------------------------------------------------------------------*&
**********Upload accounting document post data from Excel file**********
*&---------------------------------------------------------------------*
REPORT z_fi_upload_acc_docu_post.
*TYPES-pools
TYPE-POOLS:truxs.

*Types Decalaration
TYPES:BEGIN OF t_excel,
       bukrs TYPE bukrs,
       bldat TYPE bldat,
       budat TYPE budat,
       xblnr TYPE xblnr,
       waers TYPE waers,
       newbs TYPE newbs,
       umskz TYPE char10,
       newko TYPE newko,
       wrbtr TYPE wrbtr,
       kostl TYPE kostl,
       prctr TYPE prctr,
       zuonr TYPE dzuonr,
       sgtxt TYPE sgtxt,
       bktxt TYPE bktxt,
      END OF t_excel.

*Data Decalaration
DATA:it_excel     TYPE STANDARD TABLE OF t_excel,
     it_gl_item   TYPE STANDARD TABLE OF bapiacgl09,
     it_ven_item  TYPE STANDARD TABLE OF bapiacap09,
     it_curr_item TYPE STANDARD TABLE OF bapiaccr09,
     it_return    TYPE STANDARD TABLE OF bapiret2,
     it_txt_data  TYPE truxs_t_text_data,
     wa_gl_item   TYPE bapiacgl09,
     wa_ven_item  TYPE bapiacap09,
     wa_curr_item TYPE bapiaccr09,
     wa_excel     TYPE t_excel,
     wa_header    TYPE bapiache09,
     wa_return    TYPE bapiret2,
     wa_return1   TYPE bapiret2,
     v_count      TYPE posnr_acc,
     v_message    TYPE bapi_msg,
     v_tabix      TYPE char10,
     v_stop       TYPE char1.

*File name
PARAMETERS:p_file TYPE rlgrap-filename.

*Select file
AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_file.
  CALL FUNCTION 'F4_FILENAME'
    EXPORTING
      field_name = 'P_FILE'
    IMPORTING
      file_name  = p_file.

START-OF-SELECTION.
* Uploading the excel data in the file into internal table
  CALL FUNCTION 'TEXT_CONVERT_XLS_TO_SAP'
    EXPORTING
      i_line_header        = 'X'
      i_tab_raw_data       = it_txt_data
      i_filename           = p_file
    TABLES
      i_tab_converted_data = it_excel
    EXCEPTIONS
      conversion_failed    = 1
      OTHERS               = 2.
  IF sy-subrc NE  0.
*Error message will be displayed , in case file format is not correct
    MESSAGE ID sy-msgid
            TYPE sy-msgty
            NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

*Error message , if there is no data in the excel file
  IF it_excel IS INITIAL.
    MESSAGE 'There is no data exists in the selected file' TYPE 'I'.
    EXIT.
  ENDIF.

  LOOP AT it_excel INTO wa_excel.
    IF sy-tabix = 1.
*Fill Document Header
      wa_header-obj_type   = 'BKPFF'.
      wa_header-username   = sy-uname.
      wa_header-header_txt = wa_excel-bktxt.
      wa_header-comp_code  = wa_excel-bukrs.
      wa_header-doc_date   = wa_excel-bldat.
      wa_header-pstng_date = wa_excel-budat.
*Get Fiscal year
      PERFORM get_fiscal_year CHANGING wa_header-fisc_year.
      wa_header-fis_period = '00'.
      wa_header-ref_doc_no = wa_excel-xblnr.
    ENDIF.

    IF wa_header-doc_type IS INITIAL.
      wa_header-doc_type   = 'SA'.
    ENDIF.

    v_count = v_count + 1.

    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
      EXPORTING
        input  = wa_excel-kostl
      IMPORTING
        output = wa_excel-kostl.

    IF wa_excel-newbs = '40' OR wa_excel-newbs = '50'.
      wa_gl_item-itemno_acc = v_count.
      wa_gl_item-gl_account = wa_excel-newko.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = wa_gl_item-gl_account
        IMPORTING
          output = wa_gl_item-gl_account.
      wa_gl_item-item_text  = wa_excel-sgtxt.
      wa_gl_item-comp_code  = wa_excel-bukrs.
      wa_gl_item-fis_period = '00'.
      wa_gl_item-ALLOC_NMBR = wa_excel-ZUONR.
*Get Fiscal year
      PERFORM get_fiscal_year CHANGING wa_gl_item-fisc_year.
      wa_gl_item-costcenter = wa_excel-kostl.
      wa_gl_item-profit_ctr = wa_excel-prctr.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = wa_gl_item-profit_ctr
        IMPORTING
          output = wa_gl_item-profit_ctr.
      APPEND wa_gl_item TO it_gl_item.

    ELSEIF wa_excel-newbs = '25' OR wa_excel-newbs = '26'  OR
           wa_excel-newbs = '27' OR wa_excel-newbs = '28'  OR
           wa_excel-newbs = '29' OR wa_excel-newbs = '31'  OR
           wa_excel-newbs = '32' OR wa_excel-newbs = '34'  OR
           wa_excel-newbs = '35' OR wa_excel-newbs = '36'  OR
           wa_excel-newbs = '37' OR wa_excel-newbs = '38'  OR
           wa_excel-newbs = '39'.
      CLEAR:wa_ven_item.
      wa_ven_item-itemno_acc = v_count.
      wa_ven_item-vendor_no  = wa_excel-newko.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = wa_ven_item-vendor_no
        IMPORTING
          output = wa_ven_item-vendor_no.
      wa_ven_item-sp_gl_ind  = wa_excel-umskz.
      wa_ven_item-businessplace = '1000'.
      wa_ven_item-item_text  = wa_excel-sgtxt.
      wa_ven_item-ALLOC_NMBR = wa_excel-ZUONR.
      wa_ven_item-profit_ctr = wa_excel-prctr.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = wa_ven_item-profit_ctr
        IMPORTING
          output = wa_ven_item-profit_ctr.

      APPEND wa_ven_item TO it_ven_item.
    ENDIF.

*Fill curreny items
    CLEAR:wa_curr_item.
    wa_curr_item-itemno_acc = v_count.
    wa_curr_item-currency   = wa_excel-waers.
    wa_curr_item-amt_doccur = wa_excel-wrbtr.
    APPEND wa_curr_item TO it_curr_item.
  ENDLOOP.

*Call BAPI for Document posting
  CALL FUNCTION 'BAPI_ACC_DOCUMENT_POST'
    EXPORTING
      documentheader = wa_header
    TABLES
      accountgl      = it_gl_item
      accountpayable = it_ven_item
      currencyamount = it_curr_item
      return         = it_return.
  CLEAR:wa_return.
  LOOP AT it_return INTO wa_return WHERE type = 'E' OR
                                         type = 'A' .
*Set flag, to stop commit
    v_stop = 'X'.

*Message Log display
    CLEAR:v_message,v_tabix.
    v_tabix = sy-tabix.
    CONCATENATE v_tabix '.' INTO v_message.
    CONCATENATE v_message wa_return-message INTO v_message SEPARATED BY space.
    WRITE:/ v_message.
  ENDLOOP.

  IF v_stop IS INITIAL.
    CLEAR:wa_return1.
    CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
      EXPORTING
        wait   = 'X'
      IMPORTING
        return = wa_return1.
*If error found during commit
    IF wa_return1-type = 'E' OR wa_return1-type = 'A'.
      MESSAGE 'Error during commit' TYPE 'E'.
    ELSE.
      LOOP AT it_return INTO wa_return.
*Message Log display
        CLEAR:v_message,v_tabix.
        v_tabix = sy-tabix.
        CONCATENATE v_tabix '.' INTO v_message.
      CONCATENATE v_message wa_return-message INTO v_message SEPARATED BY space.
        WRITE:/ v_message.
      ENDLOOP.
    ENDIF.
  ENDIF.
*&---------------------------------------------------------------------*
*&      Form  GET_FISCAL_YEAR
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_WA_HEADER_FISC_YEAR  text
*----------------------------------------------------------------------*
FORM get_fiscal_year  CHANGING pv_fisc_year.
  CALL FUNCTION 'GET_CURRENT_YEAR'
    EXPORTING
      bukrs = wa_excel-bukrs
      date  = wa_excel-budat      "sy-datum
    IMPORTING
      curry = pv_fisc_year.
ENDFORM.                    " GET_FISCAL_YEAR
