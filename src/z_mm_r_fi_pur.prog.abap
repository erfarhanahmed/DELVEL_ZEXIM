*&---------------------------------------------------------------------*
*& Report  Z_MM_R_FI_PUR
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT z_mm_r_fi_pur.

*----------------------------------------------------------------------*
*                      TABLES DECLARATION                              *
*----------------------------------------------------------------------*

TABLES:rseg,ekko,mseg,rbkp.
*----------------------------------------------------------------------*
* TYPE-POOL DECLARATION
*----------------------------------------------------------------------*
TYPE-POOLS : slis.
*----------------------------------------------------------------------*
*                      TYPES DECLARATION                              *
*----------------------------------------------------------------------*
TYPES: BEGIN OF ty_skatf,
         saknr TYPE skat-saknr,
         txt50 TYPE skat-txt50,
       END OF ty_skatf,
        BEGIN OF ty_konp,
         knumh TYPE konp-knumh,
         kopos TYPE konp-kopos,
         kappl TYPE konp-kappl,
         kschl TYPE konp-kschl,
         kbetr TYPE konp-kbetr,
        END OF ty_konp,
       BEGIN OF ty_j_1imovend,
         lifnr TYPE j_1imovend-lifnr,
         j_1ipanno TYPE j_1imovend-j_1ipanno,
         END OF ty_j_1imovend,
        BEGIN OF ty_with_item,
          bukrs TYPE with_item-bukrs,
          belnr TYPE with_item-belnr,
          gjahr TYPE with_item-gjahr,
          buzei TYPE with_item-buzei,
          wt_withcd TYPE with_item-wt_withcd,
          wt_qbsh2 TYPE with_item-wt_qbsh2,
          qsatz TYPE with_item-qsatz,
        END OF ty_with_item,

        BEGIN OF ty_final,
         lifnr TYPE bseg-lifnr,
          name1 TYPE lfa1-name1,
           belnr TYPE bseg-belnr,
          gjahr TYPE bseg-gjahr,
          stcd3 TYPE lfa1-stcd3,
          rcind(10),
          bldat TYPE bkpf-bldat,
          budat TYPE bkpf-budat,
          xblnr TYPE bkpf-xblnr,
          kbetr TYPE kbetr,
          wrbtr TYPE bseg-wrbtr,
          igst_rt TYPE konp-kbetr,
          igst TYPE bseg-wrbtr,
          cgst_rt TYPE konp-kbetr,
          cgst TYPE bseg-wrbtr,
          sgst_rt TYPE konp-kbetr,
          sgst TYPE bseg-wrbtr,
          ugst_rt TYPE konp-kbetr,
          ugst TYPE bseg-wrbtr,
          cess_rt TYPE konp-kbetr,
          cess TYPE bseg-wrbtr,
          mwskz TYPE bseg-mwskz,
          mwskzd  TYPE t007s-text1,
          jiin_rt TYPE konp-kbetr,
          jiin  TYPE bseg-wrbtr,
          rgst_rt TYPE konp-kbetr,
          rgst TYPE bseg-wrbtr,
          jicn_rt TYPE konp-kbetr,
          jicn TYPE bseg-wrbtr,
          rcgst_rt TYPE konp-kbetr,
          rcgst TYPE bseg-wrbtr,
          jisn_rt TYPE konp-kbetr,
          jisn TYPE bseg-wrbtr,
          rsgst_rt TYPE konp-kbetr,
          rsgst TYPE bseg-wrbtr,
          jiun_rt TYPE konp-kbetr,
          jiun  TYPE bseg-wrbtr,
          rugst_rt TYPE konp-kbetr,
          rugst TYPE bseg-wrbtr,
          tdsr TYPE kbetr,
          tds  TYPE bseg-wrbtr,
          tgst TYPE bseg-wrbtr,
          hsn_sac TYPE bseg-hsn_sac,
          texth TYPE t604n-text1,
          ort01 TYPE lfa1-ort01,
          regio TYPE lfa1-regio,
          regiod TYPE t005u-bezei,
          prctr TYPE bseg-prctr,
          xblnr_alt TYPE bkpf-xblnr_alt,
          hkont TYPE bseg-hkont,
          txt50 TYPE skat-txt50,
          blart TYPE bkpf-blart,
          bupla TYPE bseg-bupla,
          pswsl TYPE bseg-pswsl,
          cpudt TYPE bkpf-cpudt,
          bukrs TYPE bseg-bukrs,
          usnam TYPE bkpf-usnam,
          j_1ipanno TYPE j_1ipanno,
        END OF ty_final.


*---------------------------------------------------------------------*
*           INTERNAL TABLES DECLARATIONS                              *
*---------------------------------------------------------------------*
DATA : git_bkpf TYPE STANDARD TABLE OF bkpf WITH HEADER LINE,
      git_bkpfb TYPE STANDARD TABLE OF bkpf WITH HEADER LINE,
       git_bsegh  TYPE STANDARD TABLE OF bseg WITH HEADER LINE,
       git_bsegt  TYPE STANDARD TABLE OF bseg WITH HEADER LINE,
       git_bsegl  TYPE STANDARD TABLE OF bseg WITH HEADER LINE,
       git_lfa1f  TYPE STANDARD TABLE OF lfa1 WITH HEADER LINE,
       git_t005uf  TYPE STANDARD TABLE OF t005u WITH HEADER LINE,
       git_bset  TYPE STANDARD TABLE OF bset WITH HEADER LINE,
       it_with_item TYPE TABLE OF ty_with_item,
       git_konp TYPE TABLE OF ty_konp,
       git_skat TYPE TABLE OF ty_skatf,
       i_t604nf TYPE STANDARD TABLE OF t604n WITH HEADER LINE,
       it_final TYPE TABLE OF ty_final,
      it_j_1imovend TYPE TABLE OF ty_j_1imovend,
      wa_j_1imovend TYPE ty_j_1imovend,       it_fcat TYPE TABLE OF slis_fieldcat_alv,
*---------------------------------------------------------------------*
*           WORK AREAS  DECLARATIONS                                  *
*---------------------------------------------------------------------*
      gwa_skat TYPE ty_skatf,
      gwa_bsegh TYPE bseg,
      gwa_t005uf TYPE t005u,
      gwa_bkpf TYPE bkpf,
      gwa_bsegl TYPE bseg,
      gwa_bset TYPE bset,
      gwa_bsegt TYPE bseg,
      gwa_bsegi TYPE bseg,
      git_j_1imovend TYPE STANDARD TABLE OF ty_j_1imovend,
      gwa_j_1imovend TYPE ty_j_1imovend,
      gwa_final_fi TYPE ty_final,
      gwa_lfa1f TYPE lfa1,
      wa_with_item TYPE ty_with_item,
      w_t604nf TYPE t604n,
      gwa_konp TYPE ty_konp,
      wa_fcat TYPE slis_fieldcat_alv.
*---------------------------------------------------------------------*
*           SELECTION SCREEN DECLARATIONS
*---------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-001.
SELECT-OPTIONS : s_gjahr FOR rbkp-gjahr NO INTERVALS NO-EXTENSION OBLIGATORY MODIF ID prn,
                 s_bukrs FOR rbkp-bukrs NO INTERVALS NO-EXTENSION OBLIGATORY,
                 s_belnr FOR rbkp-belnr,
                 s_lifnr FOR rbkp-lifnr MODIF ID prn  ,
                 s_matnr FOR rseg-matnr MODIF ID prn NO-DISPLAY,
                 s_werks FOR rseg-werks MODIF ID prn NO-DISPLAY,
                 s_ekorg FOR ekko-ekorg NO INTERVALS NO-EXTENSION MODIF ID prn NO-DISPLAY,
                 s_budat FOR rbkp-budat OBLIGATORY.
SELECTION-SCREEN END  OF BLOCK b1 .

PARAMETER :r_gsti RADIOBUTTON GROUP r1 USER-COMMAND test DEFAULT 'X'.
PARAMETER :r_gstr RADIOBUTTON GROUP r1.
PARAMETER :r_gstn RADIOBUTTON GROUP r1.


**---------------------------------------------------------------------
**                        START-OF-SELECTION
**---------------------------------------------------------------------
START-OF-SELECTION.
  PERFORM get_data.
  PERFORM process_data.

