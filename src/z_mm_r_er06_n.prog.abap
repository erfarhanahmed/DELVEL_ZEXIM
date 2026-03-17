*&---------------------------------------------------------------------*
*& Report  Z_MM_R_ER06
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  z_mm_r_er06_n.

*----------------------------------------------------------------------*
*                       Tables                                         *
*----------------------------------------------------------------------*
TABLES: konv, marc, mara, mard, mseg.

*----------------------------------------------------------------------*
*                       Types                                          *
*----------------------------------------------------------------------*
TYPES: BEGIN OF ty_mseg,
        mblnr TYPE mseg-mblnr,
        bwart TYPE mseg-bwart,
        matnr TYPE mseg-matnr,
        werks TYPE mseg-werks,
        lgort TYPE mseg-lgort,
        charg TYPE mseg-charg, "added 080816
        shkzg TYPE mseg-shkzg,
        menge TYPE mseg-menge,
        meins TYPE mseg-meins,
        ebeln TYPE mseg-ebeln,
        aufnr TYPE mseg-aufnr, "added 13.07.2016
       END OF ty_mseg,

       BEGIN OF ty_mseg1,
        mblnr TYPE mseg-mblnr,
        bwart TYPE mseg-bwart,
        matnr TYPE mseg-matnr,
        werks TYPE mseg-werks,
        lgort TYPE mseg-lgort,
        charg TYPE mseg-charg, "added 080816
        shkzg TYPE mseg-shkzg,
        menge TYPE mseg-menge,
        meins TYPE mseg-meins,
        smbln TYPE mseg-smbln,
        ebeln TYPE mseg-ebeln,
        aufnr TYPE mseg-aufnr, "added 13.07.2016
       END OF ty_mseg1,

       BEGIN OF ty_mkpf,
       mblnr TYPE mkpf-mblnr,
       budat TYPE mkpf-budat,
*       bktxt TYPE mkpf-bktxt,
       bktxt  TYPE mseg-matnr,
       END OF ty_mkpf,

       BEGIN OF ty_data,
        werks LIKE mseg-werks,
        bwkey LIKE mseg-werks,
        matnr LIKE mseg-matnr,
        charg LIKE mseg-charg,
        anfmenge TYPE p DECIMALS 3,
        endmenge(09) TYPE p DECIMALS 3,
        meins LIKE mara-meins,
        endwert(09)  TYPE p DECIMALS 2,
        soll(09) TYPE p DECIMALS 3,
        haben(09) TYPE p DECIMALS 3,
       END OF ty_data,

       BEGIN OF ty_makt,
         matnr TYPE makt-matnr,
         maktx TYPE makt-maktx,
       END OF ty_makt,

       BEGIN OF ty_dates,
        sno   TYPE sy-index,
        datum TYPE j_1icpudt,
       END OF ty_dates,

       BEGIN OF ty_final,
        sno     TYPE i,
        werks   LIKE mseg-werks,
        bwkey   LIKE mseg-werks,
        matnr   LIKE mseg-matnr,
        charg   LIKE mseg-charg,
        anfmenge TYPE p DECIMALS 3,
        endmenge(09) TYPE p DECIMALS 3,
        meins   LIKE mara-meins,
        endwert(09) TYPE p DECIMALS 2,
        soll(09) TYPE p DECIMALS 3,
        haben(09) TYPE p DECIMALS 3,
        maktx   TYPE makt-maktx,
        bwart   TYPE mseg-bwart,
        lgort   TYPE mseg-lgort,
        shkzg   TYPE mseg-shkzg,
        menge   TYPE mseg-menge,
        srno    TYPE zmmfg-srno,
        fmatnr  TYPE zmmfg-fmatnr,
        fmaktx  TYPE zmmfg-fmaktx,
       END OF ty_final.

TYPES : BEGIN OF ty_zmmfg,

        matnr  TYPE	matnr ,
        werks TYPE  werks_d ,
        maktx  TYPE	maktx ,
        mblnr  TYPE mblnr,
        charg  TYPE charg,
        lgort  TYPE	lgort_d ,
        srno   TYPE   zsrno ,
        fmatnr TYPE	zfmatnr ,
        fmaktx TYPE	zfmaktx ,

       END OF ty_zmmfg .

