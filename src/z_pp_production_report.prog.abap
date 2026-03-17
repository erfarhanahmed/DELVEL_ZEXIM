*&---------------------------------------------------------------------*
*& Report  Z_SD_NARCOTIC_FORM_C
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  z_pp_production_report.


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
       END OF ty_vbrp,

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
         END OF ty_mseg,

         BEGIN OF ty_s033,
         sptag   TYPE s033-sptag,
         werks   TYPE s033-werks,
         matnr   TYPE s033-matnr,
*         mblnr   TYPE s033-mblnr,
         mzubb   TYPE s033-mzubb, "Receipts
         magbb   TYPE s033-magbb, "Issues

         END OF ty_s033.

***************************Internal Tables***************************
DATA : it_rg1    TYPE TABLE OF ty_rg1,""j_1irg1,
       it_bal    TYPE TABLE OF j_2irg1bal,
       it_exchdr TYPE TABLE OF ty_exchdr,
       it_excdtl TYPE TABLE OF ty_excdtl,
       it_exchdr1 TYPE TABLE OF ty_exchdr,
       it_vbrk   TYPE TABLE OF ty_vbrk,
       it_vbrp   TYPE TABLE OF ty_vbrp,
       it_final  TYPE TABLE OF zstr_p,
       it_rg   TYPE STANDARD TABLE OF j_2iextrct,
       it_srno  TYPE TABLE OF zstr_p.



DATA : it_msegp  TYPE TABLE OF ty_mseg,
       it_msegp1  TYPE TABLE OF ty_mseg,
       it_msegc  TYPE TABLE OF ty_mseg,
       wa_msegp  TYPE ty_mseg,
       wa_msegp1  TYPE ty_mseg,
       it_s033    TYPE TABLE OF ty_s033,
       it_s033t    TYPE TABLE OF ty_s033,
       wa_s033 TYPE ty_s033,
       wa_s033t TYPE ty_s033.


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
        wa_final  TYPE zstr_p.

DATA : fm_name    TYPE  rs38l_fnam,
       v_mon      TYPE string,
       lv_bdate   TYPE j_1irg1-cpudt,
       lv_edate   TYPE j_1irg1-cpudt,
       p_stdate_m TYPE sy-datum,
       c_year(4)  TYPE c,
       c_month(2) TYPE c,
       c_day(2)   TYPE c,
       v_makt     TYPE makt-maktx,
       lv_b1date  TYPE j_1irg1-cpudt,
       lv_e1date  TYPE j_1irg1-cpudt.

*-->> Code Added on 09-08-2014
DATA : l_close  TYPE  j_2irg1bal-cb_finish,
       l_open   TYPE  j_2irg1bal-op_finish,
       lv_close TYPE  j_2iintgr,
       lv_open TYPE  j_2iintgr,
       v_lines  TYPE  i.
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

************************************************end of qty

***************************Selection Screen**************************
SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-001.

PARAMETERS : p_matnr TYPE j_1irg1-matnr,
             p_from  TYPE j_1irg1-cpudt,
             p_to    TYPE j_1irg1-cpudt.

SELECTION-SCREEN END OF BLOCK b1.

AT SELECTION-SCREEN ON p_from.
  IF p_from+6(2)  NE  '01'.
    MESSAGE 'Start Date Must Be Equal to the 1st of the Month' TYPE 'E'.
  ENDIF.

*AT SELECTION-SCREEN ON p_to.
*  IF p_to+4(2) NE p_from+4(2).
*    MESSAGE 'End Date Must be With in Start date Month' TYPE 'E'.
*  ENDIF.


  IF p_from IS NOT INITIAL.
    CALL FUNCTION 'HR_JP_MONTH_BEGIN_END_DATE'
      EXPORTING
        iv_date             = p_from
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

  SELECT SINGLE maktx FROM makt INTO v_makt WHERE matnr = p_matnr.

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
         FROM mseg
         INTO CORRESPONDING FIELDS OF TABLE it_msegp
         WHERE bwart IN ('311','312','561','601','602','331')"" 101,102
           AND matnr EQ p_matnr
           AND lgort IN ('BS01','BS02','BS03','BS04','BS05')
           AND budat_mkpf GE p_from
           AND budat_mkpf LE p_to.

  SELECT
          * FROM mseg
         INTO CORRESPONDING FIELDS OF TABLE it_mseg
         WHERE bwart IN ('311','312','561','601','602','331')
           AND matnr EQ p_matnr
           AND lgort IN ('BS01','BS02','BS03','BS04','BS05')
           AND budat_mkpf GE p_from
           AND budat_mkpf LE p_to.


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
         AND budat_mkpf GE p_from
         AND budat_mkpf LE p_to.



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
  break pmg-bp.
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
*           mblnr
           mzubb
           magbb
           FROM s033
           INTO TABLE it_s033
           FOR ALL ENTRIES IN it_msegp
           WHERE sptag = it_msegp-budat_mkpf
             AND matnr = it_msegp-matnr.
