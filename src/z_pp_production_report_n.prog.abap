*&---------------------------------------------------------------------*
*& Report  Z_SD_NARCOTIC_FORM_C
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  z_pp_production_report_n.

TABLES :j_1irg1.
TYPES: BEGIN OF ty_exchdr,
         trntyp TYPE j_1iexchdr-trntyp,
         exnum  TYPE j_1iexchdr-exnum,
         rdoc   TYPE j_1iexchdr-rdoc,
         rind   TYPE j_1iexchdr-rind,
         kunag  TYPE j_1iexchdr-kunag,
       END OF ty_exchdr,
      BEGIN OF ty_excdtl,
         trntyp TYPE j_1iexchdr-trntyp,
         exnum  TYPE j_1iexchdr-exnum,
*         rdoc   TYPE j_1iexchdr-rdoc,
*         rind   TYPE j_1iexchdr-rind,
*         kunag  TYPE j_1iexchdr-kunag,
        matnr   TYPE j_1iexcdtl-matnr,
        menge   TYPE j_1iexcdtl-menge,

       END OF ty_excdtl,


       BEGIN OF ty_vbrk,
         vbeln TYPE vbrk-vbeln,
         fkart TYPE vbrk-fkart,
         fkdat TYPE vbrk-fkdat,
         kunag TYPE vbrk-kunag,
         knumv TYPE vbrk-knumv,
         taxk4 TYPE vbrk-taxk4,   "TAX CLASS 4
         waerk TYPE vbrk-waerk,   "currency
         kurrf TYPE vbrk-kurrf,   "exchange rate
         netwr TYPE vbrk-netwr,   "net value
       END OF ty_vbrk,

       BEGIN OF ty_vbrp,
         vbeln TYPE vbrp-vbeln,
         posnr TYPE vbrp-posnr,
         fkimg TYPE vbrp-fkimg,
         vrkme TYPE vbrp-vrkme,
         vgbel TYPE vbrp-vgbel,
         vgpos TYPE vbrp-vgpos,
         aubel TYPE vbrp-aubel,
         charg TYPE vbrp-charg,
         netwr TYPE vbrp-netwr,
         fklmg TYPE vbrp-fklmg,
         meins TYPE vbrp-meins,
         aupos TYPE vbrp-aupos,
       END OF ty_vbrp,

       BEGIN OF ty_vbak,
         vbeln TYPE vbak-vbeln,
         kunnr TYPE vbak-kunnr,
         netwr  TYPE vbak-netwr,
         END OF ty_vbak,

         BEGIN OF ty_vbap,              "added on 3.8.18
           vbeln TYPE vbap-vbeln,
           posnr TYPE vbap-posnr,
           netwr TYPE vbap-netwr,
           END OF ty_vbap,

         BEGIN OF ty_konv,
           knumv TYPE konv-knumv,
           kschl TYPE konv-kschl,
           kposn TYPE konv-kposn,
           kbetr TYPE konv-kbetr,
           kwert TYPE konv-kwert,
           END OF ty_konv,

       BEGIN OF ty_rg1,
         mblnr TYPE j_1irg1-mblnr,
         cpudt TYPE j_1irg1-cpudt,
         bwart TYPE j_1irg1-bwart,
         menge TYPE j_1irg1-menge,
         matnr TYPE j_1irg1-matnr,
         charg TYPE j_1irg1-charg,
         rdoc1 TYPE j_1irg1-rdoc1,
      END OF ty_rg1.

TYPES :  BEGIN OF ty_mseg,
         mblnr    TYPE mseg-mblnr,
         bwart    TYPE mseg-bwart,
         matnr    TYPE mseg-matnr,
         werks    TYPE mseg-werks,
         lgort    TYPE mseg-lgort,
         shkzg    TYPE mseg-shkzg,
         erfmg    TYPE mseg-erfmg,
         erfme    TYPE mseg-erfme,
         smbln    TYPE mseg-smbln,
         vbeln_im    TYPE mseg-vbeln_im,
         budat_mkpf  TYPE mseg-budat_mkpf,
         menge     TYPE mseg-menge,
         zeile    TYPE mseg-zeile,
         meins  TYPE mseg-meins,
         END OF ty_mseg,

         BEGIN OF ty_s033,
         sptag   TYPE s033-sptag,
         werks   TYPE s033-werks,
         matnr   TYPE s033-matnr,
         mblnr   TYPE s033-mblnr,
         mzubb   TYPE s033-mzubb, "Receipts
         magbb   TYPE s033-magbb, "Issues

         END OF ty_s033,

         BEGIN OF ty_kna1,
           kunnr TYPE kna1-kunnr,
           name1 TYPE kna1-name1,
           END OF ty_kna1,

           BEGIN OF ty_mkpf,
             mblnr TYPE mkpf-mblnr,
             budat TYPE mkpf-budat,
             END OF ty_mkpf,

             BEGIN OF ty_mseg1,
               bwart        TYPE mseg-bwart   ,
               matnr        TYPE mseg-matnr  ,
               erfmg        TYPE mseg-erfmg   ,
               budat_mkpf   TYPE mseg-budat_mkpf,
               END OF ty_mseg1,

               BEGIN OF ty_lips,
                 vbeln TYPE  lips-vbeln,
                 posnr TYPE  lips-posnr,
                 kcmeng TYPE lips-kcmeng,
                 pstyv TYPE lips-pstyv,
                 END OF ty_lips.

"start of insertion
TYPES : BEGIN OF ty_output1,
dummy1(10)   TYPE c,
plant(10)    TYPE c,
material(20) TYPE c,
fdate(10)    TYPE c,
tdate(10)    TYPE c,
opst(30)     TYPE c,
trq(30)      TYPE c,
tiq(30)      TYPE c,
clst(30)     TYPE c,
uom(4)       TYPE c,
opvl(23)     TYPE c,
trv(23)      TYPE c,
tiv(23)      TYPE c,
clvl(23)     TYPE c,
dummy2(10)   TYPE c,
END OF ty_output1.

DATA : i_output1 TYPE TABLE OF ty_output1,
       output1 TYPE ty_output1.

DATA: fheader TYPE TABLE OF slis_listheader
              WITH NON-UNIQUE DEFAULT KEY
              WITH HEADER LINE INITIAL SIZE 0.
DATA fevents TYPE TABLE OF slis_alv_event
              WITH NON-UNIQUE DEFAULT KEY
              WITH HEADER LINE INITIAL SIZE 0.
"end of insertion

***************************Internal Tables***************************
DATA : it_rg1    TYPE TABLE OF ty_rg1,""j_1irg1,
       it_bal    TYPE TABLE OF j_2irg1bal,
       it_exchdr TYPE TABLE OF ty_exchdr,
       it_excdtl TYPE TABLE OF ty_excdtl,
       it_exchdr1 TYPE TABLE OF ty_exchdr,
       it_vbrk   TYPE TABLE OF ty_vbrk,
       it_vbrp   TYPE TABLE OF ty_vbrp,
       it_lips TYPE TABLE OF ty_lips,
       it_vbak  TYPE TABLE OF ty_vbak, "added on 19.6.18
       it_vbap TYPE TABLE OF ty_vbap, "added on 3.8.18
       it_konv TYPE TABLE OF ty_konv,
       it_kna1 TYPE TABLE OF ty_kna1,
       it_mkpf TYPE TABLE OF ty_mkpf,
       it_final  TYPE TABLE OF zstr_p,
       it_rg   TYPE STANDARD TABLE OF j_2iextrct,
       it_srno  TYPE TABLE OF zstr_p,
        fieldcatalog TYPE TABLE OF slis_fieldcat_alv WITH HEADER LINE,
       i_layout TYPE slis_layout_alv.



DATA : it_msegp  TYPE TABLE OF ty_mseg,
       it_msegp1  TYPE TABLE OF ty_mseg,
       it_msegc  TYPE TABLE OF ty_mseg,
       it_msegx TYPE TABLE OF mseg,
       wa_msegx TYPE mseg,
       wa_msegp  TYPE ty_mseg,
       wa_msegc TYPE ty_mseg,
       wa_msegp1  TYPE ty_mseg,
       it_s033    TYPE TABLE OF ty_s033,
       it_s033t    TYPE TABLE OF ty_s033,
       wa_s033 TYPE ty_s033,
       wa_kna1 TYPE ty_kna1,
       wa_mkpf TYPE ty_mkpf,
       wa_s033t TYPE ty_s033,
       wa_lips TYPE ty_lips.


DATA : w_dr_menge TYPE mseg-erfmg,
       w_cr_menge TYPE mseg-erfmg.

**************************Work Areas*********************************
DATA :  wa_rg1     TYPE ty_rg1,""j_1irg1,
        wa_bal     TYPE j_2irg1bal,
        wa_makt    TYPE makt,
        wa_exchdr  TYPE ty_exchdr,
        wa_excdtl  TYPE ty_excdtl,
        wa_exchdr1  TYPE ty_exchdr,
        wa_vbrk    TYPE ty_vbrk,
        wa_vbrp    TYPE ty_vbrp,
        wa_vbak   TYPE ty_vbak,
        wa_vbap TYPE ty_vbap,
        wa_konv TYPE ty_konv,
        wa_final  TYPE zstr_p,
        wa_final1 TYPE zstr_p,
        wa_final2  TYPE zstr_p.