END-OF-SELECTION.
  PERFORM fild_cat.
  PERFORM dis_data.
*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_data .
  CLEAR: git_bkpf.
  SELECT * FROM bkpf INTO TABLE git_bkpfb
    WHERE bukrs IN s_bukrs AND
          belnr IN s_belnr AND
          budat IN s_budat AND
          blart IN ('KA','KC','KD','KG','KR','KZ') AND
    stblg = ' '.
  IF NOT git_bkpfb[] IS INITIAL.

**
    IF r_gsti = 'X'.
      SELECT * FROM bset INTO CORRESPONDING FIELDS OF TABLE git_bset
          FOR ALL ENTRIES IN git_bkpfb
                WHERE bukrs = git_bkpfb-bukrs AND
                belnr = git_bkpfb-belnr AND
                gjahr = git_bkpfb-gjahr AND
        mwskz IN ('FC' , 'FD' , 'FE' , 'FF' , 'FG' , 'FH' ,
                  'FI' , 'FJ' ,'FK' , 'FL').
    ELSEIF r_gstr = 'X'.
      SELECT * FROM bset INTO CORRESPONDING FIELDS OF TABLE git_bset
               FOR ALL ENTRIES IN git_bkpfb
                     WHERE bukrs = git_bkpfb-bukrs AND
                     belnr = git_bkpfb-belnr AND
                     gjahr = git_bkpfb-gjahr AND
                     mwskz IN ('FQ' ,'FR').
    ELSE.
      SELECT * FROM bset INTO CORRESPONDING FIELDS OF TABLE git_bset
           FOR ALL ENTRIES IN git_bkpfb
                 WHERE bukrs = git_bkpfb-bukrs AND
                 belnr = git_bkpfb-belnr AND
                 gjahr = git_bkpfb-gjahr AND
                 kschl IN ('ZCRN' , 'ZSRN' , 'ZIRN' ,
                          'JIIN' , 'JICN' , 'JISN') .
    ENDIF.

    "Added on 24.05.2018
    IF git_bset[] IS NOT INITIAL.
      SELECT knumh
             kopos
             kappl
             kschl
             kbetr FROM konp
        INTO TABLE git_konp
        FOR ALL ENTRIES IN git_bset
       WHERE knumh = git_bset-knumh.
*          AND kappl = 'TX'
*          AND kschl = git_bset-kschl.

**
      SELECT * FROM bkpf INTO TABLE git_bkpf
          FOR ALL ENTRIES IN git_bset
          WHERE bukrs = git_bset-bukrs AND
          belnr = git_bset-belnr AND
          gjahr = git_bset-gjahr.
      IF sy-subrc EQ 0.
        SELECT * FROM bseg INTO CORRESPONDING FIELDS OF TABLE git_bsegh
          FOR ALL ENTRIES IN  git_bkpf
          WHERE bukrs = git_bkpf-bukrs AND
                belnr = git_bkpf-belnr AND
                gjahr = git_bkpf-gjahr AND
                ( ktosl = '' OR ktosl = 'WIT').

        git_bsegt[] = git_bsegh[].
        DELETE git_bsegh[] WHERE ktosl = 'WIT'.
        DELETE git_bsegt[] WHERE ktosl = ' '.

        IF git_bsegh[] IS NOT INITIAL.
          SELECT saknr txt50 FROM skat INTO TABLE git_skat
            FOR ALL ENTRIES IN git_bsegh
            WHERE spras = sy-langu AND saknr = git_bsegh-hkont.
          CLEAR : i_t604nf .
          SELECT * FROM t604n INTO TABLE i_t604nf
            FOR ALL ENTRIES IN git_bsegh
            WHERE spras = sy-langu AND land1 = 'IN' AND
            steuc = git_bsegh-hsn_sac.

        ENDIF.
        SELECT * FROM bseg INTO CORRESPONDING FIELDS OF TABLE git_bsegl
          FOR ALL ENTRIES IN git_bkpf
          WHERE bukrs = git_bkpf-bukrs AND
                belnr = git_bkpf-belnr AND
                gjahr = git_bkpf-gjahr AND
                lifnr <> ''.
        IF sy-subrc EQ 0.
          SELECT * FROM lfa1 INTO TABLE git_lfa1f
            FOR ALL ENTRIES IN git_bsegl
            WHERE lifnr = git_bsegl-lifnr.
          IF sy-subrc EQ 0.

            SELECT lifnr
                   j_1ipanno
                   FROM j_1imovend
                   INTO TABLE it_j_1imovend
                   FOR ALL ENTRIES IN git_lfa1f
                   WHERE lifnr = git_lfa1f-lifnr.

            SELECT * FROM t005u INTO TABLE git_t005uf
              FOR ALL ENTRIES IN git_lfa1f
              WHERE spras = sy-langu AND land1 = 'IN'
              AND bland EQ git_lfa1f-regio.
          ENDIF.
        ENDIF.
      ENDIF.

      IF git_bsegt[] IS NOT INITIAL.
        SELECT bukrs
               belnr
               gjahr
               buzei
               wt_withcd
               wt_qbsh2
               qsatz FROM with_item
               INTO TABLE it_with_item
               FOR ALL ENTRIES IN git_bsegt
               WHERE bukrs = git_bsegt-bukrs
               AND   belnr = git_bsegt-belnr
               AND   gjahr = git_bsegt-gjahr
               AND   wt_withcd = git_bsegt-qsskz.
      ENDIF.
    ENDIF.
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
  DATA v_belnr TYPE bseg-belnr.
  DATA:v_kbetr TYPE konp-kbetr.
*  LOOP AT git_bsegh INTO gwa_bsegh.
*    wa_final-bukrs = gwa_bsegh-bukrs.
*    wa_final-belnr = gwa_bsegh-belnr.
*    APPEND wa_final TO it_final.
*    CLEAR : wa_final,gwa_bsegh.
*  ENDLOOP.
  LOOP AT git_bsegh INTO gwa_bsegh.
    IF gwa_bsegh-mwskz IS NOT INITIAL.            "added on 20.09.2018 by priyanka
      break pmg-pm02.
      gwa_final_fi-bukrs = gwa_bsegh-bukrs.
      gwa_final_fi-belnr = gwa_bsegh-belnr.
      gwa_final_fi-gjahr = gwa_bsegh-gjahr.
      gwa_final_fi-prctr = gwa_bsegh-prctr.
*      gwa_final_fi-kostl = gwa_bsegh-kostl.
**Header
      READ TABLE git_bkpf INTO gwa_bkpf WITH KEY
      bukrs = gwa_final_fi-bukrs
      belnr = gwa_final_fi-belnr
      gjahr = gwa_final_fi-gjahr.
      IF sy-subrc EQ 0.
        gwa_final_fi-blart = gwa_bkpf-blart.
        gwa_final_fi-bldat = gwa_bkpf-bldat.
        gwa_final_fi-budat = gwa_bkpf-budat.
        gwa_final_fi-cpudt = gwa_bkpf-cpudt.
        gwa_final_fi-xblnr = gwa_bkpf-xblnr.
        gwa_final_fi-xblnr_alt = gwa_bkpf-xblnr_alt.
        "Added on 24.05.2018
        gwa_final_fi-usnam = gwa_bkpf-usnam.
        "End
      ENDIF.
**  For vendor

      READ TABLE git_bsegl INTO gwa_bsegl WITH KEY
       bukrs = gwa_bsegh-bukrs
      belnr = gwa_bsegh-belnr
      gjahr = gwa_bsegh-gjahr.
      IF sy-subrc EQ 0.
        gwa_final_fi-lifnr = gwa_bsegl-lifnr.
        READ TABLE it_j_1imovend INTO gwa_j_1imovend
        WITH KEY lifnr = gwa_bsegl-lifnr.
        IF sy-subrc EQ 0.
          gwa_final_fi-j_1ipanno = gwa_j_1imovend-j_1ipanno.
        ENDIF.
