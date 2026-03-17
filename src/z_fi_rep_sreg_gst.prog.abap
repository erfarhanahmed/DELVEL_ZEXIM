************************************************************************
* Program                :     Z_FI_REP_SREG_GST                      *
* Module                 :     FI                                     *
* Creation Date          :     25.07.2018                             *
* Program Title          :     FI Sales Register                      *
* Program Author         :     Priyanka Balne                         *
* Program Type           :     Report                                 *
*************************************************************************
*&---------------------------------------------------------------------*
*& Report  Z_FI_REP_SREG_GST
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT z_fi_rep_sreg_gst.
TABLES : bseg, bkpf, kna1, bset, vbrk, j_1imocust,adrc.

"types
TYPES: BEGIN OF ty_bseg,
  bukrs TYPE bseg-bukrs,
  gjahr TYPE bseg-gjahr,
  belnr TYPE bseg-belnr,
  ktosl TYPE bseg-ktosl,
*  pswsl TYPE bseg-pswsl,
  hsn_sac TYPE bseg-hsn_sac,
  kunnr TYPE bseg-kunnr,
  dmbtr TYPE bseg-dmbtr,
  END OF ty_bseg,

  BEGIN OF ty_bkpf,
    bukrs TYPE bkpf-bukrs,
    belnr TYPE bkpf-belnr,
    blart TYPE bkpf-blart,
    budat TYPE bkpf-budat,
    xblnr TYPE bkpf-xblnr,
    bldat TYPE bkpf-bldat,
    usnam TYPE bkpf-usnam,
    tcode TYPE bkpf-tcode,
    STBLG TYPE bkpf-STBLG,
    END OF ty_bkpf,

    BEGIN OF ty_kna1,
      kunnr TYPE kna1-kunnr,
      name1 TYPE kna1-name1,
      adrnr TYPE kna1-adrnr,
      stcd3 TYPE kna1-stcd3,
      END OF ty_kna1,

      BEGIN OF ty_adrc,
        addrnumber TYPE adrc-addrnumber,
        region     TYPE adrc-region,
        city1 TYPE adrc-city1,
        END OF ty_adrc,

        BEGIN OF ty_j_1imocust,
          kunnr     TYPE j_1imocust-kunnr,
          j_1ipanno TYPE j_1imocust-j_1ipanno,
          END OF ty_j_1imocust,

        BEGIN OF ty_bset,
          bukrs  TYPE bset-bukrs,
          belnr  TYPE bset-belnr,
          gjahr  TYPE bset-gjahr,
          hwste  TYPE bset-hwste,
          kschl  TYPE bset-kschl,
          kbetr  TYPE bset-kbetr,
          END OF ty_bset,

          BEGIN OF ty_vbrk,
            vbeln TYPE vbrk-vbeln,
            kunag TYPE vbrk-kunag,
            END OF ty_vbrk,

            BEGIN OF ty_vbrp,
              vbeln TYPE vbrp-vbeln,
              matnr TYPE vbrp-matnr,
              werks TYPE vbrp-werks,
              END OF ty_vbrp,

              BEGIN OF ty_final,
                belnr     TYPE bseg-belnr,
                blart     TYPE bkpf-blart ,
                budat     TYPE bkpf-budat ,
                xblnr     TYPE bkpf-xblnr,
                bldat     TYPE bkpf-bldat,
                kunnr     TYPE kna1-kunnr ,
                name1     TYPE kna1-name1 ,
                stcd3     TYPE kna1-stcd3 ,
                region    TYPE adrc-region,
                city1     TYPE adrc-city1 ,
                j_1ipanno TYPE j_1imocust-j_1ipanno,
                matnr     TYPE vbrp-matnr,
                werks     TYPE vbrp-werks ,
                kbetr     TYPE bset-kbetr ,
                hwste     TYPE bset-hwste ,
                kbetr1    TYPE bset-kbetr,
                hwste1    TYPE bset-hwste,
                kbetr2    TYPE bset-kbetr,
                hwste2    TYPE bset-hwste,
                dmbtr     TYPE bseg-dmbtr,
                dmbtr1     TYPE bseg-dmbtr,
*                pswsl TYPE bseg-pswsl,
                hsn       TYPE bseg-hsn_sac  ,
                usnam TYPE bkpf-usnam,
                END OF ty_final.

"internal tables
DATA: it_bseg      TYPE TABLE OF   ty_bseg,
      it_bkpf      TYPE TABLE OF   ty_bkpf,
      it_kna1      TYPE TABLE OF   ty_kna1,
      it_adrc      TYPE TABLE OF   ty_adrc,
      it_j_1imocust  TYPE TABLE OF ty_j_1imocust,
      it_bset TYPE TABLE OF ty_bset,
      it_vbrk TYPE TABLE OF ty_vbrk,
      it_vbrp TYPE TABLE OF ty_vbrp,
      it_final TYPE TABLE OF ty_final,
      v_tot TYPE i,
      fieldcatalog TYPE TABLE OF slis_fieldcat_alv WITH HEADER LINE,
       i_layout TYPE slis_layout_alv.