DATA : fm_name    TYPE  rs38l_fnam,
       v_mon      TYPE string,
       lv_bdate   TYPE j_1irg1-cpudt,
       lv_edate   TYPE j_1irg1-cpudt,
       p_stdate_m TYPE sy-datum,
       c_year(4)  TYPE c,
       c_month(2) TYPE c,
       c_day(2)   TYPE c,
       v_makt     TYPE makt-maktx,
       v_meins    TYPE mseg-meins,   """"
       lv_b1date  TYPE j_1irg1-cpudt,
       lv_e1date  TYPE j_1irg1-cpudt,
       v_charg LIKE vbrp-charg,
       COUNT TYPE I.

*-->> Code Added on 09-08-2014
DATA : l_close  TYPE  j_2irg1bal-cb_finish,
       l_open   TYPE  j_2irg1bal-op_finish,
       lv_close TYPE  j_2iintgr,
       v_qty_cls  TYPE  j_2iintgr,
       lv_open TYPE  j_2iintgr,
       v_lines  TYPE  i.
DATA: lv_vbeln LIKE vbrp-vbeln,
      lv_posnr LIKE vbrp-posnr,
      lv_index TYPE i.

DATA: i TYPE i VALUE 1.
*-->> Code Ended on 09-08-2014
************************************************For total send qty

FIELD-SYMBOLS : <fs_final>  LIKE LINE OF it_final,
                <fs_final1> LIKE LINE OF it_final.

DATA : flag   TYPE c VALUE 'X',
       lv_qty  LIKE wa_final-sendqty,
       lv_tqty LIKE wa_final-tqty.

TYPES : BEGIN OF ty_tqty ,
        cpudt  TYPE cpudt,
        senqty LIKE wa_final-sendqty,
        END OF   ty_tqty.

DATA : it_tqty TYPE ty_tqty OCCURS 0 WITH HEADER LINE,
       it_final_t TYPE  TABLE OF zstr_p.
DATA : it_mseg TYPE TABLE OF mseg,
       wa_mseg TYPE mseg.
DATA : it_mseg1 TYPE TABLE OF ty_mseg1,
      wa_mseg1 TYPE ty_mseg1.

************************************************end of qty

***************************Selection Screen**************************
SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-001.

PARAMETERS : p_matnr TYPE j_1irg1-matnr.
SELECT-OPTIONS: s_date FOR j_1irg1-cpudt.
*             p_from  TYPE j_1irg1-cpudt,
*             p_to    TYPE j_1irg1-cpudt.

SELECTION-SCREEN END OF BLOCK b1.

AT SELECTION-SCREEN ON s_date."p_from.
*  IF p_from+6(2)  NE  '01'.
  IF s_date-low+6(2) NE '01'.
    MESSAGE 'Start Date Must Be Equal to the 1st of the Month' TYPE 'E'.
  ENDIF.

*AT SELECTION-SCREEN ON p_to.
*  IF p_to+4(2) NE p_from+4(2).
*    MESSAGE 'End Date Must be With in Start date Month' TYPE 'E'.
*  ENDIF.


  IF s_date IS NOT INITIAL. "P_FROM
    CALL FUNCTION 'HR_JP_MONTH_BEGIN_END_DATE'
      EXPORTING
        iv_date             = s_date-low "p_from
      IMPORTING
        ev_month_begin_date = lv_bdate
        ev_month_end_date   = lv_edate.
  ENDIF.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_matnr.

  TYPES : BEGIN OF t_f4,
          matnr TYPE mara-matnr,
          extwg TYPE mara-extwg,
          maktx  TYPE makt-maktx,
          END OF t_f4.

  DATA: it_mat TYPE TABLE OF t_f4.

  SELECT
        a~matnr
        a~extwg
        b~maktx
    FROM mara AS a INNER JOIN makt AS b
     ON a~matnr EQ b~matnr
         INTO TABLE it_mat
    WHERE extwg IN ('1','2').



  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield    = 'MATNR'
      dynpprog    = sy-repid
      dynpnr      = sy-dynnr
      dynprofield = 'P_MATNR'
      value_org   = 'S'
    TABLES
      value_tab   = it_mat.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.



START-OF-SELECTION.
*  BREAK pmg-pm02.
  SELECT SINGLE maktx FROM makt INTO v_makt WHERE matnr = p_matnr.
  SELECT SINGLE meins FROM mseg INTO v_meins WHERE matnr = p_matnr.

  PERFORM get_data.
  PERFORM process_data.
  PERFORM display_data.

*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_data .
*  BREAK PMG-PM02.

  SELECT
         mblnr
*         mjahr
         bwart
         matnr
         werks
         lgort
         shkzg
         erfmg
         erfme
         smbln
         budat_mkpf
         vbeln_im
         menge
         zeile
         meins
         FROM mseg
         INTO CORRESPONDING FIELDS OF TABLE it_msegp
         WHERE bwart IN ('311','312','561','601','602','331','911',
                              '912', '562')"" 101,102
           AND matnr EQ p_matnr
           AND lgort IN ('BS01','BS02','BS03','BS04','BS05')
           AND budat_mkpf IN s_date.
*           AND budat_mkpf GE p_from
*           AND budat_mkpf LE p_to.

  SELECT
          * FROM mseg
         INTO CORRESPONDING FIELDS OF TABLE it_mseg
         WHERE bwart IN ('311','312','561','601','602','331')
           AND matnr EQ p_matnr
           AND lgort IN ('BS01','BS02','BS03','BS04','BS05')
           AND budat_mkpf IN s_date.
*           AND budat_mkpf GE p_from
*           AND budat_mkpf LE p_to.
  SELECT
        mblnr
*       mjahr
       bwart
       matnr
       werks
       lgort
       shkzg
       erfmg
       erfme
       smbln
       budat_mkpf
       vbeln_im
       FROM mseg
       INTO CORRESPONDING FIELDS OF TABLE it_msegc
       WHERE bwart EQ '911'
         AND matnr EQ p_matnr
         AND lgort IN ('BS01','BS02','BS03','BS04','BS05')
         AND budat_mkpf IN s_date.
*         AND budat_mkpf GE p_from
*         AND budat_mkpf LE p_to.
  "start of insertion
  SELECT bwart
       matnr erfmg budat_mkpf zeile FROM mseg INTO
    CORRESPONDING FIELDS OF TABLE it_msegx
    WHERE bwart IN ('311','302','701','702')
    AND matnr EQ p_matnr
    AND budat_mkpf IN s_date.
  "end of insertion

  it_msegp1[] = it_msegp[].

  LOOP AT it_msegp INTO wa_msegp.
    READ TABLE it_msegp1 INTO wa_msegp1 WITH KEY
      mblnr = wa_msegp-smbln.
    IF sy-subrc IS INITIAL.
      DELETE it_msegp .
      DELETE it_msegp WHERE mblnr = wa_msegp-smbln.

    ENDIF.
  ENDLOOP.


  APPEND LINES OF it_msegc TO it_msegp.
*  break pmg-bp.
**---> newly added
  DATA :  it_msegp1  TYPE TABLE OF ty_mseg,
          wa_msegp1 TYPE ty_mseg.
  SORT it_msegp BY mblnr.
  LOOP AT it_msegp INTO wa_msegp.
    MOVE-CORRESPONDING : wa_msegp TO wa_msegp1.
    COLLECT wa_msegp1 INTO it_msegp1.
    CLEAR wa_msegp.
  ENDLOOP.

  it_msegp[] = it_msegp1[].
**--->New added
  SORT it_msegp BY budat_mkpf.
  IF  it_msegp IS NOT INITIAL.
    SELECT sptag
           werks
           matnr
           mblnr
           mzubb
           magbb
           FROM s033
           INTO TABLE it_s033
           FOR ALL ENTRIES IN it_msegp
           WHERE sptag = it_msegp-budat_mkpf
             AND matnr = it_msegp-matnr.
*             AND mblnr = it_msegp-mblnr.
  ENDIF.
  "start of insertion
  IF it_s033 IS NOT INITIAL.
    SELECT mblnr budat FROM mkpf
      INTO TABLE it_mkpf
      FOR ALL ENTRIES IN it_s033
      WHERE mblnr = it_s033-mblnr.
  ENDIF.

  SELECT bwart matnr erfmg budat_mkpf
  FROM mseg
    INTO CORRESPONDING FIELDS OF TABLE it_mseg1
     WHERE
    bwart = '911' AND
    matnr EQ p_matnr AND
    budat_mkpf IN s_date.
*    budat_mkpf GE p_from
*    AND budat_mkpf LE p_to.

  "end of insertion

  LOOP AT it_s033 INTO wa_s033.
    MOVE-CORRESPONDING wa_s033 TO wa_s033t.
    COLLECT wa_s033t INTO it_s033t.
    CLEAR wa_s033t.

  ENDLOOP.
  it_s033[] = it_s033t.

  SORT it_s033 BY sptag ASCENDING.

  IF s_date IS NOT INITIAL. "P_FROM
** check starting date is not initial and decrease one month back.
    CALL FUNCTION 'HRAR_SUBTRACT_MONTH_TO_DATE'
      EXPORTING
        date                 = s_date-low
      IMPORTING
        date_minus_one_month = p_stdate_m.
  ENDIF.

*  break pmg-bp.
  IF it_msegp IS NOT INITIAL.
    SELECT *
      FROM j_1irg1
      INTO CORRESPONDING FIELDS OF TABLE it_rg1
      FOR ALL ENTRIES IN it_msegp
      WHERE matnr EQ it_msegp-matnr
        AND mblnr EQ it_msegp-mblnr
*      AND bwart IN ('601' )
      AND cpudt IN s_date.
*        AND cpudt GE p_from ""p_stdate_m
*        AND cpudt LE p_to.
*      AND  lgort IN ('BS01','BS02','BS03','BS04','BS05','SF01')
*      AND  rdoc1 NE ''.
  ENDIF.

  IF NOT it_rg1[] IS INITIAL.
    SELECT trntyp
           exnum
           rdoc
           rind
           kunag
      FROM j_1iexchdr
      INTO TABLE it_exchdr
      FOR ALL ENTRIES IN it_rg1
      WHERE trntyp = 'DLFC'
       AND exnum = it_rg1-rdoc1.


*->customer address
    SELECT trntyp
           exnum
           rdoc
           rind
           kunag
     FROM j_1iexchdr
     INTO TABLE it_exchdr1
     FOR ALL ENTRIES IN it_rg1
     WHERE trntyp = 'OTHR'
      AND exnum = it_rg1-rdoc1.

    IF it_exchdr1 IS NOT INITIAL.
      SELECT trntyp
             exnum
                matnr
                menge
           FROM j_1iexcdtl
           INTO TABLE it_excdtl
           FOR ALL ENTRIES IN it_exchdr1
           WHERE trntyp = 'OTHR'
             AND exnum = it_exchdr1-exnum.
    ENDIF.

    SELECT *
   FROM  j_2irg1bal
   INTO CORRESPONDING FIELDS OF TABLE it_bal
  WHERE  exgrp EQ 11
  AND datum IN s_date
*  AND   datum GE p_from""p_stdate_m
*  AND   datum LE p_to
  AND    matnr EQ p_matnr.

    DELETE it_exchdr1 WHERE exnum = ''.
  ENDIF.

*  BREAK pmg-pm02.
  IF NOT it_msegp[] IS INITIAL.

*  SELECT vbeln
*           fkart
*           fkdat
*           kunag
*      FROM vbrk
*      INTO TABLE it_vbrk
*      FOR ALL ENTRIES IN it_msegp
*      WHERE vbeln = it_msegp-vbeln_im.
*    ENDIF.
*
*    if it_vbrk[] is NOT INITIAL.
*       SELECT vbeln
*           posnr
*           fkimg
*           vrkme
*           vgbel
*           vgpos
*           aubel
*           charg
*      FROM vbrp
*      INTO TABLE it_vbrp
*      FOR ALL ENTRIES IN it_vbrk
*      WHERE vgbel = it_vbrk-vbeln.
*
*    endif.

    SELECT vbeln
           posnr
           fkimg
           vrkme
           vgbel
           vgpos
           aubel
           charg
           netwr
           fklmg
           meins  "base unit of measure
           aupos
      FROM vbrp
      INTO CORRESPONDING FIELDS OF TABLE it_vbrp
      FOR ALL ENTRIES IN it_msegp
      WHERE vgbel = it_msegp-vbeln_im.
  ENDIF.

  IF it_vbrp[] IS NOT INITIAL.

    SELECT vbeln
           fkart
           fkdat
           kunag
           knumv
           taxk4
           waerk
           kurrf
           netwr
      FROM vbrk
      INTO TABLE it_vbrk
      FOR ALL ENTRIES IN it_vbrp
      WHERE vbeln = it_vbrp-vbeln.

    SELECT vbeln      "added on 29.08.2018
           posnr
           kcmeng pstyv FROM lips
      INTO CORRESPONDING FIELDS OF TABLE it_lips
      FOR ALL ENTRIES IN it_vbrp
      WHERE vbeln = it_vbrp-vgbel.
*      AND pstyv = 'ZMTS'.
  ENDIF.

  ""START OF INSERTION
  SELECT vbeln kunnr netwr FROM vbak INTO TABLE it_vbak
    FOR ALL ENTRIES IN it_vbrp
    WHERE vbeln = it_vbrp-aubel.

  SELECT vbeln                            "added on 3.8.18
         posnr
         netwr FROM vbap INTO TABLE it_vbap
    FOR ALL ENTRIES IN it_vbrp
    WHERE vbeln = it_vbrp-aubel.

  IF it_vbak IS NOT INITIAL.
    SELECT kunnr
           name1 FROM kna1 INTO TABLE it_kna1
      FOR ALL ENTRIES IN it_vbak
      WHERE kunnr = it_vbak-kunnr.
  ENDIF.

  SELECT knumv
         kschl
         kposn
         kbetr
         kwert FROM konv
          INTO TABLE it_konv
          FOR ALL ENTRIES IN it_vbrk
          WHERE knumv = it_vbrk-knumv.


ENDFORM.                    " GET_DATA
*&---------------------------------------------------------------------*
*&      Form  PROCESS_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM process_data .
  break pmg-pm02.
  fheader-typ = 'H'.
  fheader-info = 'PRODUCTION SALE ORDER REPORT'."(INDIGENOUS MATERIAL)'.
  APPEND fheader.
  CLEAR fheader.

  fheader-typ = 'S'.
  fheader-key = s_date-low.
  CONCATENATE fheader-key 'TO' s_date-high INTO fheader-info
                          SEPARATED BY space.
  CLEAR fheader-key.
  fheader-key = 'DATE: '.
  APPEND fheader.
  CLEAR fheader.


  fheader-typ = 'S'.
  fheader-info = p_matnr.
*    CONCATENATE fheader-key 'TO' matnr-high INTO fheader-info
*                            SEPARATED BY space.
  CLEAR fheader-key.
  fheader-key = 'MATERIAL : '.
  APPEND fheader.
  CLEAR fheader.

  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
    EXPORTING
      i_list_type     = 0
    IMPORTING
      et_events       = fevents[]
    EXCEPTIONS
      list_type_wrong = 1
      OTHERS          = 2.
  READ TABLE fevents WITH KEY name = 'TOP_OF_PAGE'.
  IF sy-subrc = 0.
    fevents-form = 'TOPOFPAGE'.
    MODIFY fevents INDEX sy-tabix.
    CLEAR fevents.
  ENDIF.

  READ TABLE fevents WITH KEY name = 'USER_COMMAND'.
  IF sy-subrc = 0.
    fevents-form = 'USER_COMMAND'.
    MODIFY fevents INDEX sy-tabix.
    CLEAR fevents.
  ENDIF.

  PERFORM topofpage.


  "start of insertion
*  data: v_no TYPE i,
*        v_no1 TYPE i.
*  v_no = s_date-high - s_date-low.
*  v_no1 = v_no + 1.
  DELETE ADJACENT DUPLICATES FROM it_s033 COMPARING sptag.
*  do v_no1 TIMES.
*  wa_final-datum = s_date-high.
*  wa_final-v_makt = v_makt.
*  wa_final-vrkme = v_meins.

**  do 2 TIMES.
*BREAK pmg-pm02.
*    wa_final-datum = s_date-low.
*    wa_final-v_makt = v_makt.
*    wa_final-vrkme = v_meins.
*    append wa_final to it_final.
*    wa_final-datum = s_date-high.
*    wa_final-v_makt = v_makt.
*    wa_final-vrkme = v_meins.
*    append wa_final to it_final.
**    enddo.
  "end of insertion

  LOOP AT it_s033 INTO wa_s033." WHERE sptag = s_date-high.
*--->Opening balance

    SELECT SUM( mzubb ) SUM( magbb ) INTO (w_dr_menge , w_cr_menge)
         FROM s033
        WHERE sptag < s_date-low "p_from
          AND matnr = p_matnr
          AND lgort IN ('BS01','BS02','BS03','BS04','BS05').

    AT NEW sptag.
      wa_final-qty_beg =  w_dr_menge - w_cr_menge.    "opening stock
    ENDAT.
*    READ TABLE it_msegp INTO wa_msegp WITH  KEY budat_mkpf = wa_s033-sptag
*                                      mblnr = wa_s033-mblnr.
    DELETE ADJACENT DUPLICATES FROM it_msegp COMPARING mblnr."vbeln_im."budat_mkpf.
    LOOP AT it_msegp INTO wa_msegp WHERE budat_mkpf = wa_s033-sptag
                                        AND  matnr = wa_s033-matnr.
*                                        AND  mblnr = wa_s033-mblnr.

*      IF sy-subrc IS INITIAL.
      IF wa_msegp-bwart = '311' OR wa_msegp-bwart = '312'
      OR wa_msegp-bwart = '561' OR wa_msegp-bwart = '562'
        OR wa_msegp-bwart = '701' OR wa_msegp-bwart = '702'
         AND wa_msegp-shkzg = 'S'.
        MOVE : wa_msegp-erfmg TO wa_final-mfrqty.    "Production Qty
      ENDIF.

*        IF wa_msegp-bwart = '561' .
*          MOVE : wa_msegp-erfmg TO wa_final-mfrqty.
*        ENDIF.


*        IF wa_msegp-bwart = '601' OR wa_msegp-bwart = '602' .   """"
*          MOVE : wa_msegp-erfmg TO wa_final-sendqty.
*        ENDIF.

      IF wa_msegp-bwart = '911' OR wa_msegp-bwart = '912' .""OR wa_msegp-bwart = '331'.
        MOVE : wa_msegp-erfmg TO wa_final-menge. "zcaptve.
      ENDIF.

      IF wa_msegp-bwart = '311' AND wa_msegp-shkzg = 'H'.
        MOVE : wa_msegp-erfmg TO wa_final-zcaptve.
      ENDIF.

      MOVE :    wa_msegp-budat_mkpf     TO wa_final-datum, "" date
                wa_msegp-budat_mkpf     TO wa_final-cpudt, "" date
                wa_msegp-matnr          TO wa_final-matnr, "" Material Code
                wa_msegp-bwart          TO wa_final-bwart,