*        gwa_final_fi-zfbdt = gwa_bsegl-zfbdt.
        READ TABLE git_lfa1f INTO gwa_lfa1f WITH KEY lifnr = gwa_bsegl-lifnr.
        IF sy-subrc EQ 0.
          IF gwa_lfa1f-ktokk = 'CPD'.
            SELECT SINGLE name1 FROM bsec INTO gwa_final_fi-name1
              WHERE   bukrs = gwa_bsegh-bukrs  AND
                     belnr = gwa_bsegh-belnr  AND
                     gjahr = gwa_bsegh-gjahr.
          ELSE.
            gwa_final_fi-name1 = gwa_lfa1f-name1.
          ENDIF.
          gwa_final_fi-stcd3 = gwa_lfa1f-stcd3.
          gwa_final_fi-ort01 = gwa_lfa1f-ort01.
          READ TABLE git_t005uf INTO gwa_t005uf WITH KEY
          bland = gwa_lfa1f-regio.
          IF sy-subrc EQ 0.
            gwa_final_fi-regiod = gwa_t005uf-bezei.
          ENDIF.
          SELECT SINGLE gregio FROM zgstr
            INTO gwa_final_fi-regio
            WHERE sregio = gwa_lfa1f-regio.
        ENDIF.
      ENDIF.

      IF v_belnr NE gwa_bsegh-belnr.
        READ TABLE git_bsegt INTO gwa_bsegt WITH KEY
        bukrs = gwa_bsegh-bukrs
        belnr = gwa_bsegh-belnr
        gjahr = gwa_bsegh-gjahr
        ktosl = 'WIT'.
        IF sy-subrc EQ 0.
          IF gwa_bsegt-shkzg = 'H'.
            gwa_final_fi-tds = gwa_bsegt-wrbtr * -1.
          ELSE.
            gwa_final_fi-tds = gwa_bsegt-wrbtr.
          ENDIF.
          READ TABLE it_with_item INTO wa_with_item WITH KEY
                                     bukrs = gwa_bsegt-bukrs
                                     belnr = gwa_bsegt-belnr
                                     gjahr = gwa_bsegt-gjahr
                                     wt_withcd = gwa_bsegt-qsskz.
          IF sy-subrc EQ 0.
            gwa_final_fi-tdsr = wa_with_item-qsatz.
            CLEAR:wa_with_item.
          ENDIF.
        ENDIF.
      ENDIF.
** IGST
*    break pmg-pm02.
      READ TABLE git_bset INTO gwa_bset WITH KEY
      bukrs = gwa_bsegh-bukrs
      belnr = gwa_bsegh-belnr
      gjahr = gwa_bsegh-gjahr
      kschl = 'JIIG'
      mwskz = gwa_bsegh-mwskz
      hwbas = gwa_bsegh-wrbtr.
      IF sy-subrc EQ 0.
        IF gwa_bset-shkzg = 'H'.
          gwa_final_fi-igst = gwa_bset-fwste * -1.
        ELSE.
          gwa_final_fi-igst = gwa_bset-fwste.
        ENDIF.
        gwa_final_fi-wrbtr = gwa_bset-fwbas.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            input  = gwa_bset-hkont
          IMPORTING
            output = gwa_bset-hkont.

        READ TABLE git_konp INTO gwa_konp WITH KEY knumh = gwa_bset-knumh
                                                   kappl = 'TX'
                                                   kschl = gwa_bset-kschl.
        IF sy-subrc = 0.
          v_kbetr = v_kbetr + gwa_konp-kbetr / 10."v_kbetr / 10.
          gwa_final_fi-kbetr = v_kbetr.
          gwa_final_fi-igst_rt = gwa_konp-kbetr / 10.
        ENDIF.
      ENDIF.

** SGST
      READ TABLE git_bset INTO gwa_bset WITH KEY
      bukrs = gwa_bsegh-bukrs
      belnr = gwa_bsegh-belnr
      gjahr = gwa_bsegh-gjahr
      kschl = 'JISG'
      mwskz = gwa_bsegh-mwskz
      hwbas = gwa_bsegh-wrbtr.
      IF sy-subrc EQ 0.
        IF gwa_bset-shkzg = 'H'.
          gwa_final_fi-sgst = gwa_bset-fwste * -1.
        ELSE.
          gwa_final_fi-sgst = gwa_bset-fwste.
        ENDIF.
        gwa_final_fi-wrbtr = gwa_bset-fwbas.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            input  = gwa_bset-hkont
          IMPORTING
            output = gwa_bset-hkont.
*        gwa_final_fi-sghkont = gwa_bset-hkont.
        READ TABLE git_konp INTO gwa_konp WITH KEY knumh = gwa_bset-knumh
                                                 kappl = 'TX'
                                                 kschl = gwa_bset-kschl.
        IF sy-subrc = 0.
          v_kbetr = v_kbetr + gwa_konp-kbetr / 10."v_kbetr / 10.
          gwa_final_fi-kbetr = v_kbetr.
          gwa_final_fi-sgst_rt = gwa_konp-kbetr / 10.
*        v_kbetr = v_kbetr / 10.
*        gwa_final_fi-kbetr = v_kbetr.
        ENDIF.
      ENDIF.

** CGST
      READ TABLE git_bset INTO gwa_bset WITH KEY
      bukrs = gwa_bsegh-bukrs
      belnr = gwa_bsegh-belnr
      gjahr = gwa_bsegh-gjahr
      kschl = 'JICG'
      mwskz = gwa_bsegh-mwskz
      hwbas = gwa_bsegh-wrbtr.
      IF sy-subrc EQ 0.
        IF gwa_bset-shkzg = 'H'.
          gwa_final_fi-cgst = gwa_bset-fwste * -1.
        ELSE.
          gwa_final_fi-cgst = gwa_bset-fwste.
        ENDIF.
        gwa_final_fi-wrbtr = gwa_bset-fwbas.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            input  = gwa_bset-hkont
          IMPORTING
            output = gwa_bset-hkont.

        READ TABLE git_konp INTO gwa_konp WITH KEY knumh = gwa_bset-knumh
                                                  kappl = 'TX'
                                                  kschl = gwa_bset-kschl.
        IF sy-subrc = 0.
          v_kbetr = v_kbetr + gwa_konp-kbetr / 10."v_kbetr / 10.
          gwa_final_fi-kbetr = v_kbetr.
          gwa_final_fi-cgst_rt = gwa_konp-kbetr / 10.
*        v_kbetr = v_kbetr / 10.
*        gwa_final_fi-kbetr = v_kbetr.
        ENDIF.
      ENDIF.
** UGST
      READ TABLE git_bset INTO gwa_bset WITH KEY
      bukrs = gwa_bsegh-bukrs
      belnr = gwa_bsegh-belnr
      gjahr = gwa_bsegh-gjahr
      kschl = 'JIUG'
      mwskz = gwa_bsegh-mwskz
      hwbas = gwa_bsegh-wrbtr.
      IF sy-subrc EQ 0.
        IF gwa_bset-shkzg = 'H'.
          gwa_final_fi-ugst = gwa_bset-fwste * -1.
        ELSE.
          gwa_final_fi-ugst = gwa_bset-fwste.
        ENDIF.
        gwa_final_fi-wrbtr = gwa_bset-fwbas.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            input  = gwa_bset-hkont
          IMPORTING
            output = gwa_bset-hkont.

        READ TABLE git_konp INTO gwa_konp WITH KEY knumh = gwa_bset-knumh
                                                  kappl = 'TX'
                                                  kschl = gwa_bset-kschl.
        IF sy-subrc = 0.
          v_kbetr = v_kbetr + gwa_konp-kbetr / 10."v_kbetr / 10.
          gwa_final_fi-kbetr = v_kbetr.
          gwa_final_fi-ugst_rt = gwa_konp-kbetr / 10.
        ENDIF.
      ENDIF.

** CESS
      READ TABLE git_bset INTO gwa_bset WITH KEY
      bukrs = gwa_bsegh-bukrs
      belnr = gwa_bsegh-belnr
      gjahr = gwa_bsegh-gjahr
      ktosl = 'JCI'
      mwskz = gwa_bsegh-mwskz
      hwbas = gwa_bsegh-wrbtr.
      IF sy-subrc EQ 0.
        IF gwa_bset-shkzg = 'H'.
          gwa_final_fi-cess = gwa_bset-fwste * -1.
        ELSE.
          gwa_final_fi-cess = gwa_bset-fwste.
        ENDIF.
        gwa_final_fi-wrbtr = gwa_bset-fwbas.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            input  = gwa_bset-hkont
          IMPORTING
            output = gwa_bset-hkont.

        READ TABLE git_konp INTO gwa_konp WITH KEY knumh = gwa_bset-knumh
                                                   kappl = 'TX'
                                                   kschl = gwa_bset-kschl.
        IF sy-subrc = 0.
