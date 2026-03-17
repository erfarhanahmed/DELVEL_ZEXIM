*&---------------------------------------------------------------------*
*& Report  ZRQM_ANNUAL_PRODUCTION_QUAL1
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  zrqm_annual_production_qual1.

*&---------------------------------------------------------------------*
*& Report  Z_QM_TRENDING_RM
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

*REPORT  z_qm_trending_fm.
TABLES:qals.

TYPE-POOLS :slis.

**--->Type declaration
TYPES : BEGIN OF t_qals,
         prueflos   TYPE qals-prueflos,
         werk       TYPE qals-werk,
         enstehdat  TYPE qals-enstehdat,
         matnr      TYPE qals-matnr,
         losmenge    TYPE qals-losmenge,
         mengeneinh  TYPE qals-mengeneinh,
         charg      TYPE qals-charg,
         mblnr      TYPE qals-mblnr,
         budat      TYPE qals-budat,
         ktextmat   TYPE qals-ktextmat,
         plnty      TYPE qals-plnty,
         plnnr      TYPE qals-plnnr,
         pplverw    TYPE qals-pplverw,
         plnal      TYPE qals-plnal,
         zaehl      TYPE qals-zaehl,
         objnr      TYPE qals-objnr,
         aufpl      TYPE qals-aufpl,
         aufnr      TYPE qals-aufnr,
         ud_done,
        END OF t_qals,

        BEGIN OF t_afvu,
        aufpl TYPE afvu-aufpl,
        aplzl TYPE afvu-aplzl,
        slwid TYPE afvu-slwid,
        usr00 TYPE afvu-usr00,
        usr01 TYPE afvu-usr01,
        usr02 TYPE afvu-usr02,
        usr03 TYPE afvu-usr03,
        usr04 TYPE afvu-usr04,
        use04 TYPE afvu-use04,
        usr05 TYPE afvu-usr05,
        use05 TYPE afvu-use05,
        usr06 TYPE afvu-usr06,
        use06 TYPE afvu-use06,
        usr07 TYPE afvu-usr07,
        use07 TYPE afvu-use07,
        usr08 TYPE afvu-usr08,
        usr09 TYPE afvu-usr09,
       END OF t_afvu,

         BEGIN OF t_char,
         char1      TYPE plmkb-kurztext,
         char2      TYPE plmkb-kurztext,
         char3      TYPE plmkb-kurztext,
         char4      TYPE plmkb-kurztext,
         char5      TYPE plmkb-kurztext,
         char6      TYPE plmkb-kurztext,
         char7      TYPE plmkb-kurztext,
         char8      TYPE plmkb-kurztext,
         char9      TYPE plmkb-kurztext,
         char10     TYPE plmkb-kurztext,
         char11     TYPE plmkb-kurztext,
         char12     TYPE plmkb-kurztext,
         char13     TYPE plmkb-kurztext,
         char14     TYPE plmkb-kurztext,
         char15     TYPE plmkb-kurztext,
         char16     TYPE plmkb-kurztext,
         char17     TYPE plmkb-kurztext,
         char18     TYPE plmkb-kurztext,
         char19     TYPE plmkb-kurztext,
         char20     TYPE plmkb-kurztext,
         char21     TYPE plmkb-kurztext,
         char22     TYPE plmkb-kurztext,
         char23     TYPE plmkb-kurztext,
         char24     TYPE plmkb-kurztext,
         char25     TYPE plmkb-kurztext,
         char26     TYPE plmkb-kurztext,
         char27     TYPE plmkb-kurztext,
         char28     TYPE plmkb-kurztext,
         char29     TYPE plmkb-kurztext,
         char30     TYPE plmkb-kurztext,
         char31     TYPE plmkb-kurztext,
         char32     TYPE plmkb-kurztext,
         char33     TYPE plmkb-kurztext,
         char34     TYPE plmkb-kurztext,
         char35     TYPE plmkb-kurztext,
         char36     TYPE plmkb-kurztext,
         char37     TYPE plmkb-kurztext,
         char38     TYPE plmkb-kurztext,
         char39     TYPE plmkb-kurztext,
         char40     TYPE plmkb-kurztext,
         char41     TYPE plmkb-kurztext,
         char42     TYPE plmkb-kurztext,
         char43     TYPE plmkb-kurztext,
         char44     TYPE plmkb-kurztext,
         char45     TYPE plmkb-kurztext,
         char46     TYPE plmkb-kurztext,
         char47     TYPE plmkb-kurztext,
         char48     TYPE plmkb-kurztext,
         char49     TYPE plmkb-kurztext,
         char50     TYPE plmkb-kurztext,
        END OF t_char,



       BEGIN OF t_final,
         prueflos   LIKE qals-prueflos,
*         werk       LIKE qals-werk,
*         enstehdat  LIKE qals-enstehdat,
         charg      LIKE qals-charg,
         losmenge    LIKE qals-losmenge,
         mengeneinh  LIKE qals-mengeneinh,
         aufpl       LIKE qals-aufpl,
         hsdat(10)  type c,
         vfdat(10)  TYPE c,
*         mblnr      LIKE qals-mblnr,
*         budat      LIKE qals-budat,
*         aufnr      LIKE qals-aufnr,
*         ktextmat   LIKE qals-ktextmat,
         char1      LIKE plmkb-kurztext,
         pruefbemkt1 LIKE qamkr-PRUEFBEMKT,
         char2      LIKE plmkb-kurztext,
         pruefbemkt2 LIKE qamkr-PRUEFBEMKT,
         char3      LIKE plmkb-kurztext,
         pruefbemkt3 LIKE qamkr-PRUEFBEMKT,
         char4      LIKE plmkb-kurztext,
         pruefbemkt4 LIKE qamkr-PRUEFBEMKT,
         char5      LIKE plmkb-kurztext,
         pruefbemkt5 LIKE qamkr-PRUEFBEMKT,
         char6      LIKE plmkb-kurztext,
         pruefbemkt6 LIKE qamkr-PRUEFBEMKT,
         char7      LIKE plmkb-kurztext,
         pruefbemkt7 LIKE qamkr-PRUEFBEMKT,
         char8      LIKE plmkb-kurztext,
         pruefbemkt8 LIKE qamkr-PRUEFBEMKT,
         char9      LIKE plmkb-kurztext,
          pruefbemkt9 LIKE qamkr-PRUEFBEMKT,
         char10     LIKE plmkb-kurztext,
         pruefbemkt10 LIKE qamkr-PRUEFBEMKT,
         char11     LIKE plmkb-kurztext,
         pruefbemkt11 LIKE qamkr-PRUEFBEMKT,
         char12     LIKE plmkb-kurztext,
         pruefbemkt12 LIKE qamkr-PRUEFBEMKT,
         char13     LIKE plmkb-kurztext,
         pruefbemkt13 LIKE qamkr-PRUEFBEMKT,
         char14     LIKE plmkb-kurztext,
         pruefbemkt14 LIKE qamkr-PRUEFBEMKT,
         char15     LIKE plmkb-kurztext,
         pruefbemkt15 LIKE qamkr-PRUEFBEMKT,
         char16     LIKE plmkb-kurztext,
         pruefbemkt16 LIKE qamkr-PRUEFBEMKT,
         char17     LIKE plmkb-kurztext,
         pruefbemkt17 LIKE qamkr-PRUEFBEMKT,
         char18     LIKE plmkb-kurztext,
         pruefbemkt18 LIKE qamkr-PRUEFBEMKT,
         char19     LIKE plmkb-kurztext,
         pruefbemkt19 LIKE qamkr-PRUEFBEMKT,
         char20     LIKE plmkb-kurztext,
         pruefbemkt20 LIKE qamkr-PRUEFBEMKT,
         char21     LIKE plmkb-kurztext,
         pruefbemkt21 LIKE qamkr-PRUEFBEMKT,
         char22     LIKE plmkb-kurztext,
         pruefbemkt22 LIKE qamkr-PRUEFBEMKT,
         char23     LIKE plmkb-kurztext,
         pruefbemkt23 LIKE qamkr-PRUEFBEMKT,
         char24     LIKE plmkb-kurztext,
         pruefbemkt24 LIKE qamkr-PRUEFBEMKT,
         char25     LIKE plmkb-kurztext,
         pruefbemkt25 LIKE qamkr-PRUEFBEMKT,
         char26     LIKE plmkb-kurztext,
         pruefbemkt26 LIKE qamkr-PRUEFBEMKT,
         char27     LIKE plmkb-kurztext,
         pruefbemkt27 LIKE qamkr-PRUEFBEMKT,
         char28     LIKE plmkb-kurztext,
         pruefbemkt28 LIKE qamkr-PRUEFBEMKT,
         char29     LIKE plmkb-kurztext,
         pruefbemkt29 LIKE qamkr-PRUEFBEMKT,
         char30     LIKE plmkb-kurztext,
         pruefbemkt30 LIKE qamkr-PRUEFBEMKT,
         char31     LIKE plmkb-kurztext,
         pruefbemkt31 LIKE qamkr-PRUEFBEMKT,
         char32     LIKE plmkb-kurztext,
         pruefbemkt32 LIKE qamkr-PRUEFBEMKT,
         char33     LIKE plmkb-kurztext,
         pruefbemkt33 LIKE qamkr-PRUEFBEMKT,
         char34     LIKE plmkb-kurztext,
         pruefbemkt34 LIKE qamkr-PRUEFBEMKT,
         char35     LIKE plmkb-kurztext,
         pruefbemkt35 LIKE qamkr-PRUEFBEMKT,
         char36     LIKE plmkb-kurztext,
         pruefbemkt36 LIKE qamkr-PRUEFBEMKT,
         char37     LIKE plmkb-kurztext,
         pruefbemkt37 LIKE qamkr-PRUEFBEMKT,
         char38     LIKE plmkb-kurztext,
         pruefbemkt38 LIKE qamkr-PRUEFBEMKT,
         char39     LIKE plmkb-kurztext,
         pruefbemkt39 LIKE qamkr-PRUEFBEMKT,
         char40     LIKE plmkb-kurztext,
         pruefbemkt40 LIKE qamkr-PRUEFBEMKT,
         char41     LIKE plmkb-kurztext,
         pruefbemkt41 LIKE qamkr-PRUEFBEMKT,
         char42     LIKE plmkb-kurztext,
         pruefbemkt42 LIKE qamkr-PRUEFBEMKT,
         char43     LIKE plmkb-kurztext,
         pruefbemkt43 LIKE qamkr-PRUEFBEMKT,
         char44     LIKE plmkb-kurztext,
         pruefbemkt44 LIKE qamkr-PRUEFBEMKT,
         char45     LIKE plmkb-kurztext,
         pruefbemkt45 LIKE qamkr-PRUEFBEMKT,
         char46     LIKE plmkb-kurztext,
         pruefbemkt46 LIKE qamkr-PRUEFBEMKT,
         char47     LIKE plmkb-kurztext,
         pruefbemkt47 LIKE qamkr-PRUEFBEMKT,
         char48     LIKE plmkb-kurztext,
         pruefbemkt48 LIKE qamkr-PRUEFBEMKT,
         char49     LIKE plmkb-kurztext,
         pruefbemkt49 LIKE qamkr-PRUEFBEMKT,
         char50     LIKE plmkb-kurztext,
         pruefbemkt50 LIKE qamkr-PRUEFBEMKT,
         line_color(4) TYPE c,     "Used to store row color attributes
*         aufpl type afvu-aufpl,

        END OF t_final.

