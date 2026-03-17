*&---------------------------------------------------------------------*
*& Report  Z_R_FI_FORME
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  z_r_fi_formeg.

***************************************************
**                Tables declaration             **
***************************************************
TABLES: j_1irg1.

***************************************************
**                Types declaration              **
***************************************************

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
        END OF ty_output1,

        BEGIN OF ty_kna1,  " General Data in Customer Master
         kunnr TYPE kna1-kunnr,
         adrnr TYPE kna1-adrnr,
         ktokd TYPE kna1-ktokd,
       END OF ty_kna1,

       BEGIN OF ty_adrc, " Addresses (Business Address Services)
         addrnumber TYPE adrc-addrnumber,
         name1      TYPE adrc-name1,
         city1      TYPE adrc-city1,
         post_code1 TYPE adrc-post_code1,
         street     TYPE adrc-street,
         str_suppl1 TYPE adrc-str_suppl1,
         str_suppl2 TYPE adrc-str_suppl2,
         country    TYPE adrc-country,
         region     TYPE adrc-region,
       END OF ty_adrc,

       BEGIN OF ty_likp,  " SD Document: Delivery Header Data
         vbeln  TYPE likp-vbeln,
         zconno TYPE likp-zconno,
       END OF ty_likp,
        BEGIN OF ty_vbrk,    " Billing Document: Header Data
         vbeln TYPE vbrk-vbeln,
         fkdat TYPE vbrk-fkdat,
         kunag TYPE vbrk-kunag,
       END OF ty_vbrk,
       BEGIN OF ty_vbrp,
         vbeln TYPE vbrp-vbeln,
         vgbel TYPE vbrp-vgbel,
         erdat TYPE vbrp-erdat,
         aubel TYPE vbrp-aubel,
       END OF ty_vbrp,
       BEGIN OF ty_vbpa,  " Sales Document: Partner
         vbeln TYPE vbpa-vbeln,
         parvw TYPE vbpa-parvw,
         adrnr TYPE vbpa-adrnr,
         kunnr TYPE vbpa-kunnr,
       END OF ty_vbpa.

***************************************************
**             Internal Tables declaration       **
***************************************************

DATA : i_output1 TYPE TABLE OF ty_output1,
       output1 TYPE ty_output1,
      it_final   TYPE TABLE OF zforme.

DATA : i_mkpfmseg TYPE TABLE OF wb2_v_mkpf_mseg2,
       it_kna1    TYPE TABLE OF ty_kna1,
       it_adrc    TYPE TABLE OF ty_adrc,
       it_adrc1   TYPE TABLE OF ty_adrc,
        it_adrc2   TYPE TABLE OF ty_adrc,
       it_vbrk    TYPE TABLE OF ty_vbrk,
       it_vbpa    TYPE TABLE OF ty_vbpa,
       it_vbpa1   TYPE TABLE OF ty_vbpa,
       it_vbrp   TYPE TABLE OF ty_vbrp,
       it_likp    TYPE TABLE OF ty_likp.
***************************************************
**                Work area declaration          **
***************************************************
DATA: wa_final   TYPE zforme,
      wa_final1  TYPE zforme,
      wt_final   TYPE zforme,
      w_mkpfmseg TYPE  wb2_v_mkpf_mseg2,
      wa_kna1    TYPE ty_kna1,
      wa_adrc    TYPE ty_adrc,
      wa_adrc1   TYPE ty_adrc,
        wa_adrc2   TYPE ty_adrc,
      wa_vbpa    TYPE ty_vbpa,
      wa_vbrp   TYPE ty_vbrp,
      wa_vbpa1    TYPE ty_vbpa,
      wa_likp    TYPE ty_likp.
***************************************************
**                Variable declaration           **
***************************************************
DATA : lv_formname  TYPE tdsfname VALUE 'Z_FI_SSF_FORMEG',
       lv_fmname    TYPE rs38l_fnam,
       lv_dynpprog  TYPE sy-repid,
       lv_dynpnr    TYPE sy-dynnr,
       lv_matnr     TYPE mara-matnr,
       lv_matnr1    TYPE j_1irg1-matnr,
       lv_material  TYPE string,
       lv_month     TYPE t247-mnr,
       lv_period    TYPE char15.

DATA : lv_close TYPE  j_2iintgr,
       lv_open  TYPE  j_2iintgr,
       v_lines  TYPE  i,
       lv_date  TYPE  j_1irg1-cpudt,
       r_date   TYPE RANGE OF j_1irg1-cpudt WITH HEADER LINE.