*        v_kbetr = v_kbetr + gwa_konp-kbetr / 10."v_kbetr / 10.
          gwa_final_fi-kbetr = v_kbetr.
          gwa_final_fi-cess_rt = gwa_konp-kbetr / 10.
        ENDIF.
      ENDIF.

** RGST
      READ TABLE git_bset INTO gwa_bset WITH KEY
      bukrs = gwa_bsegh-bukrs
      belnr = gwa_bsegh-belnr
      gjahr = gwa_bsegh-gjahr
      ktosl = 'JRI'
      mwskz = gwa_bsegh-mwskz.
*      HWBAS = gwa_bsegh-wrbtr.
      IF sy-subrc EQ 0.
        IF gwa_bset-shkzg = 'H'.
          gwa_final_fi-rgst = gwa_bset-fwste * -1.
        ELSE.
          gwa_final_fi-rgst = gwa_bset-fwste.
        ENDIF.
*      gwa_final_fi-wrbtr = gwa_bset-fwbas.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            input  = gwa_bset-hkont
          IMPORTING
            output = gwa_bset-hkont.

        READ TABLE git_konp INTO gwa_konp WITH KEY knumh = gwa_bset-knumh
                                                   kappl = 'TX'
                                                   kschl = gwa_bset-kschl.
        IF sy-subrc = 0.
*        v_kbetr = v_kbetr + gwa_konp-kbetr / 10."v_kbetr / 10.
          gwa_final_fi-kbetr = v_kbetr.
          gwa_final_fi-rgst_rt = gwa_konp-kbetr / 10.
        ENDIF.
      ENDIF.

      READ TABLE git_bset INTO gwa_bset WITH KEY
      bukrs = gwa_bsegh-bukrs
      belnr = gwa_bsegh-belnr
      gjahr = gwa_bsegh-gjahr
      ktosl = 'ZIN'
      mwskz = gwa_bsegh-mwskz.
*      HWBAS = gwa_bsegh-wrbtr.
      IF sy-subrc EQ 0.
        IF gwa_bset-shkzg = 'H'.
          gwa_final_fi-rgst = gwa_bset-fwste * -1.
        ELSE.
          gwa_final_fi-rgst = gwa_bset-fwste.
        ENDIF.
*      gwa_final_fi-wrbtr = gwa_bset-fwbas.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            input  = gwa_bset-hkont
          IMPORTING
            output = gwa_bset-hkont.

        READ TABLE git_konp INTO gwa_konp WITH KEY knumh = gwa_bset-knumh
                                                  kappl = 'TX'
                                                  kschl = gwa_bset-kschl.
        IF sy-subrc = 0.
*        v_kbetr = v_kbetr + gwa_konp-kbetr / 10."v_kbetr / 10.
          gwa_final_fi-kbetr = v_kbetr.
          gwa_final_fi-rgst_rt = gwa_konp-kbetr / 10.
        ENDIF.
      ENDIF.

*RSGST
      READ TABLE git_bset INTO gwa_bset WITH KEY
     bukrs = gwa_bsegh-bukrs
     belnr = gwa_bsegh-belnr
     gjahr = gwa_bsegh-gjahr
     ktosl = 'JRS'
     mwskz = gwa_bsegh-mwskz.
*     HWBAS = gwa_bsegh-wrbtr.
      IF sy-subrc EQ 0.
        IF gwa_bset-shkzg = 'H'.
          gwa_final_fi-rsgst = gwa_bset-fwste * -1.
        ELSE.
          gwa_final_fi-rsgst = gwa_bset-fwste.
        ENDIF.
*      gwa_final_fi-wrbtr = gwa_bset-fwbas.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            input  = gwa_bset-hkont
          IMPORTING
            output = gwa_bset-hkont.

        READ TABLE git_konp INTO gwa_konp WITH KEY knumh = gwa_bset-knumh
                                                    kappl = 'TX'
                                                    kschl = gwa_bset-kschl.
        IF sy-subrc = 0.
**        v_kbetr = v_kbetr + gwa_konp-kbetr / 10."v_kbetr / 10.
          gwa_final_fi-kbetr = v_kbetr.
          gwa_final_fi-rsgst_rt = gwa_konp-kbetr / 10.
        ENDIF.
      ENDIF.

      READ TABLE git_bset INTO gwa_bset WITH KEY
  bukrs = gwa_bsegh-bukrs
  belnr = gwa_bsegh-belnr
  gjahr = gwa_bsegh-gjahr
  ktosl = 'ZSN'
  mwskz = gwa_bsegh-mwskz.
*  HWBAS = gwa_bsegh-wrbtr.
      IF sy-subrc EQ 0.
        IF gwa_bset-shkzg = 'H'.
          gwa_final_fi-rsgst = gwa_bset-fwste * -1.
        ELSE.
          gwa_final_fi-rsgst = gwa_bset-fwste.
        ENDIF.
*      gwa_final_fi-wrbtr = gwa_bset-fwbas.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            input  = gwa_bset-hkont
          IMPORTING
            output = gwa_bset-hkont.

        READ TABLE git_konp INTO gwa_konp WITH KEY knumh = gwa_bset-knumh
                                                 kappl = 'TX'
                                                 kschl = gwa_bset-kschl.
        IF sy-subrc = 0.
*        v_kbetr = v_kbetr + gwa_konp-kbetr / 10."v_kbetr / 10.
          gwa_final_fi-kbetr = v_kbetr.
          gwa_final_fi-rsgst_rt = gwa_konp-kbetr / 10.
        ENDIF.
      ENDIF.

**RCGST
      READ TABLE git_bset INTO gwa_bset WITH KEY
     bukrs = gwa_bsegh-bukrs
     belnr = gwa_bsegh-belnr
     gjahr = gwa_bsegh-gjahr
     ktosl = 'JRC'
     mwskz = gwa_bsegh-mwskz.
*     HWBAS = gwa_bsegh-wrbtr.
      IF sy-subrc EQ 0.
        IF gwa_bset-shkzg = 'H'.
          gwa_final_fi-rcgst = gwa_bset-fwste * -1.
        ELSE.
          gwa_final_fi-rcgst = gwa_bset-fwste.
        ENDIF.
*      gwa_final_fi-wrbtr = gwa_bset-fwbas.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            input  = gwa_bset-hkont
          IMPORTING
            output = gwa_bset-hkont.

        READ TABLE git_konp INTO gwa_konp WITH KEY knumh = gwa_bset-knumh
                                                    kappl = 'TX'
                                                    kschl = gwa_bset-kschl.
        IF sy-subrc = 0.
*        v_kbetr = v_kbetr + gwa_konp-kbetr / 10."v_kbetr / 10.
          gwa_final_fi-kbetr = v_kbetr.
          gwa_final_fi-rcgst_rt = gwa_konp-kbetr / 10.
        ENDIF.
      ENDIF.

      READ TABLE git_bset INTO gwa_bset WITH KEY
      bukrs = gwa_bsegh-bukrs
      belnr = gwa_bsegh-belnr
      gjahr = gwa_bsegh-gjahr
      ktosl = 'ZCN'
      mwskz = gwa_bsegh-mwskz.
*      HWBAS = gwa_bsegh-wrbtr.
      IF sy-subrc EQ 0.
        IF gwa_bset-shkzg = 'H'.
          gwa_final_fi-rcgst = gwa_bset-fwste * -1.
        ELSE.
          gwa_final_fi-rcgst = gwa_bset-fwste.
        ENDIF.
*      gwa_final_fi-wrbtr = gwa_bset-fwbas.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            input  = gwa_bset-hkont
          IMPORTING
            output = gwa_bset-hkont.

        READ TABLE git_konp INTO gwa_konp WITH KEY knumh = gwa_bset-knumh
                                                       kappl = 'TX'
                                                       kschl = gwa_bset-kschl.
        IF sy-subrc = 0.
*        v_kbetr = v_kbetr + gwa_konp-kbetr / 10."v_kbetr / 10.
          gwa_final_fi-kbetr = v_kbetr.
          gwa_final_fi-rcgst_rt = gwa_konp-kbetr / 10.
        ENDIF.
      ENDIF.