"work areas
DATA: wa_bseg   TYPE     ty_bseg,
 wa_bkpf    TYPE       ty_bkpf,
 wa_kna1     TYPE      ty_kna1,
 wa_adrc       TYPE    ty_adrc,
 wa_j_1imocust  TYPE   ty_j_1imocust,
 wa_bset TYPE ty_bset,
 wa_vbrk TYPE ty_vbrk,
 wa_vbrp TYPE ty_vbrp,
 wa_final TYPE ty_final.

SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME.
PARAMETERS: p_bukrs TYPE bseg-bukrs,
            p_gjahr TYPE bseg-gjahr,
            p_blart TYPE bkpf-blart,
            p_kunnr TYPE kna1-kunnr.
SELECT-OPTIONS: s_budat FOR bkpf-budat.

SELECTION-SCREEN END OF BLOCK blk.

START-OF-SELECTION .
  PERFORM get_data.
  PERFORM process_data.

END-OF-SELECTION.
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
*  break pmg-pm02.
  SELECT bukrs
         belnr
         blart
         budat
         xblnr
         bldat usnam
         tcode
         STBLG
    FROM bkpf INTO TABLE it_bkpf
    WHERE bukrs EQ p_bukrs
    AND budat IN s_budat
    AND blart IN ('DC','DD','DG','DR')"'DA',
    and tcode ne 'FB08'
    and STBLG = ' '.

  IF it_bkpf IS NOT INITIAL .
    SELECT bukrs
           gjahr
           belnr pswsl kunnr ktosl dmbtr FROM bseg
       INTO CORRESPONDING FIELDS OF TABLE it_bseg
      FOR ALL ENTRIES IN it_bkpf
      WHERE bukrs EQ p_bukrs
      AND gjahr EQ p_gjahr
      AND belnr = it_bkpf-belnr.

    DELETE it_bseg WHERE kunnr IS INITIAL.

  ELSE.
    MESSAGE 'No records found in selected criteria' TYPE 'I'.
  ENDIF.

  IF p_kunnr IS NOT INITIAL.
    SELECT kunnr
           name1
           adrnr stcd3 FROM kna1 INTO TABLE it_kna1
      WHERE kunnr EQ p_kunnr.
  ELSE.
    SELECT kunnr
           name1
           adrnr stcd3 FROM kna1 INTO TABLE it_kna1
      FOR ALL ENTRIES IN it_bseg
      WHERE kunnr EQ it_bseg-kunnr.
  ENDIF.

  IF it_kna1 IS NOT INITIAL.

    SELECT addrnumber region city1 FROM adrc INTO TABLE it_adrc
      FOR ALL ENTRIES IN it_kna1
      WHERE  addrnumber = it_kna1-adrnr.

    SELECT kunnr
           j_1ipanno FROM j_1imocust INTO TABLE it_j_1imocust
      FOR ALL ENTRIES IN it_kna1 WHERE
      kunnr = it_kna1-kunnr.

    SELECT vbeln
           kunag FROM vbrk INTO TABLE it_vbrk
      FOR ALL ENTRIES IN it_kna1
      WHERE kunag = it_kna1-kunnr.

  ENDIF.

  IF it_vbrk IS NOT INITIAL.
    SELECT vbeln
           matnr
           werks FROM vbrp INTO TABLE it_vbrp
      FOR ALL ENTRIES IN it_vbrk
      WHERE vbeln = it_vbrk-vbeln.
  ENDIF.

  SELECT bukrs belnr gjahr hwste kschl  kbetr
    FROM bset INTO TABLE it_bset
    FOR ALL ENTRIES IN it_bseg
    WHERE bukrs = it_bseg-bukrs
    AND belnr = it_bseg-belnr
    AND gjahr = it_bseg-gjahr.

ENDFORM.                  " GET_DATA
*&---------------------------------------------------------------------*
*&      Form  PROCESS_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM process_data .

  LOOP AT it_bseg INTO wa_bseg.
    wa_final-belnr = wa_bseg-belnr.
*    wa_final-pswsl = wa_bseg-PSWSL.
*    IF wa_bseg-ktosl = 'AGD'.
      wa_final-dmbtr = wa_bseg-dmbtr.