TYPES :BEGIN OF ty_mat,
       mblnr TYPE mblnr,
       matnr TYPE matnr,
       menge TYPE menge_d,
       mark  TYPE c,
      END OF ty_mat,

        "addded  260816

         BEGIN OF t_mseg,
           mblnr TYPE mkpf-mblnr,
           mtart TYPE mara-mtart,
           budat TYPE mkpf-budat,
           matnr TYPE mseg-matnr,
           lgort TYPE mseg-lgort,
           bwart TYPE mseg-bwart,
           charg TYPE mseg-charg,
         END OF t_mseg.

DATA : i_msg TYPE TABLE OF t_mseg,
       w_msg TYPE t_mseg.

*----------------------------------------------------------------------*
*                       Interanl Tables                                *
*----------------------------------------------------------------------*
DATA: it_mseg   TYPE TABLE OF ty_mseg,
      it1_mseg  TYPE TABLE OF ty_mseg,
      it_mseg1  TYPE TABLE OF ty_mseg1,
      it_mseg2  TYPE TABLE OF ty_mseg1,
      it_temp   TYPE TABLE OF ty_mseg1,
      it_temp1  TYPE TABLE OF ty_mseg1,
      it_data   TYPE TABLE OF ty_data,
      it_dates_range  TYPE TABLE OF ty_dates,
      it_close  TYPE TABLE OF ty_data,
*      it_zmmfg  TYPE TABLE OF zmmfg, "" commented
      it_zmmfg  TYPE TABLE OF ty_zmmfg, "" added
      it_zmmfg1  TYPE TABLE OF ty_zmmfg, "" added
      it_mkpf   TYPE TABLE OF ty_mkpf,
      it_makt   TYPE TABLE OF ty_makt,
      it_fmakt   TYPE TABLE OF ty_makt,
      it_mat TYPE TABLE OF ty_mat,
      it_mat1 TYPE TABLE OF ty_mat,
      wa_mat TYPE ty_mat,
      wa_mat1 TYPE ty_mat,


*      it_final  TYPE TABLE OF ty_final.
      it_final  TYPE TABLE OF zmm_er06.
*----------------------------------------------------------------------*
*                       Work Areas                                     *
*----------------------------------------------------------------------*
DATA: wa_mseg   TYPE ty_mseg,
      wa1_mseg  TYPE ty_mseg,
      wa_mseg1  TYPE ty_mseg1,
      wa_mseg2  TYPE ty_mseg1,
      wa_temp   TYPE ty_mseg1,
      wa_temp1  TYPE ty_mseg1,
      wa_data   TYPE ty_data,
      wa_close  TYPE ty_data,
      wa_makt   TYPE ty_makt,
      wa_fmakt   TYPE ty_makt,
      wa_mkpf   TYPE ty_mkpf,
*      wa_zmmfg  TYPE zmmfg, "" commented
      wa_zmmfg  TYPE ty_zmmfg, "" added
      wa_zmmfg1  TYPE ty_zmmfg, "" added

      wa_dates_range TYPE ty_dates,
*      wa_final  TYPE ty_final.
      wa_final  TYPE zmm_er06.
*&---------------------------------------------------------------------*
*&  GLOBAL VARIABLE DECLARATION
*&---------------------------------------------------------------------*
DATA: v_fname   TYPE rs38l_fnam.
DATA: v_form    TYPE tdsfname VALUE 'Z_MM_SSF_ER06',
      v_fmname  TYPE rs38l_fnam,
      v_sno     TYPE zmm_er06-sno,
       v_srno     TYPE zmm_er06-sno,
      v_repid   TYPE sy-repid VALUE 'Z_MM_R_ER06_N',
      flag(1)   TYPE c,
      lv_tabix  TYPE sy-tabix,
      v_month   TYPE char2,
      v_year    TYPE char4,
      v_menge   TYPE mseg-menge,
      v_menge1   TYPE mseg-menge.

FIELD-SYMBOLS : <fs_mat>   TYPE ty_mat.