**RUGST
      READ TABLE git_bset INTO gwa_bset WITH KEY
     bukrs = gwa_bsegh-bukrs
     belnr = gwa_bsegh-belnr
     gjahr = gwa_bsegh-gjahr
     ktosl = 'JRU'
     mwskz = gwa_bsegh-mwskz
     hwbas = gwa_bsegh-wrbtr.
      IF sy-subrc EQ 0.
        IF gwa_bset-shkzg = 'H'.
          gwa_final_fi-rugst = gwa_bset-fwste * -1.
        ELSE.
          gwa_final_fi-rugst = gwa_bset-fwste.
        ENDIF.
*      gwa_final_fi-wrbtr = gwa_bset-fwbas.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            input  = gwa_bset-hkont
          IMPORTING
            output = gwa_bset-hkont.

        READ TABLE git_konp INTO gwa_konp WITH KEY knumh = gwa_bset-knumh
                                                  kappl = 'TX'
                                                  kschl = gwa_bset-kschl.
        IF sy-subrc = 0.
*        v_kbetr = v_kbetr + gwa_konp-kbetr / 10."v_kbetr / 10.
          gwa_final_fi-kbetr = v_kbetr.
          gwa_final_fi-rugst_rt = gwa_konp-kbetr / 10.
        ENDIF.
      ENDIF.

      READ TABLE git_bset INTO gwa_bset WITH KEY
  bukrs = gwa_bsegh-bukrs
  belnr = gwa_bsegh-belnr
  gjahr = gwa_bsegh-gjahr
  ktosl = 'ZUN'
  mwskz = gwa_bsegh-mwskz
  hwbas = gwa_bsegh-wrbtr.
      IF sy-subrc EQ 0.
        IF gwa_bset-shkzg = 'H'.
          gwa_final_fi-rugst = gwa_bset-fwste * -1.
        ELSE.
          gwa_final_fi-rugst = gwa_bset-fwste.
        ENDIF.
*      gwa_final_fi-wrbtr = gwa_bset-fwbas.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            input  = gwa_bset-hkont
          IMPORTING
            output = gwa_bset-hkont.

        READ TABLE git_konp INTO gwa_konp WITH KEY knumh = gwa_bset-knumh
                                                    kappl = 'TX'
                                                    kschl = gwa_bset-kschl.
        IF sy-subrc = 0.
*        v_kbetr = v_kbetr + gwa_konp-kbetr / 10."v_kbetr / 10.
          gwa_final_fi-kbetr = v_kbetr.
          gwa_final_fi-rugst_rt = gwa_konp-kbetr / 10.
        ENDIF.
      ENDIF.

** JIIN
      READ TABLE git_bset INTO gwa_bset WITH KEY
      bukrs = gwa_bsegh-bukrs
      belnr = gwa_bsegh-belnr
      gjahr = gwa_bsegh-gjahr
      kschl = 'JIIN'
      mwskz = gwa_bsegh-mwskz.
*      HWBAS = gwa_bsegh-wrbtr.
      IF sy-subrc EQ 0.
        IF gwa_bset-shkzg = 'H'.
          gwa_final_fi-jiin = gwa_bset-fwste * -1.
        ELSE.
          gwa_final_fi-jiin = gwa_bset-fwste.
        ENDIF.
        gwa_final_fi-wrbtr = gwa_bset-fwbas.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            input  = gwa_bset-hkont
          IMPORTING
            output = gwa_bset-hkont.

        READ TABLE git_konp INTO gwa_konp WITH KEY knumh = gwa_bset-knumh
                                                   kappl = 'TX'
                                                   kschl = gwa_bset-kschl.
        IF sy-subrc = 0.
          v_kbetr = v_kbetr + gwa_konp-kbetr / 10."v_kbetr / 10.
          gwa_final_fi-kbetr = v_kbetr.
          gwa_final_fi-jiin_rt = gwa_konp-kbetr / 10.
        ENDIF.
      ENDIF.
      READ TABLE git_bset INTO gwa_bset WITH KEY
      bukrs = gwa_bsegh-bukrs
      belnr = gwa_bsegh-belnr
      gjahr = gwa_bsegh-gjahr
      kschl = 'JICN'
      mwskz = gwa_bsegh-mwskz.
*      HWBAS = gwa_bsegh-wrbtr.
      IF sy-subrc EQ 0.
        IF gwa_bset-shkzg = 'H'.
          gwa_final_fi-jicn = gwa_bset-fwste * -1.
        ELSE.
          gwa_final_fi-jicn = gwa_bset-fwste.
        ENDIF.
        gwa_final_fi-wrbtr = gwa_bset-fwbas.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            input  = gwa_bset-hkont
          IMPORTING
            output = gwa_bset-hkont.

        READ TABLE git_konp INTO gwa_konp WITH KEY knumh = gwa_bset-knumh
                                                    kappl = 'TX'
                                                    kschl = gwa_bset-kschl.
        IF sy-subrc = 0.
          v_kbetr = v_kbetr + gwa_konp-kbetr / 10."v_kbetr / 10.
          gwa_final_fi-kbetr = v_kbetr.
          gwa_final_fi-jicn_rt = gwa_konp-kbetr / 10.
        ENDIF.
      ENDIF.
      READ TABLE git_bset INTO gwa_bset WITH KEY
      bukrs = gwa_bsegh-bukrs
      belnr = gwa_bsegh-belnr
      gjahr = gwa_bsegh-gjahr
      kschl = 'JISN'
      mwskz = gwa_bsegh-mwskz.
*      HWBAS = gwa_bsegh-wrbtr.
      IF sy-subrc EQ 0.
        IF gwa_bset-shkzg = 'H'.
          gwa_final_fi-jisn = gwa_bset-fwste * -1.
        ELSE.
          gwa_final_fi-jisn = gwa_bset-fwste.
        ENDIF.
        gwa_final_fi-wrbtr = gwa_bset-fwbas.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            input  = gwa_bset-hkont
          IMPORTING
            output = gwa_bset-hkont.

        READ TABLE git_konp INTO gwa_konp WITH KEY knumh = gwa_bset-knumh
                                                 kappl = 'TX'
                                                 kschl = gwa_bset-kschl.
        IF sy-subrc = 0.
          v_kbetr = v_kbetr + gwa_konp-kbetr / 10."v_kbetr / 10.
          gwa_final_fi-kbetr = v_kbetr.
          gwa_final_fi-jisn_rt = gwa_konp-kbetr / 10.
        ENDIF.
      ENDIF.
** UGST
      READ TABLE git_bset INTO gwa_bset WITH KEY
       bukrs = gwa_bsegh-bukrs
       belnr = gwa_bsegh-belnr
       gjahr = gwa_bsegh-gjahr
       kschl = 'JIUN'
       mwskz = gwa_bsegh-mwskz.
*       HWBAS = gwa_bsegh-wrbtr.
      IF sy-subrc EQ 0.
        IF gwa_bset-shkzg = 'H'.
          gwa_final_fi-jiun = gwa_bset-fwste * -1.
        ELSE.
          gwa_final_fi-jiun = gwa_bset-fwste.
        ENDIF.
        gwa_final_fi-wrbtr = gwa_bset-fwbas.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
          EXPORTING
            input  = gwa_bset-hkont
          IMPORTING
            output = gwa_bset-hkont.

        READ TABLE git_konp INTO gwa_konp WITH KEY knumh = gwa_bset-knumh
                                             kappl = 'TX'
                                             kschl = gwa_bset-kschl.
        IF sy-subrc = 0.
          v_kbetr = v_kbetr + gwa_konp-kbetr / 10."v_kbetr / 10.
          gwa_final_fi-kbetr = v_kbetr.
          gwa_final_fi-jiun_rt = gwa_konp-kbetr / 10.
        ENDIF.
      ENDIF.
***
      gwa_final_fi-hkont = gwa_bsegh-hkont.
      IF gwa_bsegh-hkont IS NOT INITIAL.
        READ TABLE git_skat INTO gwa_skat WITH KEY saknr = gwa_bsegh-hkont.
        IF sy-subrc EQ 0.
          gwa_final_fi-txt50 = gwa_skat-txt50.
        ENDIF.
      ENDIF.
      gwa_final_fi-mwskz = gwa_bsegh-mwskz.
      IF gwa_bsegh-mwskz IS NOT INITIAL.
        SELECT SINGLE text1 INTO gwa_final_fi-mwskzd
          FROM t007s
          WHERE spras = 'EN' AND " AND kalsm = 'TAXINN'
          mwskz = gwa_bsegh-mwskz.

      ENDIF.