data:    BEGIN OF i_final OCCURS 0,
         prueflos   LIKE qals-prueflos,
*         werk       LIKE qals-werk,
*         enstehdat  LIKE qals-enstehdat,
         charg      LIKE qals-charg,
         losmenge    LIKE qals-losmenge,
         mengeneinh  LIKE qals-mengeneinh,
         aufpl       LIKE qals-aufpl,
         hsdat(10)  type c,
         vfdat(10)  TYPE c,
*         mblnr      LIKE qals-mblnr,
*         budat      LIKE qals-budat,
*         aufnr      LIKE qals-aufnr,
*         ktextmat   LIKE qals-ktextmat,
         char1      LIKE plmkb-kurztext,
         pruefbemkt1 LIKE qamkr-PRUEFBEMKT,
         char2      LIKE plmkb-kurztext,
         pruefbemkt2 LIKE qamkr-PRUEFBEMKT,
         char3      LIKE plmkb-kurztext,
         pruefbemkt3 LIKE qamkr-PRUEFBEMKT,
         char4      LIKE plmkb-kurztext,
         pruefbemkt4 LIKE qamkr-PRUEFBEMKT,
         char5      LIKE plmkb-kurztext,
         pruefbemkt5 LIKE qamkr-PRUEFBEMKT,
         char6      LIKE plmkb-kurztext,
         pruefbemkt6 LIKE qamkr-PRUEFBEMKT,
         char7      LIKE plmkb-kurztext,
         pruefbemkt7 LIKE qamkr-PRUEFBEMKT,
         char8      LIKE plmkb-kurztext,
         pruefbemkt8 LIKE qamkr-PRUEFBEMKT,
         char9      LIKE plmkb-kurztext,
          pruefbemkt9 LIKE qamkr-PRUEFBEMKT,
         char10     LIKE plmkb-kurztext,
         pruefbemkt10 LIKE qamkr-PRUEFBEMKT,
         char11     LIKE plmkb-kurztext,
         pruefbemkt11 LIKE qamkr-PRUEFBEMKT,
         char12     LIKE plmkb-kurztext,
         pruefbemkt12 LIKE qamkr-PRUEFBEMKT,
         char13     LIKE plmkb-kurztext,
         pruefbemkt13 LIKE qamkr-PRUEFBEMKT,
         char14     LIKE plmkb-kurztext,
         pruefbemkt14 LIKE qamkr-PRUEFBEMKT,
         char15     LIKE plmkb-kurztext,
         pruefbemkt15 LIKE qamkr-PRUEFBEMKT,
         char16     LIKE plmkb-kurztext,
         pruefbemkt16 LIKE qamkr-PRUEFBEMKT,
         char17     LIKE plmkb-kurztext,
         pruefbemkt17 LIKE qamkr-PRUEFBEMKT,
         char18     LIKE plmkb-kurztext,
         pruefbemkt18 LIKE qamkr-PRUEFBEMKT,
         char19     LIKE plmkb-kurztext,
         pruefbemkt19 LIKE qamkr-PRUEFBEMKT,
         char20     LIKE plmkb-kurztext,
         pruefbemkt20 LIKE qamkr-PRUEFBEMKT,
         char21     LIKE plmkb-kurztext,
         pruefbemkt21 LIKE qamkr-PRUEFBEMKT,
         char22     LIKE plmkb-kurztext,
         pruefbemkt22 LIKE qamkr-PRUEFBEMKT,
         char23     LIKE plmkb-kurztext,
         pruefbemkt23 LIKE qamkr-PRUEFBEMKT,
         char24     LIKE plmkb-kurztext,
         pruefbemkt24 LIKE qamkr-PRUEFBEMKT,
         char25     LIKE plmkb-kurztext,
         pruefbemkt25 LIKE qamkr-PRUEFBEMKT,
         char26     LIKE plmkb-kurztext,
         pruefbemkt26 LIKE qamkr-PRUEFBEMKT,
         char27     LIKE plmkb-kurztext,
         pruefbemkt27 LIKE qamkr-PRUEFBEMKT,
         char28     LIKE plmkb-kurztext,
         pruefbemkt28 LIKE qamkr-PRUEFBEMKT,
         char29     LIKE plmkb-kurztext,
         pruefbemkt29 LIKE qamkr-PRUEFBEMKT,
         char30     LIKE plmkb-kurztext,
         pruefbemkt30 LIKE qamkr-PRUEFBEMKT,
         char31     LIKE plmkb-kurztext,
         pruefbemkt31 LIKE qamkr-PRUEFBEMKT,
         char32     LIKE plmkb-kurztext,
         pruefbemkt32 LIKE qamkr-PRUEFBEMKT,
         char33     LIKE plmkb-kurztext,
         pruefbemkt33 LIKE qamkr-PRUEFBEMKT,
         char34     LIKE plmkb-kurztext,
         pruefbemkt34 LIKE qamkr-PRUEFBEMKT,
         char35     LIKE plmkb-kurztext,
         pruefbemkt35 LIKE qamkr-PRUEFBEMKT,
         char36     LIKE plmkb-kurztext,
         pruefbemkt36 LIKE qamkr-PRUEFBEMKT,
         char37     LIKE plmkb-kurztext,
         pruefbemkt37 LIKE qamkr-PRUEFBEMKT,
         char38     LIKE plmkb-kurztext,
         pruefbemkt38 LIKE qamkr-PRUEFBEMKT,
         char39     LIKE plmkb-kurztext,
         pruefbemkt39 LIKE qamkr-PRUEFBEMKT,
         char40     LIKE plmkb-kurztext,
         pruefbemkt40 LIKE qamkr-PRUEFBEMKT,
         char41     LIKE plmkb-kurztext,
         pruefbemkt41 LIKE qamkr-PRUEFBEMKT,
         char42     LIKE plmkb-kurztext,
         pruefbemkt42 LIKE qamkr-PRUEFBEMKT,
         char43     LIKE plmkb-kurztext,
         pruefbemkt43 LIKE qamkr-PRUEFBEMKT,
         char44     LIKE plmkb-kurztext,
         pruefbemkt44 LIKE qamkr-PRUEFBEMKT,
         char45     LIKE plmkb-kurztext,
         pruefbemkt45 LIKE qamkr-PRUEFBEMKT,
         char46     LIKE plmkb-kurztext,
         pruefbemkt46 LIKE qamkr-PRUEFBEMKT,
         char47     LIKE plmkb-kurztext,
         pruefbemkt47 LIKE qamkr-PRUEFBEMKT,
         char48     LIKE plmkb-kurztext,
         pruefbemkt48 LIKE qamkr-PRUEFBEMKT,
         char49     LIKE plmkb-kurztext,
         pruefbemkt49 LIKE qamkr-PRUEFBEMKT,
         char50     LIKE plmkb-kurztext,
         pruefbemkt50 LIKE qamkr-PRUEFBEMKT,
         line_color(4) TYPE c,     "Used to store row color attributes
*         aufpl type afvu-aufpl,

        END OF i_final.

types:  BEGIN OF t_mch1,
        matnr  TYPE mch1-matnr,
        charg  TYPE mch1-charg,
        hsdat  TYPE mch1-hsdat,
        vfdat  TYPE mch1-vfdat,
        iprkz  TYPE mara-iprkz,
        END OF t_mch1.
**--->Internal Table Declarations
DATA :i_qals    TYPE  TABLE OF t_qals,
*      i_final   TYPE  TABLE OF t_final,
      it_afvu   TYPE  TABLE OF t_afvu,
      i_qamkr   TYPE  TABLE OF qamkr,
      i_mch1    TYPE  TABLE OF t_mch1,
* Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
      i_qasr    TYPE  TABLE OF qasr,
      w_qasr    TYPE  qasr,
* End of Addition by Ajay on 10.08.2009
      wa_mch1   TYPE  t_mch1,
      wa_final  LIKE LINE OF  i_final,
      temp_final TYPE t_final,
      wa_qamkr  TYPE  qamkr,
      wa_char   TYPE  t_char,
      wa_qals   TYPE  t_qals,
      wa_afvu   TYPE  t_afvu.

*&---------------------------------------------------------------------*
*& Additional Declaration for user specific fields report
*&
*&---------------------------------------------------------------------*
TYPES : BEGIN OF ty_params,
        aufnr TYPE qals-aufnr,
        matnr TYPE qals-matnr,
        charg TYPE qals-charg,
        aufpl TYPE afvu-aufpl,
        vornr TYPE afvc-vornr,
        slwid TYPE afvu-slwid,
        usr00 TYPE afvu-usr00,
        usr01 TYPE afvu-usr01,
        usr02 TYPE afvu-usr02,
        usr03 TYPE afvu-usr03,
        usr04 TYPE afvu-usr04,
*          use04 TYPE afvu-use04,
        usr05 TYPE afvu-usr05,
*          use05 TYPE afvu-use05,
        usr06 TYPE afvu-usr06,
*          use06 TYPE afvu-use06,
        usr07 TYPE afvu-usr07,
*          use07 TYPE afvu-use07,
        usr08 TYPE afvu-usr08,
        usr09 TYPE afvu-usr09,
END OF ty_params.

TYPES : BEGIN OF ty_afvc ,
        aufpl TYPE afvc-aufpl,
        aplzl TYPE afvc-aplzl,
        vornr TYPE afvc-vornr,
        END OF ty_afvc .


DATA : gt_final TYPE TABLE OF t_final.

DATA: gr_table     TYPE REF TO cl_salv_table.
DATA: lx_msg       TYPE REF TO cx_salv_msg.
DATA: gr_functions TYPE REF TO cl_salv_functions.
DATA: gr_display   TYPE REF TO cl_salv_display_settings.
DATA: gr_columns   TYPE REF TO cl_salv_columns_table.
DATA: gr_column    TYPE REF TO cl_salv_column_table.

DATA: lv_value TYPE scrtext_l,
      mv_value TYPE scrtext_m,
      sv_value TYPE scrtext_s.

DATA : it_params   TYPE TABLE OF ty_params,
       it_afvc     TYPE TABLE OF ty_afvc ,
       it_user_fld TYPE TABLE OF tcn01.

DATA : wa_params TYPE  ty_params.

FIELD-SYMBOLS : <fs_params> LIKE LINE OF it_params,
                <fs_afvc> LIKE LINE OF it_afvc,
                <fs_afvu> LIKE LINE OF it_afvu,
                <fs_qals> LIKE LINE OF i_qals,
                <fs_user_fld> LIKE LINE OF it_user_fld,
                <fs_final> LIKE LINE OF i_final.

DATA: it_fieldcat  TYPE slis_t_fieldcat_alv,
      wa_fieldcat  TYPE slis_fieldcat_alv.

*&---------------------------------------------------------------------*
*& Ended Additional  Declaration for user specific fields report
*&
*&---------------------------------------------------------------------*

DATA: l_plko LIKE plko,
      l_plmkbtab  LIKE plmkb OCCURS 1,
      wa_plmktab  LIKE LINE OF l_plmkbtab,
      v_result    TYPE c ,
      v_sttxt    TYPE qals_d02-sttxt.


DATA :  i_fcat   TYPE TABLE OF slis_fieldcat_alv,
        is_layout TYPE slis_layout_alv,
        w_fcat   TYPE slis_fieldcat_alv.

DATA:  fevents       TYPE TABLE OF slis_alv_event WITH NON-UNIQUE
DEFAULT KEY
      WITH HEADER LINE INITIAL SIZE 0,
      lt_listheader TYPE  slis_t_listheader.

