*&---------------------------------------------------------------------*
*& Report  Z_SD_R_TAX_INVOICE_GST
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT z_sd_tax_invoice_gst..

TABLES:nast.
*&---------------------------------------------------------------------*
*&  STRUCTURE DECLARATION
*&---------------------------------------------------------------------*
*Structure declaration for Billing Document: Header Data
TYPES: BEGIN OF ty_vbrk,
         vbeln TYPE vbrk-vbeln,
         fkart TYPE vbrk-fkart,
         knumv TYPE vbrk-knumv,
         fkdat TYPE vbrk-fkdat,
         kurrf TYPE vbrk-kurrf,
         zterm TYPE vbrk-zterm,
         kunrg TYPE vbrk-kunrg,
         bukrs TYPE vbrk-bukrs,
         waerk TYPE vbrk-waerk,
         vkorg TYPE vbrk-vkorg,
         erdat TYPE vbrk-erdat,
         taxk4 TYPE vbrk-taxk4,  "Insert Gurpreet 25.09.2017
       END OF ty_vbrk.
TYPES: BEGIN OF ty_vbrp,
         vbeln TYPE vbrp-vbeln,
         posnr TYPE vbrp-posnr,
         fkimg TYPE vbrp-fkimg,
         vgbel TYPE vbrp-vgbel,
         vgpos TYPE vbrp-vgpos,
         aubel TYPE vbrp-aubel,
         aupos TYPE vbrp-aupos,
         matnr TYPE vbrp-matnr,
         werks TYPE vbrp-werks,
         vrkme TYPE vbrp-vrkme,
         charg TYPE vbrp-charg,
       END OF ty_vbrp.
TYPES: BEGIN OF ty_j_1imtchid,
         matnr    TYPE j_1imtchid-matnr,
         werks    TYPE j_1imtchid-werks,
         j_1ichid TYPE j_1imtchid-j_1ichid,
       END OF ty_j_1imtchid.
TYPES: BEGIN OF ty_vbkd,
         vbeln TYPE vbkd-vbeln,
         posnr TYPE vbkd-posnr,
         bstkd TYPE vbkd-bstkd,
         bstdk TYPE vbkd-bstdk,
         vsart TYPE vbkd-vsart,
       END OF ty_vbkd.
TYPES: BEGIN OF ty_tvzbt,
         spras TYPE tvzbt-spras,
         zterm TYPE tvzbt-zterm,
         vtext TYPE tvzbt-vtext,
       END OF ty_tvzbt.
TYPES: BEGIN OF ty_vbpa,
         vbeln TYPE vbpa-vbeln,
         posnr TYPE vbpa-posnr,
         kunnr TYPE vbpa-kunnr,
         parvw TYPE vbpa-parvw,
         lifnr TYPE vbpa-lifnr,
       END OF ty_vbpa.
TYPES: BEGIN OF ty_kna1,
         kunnr TYPE kna1-kunnr,
         adrnr TYPE kna1-adrnr,
       END OF ty_kna1.

TYPES: BEGIN OF ty_kna2,
         lifnr TYPE lfa1-lifnr,
         adrnr TYPE lfa1-adrnr,
       END OF ty_kna2.

TYPES: BEGIN OF ty_t005u,
         spras TYPE t005u-spras,
         land1 TYPE t005u-land1,
         bland TYPE t005u-bland,
         bezei TYPE t005u-bezei,
       END OF ty_t005u.
TYPES: BEGIN OF ty_t005t,
         spras   TYPE t005t-spras,
         land1   TYPE t005t-land1,
         landx50 TYPE t005t-landx50,
       END OF ty_t005t.

TYPES: BEGIN OF ty_adrc,
         addrnumber TYPE adrc-addrnumber,
         name1(63)  TYPE  c,
         name2      TYPE adrc-name2,
         str_suppl1 TYPE adrc-str_suppl1,
         str_suppl2 TYPE adrc-str_suppl2,
         city1      TYPE adrc-city1,
         post_code1 TYPE adrc-post_code1,
         street     TYPE adrc-street,
         str_suppl3 TYPE adrc-str_suppl3,
         location   TYPE adrc-location,
         country    TYPE adrc-country,
         region     TYPE adrc-region,
       END OF ty_adrc.

TYPES: BEGIN OF ty_t001,
         bukrs TYPE t001-bukrs,
         butxt TYPE t001-butxt,
         ort01 TYPE t001-ort01,
         land1 TYPE t001-land1,
         waers TYPE t001-waers,
         spras TYPE t001-spras,
         adrnr TYPE t001-adrnr,
       END OF ty_t001.

TYPES: BEGIN OF ty_j_1iexchdr,
         bukrs   TYPE j_1iexchdr-bukrs,
         werks   TYPE j_1iexchdr-werks,
         exnum   TYPE j_1iexchdr-exnum,
         exdat   TYPE j_1iexchdr-exdat,
         cpudt   TYPE j_1iexchdr-cpudt, "Excise Document Entry Date
         cputm   TYPE j_1iexchdr-cputm, "Time of Entry
         rdoc    TYPE j_1iexchdr-rdoc,
         remtime TYPE j_1iexchdr-remtime,
         budat   TYPE j_1iexchdr-budat,
       END OF ty_j_1iexchdr.

TYPES: BEGIN OF ty_adrc1,
         addrnumber TYPE adrc-addrnumber,
         name1(63)  TYPE  c,
         name2      TYPE adrc-name2,
         name3      TYPE adrc-name3,
         name4      TYPE adrc-name4,
         city1      TYPE adrc-city1,
         city2      TYPE adrc-city2,
         post_code1 TYPE adrc-post_code1,
         street     TYPE adrc-street,
         str_suppl1 TYPE adrc-str_suppl1,
         location   TYPE adrc-location,
         country    TYPE adrc-country,
         region     TYPE adrc-region,
         tel_number TYPE adrc-tel_number,
*      STREET     type adrc-STREET,
       END OF ty_adrc1.

TYPES: BEGIN OF ty_adrc2,
         addrnumber TYPE adrc-addrnumber,
         name1(63)  TYPE  c,
         name2      TYPE adrc-name2,
         city1      TYPE adrc-city1,
         city2      TYPE adrc-city2,
         post_code1 TYPE adrc-post_code1,
         street     TYPE adrc-street,
         str_suppl1 TYPE adrc-str_suppl1,
         str_suppl2 TYPE adrc-str_suppl2,
         str_suppl3 TYPE adrc-str_suppl2,
         location   TYPE adrc-location,
         country    TYPE adrc-country,
         region     TYPE adrc-region,
         tel_number TYPE adrc-tel_number,
         fax_number TYPE adrc-fax_number,
       END OF ty_adrc2.

TYPES: BEGIN OF ty_prcd_elements,"ty_konv,
         knumv TYPE prcd_elements-knumv, " konv-knumv,
         kposn TYPE prcd_elements-kposn, "konv-kposn,
         kschl TYPE prcd_elements-kschl, "konv-kschl,
         kwert TYPE prcd_elements-kwert, "konv-kwert,
         kbetr TYPE prcd_elements-kbetr, "konv-kbetr,
         koaid TYPE prcd_elements-koaid, "konv-koaid,
       END OF ty_prcd_elements." ty_konv.

TYPES: BEGIN OF ty_j_1imocust,
         kunnr     TYPE j_1imocust-kunnr,
         j_1icstno TYPE j_1imocust-j_1icstno,
         j_1ilstno TYPE j_1imocust-j_1ilstno,
         j_1iexcd  TYPE j_1imocust-j_1iexcd,
       END OF ty_j_1imocust.