*      gwa_final_fi-gsber = gwa_bsegh-gsber.
      gwa_final_fi-bupla = gwa_bsegh-bupla.
      IF gwa_bsegh-mwskz = 'V0'.
        gwa_final_fi-wrbtr = gwa_bsegh-wrbtr.
      ENDIF.
      gwa_final_fi-pswsl = gwa_bsegh-pswsl.
*      gwa_final_fi-zuonr = gwa_bsegh-zuonr.
*      gwa_final_fi-sgtxt = gwa_bsegh-sgtxt.
      IF gwa_bkpf-blart = 'KG'.
        gwa_final_fi-wrbtr = gwa_bsegh-wrbtr.
      ENDIF.
      IF gwa_bkpf-blart = 'KR'.
        gwa_final_fi-rcind = 'R'.
      ELSE.
        gwa_final_fi-rcind = 'C'.
      ENDIF.
      "START OF INSERTION
      IF gwa_final_fi-blart = 'KD' AND gwa_bkpf-tcode = 'FB65'.
        gwa_final_fi-wrbtr = -1 * gwa_final_fi-wrbtr.

      ELSEIF gwa_final_fi-blart = 'KG' AND gwa_bkpf-tcode = 'FB65'.
        gwa_final_fi-wrbtr = -1 * gwa_final_fi-wrbtr.
      ENDIF.
      "END OF INSERTION

      gwa_final_fi-wrbtr = gwa_final_fi-wrbtr + gwa_final_fi-jiin +
                           gwa_final_fi-jiun + gwa_final_fi-jicn +
                            gwa_final_fi-jisn .


      gwa_final_fi-tgst = gwa_final_fi-wrbtr + gwa_final_fi-igst +
                          gwa_final_fi-sgst + gwa_final_fi-cgst +
                          gwa_final_fi-cess + gwa_final_fi-rgst +
                          gwa_final_fi-rsgst + gwa_final_fi-rcgst +
                          gwa_final_fi-rugst + gwa_final_fi-ugst +
                          gwa_final_fi-tds.

      IF gwa_bsegh-mwskz = 'FS' OR  gwa_bsegh-mwskz = 'FV'  "ADDED ON 21.8.18
      OR  gwa_bsegh-mwskz = 'FX' OR  gwa_bsegh-mwskz = 'FY'
       OR  gwa_bsegh-mwskz = 'FZ' OR  gwa_bsegh-mwskz = 'FW'
        OR  gwa_bsegh-mwskz = 'FT' OR  gwa_bsegh-mwskz = 'FU'.
        IF gwa_final_fi-tds < 0.
          gwa_final_fi-wrbtr = gwa_final_fi-tgst + ( gwa_final_fi-tds * -1 ).
        ELSE.
           gwa_final_fi-wrbtr = gwa_final_fi-tgst + gwa_final_fi-tds.
        ENDIF.
      ENDIF.

      gwa_final_fi-hsn_sac = gwa_bsegh-hsn_sac.
      IF gwa_final_fi-hsn_sac IS NOT INITIAL.
        READ TABLE i_t604nf INTO w_t604nf WITH KEY
        steuc = gwa_final_fi-hsn_sac.
        IF sy-subrc EQ 0.
          gwa_final_fi-texth = w_t604nf-text1.
        ENDIF.
      ENDIF.
*      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
*        EXPORTING
*          input  = gwa_final_fi-lifnr
*        IMPORTING
*          output = gwa_final_fi-lifnr.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          input  = gwa_final_fi-prctr
        IMPORTING
          output = gwa_final_fi-prctr.
*      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
*        EXPORTING
*          input  = gwa_final_fi-kostl
*        IMPORTING
*          output = gwa_final_fi-kostl.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          input  = gwa_final_fi-hkont
        IMPORTING
          output = gwa_final_fi-hkont.

      APPEND gwa_final_fi TO it_final.
      v_belnr = gwa_bsegh-belnr.
      CLEAR: gwa_bsegh,gwa_final_fi,gwa_bsegl,gwa_skat,v_kbetr.
    ENDIF.
  ENDLOOP.

  IF s_lifnr[] IS NOT INITIAL.
    DELETE it_final WHERE lifnr NOT IN s_lifnr.
  ENDIF.
  SORT it_final BY belnr.
ENDFORM.                    " PROCESS_DATA
*&---------------------------------------------------------------------*
*&      Form  DIS_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM dis_data .
  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      i_callback_program      = sy-repid
      i_callback_user_command = 'USER_COMMANDE'
      it_fieldcat             = it_fcat[]
      i_default               = 'X'
      i_save                  = 'X'
    TABLES
      t_outtab                = it_final[]
    EXCEPTIONS
      program_error           = 1
      OTHERS                  = 2.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.
ENDFORM.                    " DIS_DATA
*&---------------------------------------------------------------------*
*&      Form  FILD_CAT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fild_cat .

  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'LIFNR'.
  wa_fcat-seltext_s = 'Vendor Code'.
  wa_fcat-seltext_m = 'Vendor Code'.
  wa_fcat-seltext_l = 'Vendor Code'.
  wa_fcat-ddictxt   = 'L'.
  wa_fcat-no_zero = 'X'.