DATA :count TYPE i.
**** 20/08/2009

DATA : v_maxwert(10) TYPE c,
       v_minwert TYPE qasr-minwert.
****
CONSTANTS : c_03 TYPE qals-herkunft VALUE '03',
            c_04 TYPE qals-herkunft VALUE '04',
            c_05 TYPE qals-pplverw VALUE '5',
            c_x  VALUE 'X'.

DATA : v_lines TYPE sy-dbcnt,
       lv_qorg TYPE qals-herkunft,
       col type i .

SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-001.
PARAMETERS:p_werk    TYPE  qals-werk OBLIGATORY,
           p_matnr   TYPE  qals-matnr OBLIGATORY.
*           p_qorg    TYPE  qals-herkunft .

SELECT-OPTIONS:
               s_budat  FOR   qals-pastrterm OBLIGATORY.
               "Added on 15.12.2009
*budat.

SELECTION-SCREEN SKIP 1.
PARAMETER : p_qor_03 RADIOBUTTON GROUP gr1 DEFAULT 'X',

            p_qor_04 RADIOBUTTON GROUP gr1.

*            p_param RADIOBUTTON GROUP gr1. "" comment

SELECTION-SCREEN END OF BLOCK blk.


AT SELECTION-SCREEN ON p_matnr.
  DATA :v_mtart TYPE mara-mtart.
  SELECT SINGLE mtart FROM
           mara
           INTO v_mtart
           WHERE matnr EQ p_matnr.
  IF sy-subrc EQ 0.
    CASE v_mtart.
      WHEN 'ZINT' OR 'ZFIN' OR 'ZSFG'.
      WHEN OTHERS.
        MESSAGE 'Material is not a Finished or Intermediate Type' TYPE
        'E'.
    ENDCASE.

  ELSE.
    MESSAGE 'Material does not Exist' TYPE 'E'.
  ENDIF.

START-OF-SELECTION.

  IF p_qor_03 = 'X'.
    lv_qorg = '03'.
  ELSEIF p_qor_04 = 'X'.
    lv_qorg = '04'.
  ENDIF.

**--->Getting data from database tables
  PERFORM get_data.
**--->Ger Inspection Characteristics
  PERFORM get_inspchar.
*--->Processing Data
  PERFORM process_data.

*****************comment by kondaiah 24.09.2014
*  IF p_param = 'X'.
*    PERFORM call_process_parameters.
*  ENDIF.
************end comment

*-->ALV Events
  PERFORM detail_list_events.
*--->ALV Header
  PERFORM build_header TABLES lt_listheader .
*-->Buid Field Catalog
  PERFORM build_catalog.

  PERFORM adjust_final_table.

*-->Display Data In ALV
  PERFORM display_data.
*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*

FORM get_data .
**--->Get Inspection Lots
  IF p_qor_03 = 'X' OR p_qor_04 = 'X'.
    SELECT    prueflos
           werk
           enstehdat
           matnr
           losmenge
           mengeneinh
           charg
           mblnr
           budat
           ktextmat
           plnty
           plnnr
           pplverw
           plnal
           zaehl
           objnr
           aufpl
      FROM qals
      INTO TABLE i_qals
      WHERE werk EQ p_werk
      AND matnr EQ p_matnr
****  COde Commneted and Added on 15.12.2009 based on issue 8000000879
*    AND budat IN s_budat
       AND pastrterm IN s_budat
***   Code Ended on 15.12.2009
      AND herkunft =  lv_qorg  "" ('03', '04')
      AND  pplverw IN ('1', '5'). ""c_05.

*('101', '102')
  ELSE.
    SELECT    prueflos
           werk
           enstehdat
           matnr
           losmenge
           mengeneinh
           charg
           mblnr
           budat
           ktextmat
           plnty
           plnnr
           pplverw
           plnal
           zaehl
           objnr
           aufpl
           aufnr
      FROM qals
      INTO TABLE i_qals
      WHERE werk EQ p_werk
      AND matnr EQ p_matnr
       AND pastrterm IN s_budat
      AND herkunft IN ('03', '04')
      AND  pplverw IN ('1', '5'). ""c_05.

  ENDIF.
  LOOP AT i_qals INTO wa_qals.

    PERFORM check_ud_done USING wa_qals-objnr
                          CHANGING wa_qals-ud_done.

    MODIFY i_qals FROM wa_qals TRANSPORTING ud_done.

  ENDLOOP.
  DELETE i_qals WHERE ud_done NE 'X'.
  "Delete Inspection lots for which UD is not done
  IF i_qals[] IS NOT INITIAL.

*      **--->Get Batch Manufcatured and Expiry Dates
    SELECT a~matnr
           a~charg
           a~hsdat
           a~vfdat
           b~iprkz
           INTO TABLE i_mch1
           FROM mch1 AS a INNER JOIN mara AS b
           ON a~matnr EQ b~matnr
           FOR ALL ENTRIES IN i_qals
           WHERE a~matnr EQ i_qals-matnr
           AND a~charg EQ i_qals-charg.

* Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
* Picking Sample Results of Insepection Characteristics
    SELECT *
      FROM qasr
      INTO TABLE i_qasr
       FOR ALL ENTRIES IN i_qals
     WHERE prueflos EQ i_qals-prueflos.
* End of Addition by Ajay on 10.08.2009
  ELSE.
    MESSAGE 'No Data Available For this selection' TYPE 'I'.
    STOP.
  ENDIF.
ENDFORM.                    " GET_DATA
*&---------------------------------------------------------------------*
*&      Form  GET_INSPCHAR
*&---------------------------------------------------------------------*

FORM get_inspchar .

  READ TABLE i_qals INTO wa_qals INDEX 1.
  IF sy-subrc EQ 0.

    CALL FUNCTION 'QPAX_PLMKB_READ_FROM_PLKO'
      EXPORTING
        i_plnty     = wa_qals-plnty
        i_plnnr     = wa_qals-plnnr
        i_plnal     = wa_qals-plnal
*       i_sttag     = sy-datum
        i_sttag     = s_budat-high   " Added on 28.10.2009
      TABLES
        t_plmkb_tab = l_plmkbtab.
  ENDIF.

ENDFORM.                    " GET_INSPCHAR
*&---------------------------------------------------------------------*
*&      Form  PROCESS_DATA
*&---------------------------------------------------------------------*

FORM process_data .

  LOOP AT l_plmkbtab INTO wa_plmktab .
    count = count + 1.
    CASE count.
      WHEN '1'.
        wa_char-char1 = wa_plmktab-kurztext.
      WHEN '2'.
        wa_char-char2 = wa_plmktab-kurztext.
      WHEN '3'.
        wa_char-char3 = wa_plmktab-kurztext.
      WHEN '4'.
        wa_char-char4 = wa_plmktab-kurztext.
      WHEN '5'.
        wa_char-char5 = wa_plmktab-kurztext.
      WHEN '6'.
        wa_char-char6 = wa_plmktab-kurztext.
      WHEN '7'.
        wa_char-char7 = wa_plmktab-kurztext.
      WHEN '8'.
        wa_char-char8 = wa_plmktab-kurztext.
      WHEN '9'.
        wa_char-char9 = wa_plmktab-kurztext.
      WHEN '10'.
        wa_char-char10 = wa_plmktab-kurztext.
      WHEN '11'.
        wa_char-char11 = wa_plmktab-kurztext.
      WHEN '12'.
        wa_char-char12 = wa_plmktab-kurztext.
      WHEN '13'.
        wa_char-char13 = wa_plmktab-kurztext.
      WHEN '14'.
        wa_char-char14 = wa_plmktab-kurztext.
      WHEN '15'.
        wa_char-char15 = wa_plmktab-kurztext.
      WHEN '16'.
        wa_char-char16 = wa_plmktab-kurztext.
      WHEN '17'.
        wa_char-char17 = wa_plmktab-kurztext.
      WHEN '18'.
        wa_char-char18 = wa_plmktab-kurztext.
      WHEN '19'.
        wa_char-char19 = wa_plmktab-kurztext.
      WHEN '20'.
        wa_char-char20 = wa_plmktab-kurztext.
      WHEN '21'.
        wa_char-char21 = wa_plmktab-kurztext.
      WHEN '22'.
        wa_char-char22 = wa_plmktab-kurztext.
      WHEN '23'.
        wa_char-char23 = wa_plmktab-kurztext.
      WHEN '24'.
        wa_char-char24 = wa_plmktab-kurztext.
      WHEN '25'.
        wa_char-char25 = wa_plmktab-kurztext.
      WHEN '26'.
        wa_char-char26 = wa_plmktab-kurztext.
      WHEN '27'.
        wa_char-char27 = wa_plmktab-kurztext.
      WHEN '28'.
        wa_char-char28 = wa_plmktab-kurztext.
      WHEN '29'.
        wa_char-char29 = wa_plmktab-kurztext.
      WHEN '30'.
        wa_char-char30 = wa_plmktab-kurztext.
      WHEN '31'.
        wa_char-char31 = wa_plmktab-kurztext.
      WHEN '32'.
        wa_char-char32 = wa_plmktab-kurztext.
      WHEN '33'.
        wa_char-char33 = wa_plmktab-kurztext.
      WHEN '34'.
        wa_char-char34 = wa_plmktab-kurztext.
      WHEN '35'.
        wa_char-char35 = wa_plmktab-kurztext.
      WHEN '36'.
        wa_char-char36 = wa_plmktab-kurztext.
      WHEN '37'.
        wa_char-char37 = wa_plmktab-kurztext.
      WHEN '38'.
        wa_char-char38 = wa_plmktab-kurztext.
      WHEN '39'.
        wa_char-char39 = wa_plmktab-kurztext.
      WHEN '40'.
        wa_char-char40 = wa_plmktab-kurztext.
      WHEN '41'.
        wa_char-char41 = wa_plmktab-kurztext.
      WHEN '42'.
        wa_char-char42 = wa_plmktab-kurztext.
      WHEN '43'.
        wa_char-char43 = wa_plmktab-kurztext.
      WHEN '44'.
        wa_char-char44 = wa_plmktab-kurztext.
      WHEN '45'.
        wa_char-char45 = wa_plmktab-kurztext.
      WHEN '46'.
        wa_char-char46 = wa_plmktab-kurztext.
      WHEN '47'.
        wa_char-char47 = wa_plmktab-kurztext.
      WHEN '48'.
        wa_char-char48 = wa_plmktab-kurztext.
      WHEN '49'.
        wa_char-char49 = wa_plmktab-kurztext.
      WHEN '50'.
        wa_char-char50 = wa_plmktab-kurztext.

      WHEN OTHERS.
        EXIT.
    ENDCASE.

  ENDLOOP.
*append wa_final to i_final.

  LOOP AT i_qals INTO wa_qals.
    AT FIRST.
      v_result = 'X'.
    ENDAT.
    MOVE-CORRESPONDING wa_qals TO wa_final.

    READ TABLE i_mch1 INTO wa_mch1 WITH KEY matnr = wa_qals-matnr
                                            charg = wa_qals-charg.
    IF sy-subrc EQ 0.

      PERFORM get_batch_dates USING wa_mch1
      CHANGING wa_final-hsdat wa_final-vfdat.

    ENDIF.
**--->Get Inspection Results
    PERFORM get_insp_results.
    IF v_result = 'X'.
*      APPEND temp_final TO i_final.
    ENDIF.

    APPEND wa_final TO i_final.
    CLEAR :wa_qals,wa_final,v_result.
  ENDLOOP.