*----------------------------------------------------------------------*
**                      Defining selection screen                     **
*----------------------------------------------------------------------*
PARAMETERS : p_matnr TYPE matnr OBLIGATORY,
             p_lgort TYPE lgort_d OBLIGATORY.

SELECT-OPTIONS s_date FOR j_1irg1-cpudt OBLIGATORY NO-EXTENSION.

*----------------------------------------------------------------------*
*  At selection screen
*----------------------------------------------------------------------*
AT SELECTION-SCREEN ON p_matnr.
  PERFORM validate_matnr.

AT SELECTION-SCREEN ON p_lgort.
  PERFORM validate_lgort.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_matnr.
  PERFORM date_f4.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_lgort.
  PERFORM lgort_f4.

AT SELECTION-SCREEN OUTPUT.
  LOOP AT SCREEN.
    IF screen-name = 'S_DATE-HIGH'.
      screen-required = 1.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.

*----------------------------------------------------------------------*
**                      Start of selection                            **
*----------------------------------------------------------------------*
START-OF-SELECTION.

  PERFORM fetch_data.
  PERFORM process_data.
  PERFORM call_smartform.

*&---------------------------------------------------------------------*
*&      Form  VALIDATE_MATNR
*&---------------------------------------------------------------------*
*       Validate the Material
*----------------------------------------------------------------------*
FORM validate_matnr .
  IF NOT p_matnr IS INITIAL.

    SELECT SINGLE matnr
      FROM mara
      INTO lv_matnr
     WHERE matnr EQ p_matnr.
    IF sy-subrc NE 0.
      SET CURSOR FIELD 'P_MATNR'.
      MESSAGE 'Enter valid material' TYPE 'E'.
    ELSE.
      SELECT SINGLE
             matnr
        FROM mara
        INTO lv_matnr1
       WHERE matnr EQ p_matnr
         AND extwg IN ('1','2').
      IF sy-subrc NE 0.
        SET CURSOR FIELD 'P_MATNR1'.
        MESSAGE 'Enter material from group 1 & 2' TYPE 'E'.
      ENDIF.
    ENDIF.

  ENDIF.
ENDFORM.                    " VALIDATE_MATNR
*&---------------------------------------------------------------------*
*&      Form  FETCH_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM fetch_data .
  SELECT * FROM wb2_v_mkpf_mseg2
        INTO TABLE i_mkpfmseg
        WHERE bwart_i IN ('101','311','561','601','911','602') AND
              matnr_i = p_matnr AND
              lgort_i = p_lgort AND
              budat IN s_date.
  IF sy-subrc EQ 0.
    SELECT vbeln
                 zconno
            FROM likp
            INTO TABLE it_likp
             FOR ALL ENTRIES IN i_mkpfmseg
           WHERE vbeln = i_mkpfmseg-xblnr+0(10).
    IF sy-subrc EQ 0.
**-> Delivery Address
      SELECT vbeln vgbel erdat aubel
        FROM vbrp INTO TABLE it_vbrp
        FOR ALL ENTRIES IN it_likp
        WHERE vgbel = it_likp-vbeln.
      SELECT vbeln
         parvw
         adrnr
         kunnr
    FROM vbpa
    INTO TABLE it_vbpa
     FOR ALL ENTRIES IN it_vbrp
   WHERE vbeln = it_vbrp-aubel
     AND parvw EQ 'ZH'.
*      SELECT vbeln
*         parvw
*         adrnr
*         kunnr
*    FROM vbpa
*    INTO TABLE it_vbpa
*     FOR ALL ENTRIES IN it_likp
*   WHERE vbeln = it_likp-vbeln
*     AND parvw EQ 'ZH'.
      IF NOT it_vbpa[] IS INITIAL.
        SELECT addrnumber
               name1
               city1
               post_code1
               street
               str_suppl1
               str_suppl2
               country
               region
          FROM adrc
          INTO TABLE it_adrc1
           FOR ALL ENTRIES IN it_vbpa
         WHERE addrnumber = it_vbpa-adrnr.
      ENDIF.  " IF NOT it_vbpa[]