*  wa_fcat-outputlen = '15'.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'NAME1'.
  wa_fcat-seltext_s = 'Vendor Name'.
  wa_fcat-seltext_m = 'Vendor Name'.
  wa_fcat-seltext_l = 'Vendor Name'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'BELNR'.
  wa_fcat-seltext_s = 'Document No.'.
  wa_fcat-seltext_m = 'Document No.'.
  wa_fcat-seltext_l = 'Document No.'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'STCD3'.
  wa_fcat-seltext_s = 'GSTIN Of Vendor'.
  wa_fcat-seltext_m = 'GSTIN Of Vendor'.
  wa_fcat-seltext_l = 'GSTIN Of Vendor'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'RCIND'.
  wa_fcat-seltext_s = 'R/C(Inv/Crd Note)'.
  wa_fcat-seltext_m = 'R/C(Inv/Crd Note)'.
  wa_fcat-seltext_l = 'R/C(Inv/Crd Note)'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.

  wa_fcat-fieldname = 'BLDAT'.
  wa_fcat-seltext_s = 'Document Date'.
  wa_fcat-seltext_m = 'Document Date'.
  wa_fcat-seltext_l = 'Document Date'.
  wa_fcat-ddictxt   = 'L'.
  wa_fcat-outputlen  = 15.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'BUDAT'.
  wa_fcat-seltext_s = 'Posting Date'.
  wa_fcat-seltext_m = 'Posting Date'.
  wa_fcat-seltext_l = 'Posting Date'.
  wa_fcat-ddictxt   = 'L'.
  wa_fcat-outputlen  = 15.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'XBLNR'.
  wa_fcat-seltext_s = 'Reference'.
  wa_fcat-seltext_m = 'Reference'.
  wa_fcat-seltext_l = 'Reference'.
  wa_fcat-ddictxt   = 'L'.
  wa_fcat-outputlen  = 15.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'WRBTR'.
  wa_fcat-seltext_s = 'Base Amount'.
  wa_fcat-seltext_m = 'Base Amount'.
  wa_fcat-seltext_l = 'Base Amount'.
  wa_fcat-ddictxt   = 'L'.
  wa_fcat-outputlen  = 25.
  APPEND wa_fcat TO it_fcat.
  IF r_gsti = 'X' OR r_gstr = 'X'.
    CLEAR:wa_fcat.
    wa_fcat-fieldname = 'IGST_RT'.
    wa_fcat-seltext_s = 'IGST %'.
    wa_fcat-seltext_m = 'IGST %'.
    wa_fcat-seltext_l = 'IGST %'.
    wa_fcat-ddictxt   = 'L'.
    wa_fcat-outputlen  = 10.
    APPEND wa_fcat TO it_fcat.
    CLEAR:wa_fcat.
    wa_fcat-fieldname = 'IGST'.
    wa_fcat-seltext_s = 'Tax Amount(IGST)'.
    wa_fcat-seltext_m = 'Tax Amount(IGST)'.
    wa_fcat-seltext_l = 'Tax Amount(IGST)'.
    wa_fcat-ddictxt   = 'L'.
    wa_fcat-outputlen  = 25.
    APPEND wa_fcat TO it_fcat.
    CLEAR:wa_fcat.
    wa_fcat-fieldname = 'CGST_RT'.
    wa_fcat-seltext_s = 'CGST %'.
    wa_fcat-seltext_m = 'CGST %'.
    wa_fcat-seltext_l = 'CGST %'.
    wa_fcat-ddictxt   = 'L'.
    wa_fcat-outputlen  = 10.
    APPEND wa_fcat TO it_fcat.
    CLEAR:wa_fcat.
    wa_fcat-fieldname = 'CGST'.
    wa_fcat-seltext_s = 'Tax Amount(CGST)'.
    wa_fcat-seltext_m = 'Tax Amount(CGST)'.
    wa_fcat-seltext_l = 'Tax Amount(CGST)'.
    wa_fcat-ddictxt   = 'L'.
    wa_fcat-outputlen  = 25.
    APPEND wa_fcat TO it_fcat.
    CLEAR:wa_fcat.
    wa_fcat-fieldname = 'SGST_RT'.
    wa_fcat-seltext_s = 'SGST %'.
    wa_fcat-seltext_m = 'SGST %'.
    wa_fcat-seltext_l = 'SGST %'.
    wa_fcat-ddictxt   = 'L'.
    wa_fcat-outputlen  = 10.
    APPEND wa_fcat TO it_fcat.
    CLEAR:wa_fcat.
    wa_fcat-fieldname = 'SGST'.
    wa_fcat-seltext_s = 'Tax Amount(SGST)'.
    wa_fcat-seltext_m = 'Tax Amount(SGST)'.
    wa_fcat-seltext_l = 'Tax Amount(SGST)'.
    wa_fcat-ddictxt   = 'L'.
    wa_fcat-outputlen  = 25.
    APPEND wa_fcat TO it_fcat.
    CLEAR:wa_fcat.
    wa_fcat-fieldname = 'UGST_RT'.
    wa_fcat-seltext_s = 'UGST %'.
    wa_fcat-seltext_m = 'UGST %'.
    wa_fcat-seltext_l = 'UGST %'.
    wa_fcat-ddictxt   = 'L'.
    wa_fcat-outputlen  = 10.
    APPEND wa_fcat TO it_fcat.
    CLEAR:wa_fcat.
    wa_fcat-fieldname = 'UGST'.
    wa_fcat-seltext_s = 'Tax Amount(UGST)'.
    wa_fcat-seltext_m = 'Tax Amount(UGST)'.
    wa_fcat-seltext_l = 'Tax Amount(UGST)'.
    wa_fcat-ddictxt   = 'L'.
    wa_fcat-outputlen  = 25.
    APPEND wa_fcat TO it_fcat.
    CLEAR:wa_fcat.
  ENDIF.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'CESS_RT'.
  wa_fcat-seltext_s = 'CESS %'.
  wa_fcat-seltext_m = 'CESS %'.
  wa_fcat-seltext_l = 'CESS %'.
  wa_fcat-ddictxt   = 'L'.
  wa_fcat-outputlen  = 10.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'CESS'.
  wa_fcat-seltext_s = 'Tax Amount(CESS)'.
  wa_fcat-seltext_m = 'Tax Amount(CESS)'.
  wa_fcat-seltext_l = 'Tax Amount(CESS)'.
  wa_fcat-ddictxt   = 'L'.
  wa_fcat-outputlen  = 25.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'MWSKZ'.
  wa_fcat-seltext_s = 'Tax Code'.
  wa_fcat-seltext_m = 'Tax Code'.
  wa_fcat-seltext_l = 'Tax Code'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'MWSKZD'.
  wa_fcat-seltext_s = 'Tax Code Description'.
  wa_fcat-seltext_m = 'Tax Code Description'.
  wa_fcat-seltext_l = 'Tax Code Description'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  IF r_gstn = 'X'.
    CLEAR:wa_fcat.
    wa_fcat-fieldname = 'JIIN_RT'.
    wa_fcat-seltext_s = '(IGST) ND %'.
    wa_fcat-seltext_m = '(IGST) ND %'.
    wa_fcat-seltext_l = '(IGST) ND %'.
    wa_fcat-ddictxt   = 'L'.
    wa_fcat-outputlen  = 25.
    APPEND wa_fcat TO it_fcat.

    CLEAR:wa_fcat.
    wa_fcat-fieldname = 'JIIN'.
    wa_fcat-seltext_s = 'Tax Amount(IGST) ND'.
    wa_fcat-seltext_m = 'Tax Amount(IGST) ND'.
    wa_fcat-seltext_l = 'Tax Amount(IGST) ND'.
    wa_fcat-ddictxt   = 'L'.
    wa_fcat-outputlen  = 25.
    APPEND wa_fcat TO it_fcat.
    CLEAR:wa_fcat.
  ENDIF.
  IF r_gstr = 'X' OR r_gstn = 'X'..
    CLEAR:wa_fcat.
    wa_fcat-fieldname = 'RGST_RT'.
    wa_fcat-seltext_s = 'IGST RCM %'.
    wa_fcat-seltext_m = 'IGST RCM %'.
    wa_fcat-seltext_l = 'IGST RCM %'.
    wa_fcat-ddictxt   = 'L'.
    wa_fcat-outputlen  = 10.

    CLEAR:wa_fcat.
    wa_fcat-fieldname = 'RGST'.
    wa_fcat-seltext_s = 'Tax Amount(IGST RCM)'.
    wa_fcat-seltext_m = 'Tax Amount(IGST RCM)'.
    wa_fcat-seltext_l = 'Tax Amount(IGST RCM)'.
    wa_fcat-ddictxt   = 'L'.
    wa_fcat-outputlen  = 25.
    APPEND wa_fcat TO it_fcat.
    CLEAR:wa_fcat.
    IF r_gstn = 'X'.
      wa_fcat-fieldname = 'JICN_RT'.
      wa_fcat-seltext_s = '(CGST) ND %'.
      wa_fcat-seltext_m = '(CGST) ND %'.
      wa_fcat-seltext_l = '(CGST) ND %'.
      wa_fcat-ddictxt   = 'L'.
      wa_fcat-outputlen  = 25.
      APPEND wa_fcat TO it_fcat.
      CLEAR:wa_fcat.
      wa_fcat-fieldname = 'JICN'.
      wa_fcat-seltext_s = 'Tax Amount(CGST) ND'.
      wa_fcat-seltext_m = 'Tax Amount(CGST) ND'.
      wa_fcat-seltext_l = 'Tax Amount(CGST) ND'.
      wa_fcat-ddictxt   = 'L'.
      wa_fcat-outputlen  = 25.
      APPEND wa_fcat TO it_fcat.
    ENDIF.
    CLEAR:wa_fcat.
    wa_fcat-fieldname = 'RCGST_RT'.
    wa_fcat-seltext_s = '(CGST RCM) %'.
    wa_fcat-seltext_m = '(CGST RCM) %'.
    wa_fcat-seltext_l = '(CGST RCM) %'.
    wa_fcat-ddictxt   = 'L'.
    wa_fcat-outputlen  = 25.
    APPEND wa_fcat TO it_fcat.
    CLEAR:wa_fcat.
    wa_fcat-fieldname = 'RCGST'.
    wa_fcat-seltext_s = 'Tax Amount(CGST RCM)'.
    wa_fcat-seltext_m = 'Tax Amount(CGST RCM)'.
    wa_fcat-seltext_l = 'Tax Amount(CGST RCM)'.
    wa_fcat-ddictxt   = 'L'.
    wa_fcat-outputlen  = 25.
    APPEND wa_fcat TO it_fcat.
    CLEAR:wa_fcat.
    IF r_gstn = 'X'.
      wa_fcat-fieldname = 'JISN_RT'.
      wa_fcat-seltext_s = '(SGST) ND %'.
      wa_fcat-seltext_m = '(SGST) ND %'.
      wa_fcat-seltext_l = '(SGST) ND %'.
      wa_fcat-ddictxt   = 'L'.
      wa_fcat-outputlen  = 25.
      APPEND wa_fcat TO it_fcat.

      CLEAR:wa_fcat.
      wa_fcat-fieldname = 'JISN'.
      wa_fcat-seltext_s = 'Tax Amount(SGST) ND'.
      wa_fcat-seltext_m = 'Tax Amount(SGST) ND'.
      wa_fcat-seltext_l = 'Tax Amount(SGST) ND'.
      wa_fcat-ddictxt   = 'L'.
      wa_fcat-outputlen  = 25.
      APPEND wa_fcat TO it_fcat.
    ENDIF.
    CLEAR:wa_fcat.
    wa_fcat-fieldname = 'RSGST_RT'.
    wa_fcat-seltext_s = 'SGST RCM %'.
    wa_fcat-seltext_m = 'SGST RCM %'.
    wa_fcat-seltext_l = 'SGST RCM %'.
    wa_fcat-ddictxt   = 'L'.
    wa_fcat-outputlen  = 25.
    APPEND wa_fcat TO it_fcat.

    CLEAR:wa_fcat.
    wa_fcat-fieldname = 'RSGST'.
    wa_fcat-seltext_s = 'Tax Amount(SGST RCM)'.
    wa_fcat-seltext_m = 'Tax Amount(SGST RCM)'.
    wa_fcat-seltext_l = 'Tax Amount(SGST RCM)'.
    wa_fcat-ddictxt   = 'L'.
    wa_fcat-outputlen  = 25.
    APPEND wa_fcat TO it_fcat.
    CLEAR:wa_fcat.
    IF r_gstn = 'X'.
      wa_fcat-fieldname = 'JIUN_RT'.
      wa_fcat-seltext_s = '(UGST) ND %'.
      wa_fcat-seltext_m = '(UGST) ND %'.
      wa_fcat-seltext_l = '(UGST) ND %'.
      wa_fcat-ddictxt   = 'L'.
      wa_fcat-outputlen  = 25.
      APPEND wa_fcat TO it_fcat.

      CLEAR:wa_fcat.
      wa_fcat-fieldname = 'JIUN'.
      wa_fcat-seltext_s = 'Tax Amount(UGST) ND'.
      wa_fcat-seltext_m = 'Tax Amount(UGST) ND'.
      wa_fcat-seltext_l = 'Tax Amount(UGST) ND'.
      wa_fcat-ddictxt   = 'L'.
      wa_fcat-outputlen  = 25.
      APPEND wa_fcat TO it_fcat.
    ENDIF.
    CLEAR:wa_fcat.
    wa_fcat-fieldname = 'RUGST_RT'.
    wa_fcat-seltext_s = '(UGST RCM) %'.
    wa_fcat-seltext_m = '(UGST RCM) %'.
    wa_fcat-seltext_l = '(UGST RCM) %'.
    wa_fcat-ddictxt   = 'L'.
    wa_fcat-outputlen  = 25.
    APPEND wa_fcat TO it_fcat.

    CLEAR:wa_fcat.
    wa_fcat-fieldname = 'RUGST'.
    wa_fcat-seltext_s = 'Tax Amount(UGST RCM)'.
    wa_fcat-seltext_m = 'Tax Amount(UGST RCM)'.
    wa_fcat-seltext_l = 'Tax Amount(UGST RCM)'.
    wa_fcat-ddictxt   = 'L'.
    wa_fcat-outputlen  = 25.
    APPEND wa_fcat TO it_fcat.
  ENDIF.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'TDSR'.
  wa_fcat-seltext_s = 'Tds Tax Rate'.
  wa_fcat-seltext_m = 'Tds Tax Rate'.
  wa_fcat-seltext_l = 'Tds Tax Rate'.
  wa_fcat-ddictxt   = 'L'.
  wa_fcat-outputlen  = 25.
  APPEND wa_fcat TO it_fcat.

  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'TDS'.
  wa_fcat-seltext_s = 'Withhold Tax Amount'.
  wa_fcat-seltext_m = 'Withhold Tax Amount'.
  wa_fcat-seltext_l = 'Withhold Tax Amount'.
  wa_fcat-ddictxt   = 'L'.
  wa_fcat-outputlen  = 25.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'TGST'.
  wa_fcat-seltext_s = 'Total Vendor Credit'.
  wa_fcat-seltext_m = 'Total Vendor Credit'.
  wa_fcat-seltext_l = 'Total Vendor Credit'.
  wa_fcat-ddictxt   = 'L'.
  wa_fcat-outputlen  = 25.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'HSN_SAC'.
  wa_fcat-seltext_s = 'HSN Code'.
  wa_fcat-seltext_m = 'HSN Code'.
  wa_fcat-seltext_l = 'HSN Code'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'TEXTH'.
  wa_fcat-seltext_s = 'HSN Code Description'.
  wa_fcat-seltext_m = 'HSN Code Description'.
  wa_fcat-seltext_l = 'HSN Code Description'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'ORT01'.
  wa_fcat-seltext_s = 'City'.
  wa_fcat-seltext_m = 'City'.
  wa_fcat-seltext_l = 'City'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'REGIO'.
  wa_fcat-seltext_s = 'Region'.
  wa_fcat-seltext_m = 'Region'.
  wa_fcat-seltext_l = 'Region'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.

  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'REGIOD'.
  wa_fcat-seltext_s = 'State Desc.'.
  wa_fcat-seltext_m = 'State Desc.'.
  wa_fcat-seltext_l = 'State Desc.'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.

  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'PRCTR'.
  wa_fcat-seltext_s = 'Profit Center'.
  wa_fcat-seltext_m = 'Profit Center'.
  wa_fcat-seltext_l = 'Profit Center'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  CLEAR:wa_fcat.