*                  wa_msegp-erfme          TO wa_final-vrkme,
                wa_msegp-shkzg          TO wa_final-shkzg.
*                  wa_msegp-menge          TO wa_final-menge. "added on 3.7.18

      wa_final-ztotprd = wa_final-qty_beg + wa_final-mfrqty. "Total Stock =
      "OPENING + PRODUCTION
*        ENDIF.
**--->Opening balance
*
*      SELECT SUM( mzubb ) SUM( magbb ) INTO (w_dr_menge , w_cr_menge)
*           FROM s033
*          WHERE sptag < p_from
*            AND matnr = p_matnr
*            and lgort in ('BS01','BS02','BS03','BS04','BS05').
*
*      wa_final-qty_beg =  w_dr_menge - w_cr_menge.


      READ TABLE it_rg1 INTO wa_rg1 WITH KEY  matnr = wa_msegp-matnr
                                              mblnr = wa_msegp-mblnr.
      "start of insertion
      READ TABLE it_mseg1 INTO wa_mseg1 WITH KEY
                            budat_mkpf = wa_msegp-budat_mkpf.
      IF sy-subrc = 0.
        wa_final-menge  = wa_mseg1-erfmg.
      ENDIF.

      "start of insertion
*       LOOP at it_msegx INTO wa_msegx where
*                                 matnr = wa_msegp-matnr and
*            budat_mkpf = wa_msegp-budat_mkpf
*            and ZEILE = wa_msegp-ZEILE .
*          MOVE : wa_msegx-erfmg TO wa_final-MFRQTY.
*          endloop.
      "end of insertion