*-> Sold-To-Party Address
      SELECT vbeln
             parvw
             adrnr
             kunnr
        FROM vbpa
        INTO TABLE it_vbpa1
         FOR ALL ENTRIES IN it_likp
       WHERE vbeln = it_likp-vbeln
         AND parvw EQ 'WE'."'ZH'.
      IF NOT it_vbpa[] IS INITIAL.
        SELECT addrnumber
               name1
               city1
               post_code1
               street
               str_suppl1
               str_suppl2
               country
               region
          FROM adrc
          INTO TABLE it_adrc2
           FOR ALL ENTRIES IN it_vbpa1
         WHERE addrnumber = it_vbpa1-adrnr.
      ENDIF.  " IF NOT it_vbpa[]
    ENDIF.
    SELECT kunnr
           adrnr
           ktokd
      FROM kna1
      INTO TABLE it_kna1
       FOR ALL ENTRIES IN i_mkpfmseg
     WHERE kunnr = i_mkpfmseg-kunnr_i.
    IF sy-subrc EQ 0.
      SELECT addrnumber
            name1
            city1
            post_code1
            street
            str_suppl1
            str_suppl2
            country
            region
       FROM adrc
       INTO TABLE it_adrc
        FOR ALL ENTRIES IN it_kna1
      WHERE addrnumber = it_kna1-adrnr.
    ENDIF.
  ENDIF.
  IF p_matnr IS NOT INITIAL.
    SELECT SINGLE maktx FROM makt INTO lv_material WHERE matnr = p_matnr
                                                   AND spras = 'EN'.
  ENDIF.
ENDFORM.                    " FETCH_DATA
*&---------------------------------------------------------------------*
*&      Form  PROCESS_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM process_data .

  LOOP AT i_mkpfmseg INTO w_mkpfmseg.
    wa_final-cpudt = w_mkpfmseg-budat.
    wa_final-bwart = w_mkpfmseg-bwart_i.
    IF w_mkpfmseg-bwart_i = '101' OR
       w_mkpfmseg-bwart_i = '311' OR
       w_mkpfmseg-bwart_i = '561'.
      wa_final-menge = w_mkpfmseg-menge_i.
      wa_final-flag = 'X'.
    ELSE.
      wa_final-fkimg = w_mkpfmseg-menge_i.

      READ TABLE it_kna1 INTO wa_kna1 WITH KEY kunnr = w_mkpfmseg-kunnr_i.
      IF sy-subrc = 0.
        wa_final-ktokd = wa_kna1-ktokd.
        wa_final-kunag = wa_kna1-kunnr.
        READ TABLE it_adrc INTO wa_adrc WITH KEY addrnumber = wa_kna1-adrnr.
        IF sy-subrc = 0.
          wa_final-name1      = wa_adrc-name1.
          wa_final-city1      = wa_adrc-city1.
          wa_final-post_code1 = wa_adrc-post_code1.
          wa_final-street     = wa_adrc-street."str_suppl2.
          wa_final-str_suppl1 = wa_adrc-str_suppl1.
          wa_final-country    = wa_adrc-country.
          wa_final-region     = wa_adrc-region.
*Sold-To-Party Address Country & Region
          SELECT SINGLE bezei
               FROM t005u
               INTO wa_final-bezei
              WHERE bland = wa_adrc-region
                AND spras EQ 'EN'
                AND land1 EQ wa_adrc-country.
          SELECT SINGLE landx
                   FROM t005t
                   INTO wa_final-landx
                  WHERE land1 = wa_adrc-country
                    AND spras EQ 'EN'.
        ENDIF.
      ENDIF.  " it_kna1
      READ TABLE it_likp INTO wa_likp WITH KEY vbeln = w_mkpfmseg-xblnr.
      IF sy-subrc = 0.
        wa_final-zconno = wa_likp-zconno.
*select single erdat from vbrp into wa_final-cpudt where vgbel = wa_likp-vbeln.
        READ TABLE it_vbrp INTO wa_vbrp WITH KEY vgbel = wa_likp-vbeln.
        IF sy-subrc EQ 0.
          wa_final-cpudt = wa_vbrp-erdat.
          wa_final-saleord = wa_vbrp-aubel.
        ENDIF.
*Delivery Address Country & Region
        READ TABLE it_vbpa INTO wa_vbpa WITH KEY vbeln = wa_vbrp-aubel.