*----------------------------------------------------------------------*
*                       Selection Screen                               *
*----------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK b1.
PARAMETERS: p_werks TYPE marc-werks.
**            p_from  TYPE sy-datum,
**            p_to    TYPE sy-datum.
SELECT-OPTIONS s_date FOR mseg-budat_mkpf.
SELECTION-SCREEN END OF BLOCK b1.

AT SELECTION-SCREEN. "ON s_date-low.
  IF s_date-low+6(2)  NE  '01'.
    MESSAGE text-001 TYPE 'E'."'Start Date Must be Equal to the 1st of the Month' TYPE 'E'.
  ENDIF.

*AT SELECTION-SCREEN ON s_date-high.
  IF s_date-high+4(2) NE s_date-low+4(2).
    MESSAGE text-002 TYPE 'E'."'End Date Must be with in Start Date Month' TYPE 'E'.
  ENDIF.



*----------------------------------------------------------------------*
*                       Start of Selection                             *
*----------------------------------------------------------------------*
START-OF-SELECTION.

  RANGES : r_lgort FOR mseg-lgort.

  r_lgort-sign = 'I'.
  r_lgort-option = 'CP'.
  r_lgort-low = 'RM*'.
  APPEND r_lgort.

  PERFORM get_data.

  PERFORM process_data.

  PERFORM display_data.
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM display_data .
*  BREAK pmg-bp.
  IF s_date-low IS NOT INITIAL.
    v_month = s_date-low+4(2).
    v_year  = s_date-low+0(4).
  ENDIF.

  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname = v_form
    IMPORTING
      fm_name  = v_fmname.

  CALL FUNCTION v_fmname  "'/1BCDWB/SF00000142'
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
      v_month                  = v_month
      v_year                  = v_year
      v_menge                 = v_menge
      v_menge1                = v_menge1
* IMPORTING
*   DOCUMENT_OUTPUT_INFO       =
*   JOB_OUTPUT_INFO            =
*   JOB_OUTPUT_OPTIONS         =
    TABLES
      it_final                 = it_final[]
 EXCEPTIONS
   formatting_error           = 1
   internal_error             = 2
   send_error                 = 3
   user_canceled              = 4
   OTHERS                     = 5
            .
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.


ENDFORM.                    " DISPLAY_DATA
*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_data .
****->To get opening,closing,receipts,issues for the particular date
****  of all materials.

  PERFORM get_opening_balance.

**********
*  break pmg-bp.
  IF it_close[] IS NOT INITIAL.
*    IF sy-uname+0(3) = 'PMG'.
    SELECT mblnr
           bwart
           matnr
           werks
           lgort
           charg
           shkzg
           menge
           meins
           ebeln
      FROM mseg
      INTO TABLE it_mseg
      FOR ALL ENTRIES IN it_close
      WHERE matnr = it_close-matnr
*     AND   werks = it_close-bwkey ""commented
      AND   werks = it_close-werks  "" added
      AND   bwart IN ('311', '201', '261')
      AND   budat_mkpf IN s_date
      AND   lgort IN r_lgort[]                              "280616
*     aded 0408106
      %_HINTS ORACLE 'INDEX("MSEG" "MSEG~BUD")'.

****************************adding
*    ELSE.
    IF it_mseg[] IS INITIAL.
      SELECT mblnr
             bwart
             matnr
             werks
             lgort
             charg
             shkzg
             menge
             meins
             ebeln
        FROM mseg
        INTO TABLE it_mseg
        FOR ALL ENTRIES IN it_close
        WHERE matnr = it_close-matnr
      AND   werks = it_close-bwkey ""commented
*      AND   werks = it_close-werks  "" added
        AND   bwart IN ('311', '312', '201', '261')
        AND   budat_mkpf IN s_date
        AND   lgort IN r_lgort[]
      %_HINTS ORACLE 'INDEX("MSEG" "MSEG~BUD")'.
    ENDIF.

************************end added

    SELECT matnr
           maktx
      FROM makt
      INTO TABLE it_makt
      FOR ALL ENTRIES IN it_close
      WHERE matnr = it_close-matnr.


