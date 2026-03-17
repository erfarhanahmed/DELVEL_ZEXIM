*&---------------------------------------------------------------------*
*& Report  Z_MM_R_JOB_WORK_CHALLAN
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT z_mm_r_job_work_challan.

TABLES :mseg,mara,marc,mbew.
TYPES: BEGIN OF ty_mseg,
         mblnr TYPE mseg-mblnr,
         mjahr TYPE mseg-mjahr,
         zeile TYPE mseg-zeile,
         bwart TYPE mseg-bwart,
         matnr TYPE mseg-matnr,
         werks TYPE mseg-werks,
         lgort TYPE mseg-lgort,
         charg TYPE mseg-charg,
         lifnr TYPE mseg-lifnr,
         kunnr TYPE mseg-kunnr,
         menge TYPE mseg-menge,
         meins TYPE mseg-meins,
         ebeln TYPE mseg-ebeln,
         ebelp TYPE mseg-ebelp,
         bukrs TYPE mseg-bukrs,
       END OF ty_mseg,

       BEGIN OF ty_lfa1,
         lifnr TYPE lfa1-lifnr,
         name1 TYPE lfa1-name1,
         adrnr TYPE lfa1-adrnr,
         stcd3 TYPE lfa1-stcd3,
       END OF ty_lfa1,

       BEGIN OF ty_t001w,
         werks      TYPE t001w-werks,
         adrnr      TYPE t001w-adrnr,
         j_1bbranch TYPE t001w-j_1bbranch,
       END OF ty_t001w,

       BEGIN OF ty_plantgst,
         bukrs  TYPE j_1bbranch-bukrs,
         branch TYPE j_1bbranch-branch,
         adrnr  TYPE j_1bbranch-adrnr,
         gstin  TYPE j_1bbranch-gstin,
       END OF ty_plantgst,



       BEGIN OF ty_adrc,
         addrnumber TYPE adrc-addrnumber,
         name1      TYPE adrc-name1,
         city1      TYPE adrc-city1,
         city2      TYPE adrc-city2,
         post_code1 TYPE adrc-post_code1,
         street     TYPE adrc-street,
         house_num1 TYPE adrc-house_num1,
         str_suppl1 TYPE adrc-str_suppl1,
         str_suppl2 TYPE adrc-str_suppl1,
         str_suppl3 TYPE adrc-str_suppl1,
         location   TYPE adrc-location,
         country    TYPE adrc-country,
         region     TYPE adrc-region,
         tel_number TYPE adrc-tel_number,
         fax_number TYPE adrc-fax_number,
         county     TYPE land1,
       END OF ty_adrc,
       BEGIN OF ty_t005u,
         land1 TYPE land1,
         bland TYPE t005u-bland,
         bezei TYPE t005u-bezei,
       END OF ty_t005u,

       BEGIN OF ty_mbew,
         matnr TYPE mbew-matnr,
         bwkey TYPE mbew-bwkey,
         lvorm TYPE mbew-lvorm,
         vprsv TYPE mbew-vprsv,
         verpr TYPE mbew-verpr,
         stprs TYPE mbew-stprs,
       END OF ty_mbew,
       BEGIN OF ty_makt,
         matnr TYPE makt-matnr,
         maktx TYPE makt-maktx,
       END OF ty_makt,

       BEGIN OF ty_vbfa,
         vbelv TYPE vbfa-vbelv,
         posnv TYPE vbfa-posnv,
         vbeln TYPE vbfa-vbeln,
         posnn TYPE vbfa-posnn,
         erdat TYPE vbfa-erdat,
       END OF ty_vbfa,
       BEGIN OF ty_vbrk,
         vbeln TYPE vbrk-vbeln,
         fkdat TYPE vbrk-fkdat,
         xblnr TYPE vbrk-xblnr,
       END OF ty_vbrk,

       BEGIN OF ty_zmigoit,
         mblnr TYPE zmigoit-mblnr,
         mjahr TYPE zmigoit-mjahr,
         zeile TYPE zmigoit-zeile,
         zunit1 TYPE zmigoit-zunit1,
         zpack1 TYPE zmigoit-zpack1,
         zcont1 TYPE zmigoit-zcont1,
       END OF ty_zmigoit.