ENDFORM.                    " PROCESS_DATA
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_DATA
*&---------------------------------------------------------------------*

FORM display_data .
*  IF p_param NE 'X'. "" comment by konda 24.09.2014
  is_layout-colwidth_optimize = 'X'.
  is_layout-info_fieldname = 'LINE_COLOR'.
  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      i_callback_program = sy-repid
      it_fieldcat        = i_fcat[]
      i_default          = 'X'
      i_save             = 'A'
      is_layout          = is_layout
      it_events          = fevents[]
    TABLES
      t_outtab           = i_final[].
*  ENDIF. "" commen by knda 24.09.2014
ENDFORM.                    " DISPLAY_DATA
*&---------------------------------------------------------------------*
*&      Form  BUILD_CATALOG
*&---------------------------------------------------------------------*

FORM build_catalog .
  " BUILD_FCAT

CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
 EXPORTING
   I_PROGRAM_NAME                = sy-repid
   I_INTERNAL_TABNAME            = 'I_FINAL'
*   I_STRUCTURE_NAME             =
*   I_CLIENT_NEVER_DISPLAY       = 'X'
    I_INCLNAME                   = sy-repid
*   I_BYPASSING_BUFFER           =
*   I_BUFFER_ACTIVE              =
  CHANGING
    ct_fieldcat                  = i_fcat
 EXCEPTIONS
   INCONSISTENT_INTERFACE       = 1
   PROGRAM_ERROR                = 2
   OTHERS                       = 3
          .
IF sy-subrc <> 0.
* Implement suitable error handling here
ENDIF.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFLOS'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-002.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 10.
    w_fcat-col_pos     = 1.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHARG'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-004.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 10.
    w_fcat-col_pos     = 2.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'LOSMENGE'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-007.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 10.
    w_fcat-col_pos     = 3.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'MENGENEINH'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-008.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 4.
    w_fcat-col_pos     = 4.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'AUFPL'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-008.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 4.
    w_fcat-no_out      = 'X'.

    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'HSDAT'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-005.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 10.
    w_fcat-col_pos     = 5.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'VFDAT'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-006.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 10.
    w_fcat-col_pos     = 6.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

if wa_char-char1 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR1'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char1.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 7.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT1'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 8.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char2 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR2'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char2.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 9.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT2'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 10.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char3 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR3'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char3.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 11.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT3'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 12.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char4 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR4'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char4.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 13.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT4'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 14.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char5 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR5'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char5.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 15.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT5'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 16.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char6 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR6'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char6.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 17.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT6'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 18.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char7 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR7'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char7.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 19.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT7'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 20.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char8 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR8'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char8.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 21.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT8'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 22.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char9 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR9'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char9.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 23.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT9'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 24.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char10 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR10'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char10.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 25.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT10'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 26.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char11 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR11'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char11.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 27.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT11'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 28.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char12 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR12'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char12.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 29.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT12'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 30.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char13 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR13'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char13.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 31.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT13'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 32.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char14 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR14'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char14.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 33.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT14'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 34.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char15 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR15'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char15.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 35.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT15'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 36.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char16 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR16'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char16.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 37.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT16'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 38.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char17 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR17'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char17.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 39.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT17'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 40.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char18 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR18'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char18.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 41.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT18'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 42.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char19 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR19'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char19.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 43.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT19'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 44.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char20 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR20'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char20.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 45.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT20'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 46.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char21 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR21'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char21.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 47.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT21'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 48.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char22 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR22'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char22.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 49.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT22'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 50.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char23 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR23'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char23.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 51.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT23'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 52.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char24 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR24'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char24.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 53.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT24'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 54.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char25 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR25'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char25.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 55.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT25'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 56.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char26 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR26'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char26.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 57.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT26'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 58.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char27 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR27'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char27.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 59.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT27'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 60.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char28 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR28'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char28.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 61.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT28'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 62.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char29 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR29'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char29.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 63.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT29'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 64.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char30 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR30'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char30.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 65.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT30'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 66.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char31 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR31'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char31.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 67.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT31'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 68.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char32 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR32'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char32.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 69.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT32'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 70.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char33 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR33'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char33.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 71.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT33'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 72.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char34 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR34'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char34.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 73.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT34'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 74.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char35 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR35'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char35.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 75.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT35'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 76.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char36 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR36'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char36.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 77.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT36'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 78.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char37 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR37'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char37.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 79.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT37'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 80.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char38 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR38'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char38.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 81.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT38'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 82.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char39 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR39'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char39.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 83.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT39'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 84.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char40 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR40'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char40.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 85.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT40'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 86.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char41 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR41'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char41.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 87.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT41'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 88.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char42 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR42'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char42.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 89.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT42'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 90.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char43 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR43'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char43.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 91.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT43'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 92.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char44 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR44'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char44.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 93.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT44'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 94.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char45 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR45'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char45.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 95.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT45'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 96.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char46 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR46'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char40.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 97.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT46'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 98.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char47 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR47'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char47.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 99.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT47'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 100.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char48 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR48'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char48.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 101.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT48'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 102.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char49 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR49'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char49.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 103.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT49'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 104.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.

if wa_char-char50 is not INITIAL.
READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'CHAR50'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  wa_char-char50.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 105.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.

READ TABLE i_fcat INTO w_fcat WITH KEY fieldname = 'PRUEFBEMKT50'.
if sy-subrc is INITIAL.
    w_fcat-seltext_l   =  text-003.
    w_fcat-ddictxt     = 'L'.
    w_fcat-outputlen   = 40.
    w_fcat-col_pos     = 106.
    MODIFY i_fcat  FROM w_fcat INDEX sy-tabix.
endif.
else.
  DELETE i_fcat FROM sy-tabix.
endif.
*  DATA :count1 TYPE i.
*  PERFORM build_fcat USING 'PRUEFLOS'    text-002  '10'.
*  PERFORM build_fcat USING 'CHARG'       text-004  '10'.
*  PERFORM build_fcat USING 'LOSMENGE'    text-007  '10'.
*  PERFORM build_fcat USING 'MENGENEINH'  text-008  '4'.
*
*  PERFORM build_fcat USING 'HSDAT'       text-005  '10'.
*  PERFORM build_fcat USING 'VFDAT'       text-006  '10'.
**  IF p_param = 'X'. "" comment by kondaiah
**    PERFORM build_fcat USING  'SLWID'      text-009   '07'.
**    PERFORM build_fcat USING  'USR00'      text-010  '40'. "'20'.
**    PERFORM build_fcat USING  'USR01'      text-011  '40'. "'20'.
**    PERFORM build_fcat USING  'USR02'      text-012   '40'."'10'.
**    PERFORM build_fcat USING  'USR03'      text-013  '40'. "'10'.
**    PERFORM build_fcat USING  'USR04'      text-014  '40'. "'13'.
**    PERFORM build_fcat USING  'USR05'      text-015  '40'."'"13'.
**  ENDIF. "" comment by kondaiah 24.09.2014
*
**  perform build_fcat using  'USR06'      text-016  '13'. "'13'.
**  perform build_fcat using  'USR07'      text-017  '40'. ":'13'.
**  perform build_fcat using  'USR08'      text-018  '40'. ":'8'.
**  perform build_fcat using  'USR09'      text-010  '40'. ":'8'.
*  IF count GT 0.
*    IF count LE 50.   " Added on 06.01.2010
*      DO count TIMES.
*
*        count1 = count1 + 1.
*        CASE count1.
*          WHEN '1'.
*            PERFORM build_fcat USING 'CHAR1'     wa_char-char1  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL1' text-003    '40' .
*          WHEN '2'.
*            PERFORM build_fcat USING 'CHAR2'   wa_char-char2  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL2' text-003    '40' .
*          WHEN '3'.
*            PERFORM build_fcat USING 'CHAR3'   wa_char-char3  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL3' text-003    '40' .
*          WHEN '4'.
*            PERFORM build_fcat USING 'CHAR4'   wa_char-char4  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL4' text-003    '40'.
*          WHEN '5'.
*            PERFORM build_fcat USING 'CHAR5'   wa_char-char5  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL5' text-003    '40'.
*          WHEN '6'.
*            PERFORM build_fcat USING 'CHAR6'   wa_char-char6  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL6' text-003    '40' .
*          WHEN '7'.
*            PERFORM build_fcat USING 'CHAR7'   wa_char-char7  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL7' text-003    '40' .
*          WHEN '8'.
*            PERFORM build_fcat USING 'CHAR8'   wa_char-char8  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL8' text-003    '40' .
*          WHEN '9'.
*            PERFORM build_fcat USING 'CHAR9'   wa_char-char9  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL9' text-003    '40' .
*          WHEN '10'.
*            PERFORM build_fcat USING 'CHAR10'   wa_char-char10  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL10' text-003    '40' .
*            WHEN '11'.
*            PERFORM build_fcat USING 'CHAR11'   wa_char-char11  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL11' text-003    '40' .
*          WHEN '12'.
*            PERFORM build_fcat USING 'CHAR12'   wa_char-char12  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL12' text-003    '40'.
*          WHEN '13'.
*            PERFORM build_fcat USING 'CHAR13'   wa_char-char13  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL13' text-003    '40' .
*          WHEN '14'.
*            PERFORM build_fcat USING 'CHAR14'   wa_char-char14  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL14' text-003    '40' .
*          WHEN '15'.
*            PERFORM build_fcat USING 'CHAR15'   wa_char-char15  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL15' text-003    '40' .
*          WHEN '16'.
*            PERFORM build_fcat USING 'CHAR16'   wa_char-char16  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL16' text-003    '40' .
*          WHEN '17'.
*            PERFORM build_fcat USING 'CHAR17'   wa_char-char17  '40' .
*             PERFORM build_fcat USING 'PRUEFBEMKTL17' text-003    '40'.
*          WHEN '18'.
*            PERFORM build_fcat USING 'CHAR18'   wa_char-char18  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL18' text-003    '40' .
*          WHEN '19'.
*            PERFORM build_fcat USING 'CHAR19'   wa_char-char19  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL19' text-003    '40' .
*          WHEN '20'.
*            PERFORM build_fcat USING 'CHAR20'   wa_char-char20  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL20' text-003    '40' .
*          WHEN '21'.
*            PERFORM build_fcat USING 'CHAR21'   wa_char-char21  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL21' text-003    '40' .
*          WHEN '22'.
*            PERFORM build_fcat USING 'CHAR22'   wa_char-char22  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL22' text-003    '40' .
*          WHEN '23'.
*            PERFORM build_fcat USING 'CHAR23'   wa_char-char23  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL23' text-003    '40' .
*          WHEN '24'.
*            PERFORM build_fcat USING 'CHAR24'   wa_char-char24  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL24' text-003    '40' .
*          WHEN '25'.
*            PERFORM build_fcat USING 'CHAR25'   wa_char-char25  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL25' text-003    '40'.
*          WHEN '26'.
*            PERFORM build_fcat USING 'CHAR26'   wa_char-char26  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL26' text-003    '40' .
*          WHEN '27'.
*            PERFORM build_fcat USING 'CHAR27'   wa_char-char27  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL27' text-003    '40' .
*          WHEN '28'.
*            PERFORM build_fcat USING 'CHAR28'   wa_char-char28  '40' .
*            PERFORM build_fcat USING 'PRUEFBEMKTL28' text-003    '40' .
*          WHEN '29'.
*            PERFORM build_fcat USING 'CHAR29'   wa_char-char29  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL29' text-003    '40'.
*          WHEN '30'.
*            PERFORM build_fcat USING 'CHAR30'   wa_char-char30  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL30' text-003    '40'.
*          WHEN '31'.
*            PERFORM build_fcat USING 'CHAR31'   wa_char-char31  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL31' text-003    '40'.
*          WHEN '32'.
*            PERFORM build_fcat USING 'CHAR32'   wa_char-char32  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL32' text-003    '40'.
*          WHEN '33'.
*            PERFORM build_fcat USING 'CHAR33'   wa_char-char33  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL33' text-003    '40'.
*          WHEN '34'.
*            PERFORM build_fcat USING 'CHAR34'   wa_char-char34  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL34' text-003    '40'.
*          WHEN '35'.
*            PERFORM build_fcat USING 'CHAR35'   wa_char-char35  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL35' text-003    '40'.
*          WHEN '36'.
*            PERFORM build_fcat USING 'CHAR36'   wa_char-char36  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL36' text-003    '40'.
*          WHEN '37'.
*            PERFORM build_fcat USING 'CHAR37'   wa_char-char37  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL37' text-003    '40'.
*          WHEN '38'.
*            PERFORM build_fcat USING 'CHAR38'   wa_char-char38  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL38' text-003    '40'.
*          WHEN '39'.
*            PERFORM build_fcat USING 'CHAR39'   wa_char-char39  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL39' text-003    '40'.
*          WHEN '40'.
*            PERFORM build_fcat USING 'CHAR40'   wa_char-char40  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL40' text-003    '40'.
*          WHEN '41'.
*            PERFORM build_fcat USING 'CHAR41'   wa_char-char41  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL41' text-003    '40'.
*          WHEN '42'.
*            PERFORM build_fcat USING 'CHAR42'   wa_char-char42  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL42' text-003    '40'.
*          WHEN '43'.
*            PERFORM build_fcat USING 'CHAR43'   wa_char-char43  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL43' text-003    '40'.
*          WHEN '44'.
*            PERFORM build_fcat USING 'CHAR44'   wa_char-char44  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL44' text-003    '40'.
*          WHEN '45'.
*            PERFORM build_fcat USING 'CHAR45'   wa_char-char45  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL45' text-003    '40'.
*          WHEN '46'.
*            PERFORM build_fcat USING 'CHAR46'   wa_char-char46  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL46' text-003    '40'.
*          WHEN '47'.
*            PERFORM build_fcat USING 'CHAR47'   wa_char-char47  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL47' text-003    '40'.
*          WHEN '48'.
*            PERFORM build_fcat USING 'CHAR48'   wa_char-char48  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL48' text-003    '40'.
*          WHEN '49'.
*            PERFORM build_fcat USING 'CHAR49'   wa_char-char49  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL49' text-003    '40'.
*          WHEN '50'.
*            PERFORM build_fcat USING 'CHAR50'   wa_char-char50  '40'.
*            PERFORM build_fcat USING 'PRUEFBEMKTL50' text-003    '40'.
*
*          WHEN 'OTHERS'.
*            EXIT.
*        ENDCASE.
*      ENDDO.
*
*
*
*    ENDIF.
*  ENDIF.