*      IF sy-subrc IS INITIAL.
*        READ TABLE it_exchdr    INTO wa_exchdr   WITH KEY exnum = wa_rg1-rdoc1.
*
*        IF sy-subrc IS INITIAL.
*
*          READ TABLE it_vbrk      INTO wa_vbrk     WITH KEY vbeln = wa_exchdr-rdoc.
*          IF sy-subrc IS INITIAL.
*            MOVE : wa_vbrk-fkart TO wa_final-fkart.
*            READ TABLE it_vbrp INTO wa_vbrp WITH KEY vbeln = wa_vbrk-vbeln.
*            IF sy-subrc IS INITIAL.
*              MOVE :  wa_vbrp-vbeln TO wa_final-vbeln.
*            ENDIF.
*          ENDIF.
*        ENDIF.
*      ENDIF.
*  ENDIF.
      "start of insertion
*      BREAK pmg-pm02.
*      LOOP at it_vbrk INTO wa_vbrk." WHERE vbeln = wa_msegp-vbeln_im.
*
*        MOVE :  wa_vbrk-vbeln TO wa_final-vbeln. " ADDED ON 19.6.18
*            MOVE : wa_vbrk-fkart TO wa_final-fkart.
*
*        READ TABLE it_vbrp INTO wa_vbrp with key vbeln = wa_vbrk-vbeln.
*
*        IF sy-subrc IS INITIAL.
*          wa_final-fkimg = wa_vbrp-fkimg.
*
*           if wa_vbrk-FKART = 'ZF23'.
*             wa_final-sez_qty =  wa_vbrp-fkimg.
*             endif.
*
*             if wa_vbrk-fkart = 'ZLUT'.
*               WA_FINAL-ZLUT_QTY = Wa_VBRP-FKIMG.
*               ENDIF.
*
*  BREAK PMG-PM02.
*            READ TABLE IT_VBAK INTO WA_VBAK WITH KEY VBELN = WA_VBRP-AUBEL.
*          IF SY-SUBRC = 0.
*          WA_FINAL-VBELN1 = WA_VBAK-VBELN.
*          WA_FINAL-KUNNR = WA_VBAK-KUNNR.
*          wa_final-netwr = wA_vbak-netwr.
*          ENDIF.
*
*        ENDIF.
*
*        READ TABLE it_konv INTO wa_konv
*                            WITH KEY knumv = wa_vbrk-knumv
*                                     kschl = 'JOCG'
*                                     kposn = wa_vbrp-posnr.
*    IF sy-subrc IS INITIAL.
*      wa_final-cgst_rate   =   wa_konv-kbetr / 10.
*      wa_final-cgst_val    =   wa_konv-kwert.
*
*    ENDIF.
**--Calculation for SGST
*    CLEAR wa_konv.
*    READ TABLE it_konv INTO wa_konv
*                       WITH KEY knumv = wa_vbrk-knumv
*                                kschl = 'JOSG'
*                                kposn = wa_vbrp-posnr.
*    IF sy-subrc IS INITIAL.
*      wa_final-sgst_rate    =  wa_konv-kbetr / 10.
*       wa_final-sgst_val    =   wa_konv-kwert.
**      wa_final-sgst_val     =  ( wa_final-mrp * wa_final-sgst_rate ) / 100. " wa_konv-kwert.
*
*    ENDIF.
*
**--calculation for IGST
*    CLEAR wa_konv.
*    READ TABLE it_konv INTO wa_konv
*                       WITH KEY knumv = wa_vbrk-knumv
*                                kschl = 'JOIG'
*                                kposn = wa_vbrp-posnr.
*    IF sy-subrc IS INITIAL.
*      wa_final-igst_rate   = wa_konv-kbetr / 10.
*      wa_final-igst_val    = wa_konv-kwert.
*
*    ENDIF.
*      COLLECT wa_final INTO it_final.
*      CLEAR :wa_final.
*        ENDLOOP.
      "end of insertion
*        *---> Previous code
*      BREAK PMG-PM02.
*        READ TABLE it_vbrp     INTO wa_vbrp    WITH KEY vgbel = wa_msegp-vbeln_im. """"
*        IF sy-subrc IS INITIAL.
**          wa_final-fkimg = wa_vbrp-fkimg.
*          wa_final-sendqty = wa_vbrp-fkimg. "Sales domestic(qty)
*
*        ENDIF.
*      ENDIF.
      wa_final-vrkme = wa_msegp-meins.
      wa_final-v_makt = v_makt.
      IF wa_final-mfrqty IS NOT INITIAL OR wa_final-menge IS NOT INITIAL.                                                               """"
        APPEND wa_final TO it_final.
        CLEAR wa_final-mfrqty.
      ENDIF.
*    ENDLOOP.
*  ENDLOOP.
      break pmg-pm02.
      LOOP AT it_vbrp INTO wa_vbrp WHERE vgbel = wa_msegp-vbeln_im.                """"
*      READ TABLE it_vbrp INTO wa_vbrp with key                          "previous
*                                      vgbel =  wa_msegp-vbeln_im.
*      LOOP at it_lips INTO wa_lips WHERE vbeln = wa_vbrp-vgbel.   "previous
*      at new charg.
*        wa_final-netwr = wa_final-netwr + wa_vbrp-netwr.
*        ENDAT.
        READ TABLE it_lips INTO wa_lips WITH KEY vbeln = wa_vbrp-vgbel
                                              posnr = wa_vbrp-posnr. "ADDED ON 19.9.18
        IF sy-subrc = 0.
          wa_final-vrkme = wa_vbrp-meins.  "added on 27.08.2018
          READ TABLE it_vbrk INTO wa_vbrk WITH KEY vbeln = wa_vbrp-vbeln.
          IF sy-subrc IS INITIAL.
            MOVE :  wa_vbrk-vbeln TO wa_final-vbeln. " ADDED ON 19.6.18
            MOVE : wa_vbrk-fkart TO wa_final-fkart.
            wa_final-netwr = wa_vbrp-netwr. "wa_vbrk-netwr.
          ENDIF.
*              ENDIF.

          IF wa_vbrk-fkart = 'ZF50'.                "ADDED ON 3.7.18
*             IF WA_VBRK-TAXK4 = '0' OR  WA_VBRK-TAXK4 = '1'.
            IF  wa_lips-kcmeng IS NOT INITIAL.
              wa_final-sales_type = wa_lips-kcmeng."WA_VBRP-FKlMG.
            ELSE.
              wa_final-sales_type = wa_vbrp-fklmg.
*               ENDIF.
            ENDIF.
          ENDIF.

          "START OF INSERTION
          IF wa_vbrk-fkart = 'ZF10'.
            IF  wa_lips-kcmeng IS NOT INITIAL.
              wa_final-sendqty = wa_lips-kcmeng. "wa_vbrp-fklmg.
            ELSE.
              wa_final-sendqty = wa_vbrp-fklmg.
            ENDIF.
          ENDIF.
*                " END OF INSERTION
*               ENDIF.
*               endloop.
*               ENDIF.                                                         """"
*(((((((((((((

*  LOOP AT it_vbrk INTO wa_vbrk.
*    MOVE :  wa_vbrk-vbeln TO wa_final-vbeln. " ADDED ON 19.6.18
*    MOVE : wa_vbrk-fkart TO wa_final-fkart.
*    IF wa_vbrk-fkart = 'ZLUT'.                "ADDED ON 3.7.18
*      IF wa_vbrk-taxk4 = '0' OR  wa_vbrk-taxk4 = '1'.
*        wa_final-sales_type = wa_vbrp-fkimg.
*      ENDIF.
*    ENDIF.
*   ))))))))))))))))
*
*    READ TABLE it_vbrp INTO wa_vbrp WITH KEY vbeln = wa_vbrk-vbeln.    """"
*    IF sy-subrc = 0.                                                   """"
          IF wa_vbrk-fkart = 'ZF23'.             "sez QTY
            IF  wa_lips-kcmeng IS NOT INITIAL.
              wa_final-sez_qty = wa_lips-kcmeng. "wa_vbrp-fklmg.
            ELSE.
              wa_final-sez_qty = wa_vbrp-fklmg.
            ENDIF.
          ENDIF.

          IF wa_vbrk-fkart = 'ZLUT'.     "Sale quantity LUT