*    SELECT *
*      FROM zmmfg
*      INTO CORRESPONDING FIELDS OF  TABLE it_zmmfg
*      FOR ALL ENTRIES IN it_close
*      WHERE werks = it_close-werks
*      AND   matnr = it_close-matnr.
*
*    IF it_zmmfg IS INITIAL.
*      SELECT *
* FROM zmmfg
* INTO CORRESPONDING FIELDS OF  TABLE it_zmmfg
* FOR ALL ENTRIES IN it_close
* WHERE werks = it_close-bwkey
* AND   matnr = it_close-matnr.
*    ENDIF.


*************101 quantity 10.11.2014
*    SELECT
*           mblnr
*           bwart
*           matnr
*           werks
*           lgort
*           shkzg
*           menge
*           meins
*           smbln
*           ebeln
*      FROM mseg
*      INTO TABLE it_mseg1
*      FOR ALL ENTRIES IN it_zmmfg
*      WHERE matnr = it_zmmfg-matnr
*      AND   werks = it_zmmfg-werks  "" added
*      AND   bwart IN ('101','102')
*      AND   budat_mkpf IN s_date
*      AND   ebeln NE space.


    SELECT
           mblnr
           bwart
           matnr
           werks
           lgort
           charg
           shkzg
           menge
           meins
           smbln
           ebeln
      FROM mseg
      INTO TABLE it_mseg1
      FOR ALL ENTRIES IN it_close
      WHERE matnr = it_close-matnr
      AND   werks = it_close-werks  "" added
      AND   bwart IN ('101','102')
      AND   budat_mkpf IN s_date
      AND   ebeln NE space
      AND   lgort IN r_lgort[]
      %_HINTS ORACLE 'INDEX("MSEG" "MSEG~BUD")'.            "add 040816

    SORT it_mseg1 BY mblnr DESCENDING.
    it_temp = it_mseg1[].
    LOOP AT it_mseg1 INTO wa_mseg1 WHERE smbln IS NOT INITIAL .
      DELETE it_temp WHERE mblnr EQ wa_mseg1-mblnr.
      DELETE it_temp WHERE mblnr EQ wa_mseg1-smbln.

    ENDLOOP.
    REFRESH it_mseg1.
    it_mseg1 = it_temp[].

*****************for cumulative qty for 101
    DATA:lv_matnr TYPE matnr.
    DATA:lv_num TYPE i,
         lv_num1 TYPE i.

    SORT it_mseg1 BY matnr.
    LOOP AT it_mseg1 INTO wa_mseg1 .
      IF lv_matnr EQ wa_mseg1-matnr.
        lv_num1 = 1.
        v_menge = v_menge + wa_mseg1-menge.
        CLEAR lv_num.
      ELSE.
        IF sy-tabix NE 1 AND lv_num1 IS NOT INITIAL.
          wa_mat-menge = v_menge.
          APPEND wa_mat TO it_mat.
          CLEAR: wa_mat,v_menge.
        ENDIF.
        lv_num = 1.
        lv_matnr = wa_mseg1-matnr.
        v_menge = v_menge + wa_mseg1-menge.
        MOVE-CORRESPONDING wa_mseg1 TO wa_mat.
*        CLEAR: lv_num1. "" comment
      ENDIF.
    ENDLOOP.
    IF lv_num1 IS NOT INITIAL.
      wa_mat-menge = v_menge.
      APPEND wa_mat TO it_mat.
      CLEAR: wa_mat,v_menge.
    ELSEIF lv_num IS NOT INITIAL.
      wa_mat-menge = v_menge.
      APPEND wa_mat TO it_mat.
      CLEAR: wa_mat,v_menge.
    ENDIF.

*************311 quantity
    IF it_mseg[] IS NOT INITIAL.
      SELECT mblnr
          budat
          bktxt
          FROM mkpf
          INTO TABLE it_mkpf
          FOR ALL ENTRIES IN it_mseg
          WHERE mblnr = it_mseg-mblnr
           AND  budat IN s_date
           AND bktxt NE space.
    ENDIF.

*  for finished materials
    IF it_mkpf[] IS NOT INITIAL.

      SELECT matnr
         maktx
    FROM makt
    INTO TABLE it_fmakt
    FOR ALL ENTRIES IN it_mkpf
    WHERE matnr = it_mkpf-bktxt.
    ENDIF.