*        = wa_likp-vbeln.
        IF sy-subrc = 0.
          READ TABLE it_adrc1 INTO wa_adrc1 WITH KEY addrnumber = wa_vbpa-adrnr.
          IF sy-subrc = 0.
            wa_final-dname1      = wa_adrc1-name1.
            wa_final-dcity1      = wa_adrc1-city1.
            wa_final-dpost_code1 = wa_adrc1-post_code1.
            wa_final-dstreet     = wa_adrc1-street."str_suppl2.
            wa_final-dstr_suppl1 = wa_adrc1-str_suppl1.
            wa_final-dcountry    = wa_adrc1-country.
            wa_final-dregion     = wa_adrc1-region.

            SELECT SINGLE bezei
                 FROM t005u
                 INTO wa_final-dbezei
                WHERE bland = wa_adrc1-region
                  AND spras EQ 'EN'
                  AND land1 EQ wa_adrc1-country. "'IN'.
            SELECT SINGLE landx
                     FROM t005t
                     INTO wa_final-dlandx
                    WHERE land1 = wa_adrc1-country
                      AND spras EQ 'EN'.
          ENDIF.
        ENDIF.  " " it_vbpa
**Ship-to-party address
        READ TABLE it_vbpa1 INTO wa_vbpa1 WITH KEY vbeln = wa_likp-vbeln.
        IF sy-subrc IS INITIAL.
          wa_final-parvw = wa_vbpa1-parvw.
**Ship-to-party address
          READ TABLE it_adrc2 INTO wa_adrc2 WITH KEY addrnumber = wa_vbpa1-adrnr.
          IF sy-subrc IS INITIAL.
            wa_final-shname1      = wa_adrc2-name1.
            wa_final-shcity1      = wa_adrc2-city1.
            wa_final-shpost_code1 = wa_adrc2-post_code1.
            wa_final-shstreet     = wa_adrc2-street."str_suppl2.
            wa_final-shstr_suppl1 = wa_adrc2-str_suppl1.
            wa_final-shcountry    = wa_adrc2-country.
            wa_final-shregion     = wa_adrc2-region.

            SELECT SINGLE bezei
                 FROM t005u
                 INTO wa_final-shbezei
*                    WHERE bland = wa_adrc1-region"commented on 29.10.2014
                WHERE bland = wa_adrc2-region "added on 29.10.2014
                  AND spras EQ 'EN'
                  AND land1 EQ wa_adrc2-country. "'IN'.
            SELECT SINGLE landx
                     FROM t005t
                     INTO wa_final-shlandx
                    WHERE land1 = wa_adrc2-country
                      AND spras EQ 'EN'.
          ENDIF.
        ENDIF.
      ENDIF.  " it_likp
    ENDIF.
    at END OF xblnr.
      COLLECT wa_final inTO it_final.
    ENDAT.
*    APPEND wa_final TO it_final.
    CLEAR :w_mkpfmseg,wa_final.
  ENDLOOP.

ENDFORM.                    " PROCESS_DATA
*&---------------------------------------------------------------------*
*&      Form  CALL_SMARTFORM
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM call_smartform .


  IF it_final IS INITIAL .
    MOVE s_date-low  TO wa_final-cpudt.
    APPEND wa_final TO it_final.
    CLEAR wa_final.
    MOVE s_date-high TO wa_final-cpudt.
    APPEND wa_final TO it_final.
    CLEAR wa_final.
  ENDIF.




  IF lv_open IS INITIAL.

    SUBMIT rm07mlbd USING SELECTION-SCREEN 1000
                     WITH matnr    = p_matnr
                     WITH lgort    = p_lgort
                     WITH datum    IN s_date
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
*    delete ulines
      DELETE ascitabn WHERE line+0(5) = '-----'.
*    * Move data to Itab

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
      IF NOT i_output1[] IS INITIAL.
        LOOP AT i_output1 INTO output1.
          REPLACE ALL OCCURRENCES OF ',' IN output1-opst WITH space.
          CONDENSE output1-opst.
          lv_open = output1-opst.
          REPLACE ALL OCCURRENCES OF ',' IN output1-clst WITH space.
          CONDENSE output1-clst.
          lv_close = output1-clst.
        ENDLOOP.
      ENDIF.
    ENDIF.
  ENDIF.


  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname           = lv_formname
    IMPORTING
      fm_name            = lv_fmname
    EXCEPTIONS
      no_form            = 1
      no_function_module = 2
      OTHERS             = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
  SORT it_final BY cpudt zconno.
  CALL FUNCTION  lv_fmname ""'/1BCDWB/SF00000106'
    EXPORTING
      date_low                   = s_date-low
      date_high                  = s_date-high
      material                   = p_matnr
      lv_material                = lv_material
      lv_close                   = lv_close
      lv_open                    = lv_open
    TABLES
      it_final                   = it_final[]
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
ENDFORM.                    " CALL_SMARTFORM
*&---------------------------------------------------------------------*
*&      Form  DATE_F4
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM date_f4 .
  lv_dynpprog = sy-repid.
  lv_dynpnr   = sy-dynnr .

  TYPES : BEGIN OF ty_f4,
            matnr TYPE mara-matnr,
            maktx TYPE makt-maktx,
            extwg TYPE mara-extwg,
          END OF ty_f4.

  DATA: it_f4 TYPE TABLE OF ty_f4.

  SELECT a~matnr
         b~maktx
         a~extwg
    FROM mara AS a
   INNER JOIN makt AS b
      ON b~matnr = a~matnr
         INTO TABLE it_f4
    WHERE a~extwg IN ('1','2').

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
     retfield               = 'MATNR'
     dynpprog               = lv_dynpprog
     dynpnr                 = lv_dynpnr
     dynprofield            = 'P_MATNR'
     value_org              = 'S'
    TABLES
      value_tab              = it_f4