TYPES: BEGIN OF ty_header,
         vbeln      TYPE  vbrk-vbeln,
         fkart      TYPE  vbrk-fkart,
         fkdat      TYPE  vbrk-fkdat,
         kurrf      TYPE  vbrk-kurrf,
         zterm      TYPE  vbrk-zterm,
         kunrg      TYPE  vbrk-kunrg,
         vtext      TYPE  tvzbt-vtext,
         kunnr      TYPE  kna1-kunnr,
         adrnr      TYPE  kna1-adrnr,
         name1      TYPE  adrc-name1,
         city1      TYPE  adrc-city1,
         post_code1 TYPE  adrc-post_code1,
         street     TYPE  adrc-street,
         str_suppl3 TYPE  adrc-str_suppl3,
         location   TYPE  adrc-location,
         country    TYPE  adrc-country,
         region     TYPE  adrc-region,
         j_1icstno  TYPE  j_1imocust-j_1icstno,
         j_1ilstno  TYPE  j_1imocust-j_1ilstno,
         j_1ichid   TYPE  j_1imtchid-j_1ichid,
         bstkd      TYPE  vbkd-bstkd,
         posnr      TYPE lips-posnr,  """"ADDED BY DH 27.04.23
       END OF ty_header,
       BEGIN OF ty_item,
         aupos TYPE vbrp-aupos,
         aubel TYPE vbrp-aubel,
         matnr TYPE mara-matnr,
         vtext TYPE string,
         fkimg TYPE vbrp-fkimg,
         kbetr TYPE prcd_elements-kbetr, "konv-kbetr,
         kwert TYPE konv-kwert,
         werks TYPE vbrp-werks,
       END OF ty_item,

       BEGIN OF ty_t001w,
         werks TYPE t001w-werks,
         name1 TYPE t001w-name1,
         adrnr TYPE t001w-adrnr,
       END OF ty_t001w,

       BEGIN OF ty_lips,   """""""""""soc added by SK 27.04.23
         vbeln  TYPE lips-vbeln,
         posnr  TYPE lips-posnr,
         zzcase TYPE lips-zzcase,
       END OF ty_lips.  """"""""""eoc added by SK 27.04.23

*&---------------------------------------------------------------------*
*&  table DECLARATION
*&---------------------------------------------------------------------*
*table declaration
DATA : t_vbrk          TYPE STANDARD TABLE OF ty_vbrk INITIAL SIZE 0,
       t_vbrp          TYPE STANDARD TABLE OF ty_vbrp INITIAL SIZE 0,
       t_j_1imtchid    TYPE STANDARD TABLE OF ty_j_1imtchid INITIAL SIZE 0,
       t_vbkd          TYPE STANDARD TABLE OF ty_vbkd INITIAL SIZE 0,
       t_tvzbt         TYPE STANDARD TABLE OF ty_tvzbt INITIAL SIZE 0,
       t_vbpa          TYPE STANDARD TABLE OF ty_vbpa INITIAL SIZE 0,
       t_kna1          TYPE STANDARD TABLE OF ty_kna1 INITIAL SIZE 0,
       t_kna2          TYPE STANDARD TABLE OF ty_kna2  INITIAL SIZE 0,
       t_t005u         TYPE STANDARD TABLE OF ty_t005u INITIAL SIZE 0,
       t_t005t         TYPE STANDARD TABLE OF ty_t005t INITIAL SIZE 0,
       t_adrc          TYPE STANDARD TABLE OF ty_adrc INITIAL SIZE 0,
       t_adrc1         TYPE STANDARD TABLE OF ty_adrc1 INITIAL SIZE 0,
       t_adrc2         TYPE STANDARD TABLE OF ty_adrc2 INITIAL SIZE 0,
       t_adrc3         TYPE STANDARD TABLE OF ty_adrc INITIAL SIZE 0,
**       t_konv TYPE STANDARD TABLE OF ty_konv INITIAL SIZE 0,
       t_PRCD_ELEMENTS TYPE STANDARD TABLE OF ty_PRCD_ELEMENTS INITIAL SIZE 0,
       t_t001w         TYPE STANDARD TABLE OF ty_t001w INITIAL SIZE 0,
       t_j_1imocust    TYPE STANDARD TABLE OF ty_j_1imocust INITIAL SIZE 0,
       t_header        TYPE zst_tax_invoice_gst, " STANDARD TABLE OF ty_header INITIAL SIZE 0,
       t_item          TYPE zst_tax_invoice1_gst, "STANDARD TABLE OF ty_item INITIAL SIZE 0
       t_j_1imocomp    TYPE TABLE OF  j_1imocomp,
       t_j_1ichidtx    TYPE TABLE OF j_1ichidtx,
       t_j_1iexchdr    TYPE  TABLE OF ty_j_1iexchdr,
       t_t001          TYPE TABLE OF ty_t001,
       t_lips          TYPE TABLE OF ty_lips,  """""added by SK 27.04.23
*&---------------------------------------------------------------------*
*&  work area DECLARATION
*&---------------------------------------------------------------------*
*work area declaration
       w_vbrk          TYPE  ty_vbrk,
       w_vbrp          TYPE  ty_vbrp,
       w_j_1imtchid    TYPE   ty_j_1imtchid,
       w_vbkd          TYPE  ty_vbkd,
       w_tvzbt         TYPE ty_tvzbt,
       w_vbpa          TYPE  ty_vbpa,
       w_kna1          TYPE  ty_kna1,
       w_kna2          TYPE  ty_kna2,
       w_t005u         TYPE ty_t005u,
       w_t005t         TYPE ty_t005t,
       w_adrc          TYPE ty_adrc,
       w_adrc1         TYPE ty_adrc1,
       w_adrc2         TYPE ty_adrc2,
       w_adrc3         TYPE ty_adrc,
