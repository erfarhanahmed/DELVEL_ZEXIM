*&---------------------------------------------------------------------*
*&  Include           ZFIR_FOREX_TOP
*&---------------------------------------------------------------------*

TABLES: bsik,spell.

DATA: lv_lines    TYPE i,
      ls_draw     LIKE draw,               " DRAW table structure
      ls_doc_file LIKE dms_doc_file,       " DMS information
      ls_phio     LIKE dms_phio,           " DMS file information
      ls_phio1    LIKE sdokobject,         " DMS file information
      lv_frontend TYPE dms_frontend_data,  " Frontend information
      lv_cout_def LIKE dms_checkout_def,
      lt_drat     LIKE drat OCCURS 0 WITH HEADER LINE,
      lt_drad     LIKE drad OCCURS 0 WITH HEADER LINE,
      lt_draz     LIKE draz OCCURS 0 WITH HEADER LINE,
      lt_drap     LIKE drap OCCURS 0 WITH HEADER LINE,
      lt_files    TYPE dms_rec_file OCCURS 0 WITH HEADER LINE,
      lt_files1   TYPE dms_rec_file OCCURS 0 WITH HEADER LINE,
      ls_fphio    LIKE LINE OF lt_files-tbl_phios,
      ls_cout_def LIKE dms_checkout_def,
      psx_phio    TYPE dms_rec_phio.

FIELD-SYMBOLS: <fs> TYPE dms_rec_phio.
DATA: lf_filep LIKE  draw-filep.
DATA: lt_dms_comp TYPE  dms_tbl_comp,
      lt_content  LIKE  drao OCCURS 0,
      lf_comp_get TYPE c.
DATA pf_file  LIKE  draw-filep.

" 2. Declerations for DMS File Fetching.

DATA : p_path TYPE salfile-longname.

DATA : docnum      TYPE draw-doknr.

DATA: w_word            TYPE ole2_object,
      w_document        TYPE ole2_object,
      w_selection       TYPE ole2_object,
      w_find            TYPE ole2_object,
      w_replacement     TYPE ole2_object,
      w_font            TYPE ole2_object,
      w_paragraphformat TYPE ole2_object,
      w_line(80).
DATA: l_word_basic TYPE ole2_object.
DATA: v_worddoc   TYPE ole2_object,
      lv_wordadoc TYPE ole2_object,
      lv_wordcont TYPE ole2_object.

DATA : file_exp TYPE string.
DATA : file_exp1 TYPE string.
DATA file_del TYPE rlgrap-filename.
DATA : month(2) TYPE c,
       year(4)  TYPE c,
       mon(2)   TYPE c,
       day(2)   TYPE c,
       ltext    TYPE t247-ltx.

DATA: date_exp  TYPE string.

DATA : month1(3) TYPE c,
       year1(4)  TYPE c,
       day1(2)   TYPE c,
       mon1(2)   TYPE c.
*data: day

DATA : mfgdat(10) TYPE c.
DATA : expdat(10) TYPE c.
DATA : gv_file TYPE string.
DATA : lt_draw TYPE TABLE OF draw.

*DATA: wa_user    TYPE zta_qm_rdp.
*DATA: wa_print   TYPE zta_qm_rdp_01.
*DATA: wa_reprint TYPE zta_qm_rdp_02.

DATA file_name  LIKE  rlgrap-filename.

DATA file1   TYPE string.
DATA date    TYPE string.
DATA reprint TYPE string.

DATA: lv_amount TYPE char30.
DATA: lv_amt(25) TYPE c.
DATA: lv_amt1(25) TYPE c.
DATA: lv_amt2(25) TYPE c.
DATA: lv_amt3(25) TYPE c.
DATA: lv_amt4(25) TYPE c.
DATA: lv_amt5(25) TYPE c.
DATA: lv_inwords(255) TYPE c.
DATA: ktext TYPE tcurt-ktext.

TYPES: BEGIN OF ty_sbi,
       lifnr TYPE lfa1-lifnr,
       name1 TYPE lfa1-name1,
       wrbtr TYPE bsik-wrbtr,
       waers TYPE bsik-waers,
       vend_add TYPE string,
       bankn TYPE string,
       bankacc TYPE string,
       bankadd TYPE string,
       swift TYPE bnka-swift,
       iban TYPE tiban-iban,
       amtword TYPE string,
       END OF ty_sbi.

DATA: wa_sbi TYPE ty_sbi.

TYPES: BEGIN OF ty_axis_a2,
       lifnr TYPE lfa1-lifnr,
       name1 TYPE lfa1-name1,
       wrbtr TYPE bsik-wrbtr,
       waers TYPE bsik-waers,
       vend_add TYPE string,
       bankn TYPE string,
       bankacc TYPE string,
       bankadd TYPE string,
       swift TYPE bnka-swift,
       iban TYPE tiban-iban,
       amtword TYPE string,
       str      TYPE string,
       str1     TYPE string,
       str2     TYPE string,
       END OF ty_axis_a2.

DATA: wa_axis_a2 TYPE ty_axis_a2. " A2 FORM CUM APPLICATION

TYPES: BEGIN OF ty_axis_ic,
       lifnr TYPE lfa1-lifnr,
       name1 TYPE lfa1-name1,
       wrbtr TYPE bsik-wrbtr,
       waers TYPE bsik-waers,
       vend_add TYPE string,
       bankn TYPE string,
       bankacc TYPE string,
       bankadd TYPE string,
       swift TYPE bnka-swift,
       iban TYPE tiban-iban,
       amtword TYPE string,
       str      TYPE string,
       str1     TYPE string,
       END OF ty_axis_ic.

DATA: wa_axis_ic TYPE ty_axis_ic. " IMPORT COLLECTION

TYPES: BEGIN OF ty_axis_di,
       lifnr TYPE lfa1-lifnr,
       name1 TYPE lfa1-name1,
       wrbtr TYPE bsik-wrbtr,
       waers TYPE bsik-waers,
       vend_add TYPE string,
       bankn TYPE string,
       bankacc TYPE string,
       bankadd TYPE string,
       swift TYPE bnka-swift,
       iban TYPE tiban-iban,
       amtword TYPE string,
       str      TYPE string,
       str1     TYPE string,
       END OF ty_axis_di.

DATA: wa_axis_di TYPE ty_axis_di.

TYPES: BEGIN OF ty_axis_ai,
       lifnr    TYPE lfa1-lifnr,
       name1    TYPE lfa1-name1,
       wrbtr    TYPE bsik-wrbtr,
       waers    TYPE bsik-waers,
       vend_add TYPE string,
       bankn    TYPE string,
       bankacc  TYPE string,
       bankadd  TYPE string,
       swift    TYPE bnka-swift,
       iban     TYPE tiban-iban,
       amtword  TYPE string,
       str      TYPE string,
       str1     TYPE string,
       END OF ty_axis_ai.

DATA: wa_axis_ai TYPE ty_axis_ai.

DATA: wa_bsik TYPE bsik.
DATA: wa_lfbk TYPE lfbk.
DATA: wa_bnka TYPE bnka.
DATA: wa_tiban TYPE tiban.
DATA: wa_lfa1 TYPE lfa1.
DATA: wa_adrc TYPE adrc.

DATA: str1 TYPE string.
DATA: str2 TYPE string.
DATA: str3 TYPE string.
DATA: str4 TYPE string.
DATA: str5 TYPE string.