*        IF WA_VBRK-TAXK4 = 'L'.
            IF  wa_lips-kcmeng IS NOT INITIAL.
              wa_final-zlut_qty = wa_lips-kcmeng."wa_vbrp-fklmg.
            ELSE.
              wa_final-zlut_qty = wa_vbrp-fklmg.
**          endif.
            ENDIF.
          ENDIF.

          IF wa_vbrk-fkart = 'ZF20'.
            IF  wa_lips-kcmeng IS NOT INITIAL.
              wa_final-fkimg = wa_lips-kcmeng."wa_vbrp-fklmg. "Sale domestic scrap
            ELSE.
              wa_final-fkimg = wa_vbrp-fklmg.
            ENDIF.
          ENDIF.
*    ENDIF.                                                                """"
*          ENDIF.
          "total sale
          IF wa_vbrk-fkart = 'ZLUT' OR wa_vbrk-fkart = 'ZF10'
            OR wa_vbrk-fkart = 'ZF23' OR wa_vbrk-fkart = 'ZF20'.
            wa_final-totsale = wa_final-sendqty + wa_final-fkimg +
                               wa_final-sez_qty + wa_final-zlut_qty
                               + wa_final-sales_type.
          ELSE.
            wa_final-totsale = wa_lips-kcmeng . "wa_vbrp-fklmg.
          ENDIF.

          READ TABLE it_vbak INTO wa_vbak WITH KEY vbeln = wa_vbrp-aubel.
          IF sy-subrc = 0.
            wa_final-vbeln1 = wa_vbak-vbeln.
            wa_final-kunnr = wa_vbak-kunnr.
*      wa_final-netwr = wa_vbak-netwr.
          ENDIF.

*    READ TABLE it_vbap INTO wa_vbap with key vbeln = wa_vbrp-aubel
*                                             posnr = wa_vbrp-posnr.
*    if sy-subrc = 0.
*       wa_final-netwr = wa_vbap-netwr.
*    ENDIF.

*BREAK PMG-PM02.
          IF wa_vbrk-waerk NE 'INR'.
            wa_final-netwr = wa_final-netwr * wa_vbrk-kurrf.
          ENDIF.

          READ TABLE it_kna1 INTO wa_kna1 WITH KEY kunnr = wa_vbak-kunnr.
          IF sy-subrc = 0.
            wa_final-name = wa_kna1-name1.
          ENDIF.

          READ TABLE it_konv INTO wa_konv WITH KEY knumv = wa_vbrk-knumv
                                          kposn = wa_vbrp-posnr
                                          kschl = 'JOIG'.
*      LOOP at it_konv INTO wa_konv WHERE knumv = wa_vbrk-knumv
          .
*        if wa_konv-kschl = 'JOIG'.
          IF sy-subrc = 0.
            wa_final-igst_val =
                                   ( wa_konv-kwert * wa_vbrk-kurrf ).
            wa_final-igst_rate =  wa_konv-kbetr / 10.
*      ENDIF.
          ENDIF.

          READ TABLE it_konv INTO wa_konv WITH KEY knumv = wa_vbrk-knumv
                                       kposn = wa_vbrp-posnr
                                          kschl = 'JOCG'.
*      if wa_konv-kschl = 'JOCG'.
          IF sy-subrc = 0.
            wa_final-cgst_val =
                                ( wa_konv-kwert * wa_vbrk-kurrf ).
            wa_final-cgst_rate =  wa_konv-kbetr / 10.
*      ENDIF.
          ENDIF.

          READ TABLE it_konv INTO wa_konv WITH KEY knumv = wa_vbrk-knumv
                                     kposn = wa_vbrp-posnr
                                     kschl = 'JOSG'.
*      if wa_konv-kschl = 'JOSG'.
          IF sy-subrc = 0.
            wa_final-sgst_val =
                                     ( wa_konv-kwert * wa_vbrk-kurrf ).
            wa_final-sgst_rate = wa_konv-kbetr / 10.
*      ENDIF.
          ENDIF.

*      endloop.
          "zlut igst values need to be null
          IF wa_vbrk-fkart = 'ZLUT'.
            wa_final-igst_val = 0.
            wa_final-igst_rate = 0.
          ENDIF.
*--> End code

*      READ TABLE it_exchdr1   INTO wa_exchdr1  WITH KEY exnum = wa_rg1-rdoc1.
*      IF sy-subrc IS INITIAL.
*        READ TABLE it_excdtl INTO wa_excdtl WITH KEY exnum = wa_exchdr1-exnum.
*        IF sy-subrc IS INITIAL.
*          MOVE : wa_excdtl-menge TO wa_final-zcaptve,
*                 wa_excdtl-trntyp TO wa_final-trntyp.
*        ENDIF.
*      ENDIF.
*      ENDIF.

          c_year  =  wa_final-datum+0(4).
          c_month =  wa_final-datum+4(2).
          c_day   =  wa_final-datum+6(2).

          CASE c_month.
            WHEN '01'.
              MOVE : 'Jan' TO v_mon.

            WHEN '02'.
              MOVE : 'Feb' TO v_mon.

            WHEN '03'.
              MOVE : 'Mar'   TO v_mon.

            WHEN '04'.
              MOVE : 'Apr'   TO v_mon.

            WHEN '05'.
              MOVE : 'May'     TO v_mon.

            WHEN '06'.
              MOVE : 'Jun'    TO v_mon .

            WHEN '07'.
              MOVE : 'Jul'    TO v_mon.

            WHEN '08'.
              MOVE : 'Aug'  TO v_mon.

            WHEN '09'.

              MOVE : 'Sep' TO v_mon.

            WHEN '10'.
              MOVE : 'Oct'   TO v_mon.

            WHEN '11'.
              MOVE : 'Nov'  TO v_mon.

            WHEN '12'.
              MOVE : 'Dec'  TO v_mon.

          ENDCASE.

          READ TABLE it_msegp INTO wa_msegp WITH KEY budat_mkpf = wa_s033-sptag
                                              matnr = wa_s033-matnr.
          IF sy-subrc IS INITIAL.
            IF wa_msegp-bwart = '311' AND wa_msegp-shkzg = 'S'.
              MOVE : wa_msegp-erfmg TO wa_final-mfrqty.    "Production Qty
            ENDIF.
          ENDIF.

          wa_final-v_makt = v_makt.
          lv_vbeln = wa_vbrp-vbeln.
          lv_posnr = wa_vbrp-posnr.
          lv_index = lv_index + 1.

          CONCATENATE v_mon c_year INTO wa_final-zmonth SEPARATED BY '-'.
          APPEND wa_final TO it_final.
          wa_final2 = wa_final.
*          CLEAR:wa_final.

        ELSE. """"
          wa_vbrp-netwr = wa_vbrp-netwr  * wa_vbrk-kurrf.
          wa_final-netwr = wa_final2-netwr + wa_vbrp-netwr.
          READ TABLE it_konv INTO wa_konv WITH KEY knumv = wa_vbrk-knumv
                                         kposn = wa_vbrp-posnr
                                         kschl = 'JOIG'.
          IF sy-subrc = 0.
            wa_final-igst_val = wa_final2-igst_val +
                                   ( wa_konv-kwert * wa_vbrk-kurrf ).
            wa_final-igst_rate =  wa_konv-kbetr / 10.
*      ENDIF.
          ENDIF.

          READ TABLE it_konv INTO wa_konv WITH KEY knumv = wa_vbrk-knumv
                                       kposn = wa_vbrp-posnr
                                          kschl = 'JOCG'.
*      if wa_konv-kschl = 'JOCG'.
          IF sy-subrc = 0.
            wa_final-cgst_val = wa_final2-cgst_val +
                                ( wa_konv-kwert * wa_vbrk-kurrf ).
            wa_final-cgst_rate =  wa_konv-kbetr / 10.