*    SELECT
*           mblnr
*           bwart
*           matnr
*           werks
*           lgort
*           shkzg
*           menge
*           meins
*           smbln
*           ebeln
*      FROM mseg
*      INTO TABLE it_mseg2
*      FOR ALL ENTRIES IN it_zmmfg
*      WHERE matnr = it_zmmfg-matnr
*      AND   shkzg = 'S'
*      AND   werks = it_zmmfg-werks
*      AND   bwart IN ('311','312')
*      AND   budat_mkpf IN s_date.
    IF it_mseg[] IS NOT INITIAL.
      SELECT
             mblnr
             bwart
             matnr
             werks
             lgort
             charg
             shkzg
             menge
             meins
             smbln
             ebeln
        FROM mseg
        INTO TABLE it_mseg2
        FOR ALL ENTRIES IN it_mseg
        WHERE mblnr = it_mseg-mblnr
        AND   bwart IN ('311','312')
        AND matnr = it_mseg-matnr
*        AND   shkzg = 'S'
        AND   werks = it_mseg-werks
        AND   lgort IN r_lgort[]
        AND   budat_mkpf IN s_date.
*        and xauto eq 'X'. "added 29.08.2016
    ENDIF.

    SORT it_mseg2 BY mblnr DESCENDING.
    it_temp1 = it_mseg2[].
    LOOP AT it_mseg2 INTO wa_mseg2 WHERE smbln IS NOT INITIAL .
      DELETE it_temp1 WHERE mblnr EQ wa_mseg2-mblnr.
      DELETE it_temp1 WHERE mblnr EQ wa_mseg2-smbln.

    ENDLOOP.
    REFRESH it_mseg2.
    it_mseg2 = it_temp1[].

    LOOP AT it_mseg2 INTO wa_mseg2.
      READ TABLE it_mkpf INTO wa_mkpf WITH KEY mblnr = wa_mseg2-mblnr.

      IF sy-subrc NE 0.
        DELETE it_temp1 WHERE mblnr = wa_mseg2-mblnr.

      ENDIF.

    ENDLOOP.

    it_mseg2 = it_temp1[].

*    LOOP AT it_mseg2 INTO wa_mseg2 .
*      v_menge1 = v_menge1 + wa_mseg2-menge.
*    ENDLOOP.

************cumulative qty for 311

    DATA:lv_mblnr TYPE mblnr.
    DATA:lv_lgort TYPE mseg-lgort.
    DATA:lv_num2 TYPE i,
         lv_num3 TYPE i.

    SORT it_mseg2 BY matnr.
*    break pmg-bp.
    LOOP AT it_mseg2 INTO wa_mseg2 .
*      IF lv_mblnr EQ wa_mseg2-matnr AND lv_lgort = wa_mseg2-lgort.
      IF lv_mblnr EQ wa_mseg2-mblnr AND lv_lgort = wa_mseg2-lgort.
        lv_num3 = 1.
        v_menge1 = v_menge1 + wa_mseg2-menge.

        CLEAR lv_num2.
      ELSE.
        IF sy-tabix NE 1 AND lv_num3 IS NOT INITIAL.
          wa_mat1-menge = v_menge1.
          APPEND wa_mat1 TO it_mat1.
          CLEAR: wa_mat1,v_menge1.
        ENDIF.
        lv_num2 = 1.
        lv_mblnr = wa_mseg2-mblnr.
        lv_lgort = wa_mseg2-lgort.
        v_menge1 = v_menge1 + wa_mseg2-menge.
        v_menge1 =  wa_mseg2-menge.
        MOVE-CORRESPONDING wa_mseg2 TO wa_mat1.
        APPEND wa_mat1 TO it_mat1.
        CLEAR: wa_mat1,v_menge1.
        CLEAR lv_num3.
      ENDIF.
    ENDLOOP.
    IF lv_num3 IS NOT INITIAL.
      wa_mat1-menge = v_menge1.

      APPEND wa_mat1 TO it_mat1.
      CLEAR: wa_mat1,v_menge1.
    ELSEIF lv_num3 IS NOT INITIAL.
      wa_mat1-menge = v_menge1.
      APPEND wa_mat1 TO it_mat1.
      CLEAR: wa_mat1,v_menge1.
    ENDIF.


  ENDIF.