*    ENDIF.

    READ TABLE it_bkpf INTO wa_bkpf WITH KEY belnr = wa_bseg-belnr.
    IF sy-subrc = 0.
      wa_final-blart = wa_bkpf-blart.
      wa_final-budat = wa_bkpf-budat.
      wa_final-xblnr = wa_bkpf-xblnr.
      wa_final-bldat = wa_bkpf-bldat.
      wa_final-usnam = wa_bkpf-usnam.
    ENDIF.

    IF p_kunnr IS NOT INITIAL.
      READ TABLE it_kna1 INTO wa_kna1 WITH KEY kunnr = p_kunnr.
      IF sy-subrc = 0.
        wa_final-kunnr = wa_kna1-kunnr.
        wa_final-name1 = wa_kna1-name1.
        wa_final-stcd3 = wa_kna1-stcd3.
      ENDIF.

    ELSE.
      READ TABLE it_kna1 INTO wa_kna1 WITH KEY kunnr = wa_bseg-kunnr.
      IF sy-subrc = 0.
        wa_final-kunnr = wa_kna1-kunnr.
        wa_final-name1 = wa_kna1-name1.
        wa_final-stcd3 = wa_kna1-stcd3.
      ENDIF.

    ENDIF.

    READ TABLE it_adrc INTO wa_adrc WITH KEY
                          addrnumber = wa_kna1-adrnr.
    IF sy-subrc = 0.
      wa_final-region = wa_adrc-region.
      wa_final-city1 =  wa_adrc-city1 .
    ENDIF.

    READ TABLE it_j_1imocust INTO wa_j_1imocust WITH KEY
                            kunnr = wa_kna1-kunnr.
    IF sy-subrc = 0.
      wa_final-j_1ipanno = wa_j_1imocust-j_1ipanno.
    ENDIF.

    READ TABLE it_vbrk INTO wa_vbrk WITH KEY kunag = wa_kna1-kunnr.

    READ TABLE it_vbrp INTO wa_vbrp WITH KEY vbeln = wa_vbrk-vbeln.
    IF sy-subrc = 0.
      wa_final-matnr = wa_vbrp-matnr.
      wa_final-werks = wa_vbrp-werks.
    ENDIF.

*BREAK PMG-PM02.
    READ TABLE it_bset INTO wa_bset WITH KEY belnr = wa_bseg-belnr
                                              kschl = 'JOIG'.
    IF sy-subrc = 0 .
      wa_final-kbetr = wa_bset-kbetr / 10.
      wa_final-hwste = wa_bset-hwste.
    ENDIF.

    READ TABLE it_bset INTO wa_bset WITH KEY belnr = wa_bseg-belnr
                                             kschl = 'JIIG'.
    IF sy-subrc = 0 .
      wa_final-kbetr = wa_bset-kbetr / 10.
      wa_final-hwste = wa_bset-hwste.
    ENDIF.

    READ TABLE it_bset INTO wa_bset WITH KEY belnr = wa_bseg-belnr
                                              kschl = 'JOCG'.
    IF sy-subrc = 0 .
      wa_final-kbetr1 = wa_bset-kbetr / 10.
      wa_final-hwste1 = wa_bset-hwste.
    ENDIF.

    READ TABLE it_bset INTO wa_bset WITH KEY belnr = wa_bseg-belnr
                                            kschl = 'JICG'.
    IF sy-subrc = 0 .
      wa_final-kbetr1 = wa_bset-kbetr / 10.
      wa_final-hwste1 = wa_bset-hwste.
    ENDIF.

    READ TABLE it_bset INTO wa_bset WITH KEY belnr = wa_bseg-belnr
                                              kschl = 'JOSG'.
    IF sy-subrc = 0 .
      wa_final-kbetr2 = wa_bset-kbetr / 10.
      wa_final-hwste2 = wa_bset-hwste.
    ENDIF.

    READ TABLE it_bset INTO wa_bset WITH KEY belnr = wa_bseg-belnr
                                            kschl = 'JISG'.
    IF sy-subrc = 0 .
      wa_final-kbetr2 = wa_bset-kbetr / 10.
      wa_final-hwste2 = wa_bset-hwste.
    ENDIF.

    v_tot = wa_final-hwste + wa_final-hwste1 + wa_final-hwste2.
    wa_final-dmbtr1 = wa_final-dmbtr - v_tot.
*BREAK PMG-PM02.
    CALL FUNCTION 'J_1IG_GET_HSN_SAC'
      EXPORTING
        im_matnr   = wa_final-matnr
        im_werks   = wa_final-werks