ENDFORM.                    " BUILD_CATALOG
*&---------------------------------------------------------------------*
*&      Form  BUILD_FCAT
*&---------------------------------------------------------------------*
FORM build_fcat USING field TYPE slis_fieldname
                      text  TYPE dd03p-scrtext_l
                      leng  TYPE dd03p-outputlen.
  col = col + 1.
  w_fcat-fieldname = field.
  w_fcat-seltext_l = text.
  w_fcat-outputlen = leng.
  w_fcat-seltext_s = w_fcat-seltext_m = w_fcat-seltext_l.
*  w_fcat-tabname   = 'I_FINAL'.
  w_fcat-col_pos   = col.
  APPEND w_fcat TO i_fcat.
  CLEAR w_fcat.
ENDFORM.                    "build_fcat
*&---------------------------------------------------------------------*
*&      Form  GET_INSP_RESULTS
*&---------------------------------------------------------------------*

FORM get_insp_results .
  DATA :var TYPE i.

  CALL FUNCTION 'QEEM_GET_CHARACTERISTIC_DATA'
    EXPORTING
      i_prueflos        = wa_qals-prueflos
    TABLES
      t_qamktab         = i_qamkr
    EXCEPTIONS
      no_data_found     = 1
      internal_problems = 2
      OTHERS            = 3.
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

** Code Added on 20.08.2009
  DATA : v_value TYPE qamkr-mittelwert,
         v_value1(10) TYPE c,
         v_range1 TYPE plmkb-kurztext,
         v_range2 TYPE plmkb-kurztext.


  LOOP AT i_qamkr INTO wa_qamkr.
    var = var + 1.

    CALL FUNCTION 'QSS4_PREPARE_CHAR_SUM_DATA'
      EXPORTING
        i_qamkr     = wa_qamkr
        i_nkstellof = '0'
      IMPORTING
        e_qamkr     = wa_qamkr
*       E_QAQEE     =
      .
    IF v_result = 'X'.
      temp_final-charg = 'SPECS'.
      CASE var.
        WHEN '1'.
          temp_final-char1 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt1 = w_qasr-pruefbemkt.
         endif.

        WHEN '2'.
          temp_final-char2 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt2 = w_qasr-pruefbemkt.
         endif.

        WHEN '3'.
          temp_final-char3 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt3 = w_qasr-pruefbemkt.
         endif.

        WHEN '4'.
          temp_final-char4 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt4 = w_qasr-pruefbemkt.
         endif.

        WHEN '5'.
          temp_final-char5 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt5 = w_qasr-pruefbemkt.
         endif.

        WHEN '6'.
          temp_final-char6 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt6 = w_qasr-pruefbemkt.
         endif.

        WHEN '7'.
          temp_final-char7 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt7 = w_qasr-pruefbemkt.
         endif.

        WHEN '8'.
          temp_final-char8 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt8 = w_qasr-pruefbemkt.
         endif.

        WHEN '9'.
          temp_final-char9 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt9 = w_qasr-pruefbemkt.
         endif.

        WHEN '10'.
          temp_final-char10 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt10 = w_qasr-pruefbemkt.
         endif.

        WHEN '11'.
          temp_final-char11 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt11 = w_qasr-pruefbemkt.
         endif.

        WHEN '12'.
          temp_final-char12 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt12 = w_qasr-pruefbemkt.
         endif.

        WHEN '13'.
          temp_final-char13 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt13 = w_qasr-pruefbemkt.
         endif.

        WHEN '14'.
          temp_final-char14 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt14 = w_qasr-pruefbemkt.
         endif.

        WHEN '15'.
          temp_final-char15 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt15 = w_qasr-pruefbemkt.
         endif.

        WHEN '16'.
          temp_final-char16 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt16 = w_qasr-pruefbemkt.
         endif.

        WHEN '17'.
          temp_final-char17 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt17 = w_qasr-pruefbemkt.
         endif.

        WHEN '18'.
          temp_final-char18 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt18 = w_qasr-pruefbemkt.
         endif.

        WHEN '19'.
          temp_final-char19 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt19 = w_qasr-pruefbemkt.
         endif.

        WHEN '20'.
          temp_final-char20 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt20 = w_qasr-pruefbemkt.
         endif.

        WHEN '21'.
          temp_final-char21 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt21 = w_qasr-pruefbemkt.
         endif.

        WHEN '22'.
          temp_final-char22 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt22 = w_qasr-pruefbemkt.
         endif.

        WHEN '23'.
          temp_final-char23 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt23 = w_qasr-pruefbemkt.
         endif.

        WHEN '24'.
          temp_final-char24 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt24 = w_qasr-pruefbemkt.
         endif.

        WHEN '25'.
          temp_final-char25 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt25 = w_qasr-pruefbemkt.
         endif.

        WHEN '26'.
          temp_final-char26 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt26 = w_qasr-pruefbemkt.
         endif.

        WHEN '27'.
          temp_final-char27 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt27 = w_qasr-pruefbemkt.
         endif.

        WHEN '28'.
          temp_final-char28 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt28 = w_qasr-pruefbemkt.
         endif.

        WHEN '29'.
          temp_final-char29 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt29 = w_qasr-pruefbemkt.
         endif.
        WHEN '30'.
          temp_final-char30 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt30 = w_qasr-pruefbemkt.
         endif.
        WHEN '31'.
          temp_final-char31 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt31 = w_qasr-pruefbemkt.
         endif.
        WHEN '32'.
          temp_final-char32 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt32 = w_qasr-pruefbemkt.
         endif.

        WHEN '33'.
          temp_final-char33 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt33 = w_qasr-pruefbemkt.
         endif.

        WHEN '34'.
          temp_final-char34 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt34 = w_qasr-pruefbemkt.
         endif.

        WHEN '35'.
          temp_final-char35 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt35 = w_qasr-pruefbemkt.
         endif.
        WHEN '36'.
          temp_final-char36 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt36 = w_qasr-pruefbemkt.
         endif.
        WHEN '37'.
          temp_final-char37 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt37 = w_qasr-pruefbemkt.
         endif.
        WHEN '38'.
          temp_final-char38 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt38 = w_qasr-pruefbemkt.
         endif.
        WHEN '39'.
          temp_final-char39 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt39 = w_qasr-pruefbemkt.
         endif.
        WHEN '40'.
          temp_final-char40 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt40 = w_qasr-pruefbemkt.
         endif.
        WHEN '41'.
          temp_final-char41 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt41 = w_qasr-pruefbemkt.
         endif.
        WHEN '42'.
          temp_final-char42 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt42 = w_qasr-pruefbemkt.
         endif.
        WHEN '43'.
          temp_final-char43 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt43 = w_qasr-pruefbemkt.
         endif.
        WHEN '44'.
          temp_final-char44 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt44 = w_qasr-pruefbemkt.
         endif.
        WHEN '45'.
          temp_final-char45 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt45 = w_qasr-pruefbemkt.
         endif.
        WHEN '46'.
          temp_final-char46 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt46 = w_qasr-pruefbemkt.
         endif.
        WHEN '47'.
          temp_final-char47 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt47 = w_qasr-pruefbemkt.
         endif.
        WHEN '48'.
          temp_final-char48 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt48 = w_qasr-pruefbemkt.
         endif.
        WHEN '49'.
          temp_final-char49 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt49 = w_qasr-pruefbemkt.
         endif.
        WHEN '50'.
          temp_final-char50 = wa_qamkr-tolgrenze.
          READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  merknr   = wa_qamkr-merknr.
         if sy-subrc is INITIAL.
         wa_final-pruefbemkt50 = w_qasr-pruefbemkt.
         endif.
      ENDCASE.
      temp_final-line_color = 'C410'.
    ELSE.
      CLEAR :temp_final.
    ENDIF.

* Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
    CLEAR : w_qasr.
    READ TABLE i_qasr INTO w_qasr WITH KEY
                                  prueflos = wa_qamkr-prueflos
                                  vorglfnr = wa_qamkr-vorglfnr
                                  merknr   = wa_qamkr-merknr.
* End of Addition by Ajay on 10.08.2009
    IF sy-subrc IS INITIAL.