**       w_konv TYPE ty_konv,
       w_PRCD_ELEMENTS TYPE ty_PRCD_ELEMENTS,
       w_t001w         TYPE ty_t001w,
       w_j_1imocust    TYPE ty_j_1imocust,
       w_header        TYPE zst_tax_invoice_header_gst,
       w_item          TYPE zst_tax_invoice_item_gst,
       w_j_1imocomp    TYPE  j_1imocomp,
       w_j_1ichidtx    TYPE j_1ichidtx,
       w_j_1iexchdr    TYPE ty_j_1iexchdr,
       w_t001          TYPE ty_t001,
       w_lips          TYPE ty_lips. """""added by SK 27.04.23

DATA : v_fname TYPE rs38l_fnam,
       v_taxk4 TYPE  vbrk-taxk4. "Insert Gurpreet 25.09.2017
DATA: v_form   TYPE  tdsfname VALUE 'Z_SD_TAX_INVOICE1_GST',
      v_fmname TYPE  rs38l_fnam,
      v_repid  TYPE  sy-repid VALUE 'Z_SD_TAX_INVOICE_GST',
      v_dynum  TYPE  sy-dynnr VALUE '1000',
      v_butxt  TYPE  t001-butxt.

DATA : v_sno        TYPE int4,
       v_fkimg      TYPE vbrp-fkimg,
       v_jexp       TYPE prcd_elements-kbetr, "konv-kbetr,
       v_jexp1      TYPE pc207-betrg, "PRCD_ELEMENTS-kawrt," konv-kawrt,
       v_jexp_rate  TYPE prcd_elements-kwert, " konv-kwert,
       v_jecs       TYPE pc207-betrg, "PRCD_ELEMENTS-kawrt," konv-kawrt,
       v_jeap       TYPE prcd_elements-kwert, " konv-kwert,
       v_jecs_rate  TYPE prcd_elements-kwert, " konv-kwert,
       v_jeap_rate  TYPE prcd_elements-kwert, " konv-kwert,
       v_ja1x       TYPE pc207-betrg, " PRCD_ELEMENTS-kawrt," konv-kawrt,
       v_ja1x_rate  TYPE prcd_elements-kwert, " konv-kwert,
       v_jivp       TYPE prcd_elements-kwert, " konv-kwert,
       v_jivp_rate  TYPE prcd_elements-kwert, " konv-kwert,
       v_jivc       TYPE prcd_elements-kwert, " konv-kwert,
       v_jivc_rate  TYPE prcd_elements-kwert, " konv-kwert,
       v7           TYPE prcd_elements-kwert, " konv-kwert,
       v8           TYPE pc207-betrg, "PRCD_ELEMENTS-kawrt," konv-kawrt,
       v9           TYPE prcd_elements-kwert, " konv-kwert,
       v10          TYPE prcd_elements-kwert, " konv-kwert,
       v_zdl1no     TYPE zcust_data-zdl1no,
       v_zdlvato    TYPE zcust_data-zdlvato,
       v_urnno      TYPE zcust_data-urnno,
       v_zzfterms   TYPE vbak-zzfterms,
       v_zzpcopeia  TYPE vbak-zzpcopeia,
       v_rg23aser   TYPE j_1iexcdtl-rg23aser,
       v_rg23cser   TYPE j_1iexcdtl-rg23aser,
       v_rgplaser   TYPE j_1iexcdtl-rg23aser,
       v_cpudt      TYPE j_1iexcdtl-cpudt,
       v_parvw      TYPE vbpa-parvw,
       v_lifnr      TYPE vbpa-lifnr,
       v_name1      TYPE lfa1-name1,
*Insert begin Gurpreet 25.07.2017
       v_name2      TYPE lfa1-name1,  "Transporter2
*Insert end Gurpreet 25.07.2017
       v_zvehno     TYPE likp-zzvehno,
       v_zlrnum     TYPE likp-zzlrnum,
       v_ZZLRDAT    TYPE likp-zzlrdat,
       v_zconno     TYPE likp-zconno,
       v_zissue     TYPE likp-zissue,
       v_ztrnam     TYPE likp-ztrnam,
       v_zdrum_seal TYPE likp-zdrum_seal,
       v_docno      TYPE j_1iexchdr-exnum,
       v_exnum      TYPE j_1iexcdtl-exnum,
       v_licnum     TYPE  j_1iexcdtl-licno,
       v_licnum1    TYPE  j_1iexcdtl-licno,
       v_exnum1     TYPE j_1iexcdtl-exnum,
       v_exdat      TYPE j_1iexchdr-exdat,
       v_exdat1     TYPE j_1iexchdr-exdat,
       v_docno1     TYPE j_1iexchdr-exnum,
       v_entrydat   TYPE  j_1ilichdr-cpudt,
       v_head       TYPE  char40,
       v_licname    TYPE j_1ilichdr-licnoex,
       v4           TYPE string,
       lv_basic     TYPE prcd_elements-kschl, "konv-kschl,
       lv_tcsper    TYPE p DECIMALS 3,
       lv_tcsper1   TYPE char10,
       lv_tcsamt    TYPE kbetr,
       lv_tcsamt1   TYPE char15. "chandan

DATA:flag TYPE c.
*&---------------------------------------------------------------------*
*&  SELECTION SCREEN DECLARATION
*&---------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME.
  PARAMETERS : p_vbeln TYPE vbrk-vbeln.
SELECTION-SCREEN END OF BLOCK b1.
*&---------------------------------------------------------------------*
*&   INITIALIZATION DECLARATION
*&---------------------------------------------------------------------*
INITIALIZATION.
  CLEAR : w_vbrk,
          w_vbrp,
          w_j_1imtchid,
          w_vbkd,
          w_tvzbt,
          w_vbpa,
          w_kna1,
          w_t005u,
          w_t005t,
          w_adrc,
         w_prcd_elements," w_konv,
          w_j_1imocust,
          w_item,
          w_header.


  REFRESH:t_vbrk,
          t_vbrp,
          t_j_1imtchid,
          t_vbkd,
          t_tvzbt,
          t_vbpa,
          t_kna1,
          t_t005u,
          t_t005t,
          t_adrc,
          t_prcd_elements," t_konv,
          t_j_1imocust,
          t_item,
          t_header.
*&---------------------------------------------------------------------*
*&  START-OF-SELECTION DECLARATION
*&---------------------------------------------------------------------*
START-OF-SELECTION.
*&---------------------------------------------------------------------*
*&      Form  entry
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->RETURN_CODE  text
*      -->US_SCREEN    text
*----------------------------------------------------------------------*
FORM entry USING return_code us_screen.
  PERFORM get_data.
  PERFORM fill_data.
  PERFORM display_data.
ENDFORM.                    "entry
*&---------------------------------------------------------------------*
*&      Form  GET_data
*&---------------------------------------------------------------------*
FORM get_data .
*  BREAK-POINT.
*  break pmg-bp.
  p_vbeln = nast-objky.
  SELECT vbeln
         fkart
         knumv
         fkdat
         kurrf
         zterm
         kunrg
         bukrs
         waerk
         vkorg
         erdat
         taxk4    "Insert Gurpreet 25.09.2017
      FROM vbrk
      INTO TABLE t_vbrk
      WHERE vbeln EQ p_vbeln.

  IF NOT t_vbrk IS INITIAL.
    SELECT vbeln
           posnr
           fkimg
           vgbel
           vgpos
           aubel
           aupos
           matnr
           werks
           vrkme
           charg
            FROM vbrp
           INTO TABLE t_vbrp
           FOR ALL ENTRIES IN t_vbrk
           WHERE vbeln = t_vbrk-vbeln.

    SELECT bukrs
           butxt
           ort01
           land1
           waers
           spras
           adrnr
          FROM t001 INTO TABLE t_t001 FOR ALL ENTRIES IN
         t_vbrk WHERE bukrs EQ t_vbrk-bukrs AND
                      spras EQ 'E'.


    IF  t_t001 IS NOT INITIAL.
      SELECT  addrnumber
              name1
              name2
              city1
              city2
              post_code1
              street
              str_suppl1
              str_suppl2
              str_suppl3
              location
              country
              region
              tel_number
              fax_number
        FROM   adrc
              INTO TABLE t_adrc2
              FOR ALL ENTRIES IN t_t001
              WHERE addrnumber = t_t001-adrnr.
    ENDIF.

    SELECT  bukrs
            werks
            exnum
            exdat
            cpudt
            cputm
            rdoc
            remtime
            budat
      FROM j_1iexchdr
      INTO TABLE t_j_1iexchdr
      FOR ALL ENTRIES IN t_vbrk
      WHERE rdoc = t_vbrk-vbeln
      AND   status NE 'R'.

    IF t_vbrp IS NOT  INITIAL.
      """"""""""""""""SOC added by SK 27.04.23""""""""""""""""""""
      SELECT vbeln
             posnr
             zzcase FROM lips
              INTO TABLE t_lips
              FOR ALL ENTRIES IN t_vbrp
             WHERE vbeln EQ t_vbrp-vgbel
             AND   posnr EQ t_vbrp-vgpos.
      """"""""""""""""EOC added by SK 27.04.23""""""""""""""""""""
      READ TABLE t_vbrp INTO w_vbrp INDEX 1.
      IF sy-subrc = 0.
        SELECT  werks
           name1
           adrnr
     INTO TABLE t_t001w FROM t001w WHERE werks EQ w_vbrp-werks.

        SELECT * FROM j_1imocomp INTO TABLE t_j_1imocomp WHERE werks EQ w_vbrp-werks.


        CLEAR:w_vbrp.
      ENDIF.
      IF t_t001w IS NOT INITIAL.

        SELECT addrnumber
                name1
                name2
                name3
                name4
                city1
                city2
                post_code1
                street
                str_suppl1
                location
                country
                region
                tel_number
                FROM adrc
                INTO TABLE t_adrc1
                FOR ALL ENTRIES IN t_t001w
                WHERE addrnumber = t_t001w-adrnr.
      ENDIF.
    ENDIF.
    SELECT vbeln
           posnr
           kunnr
           parvw
           lifnr FROM vbpa
           INTO TABLE t_vbpa
           FOR ALL ENTRIES IN t_vbrp
           WHERE vbeln = t_vbrp-aubel AND
                 parvw IN ('AG' , 'WE', 'ZH').

    DELETE ADJACENT DUPLICATES FROM t_vbpa COMPARING  parvw kunnr .
    IF NOT t_vbpa IS INITIAL.
      SELECT kunnr
             adrnr FROM kna1
             INTO TABLE t_kna1
             FOR ALL ENTRIES IN t_vbpa
             WHERE kunnr = t_vbpa-kunnr.

      SELECT lifnr
             adrnr
             FROM lfa1
             INTO TABLE t_kna2
             FOR ALL ENTRIES IN t_vbpa
             WHERE lifnr EQ t_vbpa-lifnr.


      SELECT kunnr
             j_1icstno
             j_1ilstno
             j_1iexcd FROM j_1imocust
             INTO TABLE t_j_1imocust
             FOR ALL ENTRIES IN t_vbpa
             WHERE kunnr = t_vbpa-kunnr.
    ENDIF.
    IF NOT t_kna1 IS INITIAL.
      SELECT addrnumber
             name1
             name2
             str_suppl1
             str_suppl2
             city1
             post_code1
             street
             str_suppl3
             location
             country
             region FROM adrc
             INTO TABLE t_adrc
             FOR ALL ENTRIES IN t_kna1
             WHERE addrnumber = t_kna1-adrnr.

    ENDIF.

    IF NOT t_kna2 IS INITIAL.
      SELECT addrnumber
             name1
             name2
             str_suppl1
             str_suppl2
             city1
             post_code1
             street
             str_suppl3
             location
             country
             region FROM adrc
             INTO TABLE t_adrc3
             FOR ALL ENTRIES IN t_kna2
             WHERE addrnumber = t_kna2-adrnr.

    ENDIF.


    SELECT spras
           zterm
           vtext FROM tvzbt
           INTO TABLE t_tvzbt
           FOR ALL ENTRIES IN t_vbrk
           WHERE spras = 'EN'
           AND zterm = t_vbrk-zterm.
  ENDIF.
  IF NOT t_vbrp IS INITIAL.
    SELECT matnr
           werks
           j_1ichid FROM j_1imtchid
           INTO TABLE t_j_1imtchid
           FOR ALL ENTRIES IN t_vbrp
           WHERE matnr = t_vbrp-matnr
           AND werks = t_vbrp-werks.

    IF  t_j_1imtchid[] IS NOT INITIAL.
      SELECT * FROM  j_1ichidtx INTO TABLE t_j_1ichidtx  FOR ALL ENTRIES IN
                                          t_j_1imtchid  WHERE
                                          j_1ichid =  t_j_1imtchid-j_1ichid AND
                                          langu = 'E'.
    ENDIF.

    SELECT vbeln
           posnr
           bstkd
           bstdk
           vsart FROM vbkd
           INTO TABLE t_vbkd
           FOR ALL ENTRIES IN t_vbrp
           WHERE vbeln = t_vbrp-aubel.
*           AND posnr = t_vbrp-POSNR.

    SELECT knumv
           kposn
           kschl
           kwert
           kbetr
           koaid  FROM prcd_elements "konv
           INTO CORRESPONDING FIELDS OF TABLE t_prcd_elements"t_konv
           FOR ALL ENTRIES IN t_vbrk
           WHERE knumv = t_vbrk-knumv.
  ENDIF.
ENDFORM.                    " GET_data
*&---------------------------------------------------------------------*
*&      Form  FILL_DATA
*&---------------------------------------------------------------------*
FORM fill_data .
  DATA:v_lines  TYPE int4,
       lv_tabix TYPE sy-tabix.
  CLEAR:v_lines.
*  break pmg-bp.
  DESCRIBE TABLE t_vbrp[] LINES v_lines.

  LOOP AT t_vbrp INTO w_vbrp.
    READ TABLE t_lips INTO w_lips WITH KEY vbeln = w_vbrp-vgbel
                                           posnr = w_vbrp-vgpos.

    IF sy-subrc = 0.
      w_item-zzcase = w_lips-zzcase.
    ENDIF.

    v_sno = v_sno + 1.
    lv_tabix = sy-tabix.
    CLEAR : w_vbrk.
    READ TABLE t_vbrk INTO w_vbrk WITH KEY vbeln = w_vbrp-vbeln.
    IF sy-subrc = 0.
      w_header-vbeln = w_vbrk-vbeln.
      w_header-fkdat = w_vbrk-fkdat.
      w_header-kurrf = w_vbrk-kurrf.
      w_header-zterm = w_vbrk-zterm.
      w_header-kunrg = w_vbrk-kunrg.
      w_header-knumv = w_vbrk-knumv.
      w_header-waerk = w_vbrk-waerk.
      w_header-erdat = w_vbrk-erdat.

*Insert begin Gurpreet 25.09.2017
      v_taxk4        = w_vbrk-taxk4.
      IF w_vbrk-taxk4 = '0' OR
         w_vbrk-taxk4 = '1' OR
   "Added on 21.11.2018 as per issue 304895
         w_vbrk-taxk4 = '3'.
        "End
        CLEAR: flag.
      ELSE.
        flag = 'X'.
      ENDIF.
*Insert end Gurpreet 25.09.2017

      SELECT SINGLE butxt FROM t001 INTO v_butxt WHERE bukrs EQ w_vbrk-bukrs.
    ENDIF.

    READ TABLE   t_j_1iexchdr INTO   w_j_1iexchdr WITH KEY rdoc =  w_vbrk-vbeln.
    IF sy-subrc = 0.
      w_header-exnum   =  w_j_1iexchdr-exnum.
      w_header-exdat   =  w_j_1iexchdr-exdat.
      w_header-cpudt   =  w_j_1iexchdr-cpudt.
      w_header-cputm   =  w_j_1iexchdr-cputm.
      w_header-zremtime =  w_j_1iexchdr-remtime.
      w_header-zbudat    =  w_j_1iexchdr-budat.
    ENDIF.




    CLEAR:w_j_1iexchdr.
    CLEAR : w_vbkd.
    READ TABLE t_vbkd INTO w_vbkd WITH KEY vbeln = w_vbrp-aubel.
*                                           posnr = w_vbrp-posnr.
    IF sy-subrc = 0.
      w_header-bstkd = w_vbkd-bstkd.
      w_header-bstdk = w_vbkd-bstdk .
      w_header-vsart =  w_vbkd-vsart .
    ENDIF.
    CLEAR : w_tvzbt.
    READ TABLE t_tvzbt INTO w_tvzbt WITH KEY zterm = w_vbrk-zterm
                                             spras = 'EN' .
    IF sy-subrc = 0.
      w_header-vtext = w_tvzbt-vtext.
    ENDIF.
    IF w_vbrk-vkorg = '1500'.
      CLEAR w_vbpa.


      READ TABLE t_vbpa INTO w_vbpa WITH KEY vbeln = w_vbrp-aubel
                                             parvw = 'ZH'.
      IF sy-subrc = 0.
        w_header-kunnr = w_vbpa-lifnr.
        CLEAR w_kna1.
        READ TABLE t_kna2 INTO w_kna2 WITH KEY lifnr = w_vbpa-lifnr.
        IF sy-subrc = 0.
          w_header-adrnr = w_kna2-adrnr.
        ENDIF.
        CLEAR : w_adrc3.
        READ TABLE t_adrc3 INTO w_adrc3 WITH KEY addrnumber = w_kna2-adrnr.
        IF sy-subrc = 0.
          IF w_vbpa-lifnr IS NOT INITIAL.
            SELECT SINGLE    zdl1no  zdlvato urnno   FROM zcust_data INTO (v_zdl1no , v_zdlvato, v_urnno )
                          WHERE kunnr EQ w_vbpa-lifnr.
          ENDIF.



          CONCATENATE w_adrc3-name1 w_adrc3-name2 INTO  w_adrc3-name1 .
          w_header-name1      = w_adrc3-name1.
          w_header-name2      = w_adrc3-name2.
          w_header-city1      = w_adrc3-city1.
          w_header-post_code1 = w_adrc3-post_code1.
          w_header-street     = w_adrc3-street.
          w_header-zcstr_suppl1 =  w_adrc3-str_suppl1.
          w_header-zcstr_suppl2 =  w_adrc3-str_suppl2.
          w_header-str_supp13 = w_adrc3-str_suppl3.
          w_header-location   = w_adrc3-location.
          w_header-country    = w_adrc3-country.
          w_header-region     = w_adrc3-region.
          w_header-zdl1no     = v_zdl1no.
          w_header-zdlvato    = v_zdlvato.
          w_header-urnno      = v_urnno.
        ENDIF.

        CLEAR:v_zdl1no,
              v_zdlvato,
              v_urnno.
        CLEAR : w_j_1imocust.

        READ TABLE t_j_1imocust INTO w_j_1imocust WITH KEY kunnr = w_vbpa-lifnr.
        IF sy-subrc = 0.
          w_header-j_1icstno = w_j_1imocust-j_1icstno.
          w_header-j_1ilstno = w_j_1imocust-j_1ilstno.
          w_header-j_1iexcd  = w_j_1imocust-j_1iexcd.
        ENDIF.
************** Added by Teja
      ELSE.
        READ TABLE t_vbpa INTO w_vbpa WITH KEY vbeln = w_vbrp-aubel
                                           parvw = 'WE'.
        IF sy-subrc = 0.
          w_header-kunnr = w_vbpa-kunnr.
          CLEAR w_kna1.
          READ TABLE t_kna1 INTO w_kna1 WITH KEY kunnr = w_vbpa-kunnr.
          IF sy-subrc = 0.
            w_header-adrnr = w_kna1-adrnr.
          ENDIF.
*          CLEAR w_kna1.
*          READ TABLE t_kna2 INTO w_kna2 WITH KEY lifnr = w_vbpa-lifnr.
*          IF sy-subrc = 0.
*            w_header-adrnr = w_kna2-adrnr.
*          ENDIF.
          CLEAR : w_adrc.
          READ TABLE t_adrc INTO w_adrc WITH KEY addrnumber = w_kna1-adrnr.
          IF sy-subrc = 0.
            IF w_vbpa-kunnr IS NOT INITIAL.
              SELECT SINGLE    zdl1no  zdlvato urnno   FROM zcust_data INTO (v_zdl1no , v_zdlvato, v_urnno )
                            WHERE kunnr EQ w_vbpa-kunnr.
            ENDIF.

            CONCATENATE w_adrc-name1 w_adrc-name2 INTO  w_adrc-name1 .
            w_header-name1      = w_adrc-name1.
            w_header-name2      = w_adrc-name2.
            w_header-city1      = w_adrc-city1.
            w_header-post_code1 = w_adrc-post_code1.
            w_header-street     = w_adrc-street.
            w_header-zcstr_suppl1 =  w_adrc-str_suppl1.
            w_header-zcstr_suppl2 =  w_adrc-str_suppl2.
            w_header-str_supp13 = w_adrc-str_suppl3.
            w_header-location   = w_adrc-location.
            w_header-country    = w_adrc-country.
            w_header-region     = w_adrc-region.
            w_header-zdl1no     = v_zdl1no.
            w_header-zdlvato    = v_zdlvato.
            w_header-urnno      = v_urnno.
          ENDIF.

          CLEAR:v_zdl1no,
                v_zdlvato,
                v_urnno.
          CLEAR : w_j_1imocust.

          READ TABLE t_j_1imocust INTO w_j_1imocust WITH KEY kunnr = w_vbpa-kunnr.
          IF sy-subrc = 0.
            w_header-j_1icstno = w_j_1imocust-j_1icstno.
            w_header-j_1ilstno = w_j_1imocust-j_1ilstno.
            w_header-j_1iexcd  = w_j_1imocust-j_1iexcd.
          ENDIF.
        ENDIF.
******************        END Added

      ENDIF.
    ELSEIF w_vbrk-vkorg = '1100'.
      CLEAR w_vbpa.


      READ TABLE t_vbpa INTO w_vbpa WITH KEY vbeln = w_vbrp-aubel
*                                             parvw = 'AG'.
                                             parvw = 'WE'.
      IF sy-subrc = 0.
        w_header-kunnr = w_vbpa-kunnr.
        CLEAR w_kna1.
        READ TABLE t_kna1 INTO w_kna1 WITH KEY kunnr = w_vbpa-kunnr.
        IF sy-subrc = 0.
          w_header-adrnr = w_kna1-adrnr.
        ENDIF.
        CLEAR : w_adrc.
        READ TABLE t_adrc INTO w_adrc WITH KEY addrnumber = w_kna1-adrnr.
        IF sy-subrc = 0.
          IF w_vbpa-kunnr IS NOT INITIAL.
            SELECT SINGLE    zdl1no  zdlvato urnno   FROM zcust_data INTO (v_zdl1no , v_zdlvato, v_urnno )
                          WHERE kunnr EQ w_vbpa-kunnr.
          ENDIF.



          CONCATENATE w_adrc-name1 w_adrc-name2 INTO  w_adrc-name1 .
          w_header-name1      = w_adrc-name1.
          w_header-name2      = w_adrc-name2.
          w_header-city1      = w_adrc-city1.
          w_header-post_code1 = w_adrc-post_code1.
          w_header-street     = w_adrc-street.
          w_header-zcstr_suppl1 =  w_adrc-str_suppl1.
          w_header-zcstr_suppl2 =  w_adrc-str_suppl2.
          w_header-str_supp13 = w_adrc-str_suppl3.
          w_header-location   = w_adrc-location.
          w_header-country    = w_adrc-country.
          w_header-region     = w_adrc-region.
          w_header-zdl1no     = v_zdl1no.
          w_header-zdlvato    = v_zdlvato.
          w_header-urnno      = v_urnno.
        ENDIF.

        CLEAR:v_zdl1no,
              v_zdlvato,
              v_urnno.
        CLEAR : w_j_1imocust.

        READ TABLE t_j_1imocust INTO w_j_1imocust WITH KEY kunnr = w_vbpa-kunnr.
        IF sy-subrc = 0.
          w_header-j_1icstno = w_j_1imocust-j_1icstno.
          w_header-j_1ilstno = w_j_1imocust-j_1ilstno.
          w_header-j_1iexcd  = w_j_1imocust-j_1iexcd.
        ENDIF.
      ENDIF.

    ENDIF.
    CLEAR: w_vbpa.

    READ TABLE t_vbpa INTO w_vbpa WITH KEY vbeln = w_vbrp-aubel
                                          parvw = 'AG'.
    IF sy-subrc = 0.
      w_header-kunnr = w_vbpa-kunnr.

      CLEAR w_kna1.
      READ TABLE t_kna1 INTO w_kna1 WITH KEY kunnr = w_vbpa-kunnr.
      IF sy-subrc = 0.
        w_header-adrnr = w_kna1-adrnr.
      ENDIF.
      CLEAR : w_adrc.
      READ TABLE t_adrc INTO w_adrc WITH KEY addrnumber = w_kna1-adrnr.
      IF sy-subrc = 0.
        IF w_vbpa-kunnr IS NOT INITIAL.
          SELECT SINGLE    zdl1no  zdlvato urnno   FROM zcust_data INTO (v_zdl1no , v_zdlvato, v_urnno )
                        WHERE kunnr EQ w_vbpa-kunnr.
        ENDIF.
        CONCATENATE w_adrc-name1 w_adrc-name2 INTO  w_adrc-name1 .
        w_header-zbname1      = w_adrc-name1.
        w_header-zbname2      = w_adrc-name2.
        w_header-zbcity1      = w_adrc-city1.
        w_header-zbpost_code1 = w_adrc-post_code1.
        w_header-zbstreet     = w_adrc-street.
        w_header-zbstr_suppl1 =  w_adrc-str_suppl1.
        w_header-zbstr_suppl2 =  w_adrc-str_suppl2.
        w_header-zbstr_suppl3 = w_adrc-str_suppl3.
        w_header-zblocation   = w_adrc-location.
        w_header-zbcountry    = w_adrc-country.
        w_header-zbregion     = w_adrc-region.
        w_header-zdl1no1     = v_zdl1no.
        w_header-zdlvato1    = v_zdlvato.
        w_header-urnno1     = v_urnno.
      ENDIF.

      CLEAR : w_j_1imocust.
      CLEAR:v_zdl1no,
          v_zdlvato,
          v_urnno.

      READ TABLE t_j_1imocust INTO w_j_1imocust WITH KEY kunnr = w_vbpa-kunnr.
      IF sy-subrc = 0.
        w_header-zbj_1icstno = w_j_1imocust-j_1icstno.
        w_header-zbj_1ilstno = w_j_1imocust-j_1ilstno.
        w_header-zbj_1iexcd  = w_j_1imocust-j_1iexcd.
      ENDIF.
    ENDIF.
*    BREAK PMG-BP.
    READ TABLE t_j_1imocomp  INTO w_j_1imocomp WITH KEY werks = w_vbrp-werks.
    IF sy-subrc = 0.
      w_header-j_1icstno1 =  w_j_1imocomp-j_1icstno.
      w_header-j_1ilstno1 =  w_j_1imocomp-j_1ilstno.
      w_header-j_1iexrn1  =  w_j_1imocomp-j_1iexrn.
      w_header-j_1iexrg1  =  w_j_1imocomp-j_1iexrg.
      w_header-j_1iexdi1  = w_j_1imocomp-j_1iexdi.
      w_header-j_1iexco1  = w_j_1imocomp-j_1iexco.
      w_header-j_1ipanno1 = w_j_1imocomp-j_1ipanno.
    ENDIF.


    CLEAR: w_j_1imocomp .
    READ TABLE t_t001w INTO w_t001w WITH KEY werks = w_vbrp-werks.
    IF sy-subrc = 0.
      w_header-adrnr1 = w_t001w-adrnr.
    ENDIF.
*     break pmg-bp.
    READ TABLE t_adrc1 INTO w_adrc1 WITH KEY addrnumber = w_t001w-adrnr.
    IF sy-subrc = 0.
      w_header-str_supp11     = w_adrc1-str_suppl1.
      w_header-zfcity         = w_adrc1-city1.
      w_header-zfpostcode     = w_adrc1-post_code1.
***      w_header-zftel         = w_adrc1-tel_number.
      w_header-zftel         = '8291925955/56/57/60'.
*if w_vbrk-fkdat ge '20210125'.
*    w_header-zftel = '09182919255/56/57/58/59/60/61'.
* else.
*      w_header-zftel         = w_adrc1-tel_number.
*endif.
      w_header-zfcity1        = w_adrc1-city2.
      w_header-zstreet       = w_adrc1-street.
      w_header-name3          = w_adrc1-name3.
      w_header-name4          = w_adrc1-name4.
      w_header-pname2          = w_adrc1-name2.
    ENDIF.
    CLEAR: w_adrc1,w_t001w.

    READ TABLE t_t001 INTO w_t001 WITH KEY bukrs = w_vbrk-bukrs.
    IF sy-subrc = 0.
      READ  TABLE t_adrc2 INTO w_adrc2 WITH KEY addrnumber = w_t001-adrnr.
      IF sy-subrc = 0.
        w_header-zrname1                 =  w_adrc2-name1 .
        w_header-zrname2                 =  w_adrc2-name2 .
        w_header-zrcity1                 =  w_adrc2-city1 .
        w_header-zrstr_suppl1            =  w_adrc2-str_suppl1 .
        w_header-zrstr_suppl2            =  w_adrc2-str_suppl2 .
        w_header-zrstr_suppl3            =  w_adrc2-str_suppl3 .
        w_header-zrstreet               =  w_adrc2-street .
        w_header-zrlocation              =  w_adrc2-location .
        w_header-zrcountry               =  w_adrc2-country .
        w_header-zrregion                =  w_adrc2-region .
        w_header-zrpost_code1            =  w_adrc2-post_code1 .
        w_header-zrtel_number            =  w_adrc2-tel_number .
        w_header-zrfax_number            =  w_adrc2-fax_number .
      ENDIF.
    ENDIF.

    CLEAR:w_adrc2,w_t001w.

    CLEAR : w_j_1imtchid.
    READ TABLE t_j_1imtchid INTO w_j_1imtchid WITH KEY matnr = w_vbrp-matnr
                                                       werks = w_vbrp-werks.
    IF sy-subrc = 0.
      w_header-j_1ichid = w_j_1imtchid-j_1ichid.
      READ TABLE t_j_1ichidtx INTO w_j_1ichidtx WITH KEY j_1ichid =  w_j_1imtchid-j_1ichid.
      IF sy-subrc = 0.
        w_header-j_1icht1 = w_j_1ichidtx-j_1icht1.
      ENDIF.
    ENDIF.

    w_item-matnr = w_vbrp-matnr.
    w_item-aupos = w_vbrp-aupos.
    w_item-posnr = w_vbrp-posnr.
    w_item-aubel = w_vbrp-aubel.
    w_item-werks = w_vbrp-werks.
    w_item-v_sno = v_sno.
    w_item-vrkme = w_vbrp-vrkme.
    w_item-charg = w_vbrp-charg.
    w_item-fkart = w_vbrk-fkart.

    SELECT SINGLE zzfterms  FROM vbak   INTO v_zzfterms WHERE vbeln EQ
                                         w_vbrp-aubel.

    BREAK pmg-pm02.
    SELECT SINGLE zzpcopeia FROM vbap INTO   v_zzpcopeia WHERE vbeln EQ w_vbrp-aubel.

    SELECT SINGLE parvw lifnr FROM vbpa  INTO (v_parvw , v_lifnr) WHERE vbeln EQ w_vbrp-aubel
                                                     AND parvw EQ 'ZT'.

    SELECT SINGLE name1 FROM lfa1 INTO v_name1 WHERE lifnr EQ  v_lifnr.
    CLEAR: v_lifnr.
*Insert begin Gurpreet 25.07.2017
*Transporter 2
    SELECT SINGLE parvw lifnr FROM vbpa  INTO (v_parvw , v_lifnr) WHERE vbeln EQ w_vbrp-aubel
                                                     AND parvw EQ 'SP'.
    SELECT SINGLE name1 FROM lfa1 INTO v_name2 WHERE lifnr EQ  v_lifnr.
*Insert end Gurpreet 25.07.2017
    BREAK pmg-bp.
    SELECT SINGLE  zvehno zdrum_seal  zlrnum  zconno zissue ztrnam  FROM likp INTO
      (v_zvehno, v_zdrum_seal , v_zlrnum , v_zconno , v_zissue , v_ztrnam ) WHERE vbeln EQ w_vbrp-vgbel.
* SELECT SINGLE  zvehno zdrum_seal  zlrnum ZZLRDAT  zconno zissue ztrnam  FROM likp INTO
*      (v_zvehno, v_zdrum_seal , v_zlrnum ,v_ZZLRDAT, v_zconno , v_zissue , v_ztrnam ) WHERE vbeln EQ w_vbrp-vgbel.


    CLEAR:v_exnum,v_exnum1.
    SELECT SINGLE exnum licno  FROM  j_1iexcdtl  INTO (v_exnum , v_licnum )  WHERE rdoc1 EQ w_vbrp-vgbel AND
                                                             trntyp EQ 'ARE1' AND status NE 'R'.
    SELECT SINGLE exnum licno FROM  j_1iexcdtl  INTO (v_exnum1 ,v_licnum1) WHERE rdoc1 EQ w_vbrp-vgbel AND
                                                             trntyp EQ 'ARE3' AND status NE 'R'.
    CLEAR:v_docno,v_docno1.
    SELECT SINGLE exnum exdat FROM  j_1iexchdr INTO (v_docno,v_exdat)  WHERE exnum EQ v_exnum AND status NE 'R'.

    SELECT SINGLE exnum exdat FROM  j_1iexchdr INTO (v_docno1,v_exdat1)  WHERE exnum EQ v_exnum1 AND status NE 'R'.
*     AND trntyp EQ 'ARE1'.

    DATA : v_name   TYPE thead-tdname,
           lang     TYPE thead-tdspras,
           i1_tline TYPE TABLE OF tline WITH HEADER LINE,
           v1       TYPE string,
           v2       TYPE string,
           v3       TYPE string,
*           v4 TYPE string,
           v5       TYPE prcd_elements-kbetr, "konv-kbetr,
           v6       TYPE prcd_elements-kwert, "konv-kwert,
           w_stxh   LIKE stxh.


*    CONCATENATE w_vbrk-vbeln w_vbrp-posnr INTO v_name.
    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
      EXPORTING
        input  = w_vbrk-vbeln
      IMPORTING
        output = w_vbrk-vbeln.

    v_name  =  w_vbrk-vbeln.
    SELECT SINGLE * FROM stxh INTO w_stxh WHERE tdobject =  'VBBK'
                               AND  tdname = v_name
                               AND tdid = '0007'
                               AND tdspras = sy-langu .

    IF sy-subrc IS INITIAL       .
*BREAK pmg-bp.
      CALL FUNCTION 'READ_TEXT'
        EXPORTING
          client                  = sy-mandt
          id                      = '0007'
          language                = sy-langu
          name                    = v_name
          object                  = 'VBBK'
*         ARCHIVE_HANDLE          = 0
*         LOCAL_CAT               = ' '
* IMPORTING
*         HEADER                  =
        TABLES
          lines                   = i1_tline
        EXCEPTIONS
          id                      = 1
          language                = 2
          name                    = 3
          not_found               = 4
          object                  = 5
          reference_check         = 6
          wrong_access_to_archive = 7
          OTHERS                  = 8.
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.

      LOOP AT i1_tline.
        IF sy-tabix = 1.
          v1 = i1_tline-tdline.
        ELSEIF sy-tabix = 2.
          v2 = i1_tline-tdline.
        ELSEIF sy-tabix = 3.
          v3 = i1_tline-tdline.
        ENDIF.
      ENDLOOP.
    ENDIF.


    CONCATENATE v1 v2 v3 INTO v4 SEPARATED BY ' '.
    REPLACE ALL OCCURRENCES OF '<(>' IN v4 WITH space.
    REPLACE ALL OCCURRENCES OF '<)>' IN v4 WITH space.

    w_item-vtext = v4.

    w_item-fkimg = w_vbrp-fkimg.
    v_fkimg =   v_fkimg + w_vbrp-fkimg.


    SELECT SINGLE rg23aser rg23cser rgplaser cpudt FROM j_1iexcdtl INTO
       (v_rg23aser, v_rg23cser, v_rgplaser , v_cpudt )  WHERE rdoc2 EQ w_vbrp-vbeln
                                                        AND   status NE 'R'.
    IF sy-subrc = 0.
      w_header-rg23aser        =   v_rg23aser.
      w_header-rg23cser        =   v_rg23cser.
      w_header-rgplaser        =   v_rgplaser.
      w_header-zcpudt          =  v_cpudt.

      IF w_header-rg23aser IS NOT INITIAL.
        w_header-zcpudt1      =    w_header-zcpudt.
      ELSE.
        CLEAR: w_header-rg23aser.
        w_header-zcpudt1  = ' '.
      ENDIF.
      IF w_header-rg23cser  IS NOT INITIAL.
        w_header-zcpudt2      =    w_header-zcpudt.
      ELSE.
        CLEAR: w_header-rg23cser.
        w_header-zcpudt2  = ' '.
      ENDIF.

      IF w_header-rgplaser   IS NOT INITIAL.
        w_header-zcpudt3      =    w_header-zcpudt.
      ELSE.
        CLEAR: w_header-rgplaser.
        w_header-zcpudt3  = ' '.
      ENDIF.

    ENDIF.

    CLEAR: v_rg23aser,
           v_rg23cser,
           v_rgplaser,
          v_cpudt.
*BREAK PMG-BP.
    LOOP AT t_prcd_elements INTO w_prcd_elements WHERE knumv = w_vbrk-knumv " t_konv INTO w_konv WHERE knumv = w_vbrk-knumv
                               AND   kposn = w_vbrp-posnr.
*****taxable value
      IF w_prcd_elements-koaid EQ 'B'. "w_konv-koaid EQ 'B'.                                "Basic
        lv_basic = w_prcd_elements-kschl."w_konv-kschl.
      ENDIF.

      IF   w_prcd_elements-kschl =  lv_basic. " w_konv-kschl =  lv_basic.
        IF sy-subrc IS INITIAL.
          w_item-tax_val = w_prcd_elements-kwert."w_konv-kwert.

*--Rate per item
          w_item-tax_rate    = w_prcd_elements-kbetr."w_konv-kbetr .

        ENDIF.
      ENDIF.
*      CODE ADDED ON 29082017
      IF w_item-fkart = 'ZF21'.
        IF w_prcd_elements-kschl = 'ZLUT'."w_konv-kschl = 'ZLUT'.
          flag = 'X'.
        ENDIF.
      ENDIF.
*      CODE ENDED ON 29082017
      IF w_prcd_elements-kschl = 'ZP00' " w_konv-kschl = 'ZP00'
     OR  w_prcd_elements-kschl = 'ZP04' " w_konv-kschl = 'ZP04'
     OR  w_prcd_elements-kschl = 'ZP05' " w_konv-kschl = 'ZP05'
     OR  w_prcd_elements-kschl = 'ZP06' " w_konv-kschl = 'ZP06'
     OR  w_prcd_elements-kschl = 'ZP01' " w_konv-kschl = 'ZP01'
     OR  w_prcd_elements-kschl = 'ZP07' " w_konv-kschl = 'ZP07'
     OR  w_prcd_elements-kschl = 'ZP08'." w_konv-kschl = 'ZP08'.
        v6 = v6 + w_prcd_elements-kwert."w_konv-kwert.
      ENDIF.

*---Calculation for CGST
*Replace begin Gurpreet 25.07.2017
*      IF  w_konv-kschl =  'JOSG'.
*******************************BOC By sreenivasulu *********************************
      IF  w_prcd_elements-kschl = 'JOCG' OR w_prcd_elements-kschl =  'JOCG'.
*Replace end Gurpreet 25.07.2017
        w_item-cgst_rate   = w_prcd_elements-kbetr."w_konv-kbetr / 10.
        w_item-cgst_value  = w_prcd_elements-kwert. "w_konv-kwert.
      ENDIF.
*
**---Calculation for SGST
**Replace begin Gurpreet 25.07.2017
**      IF  w_konv-kschl =  'JOCG'.
*      IF  w_prcd_elements-KSCHL = 'JOSG'."w_konv-kschl =  'JOSG'.
**Replace end Gurpreet 25.07.2017
*        w_item-sgst_rate   = w_prcd_elements-KBETR."w_konv-kbetr / 10.
*        w_item-sgst_value  = w_prcd_elements-KWERT."w_konv-kwert.
*      ENDIF.
      IF  w_prcd_elements-kschl = 'JOCG' OR  w_prcd_elements-kschl =  'JOSG'.
        w_item-sgst_rate   = w_prcd_elements-kbetr." + w_item-sgst_rate.
        w_item-sgst_value  = w_prcd_elements-kwert."w_konv-kwert.
      ENDIF.

      w_item-rate = w_item-sgst_rate + w_item-cgst_rate.
****************************EOC By sreenivasulu **********************************
      ""added by chandan
      IF  w_prcd_elements-kschl = 'JTC1'. "w_konv-kschl =  'JTC1'.
        IF lv_tcsper1 IS INITIAL.
          lv_tcsper = w_prcd_elements-kbetr." W_KONV-KBETR / 10 .
          lv_tcsper1 = lv_tcsper.
          CONDENSE lv_tcsper1.
          CONCATENATE 'TCS@' lv_tcsper1 INTO lv_tcsper1.
        ENDIF.
        lv_tcsamt  =  lv_tcsamt + w_prcd_elements-kwert."W_KONV-KWERT.
      ELSE.
        IF lv_tcsper1 IS INITIAL.
          lv_tcsper1 = 'TCS'.
        ENDIF.
      ENDIF.

*    *---Calculation for IGST
      IF  w_prcd_elements-kschl = 'JOIG'."w_konv-kschl =  'JOIG'.
        w_item-igst_rate   = w_prcd_elements-kbetr."w_konv-kbetr / 10.
        w_item-rate   = w_item-igst_rate."w_konv-kbetr / 10.
        w_item-igst_value  = w_prcd_elements-kwert."w_konv-kwert.
      ENDIF.
*      w_item-rate   = w_item-rate. "w_prcd_elements-KBETR."w_konv-kbetr / 10.

      IF w_prcd_elements-kschl = 'JEXP'." w_konv-kschl = 'JEXP' .""AND w_konv-kschl EQ 'ZF23' AND w_konv-kschl EQ 'ZF20'.
        v_jexp = v_jexp +   w_prcd_elements-kbetr."w_konv-kbetr.
        v_jexp1 = v_jexp1 + w_prcd_elements-kwert."w_konv-kwert.
        v_jexp_rate = w_prcd_elements-kbetr."( w_konv-kbetr / 10 ).
      ENDIF.


      IF w_prcd_elements-kschl = 'JECS'. " w_konv-kschl = 'JECS'."" AND w_konv-kschl EQ 'ZF23' AND w_konv-kschl EQ 'ZF20'..
        v_jecs = v_jecs  + w_prcd_elements-kwert."w_konv-kwert.
        v_jecs_rate =      w_prcd_elements-kbetr."( w_konv-kbetr / 10 ).
      ENDIF.

      IF w_prcd_elements-kschl = 'JEAP'. "w_konv-kschl = 'JEAP' .
        v_jeap = v_jeap  + w_prcd_elements-kwert."w_konv-kwert.
        v_jeap_rate =      w_prcd_elements-kbetr."( w_konv-kbetr / 10 ).
      ENDIF.

      IF w_prcd_elements-kschl = 'JA1X'. "w_konv-kschl = 'JA1X' .""AND w_konv-kschl EQ 'ZF23' AND w_konv-kschl EQ 'ZF20'.
        v_ja1x = v_ja1x  + w_prcd_elements-kwert.  "w_konv-kwert.
        v_ja1x_rate =      w_prcd_elements-kbetr. "( w_konv-kbetr / 10 ).
      ENDIF.

      IF w_prcd_elements-kschl = 'JIVP'." w_konv-kschl = 'JIVP' .
        v_jivp = v_jivp  + w_prcd_elements-kwert. "w_konv-kwert.
        v_jivp_rate =      w_prcd_elements-kbetr. "( w_konv-kbetr / 10 ).
      ENDIF.

      IF w_prcd_elements-kschl = 'JIVC'. "w_konv-kschl = 'JIVC' .
        v_jivc = v_jivc   + w_prcd_elements-kwert. "w_konv-kwert.
        v_jivc_rate =       w_prcd_elements-kbetr."( w_konv-kbetr / 10 ).
      ENDIF.
      CLEAR: w_prcd_elements."w_konv.
    ENDLOOP.

    AT LAST .
      v_jexp1 = v_jexp1 * w_header-kurrf.


      v_jecs = v_jecs * w_header-kurrf.


      v_ja1x  = v_ja1x  * w_header-kurrf.


      v_jivp  = v_jivp  * w_header-kurrf.



      v_jivc =  v_jivc * w_header-kurrf.

      v_jeap = v_jeap *  w_header-kurrf.

    ENDAT.
    v5 =   v6  / w_item-fkimg.
    v6 = v6 * w_header-kurrf.
    v5 = v5 * w_header-kurrf.
    w_item-kbetr = v5.
    w_item-kwert = v6 .
    v10 =  v10 + w_item-kwert.

    IF lv_tabix EQ v_lines.
      v9 =  v10.


      IF  w_item-fkart = 'ZF23' OR w_item-fkart = 'ZF21'.
        v7 = v7 + v9.
        v8 = v8 + v7 + v_jivp + v_jivc.
      ELSE.
        v7 = v7  + v9 + v_jexp1 + v_jecs +  v_ja1x + v_jeap.
        v8 = v8 + v7 + v_jivp + v_jivc .
      ENDIF.
    ENDIF.
    APPEND  w_header TO t_header.
    APPEND w_item TO t_item.
    CLEAR : w_header,w_item,v5,v6.
  ENDLOOP.
  lv_tcsamt1 = lv_tcsamt.
  CONDENSE lv_tcsamt1.
ENDFORM.                    " FILL_DATA
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_DATA
*&---------------------------------------------------------------------*
FORM display_data .
*  v_form = 'Z_SD_SSF_TAX_GST'.

*BREAK pmg-bp.
  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname = v_form
    IMPORTING
      fm_name  = v_fmname.

  CALL FUNCTION v_fmname       ""'/1BCDWB/SF00000030'
    EXPORTING
      im_inv_num   = p_vbeln
      v_butxt      = v_butxt
      v_fkimg      = v_fkimg
      v_jexp_rate  = v_jexp_rate
      v_jexp1      = v_jexp1
      v_jecs       = v_jecs
      v_jecs_rate  = v_jecs_rate
      v_ja1x       = v_ja1x
      v_ja1x_rate  = v_ja1x_rate
      v_jivp       = v_jivp
      v_jivc       = v_jivc
      v_jivp_rate  = v_jivp_rate
      v_jivc_rate  = v_jivc_rate
      v7           = v7
      v8           = v8
      v9           = v9
      v_zzfterms   = v_zzfterms
      v_name1      = v_name1
*Insert begin Gurpreet 25.07.2017
      v_name2      = v_name2  "Transporter2 Name
*Insert end Gurpreet 25.07.2017
      v_zvehno     = v_zvehno
      v_zdrum_seal = v_zdrum_seal
      v_zlrnum     = v_zlrnum
*     v_ZZLRDAT    = v_ZZLRDAT
      v_zconno     = v_zconno
      v_zissue     = v_zissue
      v_ztrnam     = v_ztrnam
      v_zzpcopeia  = v_zzpcopeia
      v_docno      = v_docno
      v_jeap       = v_jeap
      v_jeap_rate  = v_jeap_rate
      v_docno1     = v_docno1
      v4           = v4
      v_exdat      = v_exdat
      v_exdat1     = v_exdat1
      v_licnum     = v_licnum
      v_licnum1    = v_licnum1
      v_entrydat   = v_entrydat
      v_head       = v_head
      v_licname    = v_licname
      flag         = flag
      v_taxk4      = v_taxk4      "Insert Gurpreet 25.09.2017
      lv_tcsper1   = lv_tcsper1
      lv_tcsamt1   = lv_tcsamt1
      lv_tcsamt    = lv_tcsamt
*     W_ITEM-RATE  = W_ITEM-RATE
    TABLES
      t_header     = t_header
      t_item       = t_item.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.


ENDFORM.                    " DISPLAY_DATAF