DATA:it_mseg     TYPE TABLE OF ty_mseg,
     it_lfa1     TYPE TABLE OF ty_lfa1,
     it_adrc     TYPE TABLE OF ty_adrc,
     it_mbew     TYPE TABLE OF ty_mbew,
     it_makt     TYPE TABLE OF ty_makt,
     it_vbfa     TYPE TABLE OF ty_vbfa,
     it_vbrk     TYPE TABLE OF ty_vbrk,
     it_badrc    TYPE TABLE OF ty_adrc,
     it_t005u    TYPE TABLE OF ty_t005u,
     it_bt005u   TYPE TABLE OF ty_t005u,
     it_final    TYPE TABLE OF zmdel,
     it_t001w    TYPE TABLE OF ty_t001w,
     it_plantgst TYPE TABLE OF ty_plantgst,
     it_zmigoit TYPE TABLE OF ty_zmigoit,
     wa_mseg     TYPE ty_mseg,
     wa_lfa1     TYPE ty_lfa1,
     wa_mbew     TYPE ty_mbew,
     wa_vbrk     TYPE ty_vbrk,
     wa_makt     TYPE ty_makt,
     wa_adrc     TYPE ty_adrc,
     wa_vbfa     TYPE ty_vbfa,
     wa_badrc    TYPE ty_adrc,
     wa_t005u    TYPE ty_t005u,
     wa_bt005u   TYPE ty_t005u,
     wa_t001w    TYPE ty_t001w,
     wa_plantgst TYPE ty_plantgst,
     wa_final    TYPE zmdel,
     wa_zmigoit TYPE ty_zmigoit.
DATA : v_formname TYPE tdsfname VALUE 'Z_SD_SSF_JOBWORK_CHALL_GST',
       v_fm_name  TYPE  rs38l_fnam.
DATA:lf_op   TYPE ssfcompop.
SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-001.
SELECT-OPTIONS: s_mblnr FOR mseg-mblnr NO-EXTENSION NO INTERVALS OBLIGATORY.
PARAMETERS:p_gjahr TYPE mseg-gjahr OBLIGATORY.
SELECTION-SCREEN END OF BLOCK b1.

START-OF-SELECTION.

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

  SELECT bukrs
         mblnr
         mjahr
         zeile
         bwart
         matnr
         werks
         lgort
         charg
         lifnr
         kunnr
         menge
         meins
         ebeln
         ebelp
    FROM mseg
    INTO CORRESPONDING FIELDS OF TABLE it_mseg
    WHERE mblnr IN s_mblnr
  AND gjahr EQ p_gjahr.
  DELETE it_mseg[] WHERE lgort = ' '.
  IF it_mseg[] IS NOT INITIAL.
    SELECT mblnr
           mjahr
           zeile
           zunit1
           zpack1
           zcont1
           FROM zmigoit
           INTO TABLE it_zmigoit
           FOR ALL ENTRIES IN it_mseg
           WHERE mblnr = it_mseg-mblnr
           AND mjahr = it_mseg-mjahr.
    SELECT vbelv
           posnv
           vbeln
           posnn
           erdat
      FROM vbfa
       INTO TABLE it_vbfa
      FOR ALL ENTRIES IN it_mseg
      WHERE vbelv = it_mseg-mblnr.



    SELECT matnr
           bwkey
           lvorm
           vprsv
           verpr
           stprs
          FROM mbew
         INTO TABLE it_mbew
       FOR ALL ENTRIES IN it_mseg
       WHERE matnr = it_mseg-matnr
      AND bwkey = it_mseg-werks.

    SELECT matnr
           maktx
           FROM makt
           INTO TABLE it_makt
          FOR ALL ENTRIES IN it_mseg
         WHERE matnr = it_mseg-matnr.



    SELECT werks
           adrnr
           j_1bbranch
         FROM t001w
         INTO TABLE it_t001w
         FOR ALL ENTRIES IN it_mseg
         WHERE werks = it_mseg-werks.
    IF it_t001w[] IS NOT INITIAL.
      SELECT bukrs
             branch
             adrnr
             gstin
         FROM j_1bbranch
         INTO TABLE it_plantgst
        FOR ALL ENTRIES IN it_t001w
         WHERE branch = it_t001w-j_1bbranch.
    ENDIF.



    SELECT lifnr
           name1
           adrnr
           stcd3
      FROM lfa1
      INTO TABLE it_lfa1
      FOR ALL ENTRIES IN it_mseg
    WHERE lifnr = it_mseg-lifnr.

  ENDIF.
  IF it_lfa1[] IS NOT INITIAL.
    SELECT addrnumber
           name1
           city1
           city2
           post_code1
           street
           house_num1
           str_suppl1
           str_suppl2
           str_suppl3
           location
           country
           region
           tel_number
           fax_number
           county
      FROM adrc
      INTO TABLE it_adrc
      FOR ALL ENTRIES IN it_lfa1
    WHERE addrnumber = it_lfa1-adrnr.
  ENDIF.

  IF it_adrc[] IS NOT INITIAL.

    SELECT land1
           bland
           bezei
           FROM t005u
           INTO TABLE it_t005u
          FOR ALL ENTRIES IN it_adrc
          WHERE land1 = it_adrc-country
           AND  bland = it_adrc-region
          AND spras = 'E'.

  ENDIF.

  IF it_plantgst[] IS NOT INITIAL.
    SELECT addrnumber
           name1
           city1
           city2
           post_code1
           street
           house_num1
           str_suppl1
           str_suppl2
           str_suppl3
           location
           country
           region
           tel_number
           fax_number
           county
      FROM adrc
      INTO TABLE it_badrc
      FOR ALL ENTRIES IN it_t001w"it_plantgst
    WHERE addrnumber = it_t001w-adrnr."it_plantgst
  ENDIF.
  IF it_badrc[] IS NOT INITIAL.
    SELECT land1
             bland
             bezei
             FROM t005u
             INTO TABLE it_bt005u
            FOR ALL ENTRIES IN it_badrc
            WHERE land1 = it_badrc-country
             AND  bland = it_badrc-region.
  ENDIF.
  IF it_vbfa[] IS NOT INITIAL.
    SELECT vbeln
          fkdat
           xblnr
           FROM vbrk
           INTO TABLE it_vbrk
           FOR ALL ENTRIES IN it_vbfa
          WHERE vbeln = it_vbfa-vbeln.
  ENDIF.