*  wa_fcat-fieldname = 'XBLNR_ALT'.
*  wa_fcat-seltext_s = 'ODN No'.
*  wa_fcat-seltext_m = 'ODN No'.
*  wa_fcat-seltext_l = 'ODN No'.
*  wa_fcat-ddictxt   = 'L'.
*  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'HKONT'.
  wa_fcat-seltext_s = 'GL Account'.
  wa_fcat-seltext_m = 'GL Account'.
  wa_fcat-seltext_l = 'GL Account'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'TXT50'.
  wa_fcat-seltext_s = 'GL Account Desc.'.
  wa_fcat-seltext_m = 'GL Account Desc.'.
  wa_fcat-seltext_l = 'GL Account Desc.'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'BLART'.
  wa_fcat-seltext_s = 'Doc. Type'.
  wa_fcat-seltext_m = 'Doc. Type'.
  wa_fcat-seltext_l = 'Doc. Type'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'BUPLA'.
  wa_fcat-seltext_s = 'Business Place'.
  wa_fcat-seltext_m = 'Business Place'.
  wa_fcat-seltext_l = 'Business Place'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.

  wa_fcat-fieldname = 'PSWSL'.
  wa_fcat-seltext_s = 'Currency'.
  wa_fcat-seltext_m = 'Currency'.
  wa_fcat-seltext_l = 'Currency'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.

  wa_fcat-fieldname = 'CPUDT'.
  wa_fcat-seltext_s = 'Entry Date'.
  wa_fcat-seltext_m = 'Entry Date'.
  wa_fcat-seltext_l = 'Entry Date'.
  wa_fcat-ddictxt   = 'L'.
  wa_fcat-outputlen  = 15.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'BUKRS'.
  wa_fcat-seltext_s = 'Company Code'.
  wa_fcat-seltext_m = 'Company Code'.
  wa_fcat-seltext_l = 'Company Code'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'USNAM'.
  wa_fcat-seltext_s = 'User Name'.
  wa_fcat-seltext_m = 'User Name'.
  wa_fcat-seltext_l = 'User Name'.
  wa_fcat-ddictxt   = 'L'.
  wa_fcat-outputlen  = 25.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = 'J_1IPANNO'.
  wa_fcat-seltext_s = 'PAN Of Vendor'.
  wa_fcat-seltext_m = 'PAN Of Vendor'.
  wa_fcat-seltext_l = 'PAN Of Vendor'.
  wa_fcat-ddictxt   = 'L'.
  APPEND wa_fcat TO it_fcat.
  CLEAR:wa_fcat.
ENDFORM.                    " FILD_CAT