*       IM_ASNUM   =
        im_country = 'IN'
      IMPORTING
        ex_hsn_sac = wa_final-hsn.
    IF wa_final-blart = 'DC' OR wa_final-blart = 'DG'.
      wa_final-dmbtr = wa_final-dmbtr * -1.
      wa_final-dmbtr1 = wa_final-dmbtr1 * -1.
      wa_final-hwste = wa_final-hwste * -1.
      wa_final-hwste1 = wa_final-hwste1 * -1.
      wa_final-hwste2 = wa_final-hwste2 * -1.
    ENDIF.
    APPEND wa_final TO it_final.
    CLEAR: wa_final,wa_bset,wa_bkpf.
  ENDLOOP.
  delete it_final where HWSTE = '0.00' and
  HWSTE1 = '0.00' and HWSTE2 = '0.00' .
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
  PERFORM field_catalog USING 'KUNNR' 'IT_FINAL' 'CUSTOMER CODE' ' '.
  PERFORM field_catalog USING 'NAME1' 'IT_FINAL' 'CUSTOMER NAME' ' '.
  PERFORM field_catalog USING 'BELNR' 'IT_FINAL' 'DOCUMENT NUMBER' ' '.
  PERFORM field_catalog USING 'BLART' 'IT_FINAL' 'DOCUMENT TYPE' ' '.
  PERFORM field_catalog USING 'BUDAT' 'IT_FINAL' 'POSTING DATE' ' '.

  PERFORM field_catalog USING 'XBLNR' 'IT_FINAL' 'INVOICE NUMBER' ' '.
  PERFORM field_catalog USING 'BLDAT' 'IT_FINAL' 'INVOICE DATE' ' '.
  PERFORM field_catalog USING 'STCD3' 'IT_FINAL' 'CUSTOMER GSTN NO' ' '.
  PERFORM field_catalog USING 'DMBTR' 'IT_FINAL'
                                 'GROSS AMOUNT' ' '.
  PERFORM field_catalog USING 'J_1IPANNO' 'IT_FINAL' 'PAN NUMBER' ' '.
  PERFORM field_catalog USING 'CITY1' 'IT_FINAL' 'CITY' ' '.
  PERFORM field_catalog USING 'REGION' 'IT_FINAL' 'STATE CODE' ' '.
  PERFORM field_catalog USING 'HSN' 'IT_FINAL' 'HSN CODE' ' '.
  PERFORM field_catalog USING 'WERKS' 'IT_FINAL' 'PLANT' ' '.
  PERFORM field_catalog USING 'DMBTR1' 'IT_FINAL' 'TAXABLE AMOUNT' ' '.
  PERFORM field_catalog USING 'KBETR' 'IT_FINAL' 'IGST RATE' ' '.
  PERFORM field_catalog USING 'HWSTE' 'IT_FINAL' 'IGST VALUE' ' '.
  PERFORM field_catalog USING 'KBETR1' 'IT_FINAL' 'CGST RATE' ' '.
  PERFORM field_catalog USING 'HWSTE1' 'IT_FINAL' 'CGST VALUE' ' '.
  PERFORM field_catalog USING 'KBETR2' 'IT_FINAL' 'SGST RATE' ' '.
  PERFORM field_catalog USING 'HWSTE2' 'IT_FINAL' 'SGST VALUE' ' '.
  PERFORM field_catalog USING 'USNAM' 'IT_FINAL' 'USER NAME' ' '.

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      i_callback_program          = sy-repid
*     I_CALLBACK_PF_STATUS_SET    = 'SET_PF_STATUS'
*     I_CALLBACK_TOP_OF_PAGE      = 'TOP_OF_PAGE'
*     I_CALLBACK_USER_COMMAND     = 'USER_COMMAND'
*     *                           =
*     I_CALLBACK_HTML_TOP_OF_PAGE = 'HTML_TOP_OF_PAGE'
      is_layout                   = i_layout
      it_fieldcat                 = fieldcatalog[]
      i_default                   = 'X'
      i_save                      = 'X'
*     *                           =
*     IT_EVENTS                   = I_EVENT
    TABLES
      t_outtab                    = it_final[]
    EXCEPTIONS
      program_error               = 1
      OTHERS                      = 2.
ENDFORM.                    " DISPLAY_DATA
*&---------------------------------------------------------------------*
*&      Form  FIELD_CATALOG
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_0911   text
*      -->P_0912   text
*      -->P_0913   text
*      -->P_0914   text
*----------------------------------------------------------------------*
FORM field_catalog  USING    value(p_0911)
                             value(p_0912)
                             value(p_0913)
                             value(p_0914).
  fieldcatalog-fieldname = p_0911.
  fieldcatalog-tabname = p_0912.
  fieldcatalog-seltext_l = p_0913.
  fieldcatalog-seltext_s = p_0914.
  fieldcatalog-outputlen = 30.
  APPEND fieldcatalog.
  CLEAR fieldcatalog.
ENDFORM.                    " FIELD_CATALOG