*             AND mblnr = it_msegp-mblnr.
  ENDIF.

  LOOP AT it_s033 INTO wa_s033.
    MOVE-CORRESPONDING wa_s033 TO wa_s033t.
    COLLECT wa_s033t INTO it_s033t.
    CLEAR wa_s033t.

  ENDLOOP.
  it_s033[] = it_s033t.

  SORT it_s033 BY sptag ASCENDING.

  IF p_from IS NOT INITIAL.
** check starting date is not initial and decrease one month back.
    CALL FUNCTION 'HRAR_SUBTRACT_MONTH_TO_DATE'
      EXPORTING
        date                 = p_from
      IMPORTING
        date_minus_one_month = p_stdate_m.
  ENDIF.

  break pmg-bp.
  IF it_msegp IS NOT INITIAL.
    SELECT *
      FROM j_1irg1
      INTO CORRESPONDING FIELDS OF TABLE it_rg1
      FOR ALL ENTRIES IN it_msegp
      WHERE matnr EQ it_msegp-matnr
        AND mblnr EQ it_msegp-mblnr
*      AND bwart IN ('601' )
        AND cpudt GE p_from ""p_stdate_m
        AND cpudt LE p_to.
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
  AND   datum GE p_from""p_stdate_m
  AND   datum LE p_to
  AND    matnr EQ p_matnr.

    DELETE it_exchdr1 WHERE exnum = ''.
  ENDIF.

  IF NOT it_msegp[] IS INITIAL.

    SELECT vbeln
           posnr
           fkimg
           vrkme
           vgbel
           vgpos
           aubel
           charg
      FROM vbrp
      INTO TABLE it_vbrp
      FOR ALL ENTRIES IN it_msegp
      WHERE vgbel = it_msegp-vbeln_im.
  ENDIF.

  IF it_vbrp[] IS NOT INITIAL.

    SELECT vbeln
           fkart
           fkdat
           kunag
      FROM vbrk
      INTO TABLE it_vbrk
      FOR ALL ENTRIES IN it_vbrp
      WHERE vbeln = it_vbrp-vbeln.

  ENDIF.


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
  DELETE ADJACENT DUPLICATES FROM it_s033.
  LOOP AT it_s033 INTO wa_s033.
*--->Opening balance

    SELECT SUM( mzubb ) SUM( magbb ) INTO (w_dr_menge , w_cr_menge)
         FROM s033
        WHERE sptag < p_from
          AND matnr = p_matnr
          AND lgort IN ('BS01','BS02','BS03','BS04','BS05').

    AT NEW sptag.
      wa_final-qty_beg =  w_dr_menge - w_cr_menge.
    ENDAT.
*    READ TABLE it_msegp INTO wa_msegp WITH  KEY budat_mkpf = wa_s033-sptag
*                                      mblnr = wa_s033-mblnr.
    LOOP AT it_msegp INTO wa_msegp WHERE budat_mkpf = wa_s033-sptag
                                        AND  matnr = wa_s033-matnr.
*                                        AND  mblnr = wa_s033-mblnr.
      IF sy-subrc IS INITIAL.
        IF wa_msegp-bwart = '311' AND wa_msegp-shkzg = 'S'.
          MOVE : wa_msegp-erfmg TO wa_final-mfrqty.
        ENDIF.

        IF wa_msegp-bwart = '561' .
          MOVE : wa_msegp-erfmg TO wa_final-mfrqty.
        ENDIF.


        IF wa_msegp-bwart = '601' OR wa_msegp-bwart = '602' .
          MOVE : wa_msegp-erfmg TO wa_final-sendqty.
        ENDIF.

        IF wa_msegp-bwart = '911' .""OR wa_msegp-bwart = '331'.
          MOVE : wa_msegp-erfmg TO wa_final-zcaptve.
        ENDIF.

        IF wa_msegp-bwart = '311' AND wa_msegp-shkzg = 'H'.
          MOVE : wa_msegp-erfmg TO wa_final-zcaptve.
        ENDIF.

        MOVE :    wa_msegp-budat_mkpf     TO wa_final-datum, "" date
                  wa_msegp-budat_mkpf     TO wa_final-cpudt, "" date
                  wa_msegp-matnr          TO wa_final-matnr, "" Material Code
                  wa_msegp-bwart          TO wa_final-bwart,
                  wa_msegp-erfme          TO wa_final-vrkme,
                  wa_msegp-shkzg          TO wa_final-shkzg.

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

*---> New code
        READ TABLE it_vbrp     INTO wa_vbrp    WITH KEY vgbel = wa_msegp-vbeln_im.
        IF sy-subrc IS INITIAL.

          READ TABLE it_vbrk INTO wa_vbrk WITH KEY vbeln = wa_vbrp-vbeln.
          IF sy-subrc IS INITIAL.
*          MOVE :  wa_vbrk-vbeln TO wa_final-vbeln.
            MOVE : wa_vbrk-fkart TO wa_final-fkart.
          ENDIF.
        ENDIF.
**--> End code