ENDFORM.                    "get_data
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
    wa_final-bukrs = wa_mseg-bukrs.
    wa_final-mjahr = wa_mseg-mjahr.
    wa_final-mblnr = wa_mseg-mblnr.
    wa_final-matnr =  wa_mseg-matnr.
    wa_final-menge =  wa_mseg-menge.
    wa_final-unit =  wa_mseg-meins.
    wa_final-werks =  wa_mseg-werks.
    wa_final-charg  =  wa_mseg-charg.
    wa_final-ebeln  =  wa_mseg-ebeln.

    READ TABLE it_zmigoit INTO wa_zmigoit WITH KEY mblnr = wa_mseg-mblnr
                                                   mjahr = wa_mseg-mjahr
                                                   zeile = wa_mseg-zeile.
    IF sy-subrc EQ 0.
      wa_final-zunit1 = wa_zmigoit-zunit1.
      wa_final-zpack1 = wa_zmigoit-zpack1.
      wa_final-zcont1 = wa_zmigoit-zcont1.
    ENDIF.
    READ TABLE it_vbfa INTO wa_vbfa WITH KEY vbelv = wa_mseg-mblnr.
    IF wa_vbfa-erdat+0(4) = wa_mseg-mjahr.
      wa_final-serno = wa_vbfa-vbeln.
      READ TABLE it_vbrk INTO wa_vbrk WITH KEY vbeln = wa_vbfa-vbeln.
      wa_final-odnno = wa_vbrk-xblnr.
      wa_final-fkdat = wa_vbrk-fkdat.

    ENDIF.


    READ TABLE it_mbew INTO wa_mbew WITH KEY matnr = wa_mseg-matnr
                                            bwkey = wa_mseg-werks.
    IF sy-subrc = 0.
      IF wa_mbew-vprsv = 'V'.
        wa_final-rate  = wa_mbew-verpr.
      ELSEIF wa_mbew-vprsv = 'S'.
        wa_final-rate  = wa_mbew-stprs.
      ENDIF.
    ENDIF.
    wa_final-totval =   wa_final-menge *  wa_final-rate.
    wa_final-taxble =   wa_final-totval -  wa_final-discount.
    READ TABLE it_makt INTO wa_makt WITH KEY matnr = wa_mseg-matnr.
    IF sy-subrc  = 0.
      wa_final-desc = wa_makt-maktx.
    ENDIF.
    CALL FUNCTION 'J_1IG_GET_HSN_SAC'
      EXPORTING
        im_matnr   = wa_mseg-matnr
        im_werks   = wa_mseg-werks