*      ENDIF.
          ENDIF.

          READ TABLE it_konv INTO wa_konv WITH KEY knumv = wa_vbrk-knumv
                                     kposn = wa_vbrp-posnr
                                     kschl = 'JOSG'.
*      if wa_konv-kschl = 'JOSG'.
          IF sy-subrc = 0.
            wa_final-sgst_val = wa_final2-sgst_val +
                                     ( wa_konv-kwert * wa_vbrk-kurrf ).
            wa_final-sgst_rate = wa_konv-kbetr / 10.
*      ENDIF.
          ENDIF.
          "zlut igst values need to be null
          IF wa_vbrk-fkart = 'ZLUT'.
            wa_final-igst_val = 0.
            wa_final-igst_rate = 0.
          ENDIF.
          wa_final-datum = wa_msegp-budat_mkpf.
*          lv_index = sy-tabix.
          DESCRIBE TABLE it_final LINES lv_index.
          MODIFY it_final FROM wa_final INDEX lv_index"vbeln eq lv_vbeln.
          " AND   posnr = lv_posnr
                          TRANSPORTING netwr igst_val igst_rate
                          cgst_val cgst_rate sgst_val sgst_rate datum
                                       .
          wa_final2 = wa_final.
          CLEAR : wa_final.
        ENDIF.

        i = i + 1.
*      COLLECT wa_final INTO it_final.
*    v_charg = wa_vbrp-charg.
      ENDLOOP.
*       i = i + 1.
      CLEAR  :v_charg, wa_final,wa_vbrp.
      CLEAR :wa_final, wa_final2.
*               ENDIF.
*ENDIF.         "pcode
*  ENDLOOP.
    ENDLOOP.  "pcode
  ENDLOOP.    "pcode

*  BREAK pmg-pm02.
  SORT it_final BY datum ASCENDING.
  READ TABLE it_final INTO wa_final1 INDEX 1.
  IF wa_final1-datum gt s_date-low.
  wa_final-DATUM = s_date-low.
  wa_final-v_makt = v_makt.
  wa_final-vrkme = v_meins.
  APPEND WA_FINAL TO IT_FINAL.
  ENDIF.

  SORT it_final BY datum ASCENDING.
  DESCRIBE TABLE IT_FINAL LINES COUNT.
  READ TABLE it_final INTO wa_final1 INDEX COUNT.
  IF wa_final1-datum LT s_date-HIGH.
  wa_final-DATUM = s_date-HIGH.
  wa_final-v_makt = v_makt.
  wa_final-vrkme = v_meins.
  APPEND WA_FINAL TO IT_FINAL.
  ENDIF.

*  if wa_final is NOT INITIAL.
*  append wa_final to it_final.
*  ENDIF.
*  s_date-high = s_date-high - 1.
*  enddo.

    "start of insertion
*break pmg-pm02.
*  fheader-typ = 'H'.
*  fheader-info = 'PRODUCTION SALE ORDER REPORT'."(INDIGENOUS MATERIAL)'.
*  APPEND fheader.
*  CLEAR fheader.
*
*  fheader-typ = 'S'.
*  fheader-key = s_date-low.
*  CONCATENATE fheader-key 'TO' s_date-high INTO fheader-info
*                          SEPARATED BY space.
*  CLEAR fheader-key.
*  fheader-key = 'DATE: '.
*  APPEND fheader.
*  CLEAR fheader.
*
*
*  fheader-typ = 'S'.
*  fheader-info = p_matnr.
**    CONCATENATE fheader-key 'TO' matnr-high INTO fheader-info
**                            SEPARATED BY space.
*  CLEAR fheader-key.
*  fheader-key = 'MATERIAL : '.
*  APPEND fheader.
*  CLEAR fheader.
*
*  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
*    EXPORTING
*      i_list_type     = 0
*    IMPORTING
*      et_events       = fevents[]
*    EXCEPTIONS
*      list_type_wrong = 1
*      OTHERS          = 2.
*  READ TABLE fevents WITH KEY name = 'TOP_OF_PAGE'.
*  IF sy-subrc = 0.
*    fevents-form = 'TOPOFPAGE'.
*    MODIFY fevents INDEX sy-tabix.
*    CLEAR fevents.
*  ENDIF.
*
*  READ TABLE fevents WITH KEY name = 'USER_COMMAND'.
*  IF sy-subrc = 0.
*    fevents-form = 'USER_COMMAND'.
*    MODIFY fevents INDEX sy-tabix.
*    CLEAR fevents.
*  ENDIF.
*
*  PERFORM topofpage.
  endform.                " PROCESS_DATA

*&---------------------------------------------------------------------*
*&      Form  TOPOFPAGE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM topofpage.
*    BREAK pmg-pm02.
  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = fheader[].
ENDFORM.                    "TOPOFPAGE

*&---------------------------------------------------------------------*
*&      Form  user_command
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM user_command.
  CASE sy-ucomm.
      IF sy-ucomm = '&F03'.
        LEAVE SCREEN.
      ENDIF.
  ENDCASE.
ENDFORM.                    "user_command

*&---------------------------------------------------------------------*
*&      Form  DISPLAY_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM display_data .
  DATA : it_final1 TYPE TABLE OF zstr_p,
         wa_final1 TYPE zstr_p,
         lv_1 LIKE wa_final-sendqty,
         lv_2 LIKE wa_final-sendqty,
         lv_3 LIKE wa_final-sendqty,
         lv_4 LIKE wa_final-sendqty,
         lv_5 LIKE wa_final-sendqty,
         lv_6 LIKE wa_final-sendqty,
         lv_flag TYPE char1.

*  break pmg-pm02.
  LOOP AT it_final INTO wa_final.

    lv_1 = lv_1 + wa_final-qty_beg.

    IF wa_final-fkart = 'ZF10' OR wa_final-fkart = 'ZF15'.
      lv_2 = lv_2 + wa_final-sendqty.
    ENDIF.

    IF wa_final-fkart = 'ZF50' OR wa_final-fkart = 'ZF21' OR wa_final-fkart = 'ZF22' OR wa_final-fkart = 'ZF23'.
      lv_3 = lv_3 + wa_final-sendqty.
    ENDIF.

    IF wa_final-bwart = '911' .""OR wa_final-bwart = '311' .
      lv_4 = lv_4 + wa_final-zcaptve.

    ELSEIF  wa_final-bwart = '311' AND wa_final-shkzg = 'H'.
      lv_4 = lv_4 + wa_final-zcaptve.
    ENDIF.

    IF wa_final-fkart = ' '.
      lv_5 = lv_5 + wa_final-sendqty.
    ENDIF.

    IF  wa_final-bwart = '561'.
      lv_6 = lv_6 + wa_final-mfrqty.

    ELSEIF wa_final-bwart = '311' AND wa_final-shkzg = 'S'.
      lv_6 = lv_6 + wa_final-mfrqty.
    ENDIF.

    AT END OF cpudt.
      lv_flag = 'X'.
    ENDAT.

*    IF lv_flag = 'X'.
    MOVE-CORRESPONDING : wa_final TO wa_final1 .
*      MOVE : wa_final-matnr TO wa_final1-matnr,
*             wa_final-zmonth TO wa_final1-zmonth.

    MOVE : lv_1  TO wa_final1-qty_beg,
*             lv_2  TO wa_final1-sendqty,   "COMMENTED ON 21.06.2018
           lv_3  TO wa_final1-zexport,
           lv_4  TO wa_final1-zcaptve,
           lv_5  TO wa_final1-ztot_sal.
*             lv_6  TO wa_final1-mfrqty.

    wa_final1-ztot_sal = wa_final1-ztot_sal +  wa_final1-zexport +
                        wa_final1-sendqty +  wa_final1-zcaptve .

    APPEND wa_final1 TO it_final1.
    CLEAR : lv_1 , lv_2 , lv_3, lv_4 ,lv_5,lv_6, wa_final1 , lv_flag.
*    ENDIF.

  ENDLOOP.
  REFRESH it_final[].
  it_final[] = it_final1[].

