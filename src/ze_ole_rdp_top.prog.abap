*&---------------------------------------------------------------------*
*&  Include           ZE_OLE_RDP_TOP
*&---------------------------------------------------------------------*

TABLES : qals,
         ZTA_QM_RDP,      " Table for User maintainence Dept wise
         ZTA_QM_RDP_01,   " Ins.lot for reprint
         ZQA_INSTRMT_LI.  " Instrument list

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
DATA lf_filep LIKE  draw-filep.
DATA : lt_dms_comp TYPE  dms_tbl_comp,
       lt_content  LIKE  drao OCCURS 0,
       lf_comp_get TYPE c.
DATA pf_file  LIKE  draw-filep.


" 2. Declerations for DMS File Fetching.

DATA : p_path TYPE salfile-longname.

DATA : gv_prueflos TYPE qals-prueflos,
       gv_matnr1   TYPE qals-matnr,
       gv_maktx    TYPE makt-maktx,
       gv_matout   type qals-matnr,
       gv_HERKUNFT TYPE qals-HERKUNFT,
       gv_PHYNR    type qapp-PHYNR,
       docnum      TYPE draw-doknr.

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

DATA gv_aufnr TYPE aufk-aufnr.
DATA gv_charg TYPE afpo-charg.
DATA gv_hsdat TYPE mch1-hsdat.
DATA gv_vfdat TYPE mch1-vfdat.
DATA gv_objnr TYPE aufk-objnr.
DATA gv_stat TYPE jest-stat.
DATA : file_exp TYPE string.
DATA : file_exp1 TYPE string.
DATA file_del TYPE rlgrap-filename.
DATA : month(3) TYPE c,
       year(4)  TYPE c,
       mon(2)   TYPE c,
       day(2)   TYPE c.

DATA : month1(3) TYPE c,
       year1(4)  TYPE c,
       day1(2)   TYPE c,
       mon1(2)   TYPE c.
DATA : mfgdat(10) TYPE c.
DATA : expdat(10) TYPE c.
DATA : gv_file TYPE string.
DATA : lt_draw TYPE TABLE OF draw.

data: wa_user    type ZTA_QM_RDP.
data: wa_print   type ZTA_QM_RDP_01.
data: wa_reprint type ZTA_QM_RDP_02.
data: wa_userpwd type ZTA_QM_RDP_04.

DATA file_name  LIKE  rlgrap-filename.

DATA file1   TYPE string.
DATA date    TYPE string.
data reprint type string.