ENDFORM.                    " GET_DATA
*&---------------------------------------------------------------------*
*&      Form  GET_OPENING_BALANCE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_opening_balance .


  RANGES: r_field FOR mard-lgort.



*  r_field-sign = 'I'.
*  r_field-option = 'CP'.
*  r_field-low = 'LB*'.
*  APPEND r_field.
*
*  r_field-sign = 'I'.
*  r_field-option = 'CP'.
*  r_field-low = 'MO*'.
*  APPEND r_field.

  r_field-sign = 'I'.
  r_field-option = 'CP'.
  r_field-low = 'RM*'.
  APPEND r_field.


  SUBMIT zrm07mlbd_ri AND RETURN
*                    WITH matnr IN s_matnr
                    WITH lgort IN r_field
                    WITH werks EQ p_werks
                    WITH datum IN s_date. "wa_dates_range-datum
*                    WITH datum EQ s_date-high.  "wa_dates_range-datum.

  IMPORT it_data FROM MEMORY ID 'ZDATA'.
  FREE MEMORY ID 'ZDATA'.

*  *added 160816
  SELECT  a~mblnr
          c~mtart
          budat
          a~matnr
          lgort
          bwart
         charg
  INTO TABLE i_msg
  FROM mseg AS a INNER JOIN mkpf AS b
  ON a~mblnr EQ b~mblnr
  INNER JOIN mara AS c
  ON a~matnr EQ c~matnr
*  WHERE budat IN s_date
  AND c~mtart EQ 'ZRAW'.

  LOOP AT it_data INTO wa_data.
    READ TABLE i_msg INTO w_msg WITH KEY matnr = wa_data-matnr.
    IF sy-subrc EQ 0.
    ELSE.
      DELETE it_data WHERE matnr EQ wa_data-matnr.
    ENDIF.
  ENDLOOP.
*  end 26.08.2016

  it_close[] = it_data[].
***  LOOP AT it_data INTO wa_data.
***    MOVE-CORRESPONDING wa_data TO wa_close.
***    APPEND wa_close TO it_close.
***  ENDLOOP.
  SORT it_close.
  DELETE ADJACENT DUPLICATES FROM it_close.
  DELETE it_close WHERE anfmenge IS INITIAL
                  AND   endmenge IS INITIAL.


ENDFORM.                    " GET_OPENING_BALANCE
*&---------------------------------------------------------------------*
*&      Form  PROCESS_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM process_data .


  LOOP AT it_mseg INTO wa_mseg.
    MOVE-CORRESPONDING wa_mseg TO wa1_mseg.
    COLLECT wa1_mseg INTO it1_mseg.
  ENDLOOP.
  it_mseg[] = it1_mseg[].
  v_sno = 0.

*  SORT it_zmmfg[] BY matnr srno.
  DATA:lv_lines TYPE i.

*if it_zmmfg is NOT INITIAL.
* it_zmmfg1[] = it_zmmfg[].
*ENDIF.

*  LOOP AT it_zmmfg1 INTO wa_zmmfg1.
*    lv_lines = sy-tabix.
*    READ TABLE it_mseg2 INTO wa_mseg2 WITH KEY lgort = wa_zmmfg1-lgort.
*    IF sy-subrc NE 0.
*      DELETE it_zmmfg1 INDEX lv_lines.
*
*    ENDIF.
*
*    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
*      EXPORTING
*        input  = wa_zmmfg-fmatnr
*      IMPORTING
*        output = wa_zmmfg-fmatnr.
*
**    READ TABLE it_mkpf INTO wa_mkpf WITH KEY bktxt = wa_zmmfg-fmatnr.
**    IF sy-subrc NE 0.
**      DELETE it_zmmfg INDEX lv_lines.
**
**    ENDIF.
*
*
*  ENDLOOP.

  LOOP AT it_mseg2 INTO wa_mseg2 .
    wa_zmmfg-matnr = wa_mseg2-matnr.
    wa_zmmfg-werks = wa_mseg2-werks.
    wa_zmmfg-mblnr = wa_mseg2-mblnr.
    wa_zmmfg-charg = wa_mseg2-charg.
    wa_zmmfg-lgort = wa_mseg2-lgort .