*       IM_ASNUM   =
*       IM_COUNTRY = 'IN'
      IMPORTING
        ex_hsn_sac = wa_final-hsn.

    READ TABLE it_lfa1 INTO wa_lfa1 WITH KEY lifnr = wa_mseg-lifnr.
    IF sy-subrc = 0.
      wa_final-vname1      =  wa_lfa1-name1.
      wa_final-lifnr = wa_lfa1-lifnr.
      wa_final-stcd3 = wa_lfa1-stcd3.
    ENDIF.
    READ TABLE it_adrc INTO wa_adrc WITH KEY addrnumber = wa_lfa1-adrnr.
    IF sy-subrc = 0.

      wa_final-vcity1       = wa_adrc-city1.
      wa_final-vcity2       = wa_adrc-city2.
      wa_final-vpost_code1  = wa_adrc-post_code1.
      wa_final-vstreet      = wa_adrc-street.
      wa_final-vstreet2      = wa_adrc-str_suppl1.
      wa_final-vstreet3      = wa_adrc-str_suppl2.
      wa_final-vstreet4      = wa_adrc-str_suppl3.
      wa_final-vstreet5      = wa_adrc-location.
      wa_final-vhouse_num1  = wa_adrc-house_num1.
      wa_final-vcountry     = wa_adrc-country.
      wa_final-vregion      = wa_adrc-region.
      wa_final-vtel_number  = wa_adrc-tel_number.
      wa_final-vfax_number  =  wa_adrc-fax_number.

      CALL FUNCTION 'Z_GST_REGION'
        EXPORTING
          im_sregio = wa_adrc-region
        IMPORTING
          ex_gregio = wa_final-vstacode.
      READ TABLE it_t005u INTO wa_t005u WITH KEY land1 = wa_adrc-country
                                                bland = wa_adrc-region.
      IF sy-subrc = 0.
        wa_final-vstate = wa_t005u-bezei.
      ENDIF.

    ENDIF.
    READ TABLE it_t001w INTO wa_t001w WITH KEY werks = wa_mseg-werks.
    IF sy-subrc  = 0.
      READ TABLE it_plantgst  INTO wa_plantgst WITH KEY branch = wa_t001w-j_1bbranch.

      IF sy-subrc = 0.
        wa_final-bgstin = wa_plantgst-gstin.

      ENDIF.
    ENDIF.

    READ TABLE it_badrc INTO wa_badrc WITH KEY addrnumber = wa_t001w-adrnr."wa_plantgst
    IF sy-subrc = 0.
      wa_final-bname1      =  wa_badrc-name1.
      wa_final-bcity1       = wa_badrc-city1.
      wa_final-bcity2       = wa_badrc-city2.
      wa_final-bpost_code1  = wa_badrc-post_code1.
      wa_final-bstreet      = wa_badrc-street.
      wa_final-bhouse_num1  = wa_badrc-house_num1.
      wa_final-str_suppl1  = wa_badrc-str_suppl1.
      wa_final-bcountry     = wa_badrc-country.
      wa_final-bregion      = wa_badrc-region.
      wa_final-btel_number  = wa_badrc-tel_number.
      wa_final-bfax_number  =  wa_badrc-fax_number.

      CALL FUNCTION 'Z_GST_REGION'
        EXPORTING
          im_sregio = wa_badrc-region
        IMPORTING
          ex_gregio = wa_final-bstacode.
      READ TABLE it_bt005u INTO wa_bt005u WITH KEY land1 = wa_badrc-country
                                                bland = wa_badrc-region.
      IF sy-subrc = 0.
        wa_final-bstate = wa_bt005u-bezei.
      ENDIF.

    ENDIF.





    APPEND wa_final TO it_final.
    CLEAR wa_final.
  ENDLOOP.          .


ENDFORM.                    "process_data
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM display_data .
  SORT it_final[] BY mblnr.
  lf_op-tdcopies = '3'.
  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname = v_formname
*     VARIANT  = ' '
*     DIRECT_CALL              = ' '
    IMPORTING
      fm_name  = v_fm_name
*   EXCEPTIONS
*     NO_FORM  = 1
*     NO_FUNCTION_MODULE       = 2
*     OTHERS   = 3
    .
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

  CALL FUNCTION v_fm_name "  '/1BCDWB/SF00000255'
   EXPORTING
*     ARCHIVE_INDEX              =
*     ARCHIVE_INDEX_TAB          =
*     ARCHIVE_PARAMETERS         =
*     CONTROL_PARAMETERS         =
*     MAIL_APPL_OBJ              =
*     MAIL_RECIPIENT             =
*     MAIL_SENDER                =
     output_options             = lf_op
*     USER_SETTINGS              = 'X'
*   IMPORTING
*     DOCUMENT_OUTPUT_INFO       =
*     JOB_OUTPUT_INFO            =
*     JOB_OUTPUT_OPTIONS         =
    TABLES
      it_final = it_final
   EXCEPTIONS
     FORMATTING_ERROR           = 1
     INTERNAL_ERROR             = 2
     SEND_ERROR                 = 3
     USER_CANCELED              = 4
     OTHERS   = 5
    .
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.



ENDFORM.                    "display_data