**  ************"start of insertion
*    BREAK PMG-PM02.
*  DELETE ADJACENT DUPLICATES FROM it_final[].        """"

  DATA : lv_qty1 TYPE j_2iintgr,
         lv_qty2 TYPE j_2iintgr.

*BREAK PMG-PM02.

  "start of insertion 14.08.2018

*    DATA : S_DATE TYPE j_1irg1-cpudt.
*    SUBMIT rm07mlbd USING SELECTION-SCREEN 1000
*                     WITH matnr    = p_matnr
**                     WITH lgort    = p_lgort
**                     WITH DATUM-LOW  = p_from
**                     WITH DATUM-high = p_to
*                     WITH DATUM IN S_DATE
*                     WITH lgbst    EQ 'X' " "' '  "Storage Loc./Batch Stock
*                     WITH bwbst    EQ ' '  "Valuated Stock
*                     WITH xsum  EQ ' '
*                     WITH pa_sumfl EQ 'X' " Totals Only - Non-Hierarchical Representation
*                     WITH xchar    EQ ' ' " Only Matls Handled in Batches
*                     WITH xnomchb  EQ ' ' " Also Batches w/o Stock Segment
*                     EXPORTING LIST TO MEMORY
*                     AND RETURN.
*    DATA list_tab TYPE TABLE OF abaplist.
*    DATA: BEGIN OF ascitab OCCURS 1,
*         line(3000),
*       END OF ascitab.
*
*    DATA: BEGIN OF ascitabn OCCURS 1,
*            line(3000),
*          END OF ascitabn.
*
** *   get mb5b output list
*    CALL FUNCTION 'LIST_FROM_MEMORY'
*      TABLES
*        listobject = list_tab
*      EXCEPTIONS
*        not_found  = 1
*        OTHERS     = 2.
*    IF sy-subrc = 0.
*      CALL FUNCTION 'LIST_TO_ASCI'
*        EXPORTING
*          with_line_break = ''
*        TABLES
*          listobject      = list_tab
*          listasci        = ascitab.
*      ascitabn[] = ascitab[].
***    delete ulines
*      DELETE ascitabn WHERE line+0(5) = '-----'.
***    * Move data to Itab
*
*      LOOP AT ascitabn FROM 2 .
*
*        SPLIT ascitabn AT '|'
*        INTO output1-dummy1
*             output1-plant
*             output1-material
*             output1-fdate
*             output1-tdate
*             output1-opst
*             output1-trq
*             output1-tiq
*             output1-clst
*             output1-uom
*             output1-opvl
*             output1-trv
*             output1-tiv
*             output1-clvl.
*        APPEND output1 TO i_output1.
*        CLEAR output1.
*      ENDLOOP.
*endif.
  "end of insertion
*BREAK PMG-PM02.
  DATA v_index TYPE i.
 SORT it_final BY datum ASCENDING.
  LOOP AT it_final INTO wa_final.
    v_index = sy-tabix.
    SUBMIT rm07mlbd USING SELECTION-SCREEN 1000
                     WITH matnr    = p_matnr
                     WITH lgort_low EQ 'BS01'
                     WITH lgort_high EQ 'BS05'
*                     WITH DATUM-LOW  = p_from
*                     WITH DATUM-high = p_to
                     WITH datum = wa_final-datum
                     WITH lgbst    EQ 'X' " "' '  "Storage Loc./Batch Stock
                     WITH bwbst    EQ ' '  "Valuated Stock
                     WITH xsum  EQ ' '
                     WITH pa_sumfl EQ 'X' " Totals Only - Non-Hierarchical Representation
                     WITH xchar    EQ ' ' " Only Matls Handled in Batches
                     WITH xnomchb  EQ ' ' " Also Batches w/o Stock Segment
                     EXPORTING LIST TO MEMORY
                     AND RETURN.
    DATA list_tab TYPE TABLE OF abaplist.
    DATA: BEGIN OF ascitab OCCURS 1,
         line(3000),
       END OF ascitab.

    DATA: BEGIN OF ascitabn OCCURS 1,
            line(3000),
          END OF ascitabn.

* *   get mb5b output list
    CALL FUNCTION 'LIST_FROM_MEMORY'
      TABLES
        listobject = list_tab
      EXCEPTIONS
        not_found  = 1
        OTHERS     = 2.
    IF sy-subrc = 0.
      CALL FUNCTION 'LIST_TO_ASCI'
        EXPORTING
          with_line_break = ''
        TABLES
          listobject      = list_tab
          listasci        = ascitab.
      ascitabn[] = ascitab[].
**    delete ulines
      DELETE ascitabn WHERE line+0(5) = '-----'.
**    * Move data to Itab

      LOOP AT ascitabn FROM 2 .

        SPLIT ascitabn AT '|'
        INTO output1-dummy1
             output1-plant
             output1-material
             output1-fdate
             output1-tdate
             output1-opst
             output1-trq
             output1-tiq
             output1-clst
             output1-uom
             output1-opvl
             output1-trv
             output1-tiv
             output1-clvl.
        APPEND output1 TO i_output1.
        CLEAR output1.
      ENDLOOP.
    ENDIF.
*    IF lv_qty1 IS INITIAL.                     """"
*      IF sy-tabix NE 1.
*        wa_final-qty_beg = lv_qty2.
*      ENDIF.
*      wa_final-qty_cls = wa_final-qty_beg + wa_final-mfrqty.
*      wa_final-ztotprd = wa_final-qty_cls.
**   wa_final-ZTOT_SAL = WA_FINAL-SENDQTY + wa_final-zcaptve.
*
*      wa_final-qty_cls = wa_final-ztotprd - wa_final-ztot_sal.
*      MOVE : wa_final-qty_cls TO lv_qty1.
*
*      MODIFY it_final INDEX sy-tabix FROM wa_final
*                                  TRANSPORTING
*                                  qty_cls
*                                  qty_beg
*                                  ztot_sal
*                                  ztotprd.
*      CLEAR : lv_qty2.
*
*    ELSE.
*
*      MOVE : lv_qty1 TO wa_final-qty_beg.
*
*      wa_final-qty_cls = wa_final-qty_beg + wa_final-mfrqty.
*      wa_final-ztotprd = wa_final-qty_cls.
**   wa_final-ZTOT_SAL = WA_FINAL-SENDQTY + wa_final-zcaptve.
*
*      wa_final-qty_cls = wa_final-ztotprd - wa_final-ztot_sal.
*      lv_qty2 = wa_final-qty_cls.
*      MODIFY it_final INDEX sy-tabix FROM wa_final
*                                TRANSPORTING
*                                qty_beg
*                                qty_cls
*                                ztot_sal
*                                ztotprd.
*
*
*
*      CLEAR: lv_qty1,
*             wa_final-sendqty,
*             wa_final-zcaptve,
*             wa_final-zexport.
*
*    ENDIF.
*    CLEAR wa_final.                  """"

    IF NOT i_output1[] IS INITIAL.
* BREAK pmg-pm02.
      LOOP AT i_output1 INTO output1.
        CONDENSE: output1-opst ,  output1-clst.
        IF output1-opst NE '0' AND output1-clst NE '0'.
          REPLACE ALL OCCURRENCES OF ',' IN output1-opst WITH space.
          CONDENSE output1-opst.
          wa_final-qty_beg = output1-opst.
          REPLACE ALL OCCURRENCES OF ',' IN output1-clst WITH space.
          CONDENSE output1-clst.
          wa_final-qty_cls = output1-clst.
        ENDIF.
      ENDLOOP.
    ENDIF.

    if v_qty_cls is INITIAL.
      v_qty_cls =  wa_final-qty_beg.
    else.
      wa_final-qty_beg = v_qty_cls.
    endif.
    v_qty_cls =  v_qty_cls + wa_final-MFRQTY - wa_final-TOTSALE.
    wa_final-qty_cls = v_qty_cls.
*    wa_final-qty_beg + wa_final-MFRQTY - wa_final-SENDQTY.
    wa_final-ztotprd = wa_final-qty_beg + wa_final-mfrqty . "added on 18.8.18
    MODIFY it_final INDEX v_index FROM wa_final
                              TRANSPORTING
                              qty_beg
                              qty_cls
                              ztotprd.
    "end of insertion
    CLEAR : ascitab[], list_tab.
  ENDLOOP.

*  SORT it_final BY datum ASCENDING.
*  SUBMIT RM07MLBD AND RETURN.

  PERFORM field_catalog USING 'V_MAKT' 'IT_FINAL' 'Product name' ' ' ' ' .
  PERFORM field_catalog USING 'DATUM' 'IT_FINAL' 'Date' ' ' ' ' .
  PERFORM field_catalog USING 'QTY_BEG' 'IT_FINAL' 'Opening stock' ' ' ' '.
  PERFORM field_catalog USING 'VRKME' 'IT_FINAL' 'UOM' ' ' ' '.
  PERFORM field_catalog USING 'MFRQTY' 'IT_FINAL' 'Production Qty' ' ' ' '.
  PERFORM field_catalog USING 'ZTOTPRD' 'IT_FINAL' 'Total Stock' ' ' ' '.
  PERFORM field_catalog USING 'KUNNR' 'IT_FINAL'
                              'Customer' ' ' ' '.
  PERFORM field_catalog USING 'NAME' 'IT_FINAL'
                              'Name of customer' ' ' ' '.
  PERFORM field_catalog USING 'VBELN1' 'IT_FINAL' 'Sales Note No' ' ' ' '.
  PERFORM field_catalog USING 'VBELN' 'IT_FINAL' 'Invoice No' ' ' ' '.
  PERFORM field_catalog USING 'MENGE' 'IT_FINAL'
                            'Issued for Reprocessing' ' ' ' '.     "ADDED ON 3.7.18
  PERFORM field_catalog USING 'SENDQTY' 'IT_FINAL'
                                'Sales domestic(qty)' ' ' ' '.
  PERFORM field_catalog USING 'FKIMG' 'IT_FINAL'
                              'Sale domestic scrap' ' ' ' '.
  PERFORM field_catalog USING 'SEZ_QTY' 'IT_FINAL' 'SEZ qty' ' ' ' '.
  PERFORM field_catalog USING 'ZLUT_QTY' 'IT_FINAL'
                                  'Sale quantity LUT' ' ' ' '.
  PERFORM field_catalog USING 'SALES_TYPE' 'IT_FINAL'
                                    'Sales Type(Rebate)' ' ' ' '.    "
  PERFORM field_catalog USING 'TOTSALE' 'IT_FINAL'
                                          'Total sales qty' ' ' 'X'.
  PERFORM field_catalog USING 'QTY_CLS' 'IT_FINAL'
                                           'Closing balance' ' ' ' '.
  PERFORM field_catalog USING 'NETWR' 'IT_FINAL' 'Value' ' ' ' '.

  PERFORM field_catalog USING 'SGST_RATE' 'IT_FINAL' 'SGST rate' ' ' ' '.
  PERFORM field_catalog USING 'SGST_VAL' 'IT_FINAL' 'SGST amt' ' ' ' '.
  PERFORM field_catalog USING 'CGST_RATE' 'IT_FINAL' 'CGST rate' ' ' ' '.
  PERFORM field_catalog USING 'CGST_VAL' 'IT_FINAL' 'CGST amt' ' ' ' '.
  PERFORM field_catalog USING 'IGST_RATE' 'IT_FINAL' 'IGST rate' ' ' ' '.
  PERFORM field_catalog USING 'IGST_VAL' 'IT_FINAL' 'IGST amt' ' ' ' '.

*  BREAK-POINT.
  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      i_callback_program          = sy-repid
*     I_CALLBACK_PF_STATUS_SET    = 'SET_PF_STATUS'
*     I_CALLBACK_TOP_OF_PAGE      = 'TOP_OF_PAGE'
      i_callback_user_command     = 'USER_COMMAND'
*     *                           =
*     I_CALLBACK_HTML_TOP_OF_PAGE = 'HTML_TOP_OF_PAGE'
      is_layout                   = i_layout
      it_fieldcat                 = fieldcatalog[]
      i_default                   = 'X'
      i_save                      = 'X'
*     *                           =
      it_events                   = fevents[]
    TABLES
      t_outtab                    = it_final[]
    EXCEPTIONS
      program_error               = 1
      OTHERS                      = 2.


*  ************"END of insertion


  "start of previous code
*  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
*  EXPORTING
*    formname                 = 'Z_PP_SSF_PRODUCTION_FORM'
**   VARIANT                  = ' '
**   DIRECT_CALL              = ' '
* IMPORTING
*   fm_name                  = fm_name
** EXCEPTIONS
**   NO_FORM                  = 1
**   NO_FUNCTION_MODULE       = 2
**   OTHERS                   = 3
*          .
*  IF sy-subrc <> 0.
** Implement suitable error handling here
*  ENDIF.
*
*  IF it_final IS NOT INITIAL.
*
*    CALL FUNCTION fm_name ""'/1BCDWB/SF00000158'
*      EXPORTING
**   ARCHIVE_INDEX              =
**   ARCHIVE_INDEX_TAB          =
**   ARCHIVE_PARAMETERS         =
**   CONTROL_PARAMETERS         =
**   MAIL_APPL_OBJ              =
**   MAIL_RECIPIENT             =
**   MAIL_SENDER                =
**   OUTPUT_OPTIONS             =
**   USER_SETTINGS              = 'X'
*        v_mon                    = v_mon
*        c_year                     = c_year
*        p_from                     = p_from
*        p_to                       = p_to
*        v_makt                     = v_makt
*        v_opl                      = lv_open
*        p_matnr                    = p_matnr
** IMPORTING
**   DOCUMENT_OUTPUT_INFO       =
**   JOB_OUTPUT_INFO            =
**   JOB_OUTPUT_OPTIONS         =
*      TABLES
*        it_final                   = it_final[]
*        it_srno                    = it_srno[]
** EXCEPTIONS
**   FORMATTING_ERROR           = 1
**   INTERNAL_ERROR             = 2
**   SEND_ERROR                 = 3
**   USER_CANCELED              = 4
**   OTHERS                     = 5
*              .
*    IF sy-subrc <> 0.
** Implement suitable error handling here
*    ENDIF.
*
*  ELSE.
*    MESSAGE 'No data'TYPE 'E'.
*  ENDIF.
*
*
ENDFORM.                    " DISPLAY_DATA
"end of previous code
*&---------------------------------------------------------------------*
*&      Form  READ_PARTNER_ADDRESS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM read_partner_address .
*******************ZH partner Address
*  READ TABLE it_adrc1 INTO wa_adrc1 WITH KEY addrnumber = wa_vbpa-adrnr.

*  IF sy-subrc IS INITIAL.
*    MOVE : wa_adrc1-name1          TO wa_final-hnam  ,
*           wa_adrc1-city1          TO wa_final-hcity ,
*           wa_adrc1-post_code1     TO wa_final-hpost ,
*           wa_adrc1-street         TO wa_final-hstr  ,
*           wa_adrc1-str_suppl1     TO wa_final-hstr1 ,
*           wa_adrc1-country        TO wa_final-hctry .
*
*  ENDIF.
ENDFORM.                    " READ_PARTNER_ADDRESS
*&---------------------------------------------------------------------*
*&      Form  QTY_CALULATIONS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM qty_calulations .

  SORT it_final BY cpudt ASCENDING.
  it_final_t[] = it_final[].

  LOOP AT it_final ASSIGNING <fs_final>.

    LOOP AT it_final_t ASSIGNING <fs_final1> WHERE
*       mblnr = <fs_final>-mblnr
                                               datum = <fs_final>-datum.
      lv_qty = lv_qty + <fs_final1>-sendqty. "" man qty
    ENDLOOP.

    MOVE lv_qty TO <fs_final>-sendqty.
    CLEAR lv_qty.

    MOVE : <fs_final>-sendqty TO it_tqty-senqty ,
           <fs_final>-datum   TO it_tqty-cpudt    .

    COLLECT it_tqty.
  ENDLOOP.

  DELETE ADJACENT DUPLICATES FROM it_final[].

ENDFORM.                    " QTY_CALULATIONS
*&---------------------------------------------------------------------*
*&      Form  GET_OPENING_BAL
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_opening_bal .


*  break pmg-sd02.
  SELECT *
  FROM j_2iextrct
  INTO TABLE it_rg
  WHERE exgrp  = 11
    AND budat IN s_date
*  AND budat   GE p_from""p_stdate
*  AND budat   LE p_to
  AND register = 'RG1'.

  IF it_rg[] IS NOT INITIAL .

    SELECT *
FROM  j_2irg1bal
INTO CORRESPONDING FIELDS OF TABLE it_bal
FOR ALL ENTRIES IN it_rg
WHERE  exgrp EQ it_rg-exgrp
AND datum IN s_date
*AND   datum GE p_from
*AND   datum LE p_to
AND    matnr EQ p_matnr.

  ENDIF.

  SORT it_bal BY datum matnr.
  LOOP AT it_final INTO wa_final.
    READ TABLE it_bal INTO wa_bal WITH KEY datum = wa_final-cpudt.
    IF sy-subrc = 0.
      MOVE wa_bal-op_finish TO wa_final-qty_beg.
      MODIFY it_final FROM wa_final.
    ENDIF.
  ENDLOOP.

ENDFORM.                    " GET_OPENING_BAL
*&---------------------------------------------------------------------*
*&      Form  QTY_TOTAL_CAL
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM qty_total_cal .
  SORT it_tqty  BY cpudt ASCENDING .
  SORT it_final BY datum ASCENDING.
*  break pmg-bp.
  LOOP AT it_tqty.
    READ TABLE it_final ASSIGNING <fs_final> WITH KEY datum = it_tqty-cpudt.
    IF sy-subrc IS INITIAL.
      MOVE it_tqty-senqty TO <fs_final>-tqty.
    ENDIF.
  ENDLOOP.

ENDFORM.                    " QTY_TOTAL_CAL
*&---------------------------------------------------------------------*
*&      Form  CHANGE_POSTING_DATE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM change_posting_date .

  DATA : lv_exdat TYPE sy-datum.
  LOOP AT it_final ASSIGNING <fs_final> .
**  break pmg-bp.
    SELECT SINGLE
           budat
           FROM j_1iexchdr
           INTO lv_exdat.
*           WHERE " docno = <fs_final>-docno

*       exnum = <fs_final>-rdoc1.

    IF sy-subrc IS INITIAL.
      IF lv_exdat EQ <fs_final>-cpudt.
      ELSE.
        MOVE lv_exdat TO <fs_final>-cpudt.
        CLEAR lv_exdat.
      ENDIF.
    ENDIF.

  ENDLOOP.

ENDFORM.                    " CHANGE_POSTING_DATE
*&---------------------------------------------------------------------*
*&      Form  FIELD_CATALOG
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_1745   text
*      -->P_1746   text
*      -->P_1747   text
*      -->P_1748   text
*----------------------------------------------------------------------*
FORM field_catalog  USING    value(p_1745)
                             value(p_1746)
                             value(p_1747)
                             value(p_1748)
                             value(p_1749).

  fieldcatalog-fieldname = p_1745.
  fieldcatalog-tabname = p_1746.
  fieldcatalog-seltext_l = p_1747.
  fieldcatalog-seltext_s = p_1748.
  fieldcatalog-do_sum = p_1749.
  fieldcatalog-outputlen = 30.

  APPEND fieldcatalog.
  CLEAR fieldcatalog.

ENDFORM.                    " FIELD_CATALOG