****  Code Added on 25.08.2009
      DATA : v_value123 TYPE string.

      IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
        PERFORM convert_to_char USING  wa_qamkr-mittelwert
                                       wa_qamkr-stellen
                                       w_qasr-minwert
                                       w_qasr-maxwert
                                CHANGING v_value123.
        CONDENSE v_value123.

        IF v_value123 EQ ' ' AND wa_qamkr-dummy10 = 'M'
          OR
         v_value123 EQ '0' AND wa_qamkr-dummy10 = 'M'.

          v_value123 = w_qasr-pruefbemkt.

        ENDIF.

      ELSE.

        IF wa_qamkr-code1 IS INITIAL.
          wa_qamkr-code1 = w_qasr-code1.
        ENDIF.
        PERFORM get_code_desc USING wa_qamkr-katalgart1
                                    wa_qamkr-code1
                                    wa_qamkr-auswmenge1
                          CHANGING  v_value123.

      ENDIF.

**code Added on santosh by 28-07-2014
*      break pmg-bp.

*      CASE wa_qals-prueflos+0(2).
*        WHEN '03'.
*          IF v_lines IS INITIAL.
*            DESCRIBE TABLE i_qamkr LINES v_lines.
*          ENDIF.
*        WHEN '04'.
*
*          DATA flag1 TYPE c.
*          IF flag1 IS  INITIAL.
*            var = var + v_lines.
*            flag1 = 'X'.
*          ENDIF.
*
*      ENDCASE.
**code Added on santosh by 28-07-2014
      CASE var.

        WHEN '1'.
         wa_final-char1 = v_value123.
        WHEN '2'.
          wa_final-char2 = v_value123.
        WHEN '3'.
          wa_final-char3 = v_value123.
        WHEN '4'.
          wa_final-char4 = v_value123.
        WHEN '5'.
          wa_final-char5 = v_value123.
        WHEN '6'.
          wa_final-char6 = v_value123.
        WHEN '7'.
          wa_final-char7 = v_value123.
        WHEN '8'.
          wa_final-char8 = v_value123.
        WHEN '9'.
          wa_final-char9 = v_value123.
        WHEN '10'.
          wa_final-char10 = v_value123.
        WHEN '11'.
          wa_final-char11 = v_value123.
        WHEN '12'.
          wa_final-char12 = v_value123.
        WHEN '13'.
          wa_final-char13 = v_value123.
        WHEN '14'.
          wa_final-char14 = v_value123.
        WHEN '15'.
          wa_final-char15 = v_value123.
        WHEN '16'.
          wa_final-char16 = v_value123.
        WHEN '17'.
          wa_final-char17 = v_value123.
        WHEN '18'.
          wa_final-char18 = v_value123.
        WHEN '19'.
          wa_final-char19 = v_value123.
        WHEN '20'.
          wa_final-char20 = v_value123.
        WHEN '21'.
          wa_final-char21 = v_value123.
        WHEN '22'.
          wa_final-char22 = v_value123.
        WHEN '23'.
          wa_final-char23 = v_value123.
        WHEN '24'.
          wa_final-char24 = v_value123.
        WHEN '25'.
          wa_final-char25 = v_value123.
        WHEN '26'.
          wa_final-char26 = v_value123.
        WHEN '27'.
          wa_final-char27 = v_value123.
        WHEN '28'.
          wa_final-char28 = v_value123.
        WHEN '29'.
          wa_final-char29 = v_value123.
        WHEN '30'.
          wa_final-char30 = v_value123.
        WHEN '31'.
          wa_final-char31 = v_value123.
        WHEN '32'.
          wa_final-char32 = v_value123.
        WHEN '33'.
          wa_final-char33 = v_value123.
        WHEN '34'.
          wa_final-char34 = v_value123.
        WHEN '35'.
          wa_final-char35 = v_value123.
        WHEN '36'.
          wa_final-char36 = v_value123.
        WHEN '37'.
          wa_final-char37 = v_value123.
        WHEN '38'.
          wa_final-char38 = v_value123.
        WHEN '39'.
          wa_final-char39 = v_value123.
        WHEN '40'.
          wa_final-char40 = v_value123.
        WHEN '41'.
          wa_final-char41 = v_value123.
        WHEN '42'.
          wa_final-char42 = v_value123.
        WHEN '43'.
          wa_final-char43 = v_value123.
        WHEN '44'.
          wa_final-char44 = v_value123.
        WHEN '45'.
          wa_final-char45 = v_value123.
        WHEN '46'.
          wa_final-char46 = v_value123.
        WHEN '47'.
          wa_final-char47 = v_value123.
        WHEN '48'.
          wa_final-char48 = v_value123.
        WHEN '49'.
          wa_final-char49 = v_value123.
        WHEN '50'.
          wa_final-char50 = v_value123.
*        WHEN '1'.
*
*           wa_final-char1 = v_value123.
*
**          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
**            PERFORM convert_to_char USING  wa_qamkr-mittelwert
**                                         wa_qamkr-stellen
**                                CHANGING wa_final-char1.
*** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
**            IF wa_final-char1 EQ '               0'.
**              wa_final-char1 = w_qasr-pruefbemkt.
**            ENDIF.
*** End of Addition by Ajay on 10.08.2009
**          ELSE.
*** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
**            IF wa_qamkr-code1 IS INITIAL.
**              wa_qamkr-code1 = w_qasr-code1.
**            ENDIF.
*** End of Addition by Ajay on 10.08.2009
**            PERFORM get_code_desc USING wa_qamkr-katalgart1
*** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
**                                        wa_qamkr-code1
*** End of Addition by Ajay on 27.07.2009
**                                wa_qamkr-auswmenge1
**                           CHANGING wa_final-char1.
**          ENDIF.
*
*         WHEN '2'.
*
*             wa_final-char2 = v_value123.
*
**          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
**            PERFORM convert_to_char USING  wa_qamkr-mittelwert
**                                         wa_qamkr-stellen
**                                CHANGING wa_final-char2.
*** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
**            IF wa_final-char2 EQ '               0'.
**              wa_final-char2 = w_qasr-pruefbemkt.
**            ENDIF.
*** End of Addition by Ajay on 10.08.2009
**          ELSE.
*** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
**            IF wa_qamkr-code1 IS INITIAL.
**              wa_qamkr-code1 = w_qasr-code1.
**            ENDIF.
*** End of Addition by Ajay on 10.08.2009
**            PERFORM get_code_desc USING wa_qamkr-katalgart1
*** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
**                                        wa_qamkr-code1
*** End of Addition by Ajay on 27.07.2009
**                                        wa_qamkr-auswmenge1
**                                   CHANGING wa_final-char2.
**          ENDIF.
*
*        WHEN '3'.
*
*             wa_final-char3 = v_value123.
*
**          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
**            PERFORM convert_to_char USING  wa_qamkr-mittelwert
**                                         wa_qamkr-stellen
**                                CHANGING wa_final-char3.
*** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
**            IF wa_final-char3 EQ '               0'.
**              wa_final-char3 = w_qasr-pruefbemkt.
**            ENDIF.
*** End of Addition by Ajay on 10.08.2009
**          ELSE.
*** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
**            IF wa_qamkr-code1 IS INITIAL.
**              wa_qamkr-code1 = w_qasr-code1.
**            ENDIF.
*** End of Addition by Ajay on 10.08.2009
**            PERFORM get_code_desc USING wa_qamkr-katalgart1
*** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
**                                        wa_qamkr-code1
*** End of Addition by Ajay on 27.07.2009
**                                wa_qamkr-auswmenge1
**                           CHANGING wa_final-char3.
**          ENDIF.
*
*        WHEN '4'.
*
*               wa_final-char4 = v_value123.
*
**          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
**            PERFORM convert_to_char USING  wa_qamkr-mittelwert
**                                         wa_qamkr-stellen
**                                CHANGING wa_final-char4.
*** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
**            IF wa_final-char4 EQ '               0'.
**              wa_final-char4 = w_qasr-pruefbemkt.
**            ENDIF.
*** End of Addition by Ajay on 10.08.2009
**          ELSE.
*** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
**            IF wa_qamkr-code1 IS INITIAL.
**              wa_qamkr-code1 = w_qasr-code1.
**            ENDIF.
*** End of Addition by Ajay on 10.08.2009
**            PERFORM get_code_desc USING wa_qamkr-katalgart1
*** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
**                                        wa_qamkr-code1
*** End of Addition by Ajay on 27.07.2009
**                                wa_qamkr-auswmenge1
**                           CHANGING wa_final-char4.
**          ENDIF.
*
*        WHEN '5'.
*
*              wa_final-char5 = v_value123.
*
**          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
***            PERFORM convert_to_char USING  wa_qamkr-mittelwert
***                                           wa_qamkr-stellen
***                                           w_qasr-minwert
***                                           w_qasr-maxwert
***                                CHANGING wa_final-char5.
*** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
**            wa_final-char5 =  v_value123.
**            IF wa_final-char5 EQ '               0'.
**              wa_final-char5 = w_qasr-pruefbemkt.
**            ENDIF.
*** End of Addition by Ajay on 10.08.2009
****** Code Added on 20.08.2009 based on issue 8000000608
**
***            IF NOT w_qasr-minwert IS INITIAL.
***              v_value = w_qasr-minwert.
***              PERFORM range USING v_value
***                                  wa_qamkr-stellen
***                            CHANGING v_maxwert.
***              v_value1 = v_maxwert.
***              CONCATENATE wa_final-char5 '(' INTO v_range1 .
***              CONCATENATE v_range1 v_value1 INTO v_range2.
***              wa_final-char5 = v_range2.
***            ENDIF.
***            IF NOT w_qasr-maxwert IS INITIAL.
***              v_value = w_qasr-maxwert.
***              PERFORM range USING v_value
***                                  wa_qamkr-stellen
***                         CHANGING v_maxwert.
***              CONCATENATE wa_final-char5 v_maxwert INTO
*wa_final-char5
*** SEPARATED BY '-'.
***              CONCATENATE wa_final-char5 ')' INTO wa_final-char5.
***
***            ENDIF.
****** Code Ended on 20.08.2009
**          ELSE.
*** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
**            IF wa_qamkr-code1 IS INITIAL.
**              wa_qamkr-code1 = w_qasr-code1.
**            ENDIF.
*** End of Addition by Ajay on 10.08.2009
**            PERFORM get_code_desc USING wa_qamkr-katalgart1
*** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
**                                        wa_qamkr-code1
*** End of Addition by Ajay on 27.07.2009
**                                wa_qamkr-auswmenge1
**                           CHANGING wa_final-char5.
**          ENDIF.
*
*         WHEN '6'.
*
*                wa_final-char6 = v_value123.
*
**          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
**            PERFORM convert_to_char USING  wa_qamkr-mittelwert
**                                         wa_qamkr-stellen
**                                CHANGING wa_final-char6.
*** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
**            IF wa_final-char6 EQ '               0'.
**              wa_final-char6 = w_qasr-pruefbemkt.
**            ENDIF.
*** End of Addition by Ajay on 10.08.2009
**          ELSE.
*** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
**            IF wa_qamkr-code1 IS INITIAL.
**              wa_qamkr-code1 = w_qasr-code1.
**            ENDIF.
*** End of Addition by Ajay on 10.08.2009
**            PERFORM get_code_desc USING wa_qamkr-katalgart1
*** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
**                                        wa_qamkr-code1
*** End of Addition by Ajay on 27.07.2009
**                                wa_qamkr-auswmenge1
**                           CHANGING wa_final-char6.
**          ENDIF.
*
*        WHEN '7'.
*
*             wa_final-char7 = v_value123.
*
**          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
**            PERFORM convert_to_char USING  wa_qamkr-mittelwert
**                                         wa_qamkr-stellen
**                                CHANGING wa_final-char7.
*** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
**            IF wa_final-char7 EQ '               0'.
**              wa_final-char7 = w_qasr-pruefbemkt.
**            ENDIF.
*** End of Addition by Ajay on 10.08.2009
**          ELSE.
*** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
**            IF wa_qamkr-code1 IS INITIAL.
**              wa_qamkr-code1 = w_qasr-code1.
**            ENDIF.
*** End of Addition by Ajay on 10.08.2009
**            PERFORM get_code_desc USING wa_qamkr-katalgart1
*** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
**                                        wa_qamkr-code1
*** End of Addition by Ajay on 27.07.2009
**                                wa_qamkr-auswmenge1
**                           CHANGING wa_final-char7.
**          ENDIF.
*
*        WHEN '8'.
*
*            wa_final-char8 = v_value123.
*
*
**          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
**            PERFORM convert_to_char USING  wa_qamkr-mittelwert
**                                         wa_qamkr-stellen
**                                CHANGING wa_final-char8.
*** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
**            IF wa_final-char8 EQ '               0'.
**              wa_final-char8 = w_qasr-pruefbemkt.
**            ENDIF.
*** End of Addition by Ajay on 10.08.2009
**          ELSE.
*** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
**            IF wa_qamkr-code1 IS INITIAL.
**              wa_qamkr-code1 = w_qasr-code1.
**            ENDIF.
*** End of Addition by Ajay on 10.08.2009
**            PERFORM get_code_desc USING wa_qamkr-katalgart1
*** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
**                                        wa_qamkr-code1
*** End of Addition by Ajay on 27.07.2009
**                                wa_qamkr-auswmenge1
**                           CHANGING wa_final-char8.
**          ENDIF.
*
*
*        WHEN '9'.
*
*             wa_final-char9 = v_value123.
*
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char9.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char9 EQ '               0'.
*              wa_final-char9 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char9.
*          ENDIF.
*        WHEN '10'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char10.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char10 EQ '               0'.
*              wa_final-char10 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char10.
*          ENDIF.
*        WHEN '11'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char11.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char11 EQ '               0'.
*              wa_final-char11 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char11.
*          ENDIF.
*        WHEN '12'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char12.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char12 EQ '               0'.
*              wa_final-char12 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char12.
*          ENDIF.
*        WHEN '13'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char13.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char13 EQ '               0'.
*              wa_final-char13 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char13.
*          ENDIF.
*        WHEN '14'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char14.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char14 EQ '               0'.
*              wa_final-char14 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char14.
*          ENDIF.
*        WHEN '15'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char15.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char15 EQ '               0'.
*              wa_final-char15 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char15.
*          ENDIF.
*        WHEN '16'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char16.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char16 EQ '               0'.
*              wa_final-char16 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char16.
*          ENDIF.
*        WHEN '17'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char17.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char17 EQ '               0'.
*              wa_final-char17 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char17.
*          ENDIF.
*        WHEN '18'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char18.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char18 EQ '               0'.
*              wa_final-char18 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char18.
*          ENDIF.
*        WHEN '19'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char19.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char19 EQ '               0'.
*              wa_final-char19 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char19.
*          ENDIF.
*        WHEN '20'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char20.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char20 EQ '               0'.
*              wa_final-char20 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char20.
*          ENDIF.
*        WHEN '21'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char21.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char21 EQ '               0'.
*              wa_final-char21 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char21.
*          ENDIF.
*        WHEN '22'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char22.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char22 EQ '               0'.
*              wa_final-char22 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char22.
*          ENDIF.
*        WHEN '23'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char23.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char23 EQ '               0'.
*              wa_final-char23 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char23.
*          ENDIF.
*        WHEN '24'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char24.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char24 EQ '               0'.
*              wa_final-char24 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char24.
*          ENDIF.
*        WHEN '25'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char25.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char25 EQ '               0'.
*              wa_final-char25 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char25.
*          ENDIF.
*        WHEN '26'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char26.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char26 EQ '               0'.
*              wa_final-char26 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char26.
*          ENDIF.
*        WHEN '27'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char27.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char27 EQ '               0'.
*              wa_final-char27 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char27.
*          ENDIF.
*        WHEN '28'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char28.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char28 EQ '               0'.
*              wa_final-char28 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char28.
*          ENDIF.
*        WHEN '29'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char29.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char29 EQ '               0'.
*              wa_final-char29 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char29.
*          ENDIF.
*        WHEN '30'.
*          IF wa_qamkr-steuerkz+1(1) = 'X'."Quanitiative
*            PERFORM convert_to_char USING  wa_qamkr-mittelwert
*                                         wa_qamkr-stellen
*                                CHANGING wa_final-char30.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_final-char30 EQ '               0'.
*              wa_final-char30 = w_qasr-pruefbemkt.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*          ELSE.
** Added by Ajay(71149) on 10.08.2009 as per Issue 8000000450
*            IF wa_qamkr-code1 IS INITIAL.
*              wa_qamkr-code1 = w_qasr-code1.
*            ENDIF.
** End of Addition by Ajay on 10.08.2009
*            PERFORM get_code_desc USING wa_qamkr-katalgart1
** Added by Ajay(71149) on 27.07.2009 as per Issue 8000000450
*                                        wa_qamkr-code1
** End of Addition by Ajay on 27.07.2009
*                                wa_qamkr-auswmenge1
*                           CHANGING wa_final-char30.
*          ENDIF.

      ENDCASE.