*    wa_zmmfg-srno  =  wa_zmmfg-srno + 1.

    READ TABLE it_mkpf INTO wa_mkpf WITH KEY mblnr = wa_mseg2-mblnr.
    IF sy-subrc IS INITIAL.

      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = wa_mkpf-bktxt
        IMPORTING
          output = wa_mkpf-bktxt.

      wa_zmmfg-fmatnr   = wa_mkpf-bktxt.

      SELECT SINGLE maktx
      INTO  wa_zmmfg-fmaktx
      FROM makt
      WHERE matnr EQ  wa_zmmfg-fmatnr .

    ENDIF.
    APPEND wa_zmmfg TO it_zmmfg.
    CLEAR wa_zmmfg.
    CLEAR wa_mseg2.
  ENDLOOP.
  DATA : flag TYPE c.
  SORT it_zmmfg BY matnr fmatnr.
*  DELETE ADJACENT DUPLICATES FROM it_zmmfg COMPARING matnr.

*  added 26.08.2016
  DATA: v_anfmenge TYPE p DECIMALS 3,
        v_endmenge TYPE p DECIMALS 3,
         wa_close1 TYPE ty_data,
         it_close1 TYPE TABLE OF ty_data,
         v_charg TYPE charg.

  LOOP AT it_close INTO wa_close.
    v_anfmenge = v_anfmenge + wa_close-anfmenge.
    v_endmenge = v_endmenge + wa_close-endmenge.
    v_charg = wa_close-charg.
    AT END OF matnr.
      CLEAR: wa_close-anfmenge,
              wa_close-endmenge.

      wa_close-anfmenge = v_anfmenge.
      wa_close-endmenge = v_endmenge.

      MOVE-CORRESPONDING wa_close TO wa_close1.
      wa_close1-charg = v_charg.
      APPEND wa_close1 TO it_close1.
      CLEAR : v_anfmenge,
             v_endmenge.
    ENDAT.

  ENDLOOP.

  LOOP AT it_close1 INTO wa_close.
*    v_sno = v_sno + 1.
*    wa_final-sno = v_sno.
    CLEAR v_srno.
    LOOP AT it_zmmfg INTO wa_zmmfg WHERE matnr = wa_close-matnr.
      flag = 'X'.
*      wa_final-sno      = v_sno.
      wa_final-werks    = wa_close-werks.
      wa_final-bwkey    = wa_close-bwkey.
      wa_final-matnr    = wa_close-matnr.
      wa_final-charg    = wa_close-charg.
      wa_final-lgort    = wa_zmmfg-lgort.
*      v_srno   = v_srno + 1.
*      wa_final-srno = v_srno .
      wa_final-fmatnr   = wa_zmmfg-fmatnr.
      wa_final-fmaktx   = wa_zmmfg-fmaktx.

*      READ TABLE it_mat INTO wa_mat WITH KEY matnr = wa_zmmfg-matnr.
*   READ TABLE it_mat INTO wa_mat WITH KEY matnr = wa_close-matnr.
*      IF sy-subrc IS INITIAL.
*        MOVE : wa_mat-menge TO wa_final-soll.
*      ENDIF.


*      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
*        EXPORTING
*          input  = wa_zmmfg-fmatnr
*        IMPORTING
*          output = wa_zmmfg-fmatnr.


*      READ TABLE it_mkpf INTO wa_mkpf WITH KEY mblnr = wa_zmmfg-mblnr.
*      IF sy-subrc IS INITIAL.
**
*        READ TABLE it_mat1 INTO wa_mat1 WITH KEY mblnr = wa_mkpf-mblnr
*                      matnr = wa_zmmfg-matnr. "" adding on 17.12.2014
*
*        IF sy-subrc IS INITIAL.
*          MOVE : wa_mat1-menge TO wa_final-fqty.
*        ENDIF.
*      ENDIF.