*      READ TABLE it_exchdr1   INTO wa_exchdr1  WITH KEY exnum = wa_rg1-rdoc1.
*      IF sy-subrc IS INITIAL.
*        READ TABLE it_excdtl INTO wa_excdtl WITH KEY exnum = wa_exchdr1-exnum.
*        IF sy-subrc IS INITIAL.
*          MOVE : wa_excdtl-menge TO wa_final-zcaptve,
*                 wa_excdtl-trntyp TO wa_final-trntyp.
*        ENDIF.
*      ENDIF.
      ENDIF.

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

      CONCATENATE v_mon c_year INTO wa_final-zmonth SEPARATED BY '-'.

*    APPEND wa_final TO it_final.
      COLLECT wa_final INTO it_final.
      CLEAR :wa_final.

    ENDLOOP.
  ENDLOOP.
ENDFORM.                    " PROCESS_DATA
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

  break pmg-bp.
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

    elseif  wa_final-bwart = '311' and wa_final-shkzg = 'H'.
     lv_4 = lv_4 + wa_final-zcaptve.
    endif.

    IF wa_final-fkart = ' '.
      lv_5 = lv_5 + wa_final-sendqty.
    ENDIF.

    IF  wa_final-bwart = '561'.
     lv_6 = lv_6 + wa_final-mfrqty.

    elseif wa_final-bwart = '311' and wa_final-shkzg = 'S'.
     lv_6 = lv_6 + wa_final-mfrqty.
    endif.

    AT END OF cpudt.
      lv_flag = 'X'.
    ENDAT.

    IF lv_flag = 'X'.
      MOVE-CORRESPONDING : WA_FINAL TO WA_FINAL1 .
*      MOVE : wa_final-matnr TO wa_final1-matnr,
*             wa_final-zmonth TO wa_final1-zmonth.

      MOVE : lv_1  TO wa_final1-qty_beg,
             lv_2  TO wa_final1-sendqty,
             lv_3  TO wa_final1-zexport,
             lv_4  TO wa_final1-zcaptve,
             lv_5  TO wa_final1-ztot_sal,
             lv_6  TO wa_final1-mfrqty.

      wa_final1-ztot_sal = wa_final1-ztot_sal +  wa_final1-zexport +
                          wa_final1-sendqty +  wa_final1-zcaptve .

      APPEND wa_final1 TO it_final1.
      CLEAR : lv_1 , lv_2 , lv_3, lv_4 ,LV_5,lv_6, wa_final1 , LV_FLAG.
    ENDIF.

  ENDLOOP.
  REFRESH it_final[].
  it_final[] = it_final1[].
  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
  EXPORTING
    formname                 = 'Z_PP_SSF_PRODUCTION_FORM'
*   VARIANT                  = ' '
*   DIRECT_CALL              = ' '
 IMPORTING
   fm_name                  = fm_name
* EXCEPTIONS
*   NO_FORM                  = 1
*   NO_FUNCTION_MODULE       = 2
*   OTHERS                   = 3
          .
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

  IF it_final IS NOT INITIAL.

    CALL FUNCTION fm_name ""'/1BCDWB/SF00000158'
      EXPORTING
*   ARCHIVE_INDEX              =
*   ARCHIVE_INDEX_TAB          =
*   ARCHIVE_PARAMETERS         =
*   CONTROL_PARAMETERS         =
*   MAIL_APPL_OBJ              =
*   MAIL_RECIPIENT             =
*   MAIL_SENDER                =
*   OUTPUT_OPTIONS             =
*   USER_SETTINGS              = 'X'
        v_mon                    = v_mon
        c_year                     = c_year
        p_from                     = p_from
        p_to                       = p_to
        v_makt                     = v_makt
        v_opl                      = lv_open
        p_matnr                    = p_matnr
* IMPORTING
*   DOCUMENT_OUTPUT_INFO       =
*   JOB_OUTPUT_INFO            =
*   JOB_OUTPUT_OPTIONS         =
      TABLES
        it_final                   = it_final[]
        it_srno                    = it_srno[]
* EXCEPTIONS
*   FORMATTING_ERROR           = 1
*   INTERNAL_ERROR             = 2
*   SEND_ERROR                 = 3
*   USER_CANCELED              = 4
*   OTHERS                     = 5
              .
    IF sy-subrc <> 0.
* Implement suitable error handling here
    ENDIF.

  ELSE.
    MESSAGE 'No data'TYPE 'E'.
  ENDIF.


ENDFORM.                    " DISPLAY_DATA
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


  break pmg-sd02.
  SELECT *
  FROM j_2iextrct
  INTO TABLE it_rg
  WHERE exgrp  = 11
  AND budat   GE p_from""p_stdate
  AND budat   LE p_to
  AND register = 'RG1'.

  IF it_rg[] IS NOT INITIAL .

    SELECT *
FROM  j_2irg1bal
INTO CORRESPONDING FIELDS OF TABLE it_bal
FOR ALL ENTRIES IN it_rg
WHERE  exgrp EQ it_rg-exgrp
AND   datum GE p_from
AND   datum LE p_to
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
  break pmg-bp.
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