*    ENDIF.
    ENDIF. " for sy-subrc i_qasr read statement

  ENDLOOP.


ENDFORM.                    " GET_INSP_RESULTS
*&---------------------------------------------------------------------*
*&      Form  CONVERT_TO_CHAR
*&---------------------------------------------------------------------*

FORM convert_to_char  USING    p_wa_qamkr_mittelwert
                               p_wa_qamkr_stellen     "Added on 25.08
                               p_w_qasr-minwert       "Added on 25.08
                               p_w_qasr-maxwert
                      CHANGING p_wa_final_char1.
  DATA :l_float  TYPE f,
        l_char TYPE cha_class_view-sollwert.

  CALL FUNCTION 'QSS0_FLTP_TO_CHAR_CONVERSION'
    EXPORTING
      i_number_of_digits       = p_wa_qamkr_stellen
      i_fltp_value             = p_wa_qamkr_mittelwert
      i_value_not_initial_flag = 'X'
      i_screen_fieldlength     = 16
    IMPORTING
      e_char_field             = l_char.
  p_wa_final_char1 = l_char.

**** Code Added on 25.08.2009
  IF NOT p_w_qasr-minwert IS INITIAL.

    CLEAR l_char.
    CALL FUNCTION 'QSS0_FLTP_TO_CHAR_CONVERSION'
      EXPORTING
        i_number_of_digits       = p_wa_qamkr_stellen
        i_fltp_value             = p_w_qasr-minwert
        i_value_not_initial_flag = 'X'
        i_screen_fieldlength     = 16
      IMPORTING
        e_char_field             = l_char.

    CONDENSE l_char.
    CONCATENATE p_wa_final_char1 l_char INTO p_wa_final_char1 SEPARATED
  BY '('.

  ENDIF. " p_w_qasr-minwert space

  IF NOT p_w_qasr-maxwert IS INITIAL.

    CLEAR l_char.
    CALL FUNCTION 'QSS0_FLTP_TO_CHAR_CONVERSION'
      EXPORTING
        i_number_of_digits       = p_wa_qamkr_stellen
        i_fltp_value             = p_w_qasr-maxwert
        i_value_not_initial_flag = 'X'
        i_screen_fieldlength     = 16
      IMPORTING
        e_char_field             = l_char.

    CONDENSE l_char.
    CONCATENATE p_wa_final_char1 l_char INTO p_wa_final_char1 SEPARATED
    BY
   '-'.
    CONCATENATE p_wa_final_char1 ')' INTO p_wa_final_char1.

  ENDIF.


**** Code Ended on 25.08.2009