* EXCEPTIONS
*   PARAMETER_ERROR        = 1
*   NO_VALUES_FOUND        = 2
*   OTHERS                 = 3
            .
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.
ENDFORM.                    " DATE_F4
*&---------------------------------------------------------------------*
*&      Form  VALIDATE_LGORT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM validate_lgort .

  DATA : lv_t001l TYPE lgort_d.
  SELECT SINGLE lgort
         FROM t001l
         INTO lv_t001l
  WHERE lgort EQ p_lgort.

  IF sy-subrc IS NOT INITIAL.
    MESSAGE ID 'ZMSG' TYPE 'E' NUMBER '005'
            WITH p_lgort .
  ENDIF.

ENDFORM.                    " VALIDATE_LGORT
*&---------------------------------------------------------------------*
*&      Form  LGORT_F4
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM lgort_f4 .

  TYPES : BEGIN OF ty_lgort ,
          matnr TYPE matnr ,
          werks TYPE werks_d ,
          lgort TYPE lgort_d ,
          END OF   ty_lgort.

  DATA : it_lgort TYPE TABLE OF ty_lgort,
         gv_matnr TYPE mara-matnr.

  DATA: gwa_dynpfields TYPE dynpread,
        gt_dynpfields  TYPE TABLE OF dynpread.

  REFRESH gt_dynpfields.

  gwa_dynpfields-fieldname = 'P_MATNR'.
  APPEND gwa_dynpfields TO gt_dynpfields.

*Get plant value on the selection screen
  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
      dyname               = sy-repid
      dynumb               = sy-dynnr
    TABLES
      dynpfields           = gt_dynpfields
    EXCEPTIONS
      invalid_abapworkarea = 1
      invalid_dynprofield  = 2
      invalid_dynproname   = 3
      invalid_dynpronummer = 4
      invalid_request      = 5
      no_fielddescription  = 6
      invalid_parameter    = 7
      undefind_error       = 8
      double_conversion    = 9
      stepl_not_found      = 10
      OTHERS               = 11.

  READ TABLE gt_dynpfields INTO gwa_dynpfields
         WITH KEY fieldname = 'P_MATNR'.
  IF sy-subrc = 0.
    gv_matnr = gwa_dynpfields-fieldvalue.
  ENDIF.

*Get values from the database based on Material
  CALL FUNCTION 'CONVERSION_EXIT_MATN1_INPUT'
    EXPORTING
      input        = gv_matnr
    IMPORTING
      output       = gv_matnr
    EXCEPTIONS
      length_error = 1
      OTHERS       = 2.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

  SELECT matnr
         werks
         lgort
     FROM mard
    INTO TABLE it_lgort
    WHERE matnr = gv_matnr.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
*    DDIC_STRUCTURE         = ' '
      retfield               = 'LGORT'
*    PVALKEY                = ' '
     dynpprog               = sy-repid
     dynpnr                 = sy-dynnr
     dynprofield            = 'P_LGORT'
*    STEPL                  = 0
*    WINDOW_TITLE           =
*    VALUE                  = ' '
     value_org              = 'S'
*    MULTIPLE_CHOICE        = ' '
*    DISPLAY                = ' '
*    CALLBACK_PROGRAM       = ' '
*    CALLBACK_FORM          = ' '
*    CALLBACK_METHOD        =
*    MARK_TAB               =
*  IMPORTING
*    USER_RESET             =
    TABLES
      value_tab              =  it_lgort
*    FIELD_TAB              =
*    RETURN_TAB             =
*    DYNPFLD_MAPPING        =
   EXCEPTIONS
     parameter_error        = 1
     no_values_found        = 2
     OTHERS                 = 3
            .
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.



ENDFORM.                    " LGORT_F4