*      LOOP AT it_mat1 INTO wa_mat1 WHERE matnr EQ wa_zmmfg-matnr
*                                         AND mblnr = wa_zmmfg-mblnr.
      LOOP AT it_mat1 ASSIGNING <fs_mat> WHERE matnr EQ wa_zmmfg-matnr
                                         AND mblnr = wa_zmmfg-mblnr.
        IF <fs_mat>-mark IS INITIAL.
*        wa_final-fqty = wa_final-fqty + wa_mat1-menge.
        wa_final-fqty = wa_final-fqty + <fs_mat>-menge.
        <fs_mat>-mark = 'X'.
        ENDIF.
*         wa_final-fqty = wa_mat1-menge.
      ENDLOOP.

      IF <fs_mat> IS ASSIGNED.
        UNASSIGN <fs_mat>.
      ENDIF.


      AT NEW matnr.
        v_sno = v_sno + 1.
        wa_final-sno = v_sno.
        READ TABLE it_makt INTO wa_makt WITH KEY matnr = wa_close-matnr.
        IF sy-subrc IS INITIAL.
          wa_final-maktx = wa_makt-maktx.
          wa_final-code  = wa_makt-matnr.
        ENDIF.
*For issue qty
        READ TABLE it_mat INTO wa_mat WITH KEY matnr = wa_close-matnr.
        IF sy-subrc IS INITIAL.
          MOVE : wa_mat-menge TO wa_final-soll.
        ENDIF.

        wa_final-anfmenge = wa_close-anfmenge.
        wa_final-endmenge = wa_close-endmenge.
*        wa_final-soll     = wa_close-soll.
      ENDAT.

*      APPEND wa_final TO it_final.
      COLLECT wa_final INTO it_final.

      CLEAR:wa_final-anfmenge,
            wa_final-soll,
            wa_final-fqty,
            wa_final-endmenge.

*        CLEAR:  wa_final-fmaktx,
*                         wa_final-maktx,
*                wa_final-code.

*      CLEAR wa_final.
    ENDLOOP.
    IF flag EQ ' '.

      v_sno = v_sno + 1.
      wa_final-sno = v_sno.

      READ TABLE it_makt INTO wa_makt WITH KEY matnr = wa_close-matnr.
      IF sy-subrc IS INITIAL.
        wa_final-matnr = wa_makt-matnr.
        wa_final-maktx = wa_makt-maktx.
        wa_final-code  = wa_makt-matnr.
      ENDIF.

      READ TABLE it_mat INTO wa_mat WITH KEY matnr = wa_close-matnr.
      IF sy-subrc IS INITIAL.
        MOVE : wa_mat-menge TO wa_final-soll.
      ENDIF.

      wa_final-anfmenge = wa_close-anfmenge.
      wa_final-endmenge = wa_close-endmenge.

      APPEND wa_final TO it_final.
      CLEAR wa_final.
    ENDIF.

    CLEAR: wa_close,
           wa_final,
            wa_zmmfg,
            flag.
  ENDLOOP.
*  break pmg-bp.
  DATA : v_code TYPE matnr.

  LOOP AT it_final INTO wa_final.
    lv_tabix = sy-tabix.
    READ TABLE it_mseg INTO wa_mseg WITH KEY matnr = wa_final-matnr
                                             lgort = wa_final-lgort.
    IF sy-subrc IS INITIAL.
      wa_final-haben = wa_mseg-menge.
      DELETE TABLE it_mseg FROM wa_mseg.
      CLEAR wa_mseg.
    ENDIF.

    IF v_code EQ wa_final-matnr.
      CLEAR:  "wa_final-sno,
             wa_final-code,
             wa_final-maktx.
      IF wa_final-fmatnr IS NOT INITIAL.
      v_srno   = v_srno + 1.
      ENDIF.
      wa_final-srno = v_srno .
    ELSE.
      IF wa_final-fmatnr IS NOT INITIAL.
      v_srno   = v_srno + 1.
      ENDIF.
      wa_final-srno = v_srno .
    ENDIF.
    v_code = wa_final-matnr.

    MODIFY it_final FROM wa_final INDEX lv_tabix
                                  TRANSPORTING haben sno maktx code srno.
    AT END OF matnr.
      CLEAR v_srno.
    ENDAT.
  ENDLOOP.
ENDFORM.                    " PROCESS_DATA