ENDFORM.                    " CONVERT_TO_CHAR
*&---------------------------------------------------------------------*
*&      Form  GET_CODE_DESC
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_WA_QAMKR_KATALOGART  text
*      -->P_WA_QAMKR_CODEGRUPPE  text
*      <--P_WA_FINAL_CHAR2  text
*----------------------------------------------------------------------*
FORM get_code_desc  USING    p_wa_qamkr_katalgart1
* Added by Ajay(71149 as per Issue 8000000450 on 10.08.2009
                             p_wa_qamkr_code1
* End of Addition by Ajay on 10.08.2009
                             p_wa_qamkr_auswmenge1
                    CHANGING p_wa_final_char2.
  SELECT SINGLE kurztext
       FROM qpct
       INTO p_wa_final_char2
       WHERE katalogart EQ p_wa_qamkr_katalgart1
* Commented and Added by Ajay(71149 as per Issue 8000000450 on
* 10.08.2009
*      AND  codegruppe EQ p_wa_qamkr_auswmenge1.
      AND  codegruppe EQ p_wa_qamkr_auswmenge1
      AND  code       EQ p_wa_qamkr_code1
      AND  sprache    EQ sy-langu.
* End of Commenting and Addition by Ajay on 10.08.2009
ENDFORM.                    " GET_CODE_DESC
*&---------------------------------------------------------------------*
*&      Form  DETAIL_LIST_EVENTS
*&---------------------------------------------------------------------*

FORM detail_list_events .
  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
    EXPORTING
      i_list_type     = 0
    IMPORTING
      et_events       = fevents[]
    EXCEPTIONS
      list_type_wrong = 1
      OTHERS          = 2.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

  READ TABLE fevents WITH KEY name = 'TOP_OF_PAGE'.
  IF sy-subrc = 0 .
    fevents-form = 'TOPOFPAGE'.
    MODIFY fevents INDEX sy-tabix.
    CLEAR fevents.
  ENDIF.
ENDFORM.                    " DETAIL_LIST_EVENTS

*&--------------------------------------------------------------------*
*&      Form  TOPOFPAGE
*&--------------------------------------------------------------------*
FORM topofpage.
  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = lt_listheader[].

ENDFORM.                    "TOPOFPAGE
*&---------------------------------------------------------------------*
*&      Form  BUILD_HEADER
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_LT_LISTHEADER  text
*----------------------------------------------------------------------*
FORM build_header  TABLES   p_lt_listheader TYPE  slis_t_listheader.
  "Insert correct name for <...>.
  DATA :v_maktx TYPE makt-maktx.
  SELECT SINGLE maktx
         FROM makt
         INTO v_maktx
       WHERE matnr EQ p_matnr
        AND spras EQ sy-langu.
  READ TABLE i_qals INTO wa_qals INDEX 1.
  CONCATENATE 'Product Name :' v_maktx INTO  p_lt_listheader-info
  SEPARATED BY ''.
  p_lt_listheader-typ = 'S'.
  APPEND p_lt_listheader.

  CONCATENATE 'Material Code. :' p_matnr INTO  p_lt_listheader-info
  SEPARATED BY ''.
  p_lt_listheader-typ = 'S'.
  APPEND p_lt_listheader.
ENDFORM.                    " BUILD_HEADER
*&---------------------------------------------------------------------*
*&      Form  CHECK_UD_DONE
*&---------------------------------------------------------------------*

FORM check_ud_done  USING    p_wa_qals_objnr  TYPE qals-objnr
                    CHANGING p_wa_qals_ud_done TYPE c.

  CLEAR: v_sttxt.
  CALL FUNCTION 'STATUS_TEXT_EDIT'
    EXPORTING
      flg_user_stat    = c_x
      objnr            = p_wa_qals_objnr
      spras            = sy-langu
    IMPORTING
      line             = v_sttxt
    EXCEPTIONS
      object_not_found = 1
      OTHERS           = 2.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

**COde Added on 07.01.2010
*  FIND 'INSP' IN v_sttxt .
*  IF sy-subrc IS INITIAL.
*    p_wa_qals_ud_done = 'X'.
*  ENDIF.
*Code commented on 20.02.2015
*  FIND 'UD' IN v_sttxt.
*  IF sy-subrc IS INITIAL.
*    p_wa_qals_ud_done = 'X'.
*  ENDIF.
* End of code comment
*  FIND 'LTIN' IN v_sttxt.
*  IF sy-subrc IS INITIAL.
*    p_wa_qals_ud_done = 'X'.
*  ENDIF.
*Code Ended on 07.01.2010
* Code added on 20.02.2015
  IF v_sttxt CA 'UD'.
    p_wa_qals_ud_done = 'X'.

  ELSEIF v_sttxt CA 'INSP'.
    p_wa_qals_ud_done = 'X'.

  ENDIF.
* End of code addition
ENDFORM.                    " CHECK_UD_DONE
*&---------------------------------------------------------------------*
*&      Form  GET_BATCH_DATES
*&---------------------------------------------------------------------*

FORM get_batch_dates  USING    p_wa_mch1 TYPE t_mch1
                      CHANGING p_wa_final_hsdat
                               p_wa_final_vfdat.

  IF p_wa_mch1-iprkz = '2'.
    CONCATENATE p_wa_mch1-hsdat+4(2) p_wa_mch1-hsdat+0(4) INTO
    p_wa_final_hsdat SEPARATED BY '/'.
    CONCATENATE p_wa_mch1-vfdat+4(2) p_wa_mch1-vfdat+0(4) INTO
    p_wa_final_vfdat SEPARATED BY '/'.
  ELSE.
    CONCATENATE p_wa_mch1-hsdat+6(2) p_wa_mch1-hsdat+4(2)
    p_wa_mch1-hsdat+0(4)
     INTO p_wa_final_hsdat SEPARATED BY '/'.
    CONCATENATE p_wa_mch1-vfdat+6(2) p_wa_mch1-vfdat+4(2)
    p_wa_mch1-hsdat+0(4) INTO p_wa_final_vfdat SEPARATED BY '/'.
  ENDIF.
ENDFORM.                    " GET_BATCH_DATES
*&---------------------------------------------------------------------*
*&      Form  RANGE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_V_VALUE  text
*      -->P_WA_QAMKR_STELLEN  text
*      <--P_V_MAXWERT  text
*----------------------------------------------------------------------*
FORM range  USING    p_v_value
                     p_wa_qamkr_stellen
            CHANGING p_v_maxwert.
  DATA :     l_char TYPE cha_class_view-sollwert.
  CALL FUNCTION 'QSS0_FLTP_TO_CHAR_CONVERSION'
    EXPORTING
      i_number_of_digits       = p_wa_qamkr_stellen
      i_fltp_value             = p_v_value
      i_value_not_initial_flag = 'X'
      i_screen_fieldlength     = 16
    IMPORTING
      e_char_field             = l_char.
  CONDENSE l_char.
  p_v_maxwert = l_char.
  .


ENDFORM.                    " RANGE
*&---------------------------------------------------------------------*
*&      Form  ADJUST_FINAL_TABLE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM adjust_final_table .

  gt_final[] = i_final[].
*  if it_afvu[] is not initial.


  SORT gt_final BY charg.
  DATA : wa_final1 TYPE t_final.

  LOOP AT gt_final ASSIGNING <fs_final>.

    IF <fs_final>-charg+0(2) = '03'.
      MOVE-CORRESPONDING <fs_final> TO wa_final1.
    ELSEIF <fs_final>-charg+0(2) = '04'.

    ENDIF.

  ENDLOOP.

ENDFORM.                    " ADJUST_FINAL_TABLE
*&---------------------------------------------------------------------*
*&      Form  CALL_PROCESS_PARAMETERS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM call_process_parameters .

  IF i_final[] IS NOT INITIAL.

    SELECT aufpl
           aplzl
           vornr
       FROM afvc
      INTO TABLE it_afvc
      FOR ALL ENTRIES IN i_final
      WHERE aufpl = i_final-aufpl.

    IF sy-subrc IS INITIAL.
      SELECT   aufpl
               aplzl
               slwid
               usr00
               usr01
               usr02
               usr03
               usr04
*               USE04
               usr05
*               USE05
               usr06
*               USE06
*               USE07
               usr07
               usr08
               usr09
               FROM afvu
               INTO CORRESPONDING FIELDS OF TABLE it_afvu
               FOR ALL ENTRIES IN i_final
               WHERE aufpl = i_final-aufpl.
      IF it_afvu IS NOT INITIAL .
        SELECT  * FROM tcn01
          INTO TABLE it_user_fld
          FOR ALL ENTRIES IN it_afvu
          WHERE spras EQ 'EN'
            AND slwid EQ it_afvu-slwid.

      ENDIF.
    ENDIF.
  ENDIF.

  ASSIGN  wa_params TO <fs_params>.

  LOOP AT it_afvu ASSIGNING <fs_afvu>.

    MOVE-CORRESPONDING : <fs_afvu> TO  <fs_params>.

    READ TABLE it_afvc ASSIGNING <fs_afvc>
                        WITH KEY aufpl = <fs_afvu>-aufpl
                                  aplzl = <fs_afvu>-aplzl.
    IF sy-subrc IS INITIAL.
      MOVE <fs_afvc>-vornr TO <fs_params>-vornr.
    ENDIF.

    READ TABLE i_qals ASSIGNING <fs_qals>
                       WITH KEY aufpl = <fs_afvu>-aufpl.

    IF sy-subrc IS INITIAL.
      MOVE : <fs_qals>-aufnr TO <fs_params>-aufnr ,
            <fs_qals>-charg TO <fs_params>-charg ,
            <fs_qals>-matnr TO <fs_params>-matnr .

      IF <fs_params>-aufnr IS INITIAL.

        SELECT SINGLE aufnr
                FROM  afpo
                INTO <fs_params>-aufnr
             WHERE  matnr = <fs_params>-matnr
               AND  charg = <fs_params>-charg.
      ENDIF.
    ENDIF.

    APPEND <fs_params> TO it_params.
  ENDLOOP.


*-->ALV Events
  PERFORM detail_list_events.
*--->ALV Header
  PERFORM build_header TABLES lt_listheader .

  READ TABLE it_user_fld ASSIGNING <fs_user_fld> INDEX 1.
  IF sy-subrc IS INITIAL.
*****
    PERFORM fill_colums USING 'IT_PARAMS' 'AUFPL' 'Order Number' ''.
*PERFORM fill_colums USING 'IT_PARAMS' 'MATNR' 'Material No' ''.
    PERFORM fill_colums USING 'IT_PARAMS' 'CHARG' 'Batch' ''.
*PERFORM fill_colums USING 'IT_PARAMS' 'AUFPL' '1' ''.
    PERFORM fill_colums USING 'IT_PARAMS' 'VORNR' 'Operation/Activity'
    ''.
    PERFORM fill_colums USING 'IT_PARAMS' 'SLWID' 'Field Key' ''.


    PERFORM fill_colums USING 'IT_PARAMS' 'USR00' <fs_user_fld>-swrt0 ''
    .
    PERFORM fill_colums USING 'IT_PARAMS' 'USR01' <fs_user_fld>-swrt1 ''
    .
    PERFORM fill_colums USING 'IT_PARAMS' 'USR02' <fs_user_fld>-swrt2 ''
    .
    PERFORM fill_colums USING 'IT_PARAMS' 'USR03' <fs_user_fld>-swrt3 ''
    .

    PERFORM fill_colums USING 'IT_PARAMS' 'USR04' <fs_user_fld>-swrt4 ''
    .
    PERFORM fill_colums USING 'IT_PARAMS' 'USR05' <fs_user_fld>-swrt5 ''
    .
    PERFORM fill_colums USING 'IT_PARAMS' 'USR06' <fs_user_fld>-swrt6 ''
    .
    PERFORM fill_colums USING 'IT_PARAMS' 'USR07' <fs_user_fld>-swrt7 ''
    .

    PERFORM fill_colums USING 'IT_PARAMS' 'USR08' <fs_user_fld>-swrt8 ''
    .
    PERFORM fill_colums USING 'IT_PARAMS' 'USR09' <fs_user_fld>-swrt9 ''
    .

    CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
     EXPORTING
*   I_INTERFACE_CHECK                 = ' '
*   I_BYPASSING_BUFFER                = ' '
*   I_BUFFER_ACTIVE                   = ' '
       i_callback_program                = sy-repid
*   I_CALLBACK_PF_STATUS_SET          = ' '
*   I_CALLBACK_USER_COMMAND           = ' '
*   I_CALLBACK_TOP_OF_PAGE            = ' '
*   I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
*   I_CALLBACK_HTML_END_OF_LIST       = ' '
*   I_STRUCTURE_NAME                  =
*   I_BACKGROUND_ID                   = ' '
*   I_GRID_TITLE                      =
*   I_GRID_SETTINGS                   =
*   IS_LAYOUT                         =
       it_fieldcat                       = it_fieldcat
*   IT_EXCLUDING                      =
*   IT_SPECIAL_GROUPS                 =
*   IT_SORT                           =
*   IT_FILTER                         =
*   IS_SEL_HIDE                       =
*   I_DEFAULT                         = 'X'
*   I_SAVE                            = ' '
*   IS_VARIANT                        =
           it_events          = fevents[]
*   IT_EVENT_EXIT                     =
*   IS_PRINT                          =
*   IS_REPREP_ID                      =
*   I_SCREEN_START_COLUMN             = 0
*   I_SCREEN_START_LINE               = 0
*   I_SCREEN_END_COLUMN               = 0
*   I_SCREEN_END_LINE                 = 0
*   I_HTML_HEIGHT_TOP                 = 0
*   I_HTML_HEIGHT_END                 = 0
*   IT_ALV_GRAPHICS                   =
*   IT_HYPERLINK                      =
*   IT_ADD_FIELDCAT                   =
*   IT_EXCEPT_QINFO                   =
*   IR_SALV_FULLSCREEN_ADAPTER        =
* IMPORTING
*   E_EXIT_CAUSED_BY_CALLER           =
*   ES_EXIT_CAUSED_BY_USER            =
      TABLES
        t_outtab                          = it_params
     EXCEPTIONS
       program_error                     = 1
       OTHERS                            = 2
              .
    IF sy-subrc IS NOT INITIAL.
      MESSAGE 'No Data Available for Processing Parameters' TYPE 'I'.
* Implement suitable error handling here
    ENDIF.
  ELSE.
    MESSAGE 'No Data Available for Processing Parameters' TYPE 'I'.
  ENDIF.


ENDFORM.                    " CALL_PROCESS_PARAMETERS
*&---------------------------------------------------------------------*
*&      Form  FILL_COLUMS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_3185   text
*      -->P_3186   text
*      -->P_3187   text
*      -->P_3188   text
*----------------------------------------------------------------------*
FORM fill_colums  USING     f1
                            f2
                            f3
                            f4.

  wa_fieldcat-tabname   =  f1.
  wa_fieldcat-fieldname =  f2.
  wa_fieldcat-seltext_m =  f3.
  APPEND wa_fieldcat TO it_fieldcat.
  CLEAR wa_fieldcat.

ENDFORM.                    " FILL_COLUMS
