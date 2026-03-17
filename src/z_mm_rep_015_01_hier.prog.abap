

*&---------------------------------------------------------------------*
*& Report Z_MM_REP_015                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  z_mm_rep_015_01_hier." LINE-SIZE 1023 NO STANDARD PAGE HEADING.


TABLES:mkpf,
       mseg,
       ekko,
       ekbe,
       ekpo,
       rbkp,
       rseg,
       bkpf,
       bseg,
       mara,
       lfa1,
       lfb1,
       j_1iexcdtl,
       komk,
       komp,
       t005,
       makt,
       tcurx,
       j_1igrxref,
       with_item,
       j_1imovend,
       adrc,
       bset.
TYPE-POOLS: slis.
*******************
*****Data declaration
*******************
TYPES: BEGIN OF t_ekko1 ,
        ebeln TYPE ekko-ebeln,
        waers TYPE ekko-waers,
        aedat TYPE ekko-aedat,
        bstyp TYPE ekko-bstyp,
        bsart TYPE ekko-bsart,
        knumv TYPE ekko-knumv,
       END OF t_ekko1.

TYPES: BEGIN OF t_ekbz,
         ebeln    TYPE ekbz-ebeln,
         ebelp    TYPE ekbz-ebelp,
         stunr    TYPE ekbz-stunr,
         zaehk    TYPE ekbz-zaehk,
         vgabe    TYPE ekbz-vgabe,
         gjahr    TYPE ekbz-gjahr,
         belnr    TYPE ekbz-belnr,
         buzei    TYPE ekbz-buzei,
         bewtp    TYPE ekbz-bewtp,
         budat    TYPE ekbz-budat,
         menge    TYPE ekbz-menge,
         dmbtr    TYPE ekbz-dmbtr,
         wrbtr    TYPE ekbz-wrbtr,
         waers    TYPE ekbz-waers,
         shkzg    TYPE ekbz-shkzg,
         kschl    TYPE ekbz-kschl,
       END OF t_ekbz,

       BEGIN OF t_konv,
         knumv    TYPE konv-knumv,
         kposn    TYPE konv-kposn,
         stunr    TYPE konv-stunr,
         zaehk    TYPE konv-zaehk,
         kschl    TYPE konv-kschl,
         kwert    TYPE konv-kwert,
       END OF t_konv,

       BEGIN OF t_cdtl,
         trntyp     TYPE j_1iexcdtl-trntyp,
         docyr      TYPE j_1iexcdtl-docyr,
         docno      TYPE j_1iexcdtl-docno,
         zeile      TYPE j_1iexcdtl-zeile,
         werks      TYPE j_1iexcdtl-werks,
         exnum      TYPE j_1iexcdtl-exnum,
         exdat      TYPE j_1iexcdtl-exdat,
         exyear     TYPE j_1iexcdtl-exyear,
         exgrp      TYPE j_1iexcdtl-exgrp,
         lifnr      TYPE j_1iexcdtl-lifnr,
         lgort      TYPE j_1iexcdtl-lgort,
         matnr      TYPE j_1iexcdtl-matnr,
         menge      TYPE j_1iexcdtl-menge,
         menga      TYPE j_1iexcdtl-menga,
         meins      TYPE j_1iexcdtl-meins,
         excur      TYPE j_1iexcdtl-excur,
         exbas      TYPE j_1iexcdtl-exbas,
         exbed      TYPE j_1iexcdtl-exbed,
         EXAED      TYPE J_1IEXCAED,
         rdoc1      TYPE j_1iexcdtl-rdoc1,
         ryear1     TYPE j_1iexcdtl-ryear1,
         ritem1     TYPE j_1iexcdtl-ritem1,
         rind1      TYPE j_1iexcdtl-rind1,
         rdoc2      TYPE j_1iexcdtl-rdoc2,
         ryear2     TYPE j_1iexcdtl-ryear2,
         ritem2     TYPE j_1iexcdtl-ritem2,
         rind2      TYPE j_1iexcdtl-rind2,
         bedrate    TYPE j_1iexcdtl-bedrate,
         AEDRATE    TYPE J_1IAEDRAT,
         ecs        TYPE j_1iexcdtl-ecs,
         ecsrate    TYPE j_1iexcdtl-ecsrate,
         exaddtax1  TYPE j_1iexcdtl-exaddtax1,
         exaddrate1 TYPE j_1iexcdtl-exaddrate1,
       END OF t_cdtl.

DATA: i_ekko1  TYPE STANDARD TABLE OF t_ekko1,
      i_ekbz   TYPE TABLE OF t_ekbz,
      i_konv   TYPE TABLE OF t_konv,
      i_ekbz1  TYPE TABLE OF t_ekbz,
      i_cdtl   TYPE TABLE OF t_cdtl,
      i_t005u  TYPE TABLE OF t005u,
      w_t005u  TYPE t005u,
      w_cdtl   TYPE t_cdtl,
      w_ekbz   TYPE t_ekbz,
      w_ekbz1  TYPE t_ekbz,
      w_konv   TYPE t_konv,
      wa_ekko1 TYPE t_ekko1.

DATA: BEGIN OF i_rbkp OCCURS 0,
          belnr LIKE rbkp-belnr,
          gjahr LIKE rbkp-gjahr,
          lifnr LIKE rbkp-lifnr,
          budat LIKE rbkp-budat,
          xblnr LIKE rbkp-xblnr,
          bldat LIKE rbkp-bldat,
          waers LIKE rbkp-waers,
          BEZNK LIKE rbkp-BEZNK,
          mwskz1 LIKE rbkp-mwskz1,
          kursf  LIKE rbkp-kursf,
          rmwwr  LIKE rbkp-rmwwr,  " Total amt
          wmwst1 LIKE rbkp-wmwst1, " Excise & Duty
          stblg  LIKE rbkp-stblg,
          stjah  LIKE rbkp-stjah,
          rbstat LIKE rbkp-rbstat,
          awkey  LIKE bkpf-awkey,
      END OF i_rbkp.

DATA: BEGIN OF i_t161t OCCURS 0,
        bsart LIKE t161t-bsart,
        bstyp LIKE t161t-bstyp,
        batxt LIKE t161t-batxt,
      END OF i_t161t.

DATA : BEGIN OF i_t007s OCCURS 0,
       spras LIKE t007s-spras,
       mwskz LIKE t007s-mwskz,
       text1 LIKE t007s-text1,

       END OF i_t007s.

DATA:BEGIN OF drbkp OCCURS 0,
         stblg LIKE rbkp-stblg,
         stjah LIKE rbkp-stjah,
     END OF drbkp.

DATA: BEGIN OF i_makt OCCURS 0,
        matnr TYPE mara-matnr,
        maktx TYPE makt-maktx,
      END OF i_makt.

DATA: BEGIN OF i_mara OCCURS 0,
        matnr TYPE mara-matnr,
        mtart TYPE mara-mtart,
        matkl TYPE mara-matkl,
      END OF i_mara.

DATA: BEGIN OF i_mbew OCCURS 0,
        matnr TYPE matnr,
        BWKEY TYPE BWKEY,
        BKLAS TYPE BKLAS,
      END OF i_mbew.

DATA: BEGIN OF i_T030 OCCURS 0,
        KTOPL TYPE KTOPL,
        KTOSL TYPE KTOSL,
        BKLAS TYPE BKLAS,
        KONTS TYPE SAKNR,
      END OF i_T030.

DATA: BEGIN OF i_skat OCCURS 0,
      spras TYPE spras,
      saknr TYPE saknr,
      txt20 TYPE txt20,
      END OF i_skat.

DATA: BEGIN OF i_t134t OCCURS 0,
        mtart TYPE t134t-mtart,
        mtbez TYPE t134t-mtbez,
      END OF i_t134t.

DATA: BEGIN OF i_t023t OCCURS 0,
        matkl TYPE t023t-matkl,
        wgbez TYPE t023t-wgbez,
      END OF i_t023t.

DATA: BEGIN OF i_bkpf1 OCCURS 0,
       bukrs TYPE bkpf-bukrs,
       belnr TYPE bkpf-belnr,
       gjahr TYPE bkpf-gjahr,
       blart TYPE bkpf-blart,
       awtyp TYPE bkpf-awtyp,
       awkey TYPE bkpf-awkey,
      END OF i_bkpf1.

DATA: BEGIN OF i_bkpf2 OCCURS 0,
       bukrs TYPE bkpf-bukrs,
       belnr TYPE bkpf-belnr,
       gjahr TYPE bkpf-gjahr,
       blart TYPE bkpf-blart,
       awtyp TYPE bkpf-awtyp,
       awkey TYPE bkpf-awkey,
      END OF i_bkpf2.

DATA: BEGIN OF i_bseg OCCURS 0,
       bukrs TYPE bseg-bukrs,
       belnr TYPE bseg-belnr,
       gjahr TYPE bseg-gjahr,
       buzei TYPE bseg-buzei,
       bschl TYPE bseg-bschl,
       saknr TYPE bseg-saknr,
       hkont TYPE bseg-hkont,
       shkzg TYPE bseg-shkzg,
       dmbtr TYPE bseg-dmbtr,
      END OF i_bseg.

DATA: BEGIN OF i_rseg OCCURS 0,
         belnr  TYPE rseg-belnr,
         gjahr  TYPE rseg-gjahr,
         ebeln  TYPE rseg-ebeln,
         shkzg  TYPE rseg-shkzg,
      END OF i_rseg.

DATA: BEGIN OF i_mkpf OCCURS 0,
        mblnr TYPE mkpf-mblnr,
        mjahr TYPE mkpf-mjahr,
        budat TYPE mkpf-budat,
        zeile TYPE mseg-zeile,
        lfbja TYPE mseg-lfbja,
        lfbnr TYPE mseg-lfbnr,
        lfpos TYPE mseg-lfpos,
        SAKTO TYPE SAKNR,
        awkey TYPE bkpf-awkey,
      END OF i_mkpf.

DATA: BEGIN OF i_zmigohd OCCURS 0,
        mblnr TYPE zmigohd-mblnr,
        zrgdate1 TYPE zmigohd-zrgdate1,
        zrgsino TYPE zmigohd-zrgsino,
      END OF i_zmigohd.

DATA: BEGIN OF irseg OCCURS 0,
          belnr LIKE rseg-belnr,
          gjahr LIKE rseg-gjahr,
          buzei LIKE rseg-buzei,
          ebeln LIKE rseg-ebeln,
          ebelp LIKE rseg-ebelp,
          matnr LIKE rseg-matnr,
          BWKEY LIKE rseg-BWKEY,
          lfbnr LIKE rseg-lfbnr,
          lfgja LIKE rseg-lfgja,
          lfpos LIKE rseg-lfpos,
          werks LIKE rseg-werks,
          mwskz LIKE rseg-mwskz,
          bpmng LIKE rseg-bpmng,
          meins LIKE rseg-meins,
          menge LIKE rseg-menge,
          wrbtr LIKE rseg-wrbtr,
          kschl LIKE rseg-kschl,
          shkzg LIKE rseg-shkzg, "added by hari
          BNKAN LIKE rseg-BNKAN,
          maktx LIKE makt-maktx,
      END OF irseg.

DATA: BEGIN OF itab OCCURS 0 ,
          saknr   LIKE bseg-hkont,
          belnr   LIKE rbkp-belnr,
          gjahr   LIKE rbkp-gjahr,
          buzei   LIKE rseg-buzei,
          lifnr   LIKE rbkp-lifnr,
          name1   LIKE lfa1-name1,
          j_1ivtyp LIKE j_1imovend-j_1ivtyp, "Added on 24/06 by Teja
          v_type  TYPE string, "Added on 24/06 by Teja
          street  LIKE adrc-street,
          street1 LIKE adrc-str_suppl3,
          street2 LIKE adrc-str_suppl3,
          city1   LIKE adrc-city1,
          city2   LIKE adrc-city2,
          region  LIKE t005u-bezei,  "adrc-region,
          tel_number  LIKE adrc-tel_number, "Added on 24/06 by Teja
          smtp_addr   LIKE adr6-smtp_addr,
          budat   LIKE rbkp-budat,
          xblnr   LIKE rbkp-xblnr,
          bldat   LIKE rbkp-bldat,
          waers   LIKE rbkp-waers,
          mwskz1  LIKE rbkp-mwskz1,
          kursf   LIKE rbkp-kursf,
          rmwwr   LIKE rbkp-rmwwr,  " Total amt
          BEZNK   LIKE rbkp-BEZNK,
          accdoc  LIKE bkpf-belnr,
          blart   LIKE bkpf-blart,
          ebeln   LIKE rseg-ebeln,
          ebelp   LIKE rseg-ebelp,
          aedat   LIKE ekko-aedat, "Added on 24/06 by Teja
          bsart   LIKE ekko-bsart, "Added on 24/06 by Teja
          batxt   LIKE t161t-batxt, "Added on 24/06 by Teja
          matnr   LIKE rseg-matnr,
          maktx   LIKE makt-maktx,
          mtart   LIKE mara-mtart, "Added on 24/06 by Teja
          mtbez   LIKE t134t-mtbez, "Added on 24/06 by Teja
          matkl   LIKE mara-matkl, "Added on 24/06 by Teja
          wgbez   LIKE t023t-wgbez, "Added on 24/06 by Teja
          j_1ilstno LIKE j_1imovend-j_1ilstno,
          j_1icstno LIKE j_1imovend-j_1icstno,
          j_1ipanno LIKE j_1imovend-j_1ipanno,
          tinno   LIKE lfa1-stcd2,
          banfn   LIKE eban-banfn, "Added on 24/06 by Teja
          frgdt   LIKE eban-frgdt, "Added on 24/06 by Teja
          zrgsino LIKE zmigohd-zrgsino, "Added on 24/06 by Teja
          zrgdate1 LIKE zmigohd-zrgdate1, "Added on 24/06 by Teja
          shkzg   LIKE rseg-shkzg,
          lfbnr   LIKE rseg-lfbnr,
          lfgja   LIKE rseg-lfgja,
          lfpos   LIKE rseg-lfpos,
          budat2  LIKE mkpf-budat, "Added on 24/06 by Teja
          kostl1  LIKE ekkn-kostl,
          kostl2  LIKE ekkn-aufnr,
          werks   LIKE rseg-werks,
          bpmng   LIKE rseg-bpmng,
          meins   LIKE rseg-meins,
          netpr   LIKE ekpo-netpr,
          menge   LIKE rseg-menge,
          wrbtr   LIKE rseg-wrbtr,
          exduty  LIKE bseg-wrbtr,
          tax_amt LIKE rseg-wrbtr,
          per     TYPE char15, "bset-kbetr,
          kschl   LIKE konv-kschl,
          vatded  LIKE komv-kwert,
          vatnd   LIKE komv-kwert,
          cst     LIKE komv-kwert,
          stax    LIKE komv-kwert,
          sltax   LIKE bseg-wrbtr,
          ftqty   LIKE rseg-menge,
          ftunit  LIKE rseg-meins,
          freight LIKE rseg-wrbtr,
          ins     LIKE rseg-wrbtr,
          inqty   LIKE rseg-menge,
          inunit  LIKE rseg-meins,
          oct     LIKE rseg-wrbtr,
          ocqty   LIKE rseg-menge,
          ocunit  LIKE rseg-meins,
          othrs   LIKE rseg-wrbtr,
          otqty   LIKE rseg-menge,
          otunit  LIKE rseg-meins,
          misc    LIKE rseg-wrbtr,
          glamt   LIKE rseg-wrbtr,
          matamt  LIKE rseg-wrbtr,
          tot     LIKE rseg-wrbtr,
          net     LIKE rseg-wrbtr,
          tds     LIKE with_item-wt_qbshh,
          wct     LIKE with_item-wt_qbshh,
          act     LIKE rseg-wrbtr,
          vari    LIKE rseg-wrbtr,
          text1   LIKE t007s-text1,
          belnr1  LIKE rbkp-belnr, "Added on 24/06 by Teja
          budat1  LIKE rbkp-budat, "Added on 24/06 by Teja
          wrbtr1  LIKE rseg-wrbtr, "Added on 24/06 by Teja
          rmwwr1  LIKE rbkp-rmwwr, "Added on 24/06 by Teja
          akont   LIKE lfb1-akont, "Added on 24/06 by Teja
          sname   LIKE skat-txt20, "Added on 24/06 by Teja
          hkont   LIKE bseg-hkont, "Added on 24/06 by Teja
          cname   LIKE skat-txt20, "Added on 24/06 by Teja
          bed     TYPE char10,     "Added on 24/06 by Teja
          bed_v   LIKE bseg-wrbtr, "Added on 24/06 by Teja
          aed     TYPE char10,
          aed_v   LIKE bseg-wrbtr,
          edcess  TYPE char10,     "Added on 24/06 by Teja
          edcess_v LIKE bseg-wrbtr, "Added on 24/06 by Teja
          hscess  TYPE char10,      "Added on 24/06 by Teja
          hscess_v LIKE bseg-wrbtr, "Added on 24/06 by Teja
      END OF itab,

         BEGIN OF itab1 OCCURS 0 ,
          saknr   LIKE bseg-hkont,
          belnr   LIKE rbkp-belnr,
          gjahr   LIKE rbkp-gjahr,
          lifnr   LIKE rbkp-lifnr,
          name1   LIKE lfa1-name1,
          j_1ivtyp LIKE j_1imovend-j_1ivtyp, "Added on 24/06 by Teja
          v_type  TYPE string, "Added on 24/06 by Teja
          street  LIKE adrc-street,
          street1 LIKE adrc-str_suppl3,
          street2 LIKE adrc-str_suppl3,
          city1   LIKE adrc-city1,
          city2   LIKE adrc-city2,
          region  LIKE t005u-bezei,  "adrc-region,
          tel_number  LIKE adrc-tel_number, "Added on 24/06 by Teja
          smtp_addr   LIKE adr6-smtp_addr,
          budat   LIKE rbkp-budat,
          xblnr   LIKE rbkp-xblnr,
          bldat   LIKE rbkp-bldat,
          waers   LIKE rbkp-waers,
          mwskz1  LIKE rbkp-mwskz1,
          kursf   LIKE rbkp-kursf,
          rmwwr   LIKE rbkp-rmwwr,  " Total amt
          BEZNK   LIKE rbkp-BEZNK,
          accdoc  LIKE bkpf-belnr,
          blart   LIKE bkpf-blart,
          ebeln   LIKE rseg-ebeln,
          ebelp   LIKE rseg-ebelp,
          aedat   LIKE ekko-aedat, "Added on 24/06 by Teja
          bsart   LIKE ekko-bsart, "Added on 24/06 by Teja
          batxt   LIKE t161t-batxt, "Added on 24/06 by Teja
          matnr   LIKE rseg-matnr,
          maktx   LIKE makt-maktx,
          mtart   LIKE mara-mtart, "Added on 24/06 by Teja
          mtbez   LIKE t134t-mtbez, "Added on 24/06 by Teja
          matkl   LIKE mara-matkl, "Added on 24/06 by Teja
          wgbez   LIKE t023t-wgbez, "Added on 24/06 by Teja
          j_1ilstno LIKE j_1imovend-j_1ilstno,
          j_1icstno LIKE j_1imovend-j_1icstno,
          j_1ipanno LIKE j_1imovend-j_1ipanno,
          tinno   LIKE lfa1-stcd2,
          banfn   LIKE eban-banfn, "Added on 24/06 by Teja
          frgdt   LIKE eban-frgdt, "Added on 24/06 by Teja
          zrgsino LIKE zmigohd-zrgsino, "Added on 24/06 by Teja
          zrgdate1 LIKE zmigohd-zrgdate1, "Added on 24/06 by Teja
          shkzg   LIKE rseg-shkzg,
          lfbnr   LIKE rseg-lfbnr,
          lfgja   LIKE rseg-lfgja,
          lfpos   LIKE rseg-lfpos,
          budat2  LIKE mkpf-budat, "Added on 24/06 by Teja
          kostl1  LIKE ekkn-kostl,
          kostl2  LIKE ekkn-aufnr,
          werks   LIKE rseg-werks,
          bpmng   LIKE rseg-bpmng,
          meins   LIKE rseg-meins,
          netpr   LIKE ekpo-netpr,
          menge   LIKE rseg-menge,
          wrbtr   LIKE rseg-wrbtr,
          exduty  LIKE bseg-wrbtr,
          tax_amt LIKE rseg-wrbtr,
          per     TYPE char15, "bset-kbetr,
          kschl   LIKE konv-kschl,
          vatded  LIKE komv-kwert,
          vatnd   LIKE komv-kwert,
          cst     LIKE komv-kwert,
          stax    LIKE komv-kwert,
          sltax   LIKE bseg-wrbtr,
          ftqty   LIKE rseg-menge,
          ftunit  LIKE rseg-meins,
          freight LIKE rseg-wrbtr,
          ins     LIKE rseg-wrbtr,
          inqty   LIKE rseg-menge,
          inunit  LIKE rseg-meins,
          oct     LIKE rseg-wrbtr,
          ocqty   LIKE rseg-menge,
          ocunit  LIKE rseg-meins,
          othrs   LIKE rseg-wrbtr,
          otqty   LIKE rseg-menge,
          otunit  LIKE rseg-meins,
          misc    LIKE rseg-wrbtr,
          glamt   LIKE rseg-wrbtr,
          matamt  LIKE rseg-wrbtr,
          tot     LIKE rseg-wrbtr,
          net     LIKE rseg-wrbtr,
          tds     LIKE with_item-wt_qbshh,
          wct     LIKE with_item-wt_qbshh,
          act     LIKE rseg-wrbtr,
          vari    LIKE rseg-wrbtr,
          text1   LIKE t007s-text1,
          belnr1  LIKE rbkp-belnr, "Added on 24/06 by Teja
          budat1  LIKE rbkp-budat, "Added on 24/06 by Teja
          wrbtr1  LIKE rseg-wrbtr, "Added on 24/06 by Teja
          rmwwr1  LIKE rbkp-rmwwr, "Added on 24/06 by Teja
          akont   LIKE lfb1-akont, "Added on 24/06 by Teja
          sname   LIKE skat-txt20, "Added on 24/06 by Teja
          hkont   LIKE bseg-hkont, "Added on 24/06 by Teja
          cname   LIKE skat-txt20, "Added on 24/06 by Teja
          bed     TYPE char10,     "Added on 24/06 by Teja
          bed_v   LIKE bseg-wrbtr, "Added on 24/06 by Teja
          aed     TYPE char10,
          aed_v   LIKE bseg-wrbtr,
          edcess  TYPE char10,     "Added on 24/06 by Teja
          edcess_v LIKE bseg-wrbtr, "Added on 24/06 by Teja
          hscess  TYPE char10,      "Added on 24/06 by Teja
          hscess_v LIKE bseg-wrbtr, "Added on 24/06 by Teja
      END OF itab1.

DATA:BEGIN OF ftab OCCURS 0,
         belnr LIKE rbkp-belnr,
          gjahr LIKE rbkp-gjahr,
          lifnr LIKE rbkp-lifnr,
          name1 LIKE lfa1-name1,
          street LIKE adrc-street,
          street1 LIKE adrc-str_suppl3,
          street2 LIKE adrc-str_suppl3,
          city1   LIKE adrc-city1,
          city2 LIKE   adrc-city2,
          region LIKE  adrc-region,
          budat LIKE rbkp-budat,
          xblnr LIKE rbkp-xblnr,
          bldat LIKE rbkp-bldat,
          waers LIKE rbkp-waers,
          mwskz1 LIKE rbkp-mwskz1,
          kursf LIKE rbkp-kursf,
          rmwwr LIKE rbkp-rmwwr,  " Total amt
          BEZNK LIKE rbkp-BEZNK,
          accdoc LIKE bkpf-belnr,
          ebeln LIKE rseg-ebeln,
          ebelp LIKE rseg-ebelp,
          matnr LIKE rseg-matnr,
          maktx LIKE makt-maktx,
          lfbnr LIKE rseg-lfbnr,
          lfgja LIKE rseg-lfgja,
          lfpos LIKE rseg-lfpos,
          werks LIKE rseg-werks,
          bpmng LIKE rseg-bpmng,
          meins LIKE rseg-meins,
          menge LIKE rseg-menge,
          wrbtr LIKE rseg-wrbtr,
          iwrbtr LIKE bseg-dmbtr,
          ftqty LIKE rseg-menge,
          ftunit LIKE rseg-meins,
          freight LIKE rseg-wrbtr,
          ifreight LIKE bseg-dmbtr,
          cqty LIKE rseg-menge,
          cunit LIKE rseg-meins,
          cvd LIKE rseg-wrbtr,
          icvd LIKE bseg-dmbtr,
          ins LIKE rseg-wrbtr ,
          iins LIKE bseg-dmbtr,
          inqty LIKE rseg-menge,
          inunit LIKE rseg-meins,
          othrs LIKE rseg-wrbtr,
          iothrs LIKE bseg-dmbtr,
          otqty LIKE rseg-menge,
          otunit LIKE rseg-meins,
          tot LIKE rseg-wrbtr,
          itot LIKE bseg-dmbtr,
          net LIKE bseg-dmbtr,
          tds LIKE with_item-wt_qbshh,      "TDS
          act LIKE bseg-dmbtr,
          dact LIKE bseg-wrbtr,
          vari LIKE bseg-dmbtr,
          text1 LIKE t007s-text1,
      END OF ftab.

DATA: fcat TYPE TABLE OF slis_fieldcat_alv WITH NON-UNIQUE DEFAULT KEY
      WITH HEADER LINE INITIAL SIZE 0,

      fs_layo TYPE slis_layout_alv,

      fevents TYPE TABLE OF slis_alv_event WITH NON-UNIQUE DEFAULT KEY
      WITH HEADER LINE INITIAL SIZE 0,

      fheader TYPE TABLE OF slis_listheader WITH NON-UNIQUE DEFAULT KEY
      WITH HEADER LINE INITIAL SIZE 0,

      fexclude TYPE TABLE OF slis_extab WITH NON-UNIQUE DEFAULT KEY
      WITH HEADER LINE INITIAL SIZE 0,

      w_keyinfo TYPE slis_keyinfo_alv.

DATA: i_komv      TYPE STANDARD TABLE OF komv WITH HEADER LINE.
DATA: i_with_item TYPE STANDARD TABLE OF with_item WITH HEADER LINE.
DATA : wa_rseg    LIKE LINE OF irseg.
DATA : it_rseg    LIKE TABLE OF irseg.
DATA : i_irseg    LIKE TABLE OF irseg.
DATA : it_bseg    LIKE TABLE OF i_bseg.
DATA : wa_bseg    LIKE LINE  OF it_bseg.
DATA : i_rbco     TYPE TABLE OF rbco.
DATA : w_rbco     TYPE rbco.
DATA : i_rbma     TYPE TABLE OF rbma.
DATA : w_rbma     TYPE rbma.
DATA : i_lfa1     TYPE TABLE OF lfa1.
DATA : w_lfa1     TYPE lfa1.
DATA : i_adrc     TYPE TABLE OF adrc.
DATA : w_adrc     TYPE adrc.
DATA : i_adr6     TYPE TABLE OF adr6.
DATA : w_adr6     TYPE adr6.
DATA : i_movend   TYPE TABLE OF j_1imovend.
DATA : w_movend   TYPE j_1imovend.
DATA : v_buzei    TYPE i,
       v_belnr    TYPE rbkp-belnr,
       v_gjahr    TYPE rbkp-gjahr,
       v_ebeln    TYPE rseg-ebeln,
       v_ebelp    TYPE rseg-ebelp,
       v_index    TYPE sy-tabix,
       v_bedaed   LIKE bseg-wrbtr,"added issue 2013007263
       v_wrbtr    TYPE rseg-wrbtr,
       v_freight  TYPE rseg-wrbtr,
       v_others   TYPE rseg-wrbtr,
       v_fre      TYPE c,
       v_oth      TYPE c,
       var        TYPE i.


DATA: i_bset TYPE TABLE OF bset WITH HEADER LINE.
DATA: ibset  TYPE TABLE OF bset WITH HEADER LINE.
DATA: i_essr TYPE TABLE OF essr WITH HEADER LINE.
DATA:l_act      LIKE bseg-dmbtr,
      atk       LIKE bkpf-awkey,
      agk       LIKE bkpf-awkey,
      t_exduty  LIKE bseg-wrbtr,
      l_wrbtr   LIKE bseg-dmbtr,
      l_cvd     LIKE bseg-dmbtr,
      l_freight LIKE bseg-dmbtr,
      l_ins     LIKE bseg-dmbtr,
      l_othrs   LIKE bseg-dmbtr,
      rptname   LIKE sy-repid,
      w_acc     LIKE bkpf-awkey,
      w_shift   TYPE i,
      g_shift   TYPE i,
      w_awkey   LIKE bkpf-awkey,
      w_exduty  LIKE bseg-wrbtr,
      w_sltax   LIKE bseg-wrbtr,
      w_belnr   LIKE rbkp-belnr,
      w_gjahr   LIKE rbkp-gjahr,
      w_lifnr   LIKE rbkp-lifnr,
      w_budat   LIKE rbkp-budat,
      w_xblnr   LIKE rbkp-xblnr,
      w_bldat   LIKE rbkp-bldat,
      w_waers   LIKE rbkp-waers,
      w_mwskz1  LIKE rbkp-mwskz1,
      w_kursf   LIKE rbkp-kursf,
      w_rmwwr   LIKE rbkp-rmwwr,
      w_ebeln   LIKE ekko-ebeln,
      v_banfn   TYPE eban-banfn,
      v_knttp   TYPE ekpo-knttp,
      v_kostl   TYPE kostl,
      v_aufnr   TYPE aufnr,
      v_netpr   TYPE BPREI,
      v_frgdt   TYPE eban-frgdt,
      v_txt20   TYPE skat-txt20,
      nt1       TYPE i,
      v_date(2),
      v_month(2),
      v_year(4),
      v_date1(2),
      v_month1(2),
      v_year1(4),
      v_date2(2),
      v_month2(2),
      v_year2(4),
      v_date3(10),
      v_date4(10),
      v_bukrs TYPE bkpf-bukrs.

SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE tt.

SELECT-OPTIONS: bukrs FOR rbkp-bukrs NO-EXTENSION
                                     NO INTERVALS
                                     OBLIGATORY
                                     DEFAULT '1000',
                bldat FOR rbkp-bldat,
                budat FOR bkpf-budat,
                lifnr FOR bseg-lifnr,
                matnr FOR mara-matnr,
                mtart FOR mara-mtart,
                matkl FOR mara-matkl,
                werks FOR bseg-werks.
SELECTION-SCREEN END OF BLOCK blk.


SELECTION-SCREEN BEGIN OF BLOCK blk1 WITH FRAME TITLE tt1.
PARAMETERS:r1 RADIOBUTTON GROUP rad0 USER-COMMAND rad DEFAULT 'X',
           r3 RADIOBUTTON GROUP rad0,
           r2 RADIOBUTTON GROUP rad0.
*           r4 RADIOBUTTON GROUP rad0.
SELECTION-SCREEN END OF BLOCK blk1.

AT SELECTION-SCREEN OUTPUT.
  IF r1 IS NOT INITIAL.
   LOOP AT SCREEN.
     IF screen-name EQ 'MATNR-LOW'                 OR
        screen-name EQ 'MATNR-HIGH'                OR
        screen-name EQ '%_MATNR_%_APP_%-TEXT'      OR
        screen-name EQ '%_MATNR_%_APP_%-TO_TEXT'   OR
        screen-name EQ '%_MATNR_%_APP_%-VALU_PUSH' OR
        screen-name EQ 'MATKL-LOW'                 OR
        screen-name EQ 'MATKL-HIGH'                OR
        screen-name EQ '%_MATKL_%_APP_%-TEXT'      OR
        screen-name EQ '%_MATKL_%_APP_%-TO_TEXT'   OR
        screen-name EQ '%_MATKL_%_APP_%-VALU_PUSH' OR
        screen-name EQ 'MTART-LOW'                 OR
        screen-name EQ 'MTART-HIGH'                OR
        screen-name EQ '%_MTART_%_APP_%-TEXT'      OR
        screen-name EQ '%_MTART_%_APP_%-TO_TEXT'   OR
        screen-name EQ '%_MTART_%_APP_%-VALU_PUSH'.
       screen-active    = 0.
       screen-invisible = 1.
       screen-input     = 0.
       screen-output    = 0.
       MODIFY SCREEN.
     ELSEIF screen-name EQ 'BUKRS-LOW' OR
            screen-name EQ '%_BUKRS_%_APP_%-TEXT'.
      screen-active    = 0.
      screen-invisible = 1.
      screen-input     = 0.
      screen-output    = 0.
      MODIFY SCREEN.
    ENDIF.
   ENDLOOP.
  ELSE.
   LOOP AT SCREEN.
     IF screen-name EQ 'BUKRS-LOW' OR
        screen-name EQ '%_BUKRS_%_APP_%-TEXT'.
      screen-active    = 0.
      screen-invisible = 1.
      screen-input     = 0.
      screen-output    = 0.
      MODIFY SCREEN.
    ENDIF.
   ENDLOOP.
  ENDIF.


INITIALIZATION.
  tt = 'Selection Block'.
  tt1 = 'Select Option'.
  IF r1 IS NOT INITIAL.
    LOOP AT SCREEN.
      IF screen-name EQ 'MATNR-LOW'                 OR
         screen-name EQ 'MATNR-HIGH'                OR
         screen-name EQ '%_MATNR_%_APP_%-TEXT'      OR
         screen-name EQ '%_MATNR_%_APP_%-TO_TEXT'   OR
         screen-name EQ '%_MATNR_%_APP_%-VALU_PUSH' OR
         screen-name EQ 'MATKL-LOW'                 OR
         screen-name EQ 'MATKL-HIGH'                OR
         screen-name EQ '%_MATKL_%_APP_%-TEXT'      OR
         screen-name EQ '%_MATKL_%_APP_%-TO_TEXT'   OR
         screen-name EQ '%_MATKL_%_APP_%-VALU_PUSH' OR
         screen-name EQ 'MTART-LOW'                 OR
         screen-name EQ 'MTART-HIGH'                OR
         screen-name EQ '%_MTART_%_APP_%-TEXT'      OR
         screen-name EQ '%_MTART_%_APP_%-TO_TEXT'   OR
         screen-name EQ '%_MTART_%_APP_%-VALU_PUSH'.
        screen-active    = 0.
        screen-invisible = 1.
        screen-input     = 0.
        screen-output    = 0.
        MODIFY SCREEN.
      ELSEIF screen-name EQ 'BUKRS-LOW' OR
             screen-name EQ '%_BUKRS_%_APP_%-TEXT'.
        screen-active    = 0.
        screen-invisible = 1.
        screen-input     = 0.
        screen-output    = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ELSE.
   LOOP AT SCREEN.
     IF screen-name EQ 'BUKRS-LOW' OR
        screen-name EQ '%_BUKRS_%_APP_%-TEXT'.
      screen-active    = 0.
      screen-invisible = 1.
      screen-input     = 0.
      screen-output    = 0.
      MODIFY SCREEN.
    ENDIF.
   ENDLOOP.
  ENDIF.

START-OF-SELECTION.

INCLUDE ZMRPURTOPH.
*  INCLUDE zmrpurtop.

  DATA: v_butxt TYPE t001-butxt,
        v_waers TYPE t001-waers,
        v_land1 TYPE t001-land1.
  SELECT SINGLE butxt
                land1
                waers
           FROM t001
           INTO (v_butxt,v_land1,v_waers)
          WHERE bukrs EQ bukrs-low.

  rptname = sy-repid. "'ZMM_PR'.

  IF r1 IS NOT INITIAL.
    CLEAR : matnr[],
            mtart[],
            matkl[].
  ENDIF.

  SELECT *
    FROM t005u
    INTO TABLE i_t005u
   WHERE spras EQ sy-langu.

******************8added
*SELECT matnr
*       mtart
*       FROM mara
*       INTO TABLE i_mara
*       WHERE mtart in mtart.
***********************
  SELECT  belnr
          gjahr
          lifnr
          budat
          xblnr
          bldat
          waers
          BEZNK
          mwskz1
          kursf
          rmwwr
          wmwst1
          stblg
          stjah
          rbstat
          FROM rbkp
          INTO TABLE i_rbkp
          WHERE bldat IN bldat
           AND  budat IN budat
           AND  BUKRS EQ bukrs-low
          AND   lifnr IN lifnr.

  DELETE i_rbkp WHERE stblg IS NOT INITIAL.

  DELETE i_rbkp WHERE rbstat NE '5'.

  IF NOT i_rbkp[] IS INITIAL.
  SELECT  belnr
          gjahr
          buzei
          ebeln
          ebelp
          matnr
          BWKEY
          lfbnr
          lfgja
          lfpos
          werks
          mwskz
          bpmng
          bprme
          menge
          wrbtr
          kschl
          shkzg
          BNKAN
        FROM rseg
        INTO TABLE irseg
        FOR ALL ENTRIES IN i_rbkp
        WHERE belnr = i_rbkp-belnr
          AND gjahr = i_rbkp-gjahr
          AND matnr IN matnr
          AND werks IN werks.

  IF NOT irseg[] IS INITIAL.
*  SELECT mblnr
*         zrgdate1
*         zrgsino
*    FROM zmigohd
*    INTO TABLE i_zmigohd
*    FOR ALL ENTRIES IN irseg
*    WHERE mblnr = irseg-lfbnr
*    AND   mjahr = irseg-lfgja.

**  for getting material description
  SELECT matnr
         maktx
         FROM  makt
         INTO TABLE i_makt
         FOR ALL ENTRIES IN irseg
         WHERE matnr EQ irseg-matnr.

  SELECT *
    FROM lfa1
    INTO TABLE i_lfa1
     FOR ALL ENTRIES IN i_rbkp
   WHERE lifnr EQ i_rbkp-lifnr.

  IF NOT i_lfa1[] IS INITIAL.
    SELECT *
      FROM adrc
      INTO TABLE i_adrc
       FOR ALL ENTRIES IN i_lfa1
     WHERE addrnumber EQ i_lfa1-adrnr.

    SELECT *
      FROM adr6
      INTO TABLE i_adr6
       FOR ALL ENTRIES IN i_lfa1
     WHERE addrnumber EQ i_lfa1-adrnr.
  ENDIF.

  SELECT *
   FROM j_1imovend
   INTO TABLE i_movend
    FOR ALL ENTRIES IN i_rbkp
  WHERE lifnr EQ i_rbkp-lifnr.

**** Getting Valuation class
*  SELECT matnr
*         bwkey
*         BKLAS
*         FROM  mbew
*         INTO TABLE i_mbew
*         FOR ALL ENTRIES IN irseg
*         WHERE matnr EQ irseg-matnr
*         and   bwkey eq irseg-bwkey.
*
* if i_mbew[] is NOT INITIAL.
*  SELECT KTOPL
*         KTOSL
*         BKLAS
*         KONTS
*         FROM T030
*         INTO TABLE i_T030
*         FOR ALL ENTRIES IN i_mbew
*         WHERE KTOSL eq 'BSX'
*         AND   ktopl eq '1000'
*         and   BKLAS eq i_mbew-BKLAS.
*
*  if i_t030[] is NOT INITIAL.
*  SELECT spras
*         saknr
*         txt20
*    FROM skat
*    INTO TABLE i_skat
*    FOR ALL ENTRIES IN i_t030
*    WHERE spras = 'E'
*    and   saknr = i_t030-KONTS.
*  endif.
*  endif.

******    Added on 26/04 by Teja
  SELECT matnr
         mtart
         matkl
    FROM mara
    INTO TABLE i_mara
    FOR ALL ENTRIES IN irseg
    WHERE matnr EQ irseg-matnr.

  IF i_mara[] IS NOT INITIAL.
    SELECT mtart
           mtbez
      FROM t134t
      INTO TABLE i_t134t
      FOR ALL ENTRIES IN i_mara
      WHERE spras = 'E'
      AND   mtart = i_mara-mtart.

    SELECT matkl
           wgbez
      FROM t023t
      INTO TABLE i_t023t
      FOR ALL ENTRIES IN i_mara
      WHERE spras = 'E'
      AND   matkl = i_mara-matkl.
  ENDIF.

  SELECT a~mblnr
         a~mjahr
         budat
        b~zeile
        b~lfbja
        b~lfbnr
        b~lfpos
        SAKto
    FROM mkpf as a INNER JOIN mseg AS b
    on a~mblnr = b~mblnr
    INTO TABLE i_mkpf
    FOR ALL ENTRIES IN irseg
    WHERE a~mblnr = irseg-lfbnr.
******    End

  i_irseg[] = irseg[].

  DELETE i_irseg WHERE lfbnr IS INITIAL.

*  DELETE i_irseg WHERE lfpos IS NOT INITIAL.

  IF NOT i_irseg[] IS INITIAL.
    SELECT *
      FROM essr
      INTO TABLE i_essr
       FOR ALL ENTRIES IN i_irseg
     WHERE lblni EQ i_irseg-lfbnr.
  ENDIF.

  IF NOT i_essr[] IS INITIAL.
    SELECT a~mblnr
           a~mjahr
           budat
           b~zeile
           b~lfbja
           b~lfbnr
           b~lfpos
           SAKto
      FROM mkpf as a INNER JOIN mseg AS b
        on a~mblnr = b~mblnr
 APPENDING TABLE i_mkpf
       FOR ALL ENTRIES IN i_essr
     WHERE b~lfbnr = i_essr-lblni.
  ENDIF.

  SORT i_mkpf BY mblnr mjahr zeile.

  DELETE ADJACENT DUPLICATES FROM i_mkpf COMPARING mblnr mjahr zeile.

  LOOP AT i_mkpf.
    CONCATENATE i_mkpf-mblnr i_mkpf-mjahr INTO i_mkpf-awkey.
    MODIFY i_mkpf TRANSPORTING awkey WHERE mblnr EQ i_mkpf-mblnr
                                      AND  mjahr EQ i_mkpf-mjahr.
  ENDLOOP.

  IF NOT i_mkpf[] IS INITIAL.
    SELECT bukrs
           belnr
           gjahr
           blart
           awtyp
           awkey
      FROM bkpf
      INTO TABLE i_bkpf1
       FOR ALL ENTRIES IN i_mkpf
     WHERE awtyp EQ 'MKPF'
      AND  awkey EQ i_mkpf-awkey.

    IF NOT i_bkpf1[] IS INITIAL.
      SELECT bukrs
             belnr
             gjahr
             buzei
             bschl
             saknr
             hkont
             shkzg
             dmbtr
        FROM bseg
        INTO TABLE i_bseg
         FOR ALL ENTRIES IN i_bkpf1
       WHERE bukrs EQ i_bkpf1-bukrs
        AND  belnr EQ i_bkpf1-belnr
        AND  gjahr EQ i_bkpf1-gjahr.

      DELETE i_bseg WHERE bschl NE '81'
                     AND  bschl NE '89'
                     AND  bschl NE '70'.
    ENDIF.
  ENDIF.

  SORT irseg BY belnr gjahr buzei.
  LOOP AT irseg INTO wa_rseg.
    AT NEW belnr.
      v_buzei = '1'.
    ENDAT .
    wa_rseg-buzei = v_buzei.
    MODIFY irseg FROM wa_rseg INDEX sy-tabix TRANSPORTING buzei .
    v_buzei = wa_rseg-buzei + 1.
  ENDLOOP.

  SELECT spras
         mwskz
         text1
         FROM t007s
         INTO TABLE i_t007s
         FOR ALL ENTRIES IN irseg
         WHERE mwskz = irseg-mwskz
           AND spras = 'EN'.



***when Radibutton 1 is selected
    IF r1 = 'X' or r3 = 'X'.
      it_rseg[] = irseg[].

      DELETE it_rseg WHERE lfbnr IS INITIAL.

      SORT it_rseg BY lfbnr lfgja lfpos.

      DELETE ADJACENT DUPLICATES FROM it_rseg COMPARING lfbnr
                                                        lfgja
                                                        lfpos.

      IF NOT i_mkpf[] IS INITIAL.
        SELECT trntyp
               docyr
               docno
               zeile
               werks
               exnum
               exdat
               exyear
               exgrp
               lifnr
               lgort
               matnr
               menge
               menga
               meins
               excur
               exbas
               exbed
               EXAED
               rdoc1
               ryear1
               ritem1
               rind1
               rdoc2
               ryear2
               ritem2
               rind2
               bedrate
               AEDRATE
               ecs
               ecsrate
               exaddtax1
               exaddrate1
          FROM j_1iexcdtl
          INTO TABLE i_cdtl
           FOR ALL ENTRIES IN i_mkpf
         WHERE rdoc2  EQ i_mkpf-mblnr.
      ENDIF.

      SELECT  ebeln
              waers
              aedat
              bstyp
              bsart
              knumv
              FROM ekko
              INTO TABLE i_ekko1
             FOR ALL ENTRIES IN irseg
            WHERE ebeln EQ irseg-ebeln.
      IF i_ekko1 IS NOT INITIAL.
        SELECT knumv
               kposn
               stunr
               zaehk
               kschl
               kwert
          FROM konv
          INTO TABLE i_konv
           FOR ALL ENTRIES IN i_ekko1
         WHERE knumv EQ i_ekko1-knumv.

        DELETE i_konv WHERE kschl NE 'JEXC'.

        DELETE i_konv WHERE kwert IS INITIAL.

        SELECT ebeln
               ebelp
               stunr
               zaehk
               vgabe
               gjahr
               belnr
               buzei
               bewtp
               budat
               menge
               dmbtr
               wrbtr
               waers
               shkzg
               kschl
          FROM ekbz
          INTO TABLE i_ekbz
           FOR ALL ENTRIES IN irseg
         WHERE ebeln EQ irseg-ebeln
          AND  ebelp EQ irseg-ebelp.

        i_ekbz1[] = i_ekbz[].

        DELETE i_ekbz  WHERE bewtp NE 'F'.
        DELETE i_ekbz1 WHERE bewtp NE 'M'.

        DELETE i_ekbz WHERE kschl+0(2) NE 'ZP'  "Freight
                       AND  kschl+0(2) NE 'ZF'  "Freight
                       AND  kschl+0(2) NE 'ZT'  "Octrai
                       AND  kschl+0(2) NE 'ZI'  "Insurance
                       AND  kschl+0(2) NE 'ZO'  "Others
                       AND  kschl+0(2) NE 'ZC'. "Others

       DELETE i_ekbz1 WHERE kschl+0(2) NE 'ZP'  "Freight
                       AND  kschl+0(2) NE 'ZF'  "Freight
                       AND  kschl+0(2) NE 'ZT'  "Octrai
                       AND  kschl+0(2) NE 'ZI'  "Insurance
                       AND  kschl+0(2) NE 'ZO'  "Others
                       AND  kschl+0(2) NE 'ZC'. "Others


        SELECT bsart
               bstyp
               batxt
          FROM t161t
          INTO TABLE i_t161t
          FOR ALL ENTRIES IN i_ekko1
          WHERE bsart = i_ekko1-bsart
          AND   bstyp = i_ekko1-bstyp
          AND   spras = 'E'.
      ENDIF.

      LOOP AT irseg.
      SELECT SINGLE * FROM ekko WHERE ebeln = irseg-ebeln.
        READ TABLE i_ekko1 INTO wa_ekko1
                              WITH KEY ebeln = irseg-ebeln.
        IF sy-subrc = 0.
          IF wa_ekko1-waers NE v_waers.
            DELETE irseg.
            CLEAR irseg.
          ENDIF.
        ENDIF.
*        READ TABLE i_rbkp WITH KEY belnr = irseg-belnr
*                                   gjahr = irseg-gjahr.
*        IF sy-subrc IS INITIAL.
*          READ TABLE i_lfa1 INTO w_lfa1
*                           WITH KEY lifnr = i_rbkp-lifnr.
*          IF sy-subrc IS INITIAL.
*            IF w_lfa1-land1 NE v_land1.
*              DELETE irseg.
*              CLEAR irseg.
*            ENDIF.
*          ENDIF.
*        ENDIF.
      ENDLOOP.

      LOOP AT i_rbkp.
        READ TABLE irseg WITH KEY belnr = i_rbkp-belnr gjahr = i_rbkp-gjahr.
        IF sy-subrc NE 0.
          DELETE i_rbkp.
          CLEAR i_rbkp.
        ELSE.
          CONCATENATE i_rbkp-belnr i_rbkp-gjahr INTO i_rbkp-awkey.
          MODIFY i_rbkp.
          CLEAR i_rbkp.
        ENDIF.


      ENDLOOP.

*      SELECT bukrs
*             belnr
*             gjahr
*             blart
*             awtyp
*             awkey
*        FROM bkpf
*        INTO TABLE i_bkpf1
*        FOR ALL ENTRIES IN i_rbkp
*        WHERE awtyp EQ 'RMRP'
*         AND  awkey EQ i_rbkp-awkey.
*
*      DELETE i_bkpf1 WHERE blart EQ 'KA'.
*
*      SELECT   belnr
*               gjahr
*               ebeln
*               shkzg
*             FROM rseg INTO TABLE i_rseg
*             FOR ALL ENTRIES IN i_rbkp
*             WHERE belnr EQ i_rbkp-belnr
*             AND gjahr EQ i_rbkp-gjahr.
*
*      SORT irseg BY belnr gjahr ebeln ebelp.

*      LOOP AT i_rbkp.
*        CLEAR atk.
*        itab-belnr = i_rbkp-belnr.
*        itab-belnr1 = i_rbkp-belnr.
*        itab-budat1 = i_rbkp-budat.
*        itab-gjahr = i_rbkp-gjahr.
*        CONCATENATE itab-belnr itab-gjahr INTO atk.
*        READ TABLE i_bkpf1 WITH KEY awkey = atk
*                                    gjahr = itab-gjahr.
*        IF sy-subrc = 0.
*
*          itab-accdoc = i_bkpf1-belnr.
*          itab-blart  = i_bkpf1-blart.
*
*          SELECT  * FROM with_item INTO TABLE i_with_item
*             WHERE bukrs = i_bkpf1-bukrs
*             AND belnr = i_bkpf1-belnr
*            AND gjahr = i_bkpf1-gjahr.
*
*          v_bukrs = i_bkpf1-bukrs.
*
*          IF sy-subrc = 0.
*            LOOP AT i_with_item.
*              itab-tds = i_with_item-wt_qbshh + itab-tds.
*
*            ENDLOOP.
*          ELSE.
*            itab-tds = 0.
*          ENDIF.
*        ENDIF.
*        itab-lifnr = i_rbkp-lifnr.
****from finding lst and cst no
*
*        SELECT SINGLE *
*        FROM j_1imovend
*        WHERE lifnr EQ i_rbkp-lifnr.
*
*        READ TABLE i_ekko1 INTO wa_ekko1
*                            WITH KEY ebeln = irseg-ebeln.
*        IF sy-subrc = 0.
*          itab-aedat = wa_ekko1-aedat.
*          itab-bsart = wa_ekko1-bsart.
*        ENDIF.
*
*        SELECT SINGLE * FROM lfa1 WHERE lifnr = itab-lifnr.
*        IF sy-subrc = 0.
*          itab-name1 = lfa1-name1.
*          itab-tinno = lfa1-stcd2.
*        ENDIF.
*
*        SELECT SINGLE * FROM lfb1 WHERE lifnr = itab-lifnr.
*        IF sy-subrc = 0.
*          SELECT SINGLE txt20
*            FROM skat
*            INTO v_txt20
*            WHERE spras = 'E'
*            AND   saknr = lfb1-akont.
*          IF sy-subrc = 0.
*            itab-akont = lfb1-akont.
*            itab-sname = v_txt20.
*          ENDIF.
*        ENDIF.
*
*        SELECT SINGLE *
*                 FROM adrc
*                 WHERE addrnumber EQ lfa1-adrnr.
*        itab-street = adrc-street.
*        IF adrc-str_suppl1 IS NOT INITIAL.
*          itab-street1 = adrc-str_suppl1.
*        ENDIF.
*        IF adrc-str_suppl2 IS NOT INITIAL.
*          itab-street2 = adrc-str_suppl2.
*        ENDIF.
*        IF adrc-str_suppl3 IS NOT INITIAL.
*          itab-street1 = adrc-str_suppl3.
*        ENDIF.
*        IF adrc-location IS NOT INITIAL.
*          itab-street2 = adrc-location.
*        ENDIF.
*        itab-city1  = adrc-city1.
*        itab-city2  =  adrc-city2.
*        itab-region =  adrc-region.
*        itab-tel_number =  adrc-tel_number.
*        itab-j_1ilstno = j_1imovend-j_1ilstno.
*        itab-j_1icstno = j_1imovend-j_1icstno.
*        itab-j_1ipanno = j_1imovend-j_1ipanno.
*        itab-j_1ivtyp  = j_1imovend-j_1ivtyp.
*        IF itab-j_1ivtyp = 'M'.
*          itab-v_type = 'Manufacturer'.
*        ELSEIF itab-j_1ivtyp = 'MD'.
*          itab-v_type = 'Manufacturers Depot or Consignment Agent'.
*        ELSEIF itab-j_1ivtyp = 'FD'.
*          itab-v_type = 'First Stage Dealer of indigenous excisable goods'.
*        ELSEIF itab-j_1ivtyp = 'SD'.
*          itab-v_type = 'Second Stage Dealer of indigenous excisable goods'.
*        ELSEIF itab-j_1ivtyp = 'I'.
*          itab-v_type = 'Importer, from his depot or his consignment agent'.
*        ELSEIF itab-j_1ivtyp = 'DI'.
*          itab-v_type = 'First Stage or Second Stage dealer of imported goods'.
*        ENDIF.
*        itab-budat = i_rbkp-budat.
*        itab-xblnr = i_rbkp-xblnr.
*        itab-bldat = i_rbkp-bldat.
*        itab-waers = i_rbkp-waers.
*        itab-BEZNK = i_rbkp-BEZNK.
*        itab-kursf = i_rbkp-kursf.
*        itab-rmwwr = i_rbkp-rmwwr.
*        itab-act = i_rbkp-rmwwr. " + itab-BEZNK.
*        itab-net = itab-act - itab-tds.
*
*        READ TABLE i_rseg WITH KEY belnr = itab-belnr
*                                   gjahr = itab-gjahr.
*        IF sy-subrc = 0.
*          itab-mwskz1 = irseg-mwskz.
*          IF i_rseg-shkzg = 'H'.
*            itab-act =  itab-act * -1.
*            itab-net =  itab-net * -1.
*            itab-tds = itab-tds * -1.
*          ENDIF.
*
*          itab-ebeln = i_rseg-ebeln.
*          itab-ebelp = '00000'.
*        ENDIF.
*
*        READ TABLE i_ekko1 INTO wa_ekko1
*                            WITH KEY ebeln = i_rseg-ebeln.
*        IF sy-subrc = 0.
*          itab-aedat = wa_ekko1-aedat.
*          itab-bsart = wa_ekko1-bsart.
*        ENDIF.
*
*        READ TABLE i_t161t WITH KEY bsart = wa_ekko1-bsart.
*        IF sy-subrc = 0.
*          itab-batxt = i_t161t-batxt.
*        ENDIF.
*
*
*        READ TABLE i_t007s WITH KEY mwskz = i_rbkp-mwskz1
*                                      spras = 'EN'.
*        IF sy-subrc IS INITIAL.
*          itab-text1  = i_t007s-text1.
*        ENDIF.
*
*        APPEND itab.
*        CLEAR itab.
*
*      ENDLOOP.


      SELECT bukrs
             belnr
             gjahr
             blart
             awtyp
             awkey
        FROM bkpf
        INTO TABLE i_bkpf2
         FOR ALL ENTRIES IN i_rbkp
       WHERE awtyp EQ 'RMRP'
        AND  awkey EQ i_rbkp-awkey.

      DELETE i_bkpf2 WHERE blart EQ 'KA'.

      SELECT *
        FROM rbco
        INTO TABLE i_rbco
         FOR ALL ENTRIES IN i_rbkp
       WHERE belnr EQ i_rbkp-belnr
        AND  gjahr EQ i_rbkp-gjahr.

      SELECT *
        FROM rbma
        INTO TABLE i_rbma
         FOR ALL ENTRIES IN i_rbkp
       WHERE belnr EQ i_rbkp-belnr
        AND  gjahr EQ i_rbkp-gjahr.

      DELETE i_rbco WHERE buzei IS NOT INITIAL.

      DELETE i_rbma WHERE buzei IS NOT INITIAL.

      IF NOT i_bkpf2[] IS INITIAL.
        SELECT bukrs
               belnr
               gjahr
               buzei
               bschl
               saknr
               hkont
               shkzg
               dmbtr
          FROM bseg
          INTO TABLE it_bseg
           FOR ALL ENTRIES IN i_bkpf2
         WHERE bukrs EQ i_bkpf2-bukrs
          AND  belnr EQ i_bkpf2-belnr
          AND  gjahr EQ i_bkpf2-gjahr.

        DELETE it_bseg WHERE bschl NE '81'
                        AND  bschl NE '89'
                        AND  bschl NE '70'.

        SELECT *
          FROM bset
          INTO TABLE ibset
           FOR ALL ENTRIES IN i_bkpf2
         WHERE bukrs EQ i_bkpf2-bukrs
          AND  belnr EQ i_bkpf2-belnr
          AND  gjahr EQ i_bkpf2-gjahr.

        DELETE ibset WHERE mwskz EQ '00'.

        SELECT *
          FROM with_item
          INTO TABLE i_with_item
           FOR ALL ENTRIES IN i_bkpf2
         WHERE bukrs = i_bkpf2-bukrs
          AND  belnr = i_bkpf2-belnr
         AND   gjahr = i_bkpf2-gjahr.
      ENDIF.

      LOOP AT i_rbkp.
        itab-act = i_rbkp-rmwwr.
        CLEAR w_awkey.
        CLEAR itab-tds.
        CLEAR : itab-wct,
                itab-misc,
                itab-glamt,
                itab-matamt.
        CONCATENATE i_rbkp-belnr i_rbkp-gjahr INTO w_awkey.
        READ TABLE i_bkpf2 WITH KEY awkey = w_awkey.
        IF sy-subrc = 0.
          LOOP AT i_with_item WHERE bukrs EQ i_bkpf2-bukrs
                               AND  belnr EQ i_bkpf2-belnr
                               AND  gjahr EQ i_bkpf2-gjahr.
            IF i_with_item-witht+0(1) EQ 'W'.
              itab-wct = i_with_item-wt_qbshh + itab-wct.
            ELSE.
              itab-tds = i_with_item-wt_qbshh + itab-tds.
            ENDIF.
          ENDLOOP.

          LOOP AT  it_bseg INTO wa_bseg
                             WHERE bukrs = i_bkpf2-bukrs
                              AND  belnr = i_bkpf2-belnr
                              AND  gjahr = i_bkpf2-gjahr.
*          IF sy-subrc IS INITIAL.
            IF wa_bseg-shkzg EQ 'H'.
              wa_bseg-dmbtr = wa_bseg-dmbtr * -1.
            ENDIF.
            itab-misc = itab-misc + wa_bseg-dmbtr.
*          ENDIF.
          ENDLOOP.
        ENDIF.
        CLEAR : w_rbco.
        READ TABLE i_rbco INTO w_rbco WITH KEY belnr = i_rbkp-belnr
                                               gjahr = i_rbkp-gjahr.
        IF sy-subrc IS INITIAL.
          v_index = sy-tabix.
          LOOP AT  i_rbco INTO w_rbco FROM v_index.
            IF w_rbco-belnr NE i_rbkp-belnr OR
               w_rbco-gjahr NE i_rbkp-gjahr.
              EXIT.
            ENDIF.
            IF w_rbco-shkzg EQ 'H'.
              w_rbco-wrbtr = w_rbco-wrbtr * -1.
            ENDIF.
            itab-glamt = itab-glamt + w_rbco-wrbtr.
          ENDLOOP.
        ENDIF.

        CLEAR : w_rbma.
        READ TABLE i_rbma INTO w_rbma WITH KEY belnr = i_rbkp-belnr
                                               gjahr = i_rbkp-gjahr.
        IF sy-subrc IS INITIAL.
          v_index = sy-tabix.
          LOOP AT  i_rbma INTO w_rbma FROM v_index.
            IF w_rbma-belnr NE i_rbkp-belnr OR
               w_rbma-gjahr NE i_rbkp-gjahr.
              EXIT.
            ENDIF.
            IF w_rbco-shkzg EQ 'H'.
              w_rbma-wrbtr = w_rbma-wrbtr * -1.
            ENDIF.
            itab-matamt = itab-matamt + w_rbma-wrbtr.
          ENDLOOP.
        ENDIF.
        itab-net = itab-act - itab-tds.
        LOOP AT irseg WHERE belnr = i_rbkp-belnr AND gjahr = i_rbkp-gjahr.
          IF irseg-kschl =''.
            IF irseg-shkzg = 'H'.
              itab-act =  itab-act * -1.
              itab-net =  itab-net * -1.
              itab-tds = itab-tds * -1.
              itab-wct = itab-wct * -1.
            ENDIF.

            itab-belnr = i_rbkp-belnr.
            itab-belnr1 = i_rbkp-belnr.
            itab-budat1 = i_rbkp-budat.
            itab-gjahr = i_rbkp-gjahr.
            CONCATENATE itab-belnr itab-gjahr INTO w_awkey.
            READ TABLE i_bkpf2 WITH KEY awkey = w_awkey.
            IF sy-subrc = 0.
              itab-accdoc = i_bkpf2-belnr.
              itab-blart  = i_bkpf2-blart.
            ENDIF.
            itab-lifnr = i_rbkp-lifnr.
*            SELECT SINGLE * FROM lfa1 WHERE lifnr = itab-lifnr.
            CLEAR : w_lfa1.
            READ TABLE i_lfa1 INTO w_lfa1
                              WITH KEY lifnr = itab-lifnr.
            IF sy-subrc = 0.
              itab-name1 = w_lfa1-name1.
              itab-tinno = w_lfa1-stcd2.
              CLEAR : w_adr6.
              READ TABLE i_adr6 INTO w_adr6
                                WITH KEY addrnumber = w_lfa1-adrnr.
              IF sy-subrc IS INITIAL.
                itab-smtp_addr = w_adr6-smtp_addr.
              ENDIF.
*              SELECT SINGLE smtp_addr
*                       FROM adr6
*                       INTO itab-smtp_addr
*                       WHERE addrnumber EQ lfa1-adrnr.
*              SELECT SINGLE *
*                     FROM adrc
*                     WHERE addrnumber EQ lfa1-adrnr.
              CLEAR : w_adrc.
              READ TABLE i_adrc INTO w_adrc
                                WITH KEY addrnumber = w_lfa1-adrnr.
              IF sy-subrc IS INITIAL.
              itab-street = w_adrc-street.
              IF w_adrc-str_suppl1 IS NOT INITIAL.
                itab-street1 = w_adrc-str_suppl1.
              ENDIF.
              IF w_adrc-str_suppl2 IS NOT INITIAL.
                itab-street2 = w_adrc-str_suppl2.
              ENDIF.
              IF w_adrc-str_suppl3 IS NOT INITIAL.
                itab-street1 = w_adrc-str_suppl3.
              ENDIF.
              IF w_adrc-location IS NOT INITIAL.
                itab-street2 = w_adrc-location.
              ENDIF.
              itab-city1  = w_adrc-city1.
              itab-city2  =  w_adrc-city2.
*              itab-region =  adrc-region.
              itab-tel_number =  w_adrc-tel_number.
              CLEAR : w_t005u.
              READ TABLE i_t005u INTO w_t005u
                                 WITH KEY land1 = w_adrc-country
                                          bland = w_adrc-region.
              IF sy-subrc IS INITIAL.
                MOVE : w_t005u-bezei  TO itab-region.
              ENDIF.
              ENDIF.
            ENDIF.

*            SELECT SINGLE * FROM lfb1 WHERE lifnr = itab-lifnr.
*            IF sy-subrc = 0.
*              SELECT SINGLE txt20
*                FROM skat
*                INTO v_txt20
*                WHERE spras = 'E'
*                AND   saknr = lfb1-akont.
*              IF sy-subrc = 0.
*                itab-akont = lfb1-akont.
*                itab-sname = v_txt20.
*              ENDIF.
*            ENDIF.

*            SELECT SINGLE *
*             FROM j_1imovend
*             WHERE lifnr EQ i_rbkp-lifnr..

            CLEAR : w_movend.
            READ TABLE i_movend INTO w_movend
                                WITH KEY lifnr = itab-lifnr.
            IF sy-subrc IS INITIAL.
            itab-j_1ilstno = w_movend-j_1ilstno.
            itab-j_1icstno = w_movend-j_1icstno.
            itab-j_1ipanno = w_movend-j_1ipanno.
            ENDIF.
*            itab-j_1ivtyp  = j_1imovend-j_1ivtyp.
*            IF itab-j_1ivtyp = 'M'.
*              itab-v_type = 'Manufacturer'.
*            ELSEIF itab-j_1ivtyp = 'MD'.
*              itab-v_type = 'Manufacturers Depot or Consignment Agent'.
*            ELSEIF itab-j_1ivtyp = 'FD'.
*              itab-v_type = 'First Stage Dealer of indigenous excisable goods'.
*            ELSEIF itab-j_1ivtyp = 'SD'.
*              itab-v_type = 'Second Stage Dealer of indigenous excisable goods'.
*            ELSEIF itab-j_1ivtyp = 'I'.
*              itab-v_type = 'Importer, from his depot or his consignment agent'.
*            ELSEIF itab-j_1ivtyp = 'DI'.
*              itab-v_type = 'First Stage or Second Stage dealer of imported goods'.
*            ENDIF.

            itab-budat = i_rbkp-budat.
            itab-xblnr = i_rbkp-xblnr.
            itab-bldat = i_rbkp-bldat.
            itab-waers = i_rbkp-waers.
            itab-mwskz1 = irseg-mwskz.
            itab-buzei = irseg-buzei.
            itab-kursf = i_rbkp-kursf.
            itab-rmwwr = i_rbkp-rmwwr.
            itab-BEZNK = irseg-BNKAN.
            itab-ebeln = irseg-ebeln.
            itab-ebelp = irseg-ebelp.
            itab-matnr = irseg-matnr.
            itab-shkzg = irseg-shkzg.
            itab-lfbnr = irseg-lfbnr.
            itab-lfgja = irseg-lfgja.
            itab-lfpos = irseg-lfpos.
            itab-werks = irseg-werks.
            itab-bpmng = irseg-bpmng.
            itab-meins = irseg-meins.
            itab-menge = irseg-menge.
            itab-wrbtr = irseg-wrbtr.
            itab-wrbtr1 = irseg-wrbtr.
*            v_amount    = v_amount + itab-wrbtr.

            CALL FUNCTION 'CONVERSION_EXIT_CUNIT_OUTPUT'
              EXPORTING
                input                = itab-meins
*               LANGUAGE             = SY-LANGU
             IMPORTING
*               LONG_TEXT            =
               OUTPUT               = itab-meins
*               SHORT_TEXT           =
             EXCEPTIONS
               UNIT_NOT_FOUND       = 1
               OTHERS               = 2
                      .
            IF sy-subrc <> 0.
* Implement suitable error handling here
            ENDIF.


        READ TABLE i_t007s WITH KEY mwskz = itab-mwskz1
                                      spras = 'EN'.
        IF sy-subrc IS INITIAL.
          itab-text1  = i_t007s-text1.
        ENDIF.

*            READ TABLE i_zmigohd WITH KEY mblnr = itab-lfbnr.
*            IF sy-subrc = 0.
*              itab-zrgsino = i_zmigohd-zrgsino.
*              itab-zrgdate1 = i_zmigohd-zrgdate1.
*            ENDIF.

            CLEAR: v_banfn,v_knttp,v_kostl,v_netpr.
*            SELECT SINGLE banfn knttp netpr
*              FROM ekpo
*              INTO (v_banfn , v_knttp ,v_netpr)
*              WHERE ebeln = itab-ebeln
*              AND   ebelp = itab-ebelp.
*            itab-banfn = v_banfn.
*            itab-netpr = v_netpr.

            SELECT SINGLE kostl aufnr from ekkn
              INTO (v_kostl,v_aufnr)
              WHERE ebeln = itab-ebeln
              AND   ebelp = itab-ebelp.
           if sy-subrc is INITIAL.
*           if v_knttp eq 'F'.
*           itab-kostl2 = v_kostl.
*           ELSEIF v_knttp eq 'K'.
*           itab-kostl1 = v_kostl.
*           endif.
            itab-kostl1 = v_kostl.
            itab-kostl2 = v_aufnr.
           endif.


*            CLEAR v_frgdt.
*            IF itab-banfn IS NOT INITIAL.
*              SELECT SINGLE frgdt
*                FROM eban
*                INTO v_frgdt
*                WHERE banfn = itab-banfn.
*              itab-frgdt = v_frgdt.
*            ENDIF.

            READ TABLE i_mkpf WITH KEY mblnr = itab-lfbnr
                                       zeile = itab-lfpos.
            IF sy-subrc = 0.
              itab-budat2 = i_mkpf-budat.
              CLEAR w_awkey.
              CONCATENATE i_mkpf-mblnr i_mkpf-mjahr INTO w_awkey.
              READ TABLE i_bkpf1 WITH KEY awkey = w_awkey.
              IF sy-subrc = 0.
                READ TABLE i_bseg WITH KEY bukrs = i_bkpf1-bukrs
                                           belnr = i_bkpf1-belnr
                                           gjahr = i_bkpf1-gjahr.
                IF sy-subrc IS INITIAL.
                  itab-saknr = i_bseg-hkont.
                ENDIF.
              ENDIF.
*              itab-hkont  = i_mkpf-sakto.
*            if itab-hkont is not INITIAL.
*            SELECT SINGLE txt20
*            FROM skat
*            INTO v_txt20
*            WHERE spras = 'E'
*            AND   saknr = itab-hkont.
*            if sy-subrc is INITIAL.
*            itab-cname = v_txt20.
*            CLEAR v_txt20.
*            endif.
*            endif.
            ELSE.
              READ TABLE i_mkpf WITH KEY lfbnr = irseg-lfbnr
                                         lfbja = irseg-lfgja
                                         lfpos = irseg-lfpos.
              IF sy-subrc = 0.
                itab-lfbnr = i_mkpf-mblnr.
                itab-lfgja = i_mkpf-mjahr.
                itab-lfpos = i_mkpf-zeile.
                itab-budat2 = i_mkpf-budat.
                CLEAR w_awkey.
                CONCATENATE i_mkpf-mblnr i_mkpf-mjahr INTO w_awkey.
                READ TABLE i_bkpf1 WITH KEY awkey = w_awkey.
                IF sy-subrc = 0.
                  READ TABLE i_bseg WITH KEY bukrs = i_bkpf1-bukrs
                                             belnr = i_bkpf1-belnr
                                             gjahr = i_bkpf1-gjahr.
                  IF sy-subrc IS INITIAL.
                    itab-saknr = i_bseg-hkont.
                  ENDIF.
                ENDIF.
              ELSEIF irseg-lfpos IS INITIAL.
                READ TABLE i_mkpf WITH KEY lfbnr = irseg-lfbnr
                                           lfbja = irseg-lfgja.
                IF sy-subrc = 0.
                  itab-lfbnr = i_mkpf-mblnr.
                  itab-lfgja = i_mkpf-mjahr.
                  itab-lfpos = i_mkpf-zeile.
                  itab-budat2 = i_mkpf-budat.
                  CLEAR w_awkey.
                  CONCATENATE i_mkpf-mblnr i_mkpf-mjahr INTO w_awkey.
                  READ TABLE i_bkpf1 WITH KEY awkey = w_awkey.
                  IF sy-subrc = 0.
                    READ TABLE i_bseg WITH KEY bukrs = i_bkpf1-bukrs
                                               belnr = i_bkpf1-belnr
                                               gjahr = i_bkpf1-gjahr.
                    IF sy-subrc IS INITIAL.
                      itab-saknr = i_bseg-hkont.
                    ENDIF.
                  ENDIF.
                ENDIF.
              ENDIF.
            ENDIF.



            IF irseg-shkzg = 'H'.
              itab-menge = itab-menge * -1."invoice qty
              itab-wrbtr = itab-wrbtr * -1. "amount
              itab-wrbtr1 = itab-wrbtr1 * -1. " FI amount
              itab-bpmng = itab-bpmng * -1. "gr qty
            ENDIF.

            READ TABLE i_ekko1 INTO wa_ekko1
                            WITH KEY ebeln = irseg-ebeln.
            IF sy-subrc = 0.
              itab-aedat = wa_ekko1-aedat.
              itab-bsart = wa_ekko1-bsart.
            ENDIF.

            READ TABLE i_t161t WITH KEY bsart = wa_ekko1-bsart.
            IF sy-subrc = 0.
              itab-batxt = i_t161t-batxt.
            ENDIF.

            IF itab-matnr IS NOT INITIAL.
              READ TABLE i_makt  WITH KEY matnr = itab-matnr.
              IF sy-subrc EQ 0.
                itab-maktx = i_makt-maktx.
              ENDIF.
              READ TABLE i_mara WITH KEY matnr = itab-matnr.
              IF sy-subrc EQ 0.
                itab-mtart = i_mara-mtart.
                itab-matkl = i_mara-matkl.
*              if itab-hkont is INITIAL.
*              READ TABLE i_mbew with KEY matnr = itab-matnr.
*              if sy-subrc is INITIAL.
*              READ TABLE i_t030 WITH KEY BKLAS = i_mbew-BKLAS.
*              if sy-subrc is INITIAL.
*              itab-hkont = i_t030-KONTS.
*              READ TABLE i_skat WITH KEY SAKNR = i_t030-KONTS.
*              if sy-subrc is INITIAL.
*              itab-cname = i_skat-txt20.
*              endif.
*              endif.
*              endif.
*              endif.
              ENDIF.

              READ TABLE i_t134t WITH KEY mtart = i_mara-mtart.
              IF sy-subrc = 0.
                itab-mtbez = i_t134t-mtbez.
              ENDIF.
              READ TABLE i_t023t WITH KEY matkl = i_mara-matkl.
              IF sy-subrc = 0.
                itab-wgbez = i_t023t-wgbez.
              ENDIF.
            ELSE.
              SELECT SINGLE txz01
                FROM ekpo
                INTO itab-maktx
                WHERE ebeln EQ itab-ebeln
                AND ebelp EQ itab-ebelp.
            ENDIF.

            PERFORM taxcalculation.
***added on 030914 issue 2013007263
**            itab-edcess_v = ( v_bedaed * 2 ) / 100.
***          ENDIF.
***          IF itab-hscess IS NOT INITIAL.
**            itab-hscess_v = ( v_bedaed * 1 ) / 100.
**
            IF irseg-shkzg EQ 'H'.
              itab-exduty = itab-exduty * -1.
**              itab-bed_v  = itab-bed_v * -1.
**              itab-edcess_v = itab-edcess_v * -1.
**              itab-hscess_v = itab-hscess_v  * -1.
            ENDIF.
* end added
***********Added By Teja
*            itab-tax_amt = itab-wrbtr + itab-exduty.
***********Ended

            CLEAR : wa_ekko1.
            READ TABLE i_ekko1 INTO wa_ekko1
                               WITH KEY ebeln = itab-ebeln.
            IF sy-subrc IS INITIAL.
              CLEAR : w_konv.
              READ TABLE i_konv INTO w_konv
                                WITH KEY knumv = wa_ekko1-knumv
                                         kposn = itab-ebelp.
              IF sy-subrc IS INITIAL.
                itab-tax_amt = itab-tax_amt + itab-exduty.
              ENDIF.
            ENDIF.

            APPEND itab.
            CLEAR : itab,
                    i_bkpf2.
          ENDIF.
        ENDLOOP.

*        itab-wrbtr = v_amount.
*        modify itab index sy-tabix
*                    TRANSPORTING wrbtr.
*        clear v_amount.
      ENDLOOP.

      SORT i_ekbz  BY gjahr belnr buzei.
      SORT i_ekbz1 BY gjahr belnr buzei.

      SORT itab BY belnr gjahr ebeln ebelp.

      LOOP AT itab.

        CLEAR : v_wrbtr,v_freight,v_others,v_fre,v_oth.
*        at NEW belnr.
*        i_irseg[] = irseg[].
*
*        DELETE i_irseg WHERE belnr NE itab-belnr.
*        DELETE i_irseg WHERE gjahr NE v_gjahr.
*        DELETE i_irseg WHERE kschl IS NOT INITIAL.
*        SORT i_irseg BY buzei DESCENDING.
*
*        CLEAR : wa_rseg.
*        READ TABLE i_irseg INTO wa_rseg INDEX 1.
        IF v_belnr NE itab-belnr OR
           v_gjahr NE itab-gjahr OR
           v_ebeln NE itab-ebeln OR
           v_ebelp NE itab-ebelp.
        LOOP at i_ekbz1 INTO w_ekbz1 WHERE belnr = itab-belnr
                                     AND   gjahr = itab-gjahr
                                     AND   ebeln = itab-ebeln
                                     AND   ebelp = itab-ebelp.
*        IF w_ekbz1-buzei EQ wa_rseg-buzei.
*          IF w_ekbz1-buzei GE itab-buzei.
*            IF w_ekbz1-kschl+0(2) EQ 'ZP' OR
*               w_ekbz1-kschl+0(2) EQ 'ZF'.
*              v_freight = v_freight + w_ekbz1-wrbtr.
*            ELSEIF w_ekbz1-kschl+0(2) EQ 'ZO' OR
*                   w_ekbz1-kschl+0(2) EQ 'ZC'.
*              v_others = v_others + w_ekbz1-wrbtr.
*            ENDIF.
*          ENDIF.
*        ELSE.
*        IF w_ekbz1-buzei EQ itab-buzei.
        IF w_ekbz1-kschl+0(2) EQ 'ZP' OR
           w_ekbz1-kschl+0(2) EQ 'ZF'.
        v_freight = v_freight + w_ekbz1-wrbtr.
        ELSEIF w_ekbz1-kschl+0(2) EQ 'ZO' OR
               w_ekbz1-kschl+0(2) EQ 'ZC'.
          v_others = v_others + w_ekbz1-wrbtr.
        ENDIF.
*        ENDIF.
*        ENDIF.
        CLEAR w_ekbz1.
        ENDLOOP.
*        ENDAT.

          v_belnr = itab-belnr.
          v_gjahr = itab-gjahr.
          v_ebeln = itab-ebeln.
          v_ebelp = itab-ebelp.
        ENDIF.

        IF NOT itab-lfbnr IS INITIAL AND
           NOT itab-lfgja IS INITIAL AND
           NOT itab-lfpos IS INITIAL.
          CLEAR : w_ekbz.
          READ TABLE i_ekbz INTO w_ekbz WITH KEY gjahr = itab-lfgja
                                                 belnr = itab-lfbnr
                                                 buzei = itab-lfpos.
          IF sy-subrc IS INITIAL.
            v_index = sy-tabix.
            CLEAR : w_ekbz.

            LOOP AT i_ekbz INTO w_ekbz FROM v_index. "where bewtp = 'M'.
              IF w_ekbz-gjahr NE itab-lfgja OR
                 w_ekbz-belnr NE itab-lfbnr OR
                 w_ekbz-buzei NE itab-lfpos.
                EXIT.
              ENDIF.
              IF itab-shkzg EQ 'H'.
                w_ekbz-wrbtr = w_ekbz-wrbtr * -1.
                w_ekbz-dmbtr = w_ekbz-dmbtr * -1.
                w_ekbz-menge = w_ekbz-menge * -1.
              ENDIF.

* Freight
              IF w_ekbz-kschl+0(2) EQ 'ZP' OR
                 w_ekbz-kschl+0(2) EQ 'ZF'.
*                itab-ftqty =  w_ekbz-menge.
*                itab-freight = itab-freight + w_ekbz1-wrbtr.
                itab-freight = v_freight.
*                CLEAR : v_wrbtr.
                v_fre = 'X'.
* Octrai
              ELSEIF w_ekbz-kschl+0(2) EQ 'ZT'.
*                itab-ocqty = w_ekbz-menge.
                itab-oct = itab-oct + w_ekbz-wrbtr.
* Insurance
              ELSEIF w_ekbz-kschl+0(2) EQ 'ZI'.
*                itab-inqty = w_ekbz-menge.
                itab-ins = itab-ins + w_ekbz-wrbtr.
* Others
              ELSEIF w_ekbz-kschl+0(2) EQ 'ZO' OR
                     w_ekbz-kschl+0(2) EQ 'ZC'.
*                itab-otqty = w_ekbz-menge.
*                itab-othrs = itab-othrs + w_ekbz-wrbtr.
                itab-othrs = v_others.
                v_oth = 'X'.
              ENDIF.
              CLEAR : w_ekbz,w_ekbz1.
            ENDLOOP.

            IF v_oth IS INITIAL.
              IF NOT v_others IS INITIAL.
                itab-othrs = v_others.
              ENDIF.
            ENDIF.

            IF v_fre IS INITIAL.
              IF NOT v_freight IS INITIAL.
                itab-freight = v_freight.
              ENDIF.
            ENDIF.
          ELSE.
           IF NOT v_others IS INITIAL.
             itab-othrs = v_others.
           ENDIF.

           IF NOT v_freight IS INITIAL.
             itab-freight = v_freight.
           ENDIF.
          ENDIF.

          CLEAR : w_cdtl.
          READ TABLE i_cdtl INTO w_cdtl WITH KEY rdoc2  = itab-lfbnr
                                                 ryear2 = itab-lfgja
                                                 ritem2 = itab-lfpos.
          IF sy-subrc IS INITIAL.
            itab-bed    = w_cdtl-bedrate.
            itab-aed    = w_cdtl-aedrate.
            itab-edcess = w_cdtl-ecsrate.
            itab-hscess = w_cdtl-exaddrate1.

            itab-bed_v    = w_cdtl-exbed.
            itab-aed_v    = w_cdtl-exaed.
            itab-edcess_v = w_cdtl-ecs.
            itab-hscess_v = w_cdtl-exaddtax1.

            IF NOT w_cdtl-menge IS INITIAL.
              itab-bed_v    =
                ( itab-bed_v * itab-menge ) / w_cdtl-menge.
              itab-aed_v    =
                ( itab-aed_v * itab-menge ) / w_cdtl-menge.
              itab-edcess_v =
                ( itab-edcess_v * itab-menge ) / w_cdtl-menge.
              itab-hscess_v =
                ( itab-hscess_v * itab-menge ) / w_cdtl-menge.
            ENDIF.

            IF itab-shkzg EQ 'H'.
              itab-bed_v    = itab-bed_v * -1.
              itab-aed_v    = itab-aed_v * -1.
              itab-edcess_v = itab-edcess_v * -1.
              itab-hscess_v = itab-hscess_v  * -1.
            ENDIF.

          ENDIF.
        ELSE.
          IF NOT v_others IS INITIAL.
            itab-othrs = v_others.
          ENDIF.

          IF NOT v_freight IS INITIAL.
            itab-freight = v_freight.
          ENDIF.
        ENDIF.

        itab-tot = itab-wrbtr + itab-freight + itab-sltax + itab-exduty +
        itab-ins + itab-oct + itab-othrs + itab-vatded + itab-vatnd
        + itab-glamt + itab-matamt
        + itab-misc + itab-cst + itab-stax. "+ itab-BEZNK.
        itab-vari = itab-act - itab-tot .

        MODIFY itab.
        CLEAR: itab,v_wrbtr.
      ENDLOOP.



      SORT itab BY belnr gjahr ebeln ebelp.
      CLEAR itab1[].
      IF r1 = 'X'.
      LOOP AT itab.
* Miro Document Number
        MOVE : itab-belnr       TO itab1-belnr,
* Miro Document Year
               itab-gjahr       TO itab1-gjahr,
* G/L Account Number
               itab-saknr       TO itab1-saknr,
* Vendor Code
               itab-lifnr       TO itab1-lifnr,
* Vendor Name
               itab-name1       TO itab1-name1,
* City
               itab-city1       TO itab1-city1,
* District
               itab-city2       TO itab1-city2,
* Region
               itab-region      TO itab1-region,
* Mobile Number
               itab-tel_number  TO itab1-tel_number,
* E-Mail ID
               itab-smtp_addr   TO itab1-smtp_addr,
* Posting Date
               itab-budat       TO itab1-budat,
* Reference Document Number
               itab-xblnr       TO itab1-xblnr,
* Document Date
               itab-bldat       TO itab1-bldat,
* Currency
               itab-waers       TO itab1-waers,
* Tax Code
               itab-mwskz1      TO itab1-mwskz1,
* Accounting Document Number
               itab-accdoc      TO itab1-accdoc,
* FI Document Type
               itab-blart       TO itab1-blart,
* PO Number
               itab-ebeln       TO itab1-ebeln,
* PO Document Type
               itab-batxt       TO itab1-batxt,
* LST Number
               itab-j_1ilstno   TO itab1-j_1ilstno,
* CST Number
               itab-j_1icstno   TO itab1-j_1icstno,
* PAN Number
               itab-j_1ipanno   TO itab1-j_1ipanno,
* Service Tax Number
               itab-tinno       TO itab1-tinno,
* Plant
               itab-werks       TO itab1-werks,
* Amount
               itab-wrbtr       TO itab1-wrbtr,
* Excise Duty
               itab-exduty      TO itab1-exduty,
* Tax Base Amount
               itab-tax_amt     TO itab1-tax_amt,
* VAT Deductible Amount
               itab-vatded      TO itab1-vatded,
* VAT Non-Deductible Amount
               itab-vatnd       TO itab1-vatnd,
* CST Amount
               itab-cst         TO itab1-cst,
* Service Tax Amount
               itab-stax        TO itab1-stax,
* Freight Amount
               itab-freight     TO itab1-freight,
* Insurance Amount
               itab-ins         TO itab1-ins,
* Octrai Amount
               itab-oct         TO itab1-oct,
* Other Charges
               itab-othrs       TO itab1-othrs,
* Miscelleaneous
               itab-misc        TO itab1-misc,
* G/L Tab Amount
               itab-glamt       TO itab1-glamt,
* Material Tab Amount
               itab-matamt      TO itab1-matamt,
* Total Amount
               itab-tot         TO itab1-tot,
* Net Amount
               itab-net         TO itab1-net,
* TDS Amount
               itab-tds         TO itab1-tds,
* WCT Amount
               itab-wct         TO itab1-wct,
* Invoice Gross Amount
               itab-act         TO itab1-act,
* Variance Amount
               itab-vari        TO itab1-vari,
* Tax Code Description
               itab-text1       TO itab1-text1,
* BED Value
               itab-bed_v       TO itab1-bed_v,
* AED Value
               itab-aed_v       TO itab1-aed_v,
* EDCess Value
               itab-edcess_v    TO itab1-edcess_v,
* HScess Value
               itab-hscess_v    TO itab1-hscess_v.
        COLLECT itab1.
        CLEAR : itab1,
                itab.
      ENDLOOP.
      ENDIF.
*      itab1[] = itab[].
*  delete itab where EBELP is INITIAL.
*  delete itab1 WHERE ebelp is not INITIAL.
*
*  LOOP at itab.
*
*  at NEW belnr.
*  var = var + 1.
*  ENDAT.
*
*  itab1-wrbtr    = itab1-wrbtr + itab-wrbtr.
*  itab1-bed_v    = itab1-bed_v + itab-bed_v.
*  itab1-aed_v    = itab1-aed_v + itab-aed_v.
*  itab1-edcess_v = itab1-edcess_v + itab-edcess_v.
*  itab1-hscess_v = itab1-hscess_v + itab-hscess_v.
*  itab1-tax_amt  = itab1-tax_amt  + itab-tax_amt.
*  itab1-exduty   = itab1-exduty   + itab-exduty.
*  itab1-freight  = itab1-freight  + itab-freight.
*  itab1-ins      = itab1-ins      + itab-ins.
*  itab1-oct      = itab1-oct      + itab-oct.
*  itab1-othrs    = itab1-othrs    + itab-othrs.
*  itab1-vatded   = itab1-vatded   + itab-vatded.
*  itab1-vatnd    = itab1-vatnd    + itab-vatnd.
*  itab1-tot      = itab1-tot      + itab-tot.
*  itab1-stax     = itab1-stax     + itab-stax.
*  itab1-cst      = itab1-cst      + itab-cst.
*
*  at END OF belnr.
*   modify itab1 INDEX var
*               TRANSPORTING wrbtr bed_v aed_v
*               edcess_v hscess_v tax_amt exduty
*               freight ins oct othrs vatded vatnd
*               tot stax cst.
*   CLEAR itab1.
*  ENDAT.
*
*  CLEAR itab.
*  ENDLOOP.

  clear var.

      v_date  = bldat-low+6(2).
      v_month = bldat-low+4(2).
      v_year  = bldat-low+0(4).
      v_date1 = bldat-high+6(2).
      v_month1 = bldat-high+4(2).
      v_year1  = bldat-high+0(4).

      CONCATENATE v_date1 v_month1 v_year1 INTO v_date3 SEPARATED BY '.'.

      fheader-typ = 'H'.
      fheader-info = v_butxt.
      APPEND fheader.
      CLEAR fheader.
      fheader-typ = 'H'.
      fheader-info = 'PURCHASE REGISTER(INDEGENOUS MATERIAL)'.
      APPEND fheader.
      CLEAR fheader.
      fheader-typ = 'S'.
      CONCATENATE v_date v_month v_year INTO fheader-key SEPARATED BY '.'.
      CONCATENATE fheader-key 'TO' v_date3 INTO fheader-info
                              SEPARATED BY space.
      CLEAR fheader-key.


      fheader-key = 'DOCUMENT DATE: '.
      APPEND fheader.
      CLEAR: fheader,
      v_date,
      v_month,
      v_year,
      v_date1,
      v_month1,
      v_year1.
      v_date  = budat-low+6(2).
      v_month = budat-low+4(2).
      v_year  = budat-low+0(4).
      v_date1 = budat-high+6(2).
      v_month1 = budat-high+4(2).
      v_year1  = budat-high+0(4).

      fheader-typ = 'S'.
*    fheader-key = budat-low.
      CONCATENATE v_date1 v_month1 v_year1 INTO v_date3 SEPARATED BY '.'.

      CONCATENATE v_date v_month v_year INTO fheader-key SEPARATED BY '.'.

      CONCATENATE fheader-key 'TO' v_date3 INTO fheader-info
                              SEPARATED BY space.
      CLEAR fheader-key.
      fheader-key = 'POSTING DATE: '.
      APPEND fheader.
      CLEAR fheader.

      fheader-typ = 'S'.
      fheader-key = lifnr-low.
      CONCATENATE fheader-key 'TO' lifnr-high INTO fheader-info
                              SEPARATED BY space.
      CLEAR fheader-key.
      fheader-key = 'VENDOR : '.
      APPEND fheader.
      CLEAR fheader.

      IF r3 IS NOT INITIAL.
      fheader-typ = 'S'.
      fheader-key = matnr-low.
      CONCATENATE fheader-key 'TO' matnr-high INTO fheader-info
                              SEPARATED BY space.
      CLEAR fheader-key.
      fheader-key = 'MATERIAL : '.
      APPEND fheader.
      CLEAR fheader.

      fheader-typ = 'S'.
      fheader-key = mtart-low.
      CONCATENATE fheader-key 'TO' mtart-high INTO fheader-info
                              SEPARATED BY space.
      CLEAR fheader-key.
      fheader-key = 'MATERIAL CATEGORY : '.
      APPEND fheader.
      CLEAR fheader.

      fheader-typ = 'S'.
      fheader-key = matkl-low.
      CONCATENATE fheader-key 'TO' matkl-high INTO fheader-info
                              SEPARATED BY space.
      CLEAR fheader-key.
      fheader-key = 'MATERIAL TYPE: '.
      APPEND fheader.
      CLEAR fheader.
      ENDIF.
      fheader-typ = 'S'.
      fheader-key = werks-low.
      CONCATENATE fheader-key 'TO' werks-high INTO fheader-info
                              SEPARATED BY space.
      CLEAR fheader-key.
      fheader-key = 'PLANT: '.
      APPEND fheader.
      CLEAR fheader.

******************** EXCLUDE  **********************
      fexclude-fcode = '&ABC'.
      APPEND fexclude.
      CLEAR fexclude.
      fexclude-fcode = '&INFO'.
      APPEND fexclude.
      CLEAR fexclude.
************************************************************************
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

*      break pmg-bp.
***********************************************************************
    if r1 eq 'X'.
      CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
       EXPORTING
         i_callback_program                = rptname
         i_callback_user_command           = 'USER_COMMAND'
         it_fieldcat                       = fcat[]
         it_excluding                      = fexclude[]
          i_default                         = 'X'
          i_save                            = 'A'
         it_events                         = fevents[]
        TABLES
          t_outtab                          = itab1[]
       EXCEPTIONS
         program_error                     = 1
         OTHERS                            = 2
                .
    ELSEIF r3 eq 'X'.
       CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
       EXPORTING
         i_callback_program                = rptname
         i_callback_user_command           = 'USER_COMMAND'
         it_fieldcat                       = fcat[]
         it_excluding                      = fexclude[]
          i_default                         = 'X'
          i_save                            = 'A'
         it_events                         = fevents[]
        TABLES
          t_outtab                          = itab[]
       EXCEPTIONS
         program_error                     = 1
         OTHERS                            = 2
                .
    endif.

    ELSEIF r2 = 'X'.
      LOOP AT irseg.
        SELECT SINGLE * FROM ekko WHERE ebeln = irseg-ebeln.
        IF sy-subrc = 0.
          IF ekko-waers = v_waers.
            DELETE irseg.
            CLEAR irseg.
          ENDIF.
        ENDIF.
*        READ TABLE i_rbkp WITH KEY belnr = irseg-belnr
*                                   gjahr = irseg-gjahr.
*        IF sy-subrc IS INITIAL.
*          READ TABLE i_lfa1 INTO w_lfa1
*                           WITH KEY lifnr = i_rbkp-lifnr.
*          IF sy-subrc IS INITIAL.
*            IF w_lfa1-land1 EQ v_land1.
*              DELETE irseg.
*              CLEAR irseg.
*            ENDIF.
*          ENDIF.
*        ENDIF.
      ENDLOOP.

      LOOP AT irseg.
        SELECT SINGLE * FROM mara WHERE matnr = irseg-matnr AND matkl IN matkl
                                                            AND mtart IN mtart.
        IF sy-subrc NE 0.
          DELETE irseg.
          CLEAR irseg.
        ENDIF.
      ENDLOOP.
      LOOP AT i_rbkp.
        READ TABLE irseg WITH KEY belnr = i_rbkp-belnr gjahr = i_rbkp-gjahr.
        IF sy-subrc NE 0.
          DELETE i_rbkp.
          CLEAR i_rbkp.
        ENDIF.
      ENDLOOP.

*********************NEW ADDITION*************************************


      LOOP AT i_rbkp.
        CLEAR agk.
        ftab-belnr = i_rbkp-belnr.
        ftab-gjahr = i_rbkp-gjahr.
        CONCATENATE ftab-belnr ftab-gjahr INTO agk.
        SELECT SINGLE * FROM bkpf WHERE awkey = agk AND
*      blart = 'RE' AND
      bukrs = '1000'.
        IF sy-subrc = 0.
          ftab-accdoc = bkpf-belnr.
          SELECT SINGLE * FROM with_item WHERE bukrs = bkpf-bukrs AND
          belnr = bkpf-belnr AND gjahr = bkpf-gjahr.
          IF sy-subrc = 0.
            itab-tds = with_item-wt_qbshh.
          ELSE.
            itab-tds = 0.
          ENDIF.

        ENDIF.
        ftab-lifnr = i_rbkp-lifnr.
        SELECT SINGLE * FROM lfa1 WHERE lifnr = ftab-lifnr.
        IF sy-subrc = 0.
          ftab-name1 = lfa1-name1.

        ENDIF.
        ftab-budat = i_rbkp-budat.
        ftab-xblnr = i_rbkp-xblnr.
        ftab-bldat = i_rbkp-bldat.
        ftab-waers = i_rbkp-waers.
        ftab-mwskz1 = i_rbkp-mwskz1.
        ftab-kursf = i_rbkp-kursf.
        ftab-rmwwr = i_rbkp-rmwwr.
        ftab-BEZNK = i_rbkp-BEZNK.
        ftab-dact = i_rbkp-rmwwr.
        SELECT SINGLE * FROM tcurx WHERE currkey = ftab-waers.
        IF sy-subrc = 0.
          g_shift = 2 - ( tcurx-currdec ).
        ELSE.
          g_shift = 0.
        ENDIF.

        l_act = ftab-dact * ( 10 ** g_shift ).
        ftab-act = l_act * ftab-kursf.
        ftab-net = ftab-act - ftab-tds.
        SELECT SINGLE * FROM rseg WHERE belnr = ftab-belnr AND gjahr =
        ftab-gjahr.
        IF sy-subrc = 0.

          ftab-ebeln = rseg-ebeln.

        ENDIF.

        APPEND ftab.
        CLEAR ftab.






      ENDLOOP.

*********************NEW ADDITION*************************************







      SORT irseg BY belnr gjahr ebeln ebelp.
      LOOP AT i_rbkp.
        CLEAR w_awkey.
        LOOP AT irseg WHERE belnr = i_rbkp-belnr AND gjahr = i_rbkp-gjahr.
          CLEAR:l_wrbtr,l_cvd,l_freight,l_ins,l_othrs.
          IF irseg-kschl = ''.
            ftab-belnr = i_rbkp-belnr.
            ftab-gjahr = i_rbkp-gjahr.
            CONCATENATE ftab-belnr ftab-gjahr INTO w_awkey.
            SELECT SINGLE * FROM bkpf WHERE awkey = w_awkey AND
*   blart = 'RE' AND
            bukrs = '1000'.
            IF sy-subrc = 0.
              ftab-accdoc = bkpf-belnr.
            ENDIF.

            ftab-lifnr = i_rbkp-lifnr.
            SELECT SINGLE * FROM lfa1 WHERE lifnr = ftab-lifnr.
            IF sy-subrc = 0.
              ftab-name1 = lfa1-name1.
            ENDIF.
            ftab-budat = i_rbkp-budat.
            ftab-xblnr = i_rbkp-xblnr.
            ftab-bldat = i_rbkp-bldat.
            ftab-waers = i_rbkp-waers.
            ftab-mwskz1 = i_rbkp-mwskz1.
            ftab-kursf = i_rbkp-kursf.
            ftab-rmwwr = i_rbkp-rmwwr.
            ftab-BEZNK = i_rbkp-BEZNK.
            ftab-ebeln = irseg-ebeln.
            ftab-ebelp = irseg-ebelp.
            ftab-matnr = irseg-matnr.
            ftab-lfbnr = irseg-lfbnr.
            ftab-lfgja = irseg-lfgja.
            ftab-lfpos = irseg-lfpos.
            ftab-werks = irseg-werks.
            ftab-bpmng = irseg-bpmng.
            ftab-meins = irseg-meins.
            ftab-menge = irseg-menge.
            ftab-wrbtr = irseg-wrbtr.
            SELECT SINGLE * FROM tcurx WHERE currkey = ftab-waers.
            IF sy-subrc = 0.
              w_shift = 2 - ( tcurx-currdec ).
            ELSE.
              w_shift = 0.
            ENDIF.
            l_wrbtr = ftab-wrbtr * ( 10 ** w_shift ).

            ftab-iwrbtr = l_wrbtr * ftab-kursf.

            SELECT SINGLE * FROM makt WHERE matnr = ftab-matnr AND spras = 'E'.
            ftab-maktx = makt-maktx.
            APPEND ftab.
            CLEAR  ftab.
          ELSEIF irseg-kschl = 'JCV1' OR irseg-kschl = 'ZLCD'.
            ftab-belnr = i_rbkp-belnr.
            ftab-gjahr = i_rbkp-gjahr.
            CONCATENATE ftab-belnr ftab-gjahr INTO w_awkey.
            SELECT SINGLE * FROM bkpf WHERE awkey = w_awkey AND
*   blart = 'RE' AND
            bukrs = '1000'.
            IF sy-subrc = 0.
              ftab-accdoc = bkpf-belnr.
            ENDIF.
            ftab-lifnr = i_rbkp-lifnr.
            SELECT SINGLE * FROM lfa1 WHERE lifnr = ftab-lifnr.
            IF sy-subrc = 0.
              ftab-name1 = lfa1-name1.
            ENDIF.

            ftab-budat = i_rbkp-budat.
            ftab-xblnr = i_rbkp-xblnr.
            ftab-bldat = i_rbkp-bldat.
            ftab-waers = i_rbkp-waers.
            ftab-mwskz1 = i_rbkp-mwskz1.
            ftab-kursf = i_rbkp-kursf.
            ftab-rmwwr = i_rbkp-rmwwr.
            ftab-BEZNK = i_rbkp-BEZNK.
            ftab-ebeln = irseg-ebeln.
            ftab-ebelp = irseg-ebelp.
            ftab-matnr = irseg-matnr.
            ftab-lfbnr = irseg-lfbnr.
            ftab-lfgja = irseg-lfgja.
            ftab-lfpos = irseg-lfpos.
            ftab-werks = irseg-werks.
            SELECT SINGLE * FROM makt WHERE matnr = ftab-matnr AND spras = 'E'.
            ftab-maktx = makt-maktx.
            ftab-cqty = irseg-menge.
            ftab-cunit = irseg-meins.
            ftab-cvd = irseg-wrbtr.
            SELECT SINGLE * FROM tcurx WHERE currkey = ftab-waers.
            IF sy-subrc = 0.
              w_shift = 2 - ( tcurx-currdec ).
            ELSE.
              w_shift = 0.
            ENDIF.
            l_cvd = ftab-cvd * ( 10 ** w_shift ).
            ftab-icvd = l_cvd * ftab-kursf.
            APPEND ftab.
            CLEAR ftab.
          ELSEIF irseg-kschl = 'FRPO' OR irseg-kschl = 'FRQO' OR irseg-kschl =
       'FRVO' OR irseg-kschl = 'ZFRA' OR irseg-kschl = 'ZFRO' OR irseg-kschl =
                        'ZFRP' OR irseg-kschl = 'ZFRQ' OR irseg-kschl = 'ZFRV'.
            ftab-belnr = i_rbkp-belnr.
            ftab-gjahr = i_rbkp-gjahr.
            CONCATENATE ftab-belnr ftab-gjahr INTO w_awkey.
            SELECT SINGLE * FROM bkpf WHERE awkey = w_awkey AND
*   blart = 'RE' AND
             bukrs = '1000'.
            IF sy-subrc = 0.
              ftab-accdoc = bkpf-belnr.
            ENDIF.

            ftab-lifnr = i_rbkp-lifnr.
            SELECT SINGLE * FROM lfa1 WHERE lifnr = ftab-lifnr.
            IF sy-subrc = 0.
              ftab-name1 = lfa1-name1.
            ENDIF.

            ftab-budat = i_rbkp-budat.
            ftab-xblnr = i_rbkp-xblnr.
            ftab-bldat = i_rbkp-bldat.
            ftab-waers = i_rbkp-waers.
            ftab-mwskz1 = i_rbkp-mwskz1.
            ftab-kursf = i_rbkp-kursf.
            ftab-rmwwr = i_rbkp-rmwwr.
            ftab-BEZNK = i_rbkp-BEZNK.
            ftab-ebeln = irseg-ebeln.
            ftab-ebelp = irseg-ebelp.
            ftab-matnr = irseg-matnr.
            ftab-lfbnr = irseg-lfbnr.
            ftab-lfgja = irseg-lfgja.
            ftab-lfpos = irseg-lfpos.
            ftab-werks = irseg-werks.
            ftab-ftqty = irseg-menge.
            ftab-ftunit = irseg-meins.
            ftab-freight = irseg-wrbtr.
            SELECT SINGLE * FROM tcurx WHERE currkey = ftab-waers.
            IF sy-subrc = 0.
              w_shift = 2 - ( tcurx-currdec ).
            ELSE.
              w_shift = 0.
            ENDIF.
            l_freight = ftab-freight * ( 10 ** w_shift ).
            ftab-ifreight = l_freight * ftab-kursf.
            SELECT SINGLE * FROM makt WHERE matnr = ftab-matnr AND spras = 'E'.
            ftab-maktx = makt-maktx.
            APPEND ftab.
            CLEAR ftab.
          ELSEIF irseg-kschl = 'ZINP' OR irseg-kschl = 'ZINV'.
            ftab-belnr = i_rbkp-belnr.
            ftab-gjahr = i_rbkp-gjahr.
            CONCATENATE ftab-belnr ftab-gjahr INTO w_awkey.
            SELECT SINGLE * FROM bkpf WHERE awkey = w_awkey AND
*   blart = 'RE' AND
           bukrs = '1000'.
            IF sy-subrc = 0.
              ftab-accdoc = bkpf-belnr.
            ENDIF.

            ftab-lifnr = i_rbkp-lifnr.
            SELECT SINGLE * FROM lfa1 WHERE lifnr = ftab-lifnr.
            IF sy-subrc = 0.
              ftab-name1 = lfa1-name1.
            ENDIF.

            ftab-budat = i_rbkp-budat.
            ftab-xblnr = i_rbkp-xblnr.
            ftab-bldat = i_rbkp-bldat.
            ftab-waers = i_rbkp-waers.
            ftab-mwskz1 = i_rbkp-mwskz1.
            ftab-kursf = i_rbkp-kursf.
            ftab-rmwwr = i_rbkp-rmwwr.
            ftab-ebeln = irseg-ebeln.
            ftab-ebelp = irseg-ebelp.
            ftab-matnr = irseg-matnr.
            ftab-lfbnr = irseg-lfbnr.
            ftab-lfgja = irseg-lfgja.
            ftab-lfpos = irseg-lfpos.
            ftab-werks = irseg-werks.
            SELECT SINGLE * FROM makt WHERE matnr = ftab-matnr AND spras = 'E'.
            ftab-maktx = makt-maktx.
            ftab-inqty = irseg-menge.
            ftab-inunit = irseg-meins.
            ftab-ins = irseg-wrbtr.
            SELECT SINGLE * FROM tcurx WHERE currkey = ftab-waers.
            IF sy-subrc = 0.
              w_shift = 2 - ( tcurx-currdec ).
            ELSE.
              w_shift = 0.
            ENDIF.
            l_ins = ftab-ins * ( 10 ** w_shift ).
            ftab-iins = l_ins * ftab-kursf.
            APPEND ftab.
            CLEAR ftab.
          ELSE.
            ftab-belnr = i_rbkp-belnr.
            ftab-gjahr = i_rbkp-gjahr.
            CONCATENATE ftab-belnr ftab-gjahr INTO w_awkey.
            SELECT SINGLE * FROM bkpf WHERE awkey = w_awkey AND
*   blart = 'RE' AND
             bukrs = '1000'.
            IF sy-subrc = 0.
              ftab-accdoc = bkpf-belnr.
            ENDIF.

            ftab-lifnr = i_rbkp-lifnr.
            SELECT SINGLE * FROM lfa1 WHERE lifnr = ftab-lifnr.
            IF sy-subrc = 0.
              ftab-name1 = lfa1-name1.
            ENDIF.

            ftab-budat = i_rbkp-budat.
            ftab-xblnr = i_rbkp-xblnr.
            ftab-bldat = i_rbkp-bldat.
            ftab-waers = i_rbkp-waers.
            ftab-mwskz1 = i_rbkp-mwskz1.
            ftab-kursf = i_rbkp-kursf.
            ftab-rmwwr = i_rbkp-rmwwr.
            ftab-ebeln = irseg-ebeln.
            ftab-ebelp = irseg-ebelp.
            ftab-matnr = irseg-matnr.
            ftab-lfbnr = irseg-lfbnr.
            ftab-lfgja = irseg-lfgja.
            ftab-lfpos = irseg-lfpos.
            ftab-werks = irseg-werks.
            SELECT SINGLE * FROM makt WHERE matnr = ftab-matnr AND spras = 'E'.
            ftab-maktx = makt-maktx.
            ftab-otqty = irseg-menge.
            ftab-otunit = irseg-meins.
            ftab-othrs = irseg-wrbtr.
            SELECT SINGLE * FROM tcurx WHERE currkey = ftab-waers.
            IF sy-subrc = 0.
              w_shift = 2 - ( tcurx-currdec ).
            ELSE.
              w_shift = 0.
            ENDIF.
            l_othrs = ftab-othrs * ( 10 ** w_shift ).
            ftab-iothrs = l_othrs * ftab-kursf.
            APPEND ftab.
            CLEAR ftab.
          ENDIF.
        ENDLOOP.
      ENDLOOP.
      LOOP AT ftab.
        ftab-tot = ftab-wrbtr + ftab-cvd + ftab-freight + ftab-ins
        + ftab-othrs.
        ftab-itot = ftab-iwrbtr + ftab-icvd + ftab-ifreight + ftab-iins +
        ftab-iothrs.
        ftab-vari = ftab-act - ftab-itot.
        MODIFY ftab.
        CLEAR ftab.
      ENDLOOP.
      SORT ftab BY belnr gjahr ebeln ebelp.

******************************************************************
******************************************************************

      fheader-typ = 'H'.
      fheader-info = v_butxt.
      APPEND fheader.
      CLEAR fheader.
      fheader-typ = 'H'.
      fheader-info = 'PURCHASE REGISTER(IMPORTED MATERIALS)'.
      APPEND fheader.
      CLEAR fheader.
      fheader-typ = 'S'.
      fheader-key = bldat-low.
      CONCATENATE fheader-key 'TO' bldat-high INTO fheader-info
                              SEPARATED BY space.
      CLEAR fheader-key.
      fheader-key = 'DOCUMENT DATE: '.
      APPEND fheader.
      CLEAR fheader.

      fheader-typ = 'S'.
      fheader-key = budat-low.
      CONCATENATE fheader-key 'TO' budat-high INTO fheader-info
                              SEPARATED BY space.
      CLEAR fheader-key.
      fheader-key = 'POSTING DATE: '.
      APPEND fheader.
      CLEAR fheader.

      fheader-typ = 'S'.
      fheader-key = lifnr-low.
      CONCATENATE fheader-key 'TO' lifnr-high INTO fheader-info
                              SEPARATED BY space.
      CLEAR fheader-key.
      fheader-key = 'VENDOR : '.
      APPEND fheader.
      CLEAR fheader.

      fheader-typ = 'S'.
      fheader-key = matnr-low.
      CONCATENATE fheader-key 'TO' matnr-high INTO fheader-info
                              SEPARATED BY space.
      CLEAR fheader-key.
      fheader-key = 'MATERIAL : '.
      APPEND fheader.
      CLEAR fheader.

      fheader-typ = 'S'.
      fheader-key = mtart-low.
      CONCATENATE fheader-key 'TO' mtart-high INTO fheader-info
                              SEPARATED BY space.
      CLEAR fheader-key.
      fheader-key = 'MATERIAL CATEGORY : '.
      APPEND fheader.
      CLEAR fheader.

      fheader-typ = 'S'.
      fheader-key = matkl-low.
      CONCATENATE fheader-key 'TO' matkl-high INTO fheader-info
                              SEPARATED BY space.
      CLEAR fheader-key.
      fheader-key = 'MATERIAL TYPE: '.
      APPEND fheader.
      CLEAR fheader.

      fheader-typ = 'S'.
      fheader-key = werks-low.
      CONCATENATE fheader-key 'TO' werks-high INTO fheader-info
                              SEPARATED BY space.
      CLEAR fheader-key.
      fheader-key = 'PLANT: '.
      APPEND fheader.
      CLEAR fheader.

******************** EXCLUDE  ****************************************

      fexclude-fcode = '&ABC'.
      APPEND fexclude.
      CLEAR fexclude.
      fexclude-fcode = '&INFO'.
      APPEND fexclude.
      CLEAR fexclude.
*************************EXCLUDE**************************************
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
        fevents-form = 'FTOPOFPAGE'.
        MODIFY fevents INDEX sy-tabix.
        CLEAR fevents.
      ENDIF.

      READ TABLE fevents WITH KEY name = 'USER_COMMAND'.
      IF sy-subrc = 0.
        fevents-form = 'USER_COMMAND'.
        MODIFY fevents INDEX sy-tabix.
        CLEAR fevents.
      ENDIF.
      CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
       EXPORTING
         i_callback_program                = rptname
         i_callback_user_command           = 'FUSER_COMMAND'
         it_fieldcat                       = fcat[]
         it_excluding                      = fexclude[]
          i_default                        = 'X'
          i_save                           = 'A'
         it_events                         = fevents[]
        TABLES
          t_outtab                          = ftab[]
       EXCEPTIONS
         program_error                     = 1
         OTHERS                            = 2
                .

************************************************************************
************************************************************************
*   endif.
    ENDIF.
  ENDIF.
  ENDIF.
*&---------------------------------------------------------------------*
*&      Form  taxcalculation
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM taxcalculation.

  DATA v_ebelp TYPE bset-txgrp.
  v_ebelp = itab-ebelp / 10.

*  SELECT *
*          FROM bset
*          INTO TABLE i_bset
*          WHERE belnr EQ itab-accdoc
**          AND txgrp EQ v_ebelp "commented by hari
**            AND txgrp EQ irseg-buzei "md by hari
*          AND taxps EQ irseg-buzei
*          AND bukrs EQ bukrs-low "v_bukrs
*          AND gjahr EQ itab-gjahr.
*  DELETE i_bset WHERE mwskz EQ '00'.
  i_bset[] = ibset[].

  DELETE i_bset WHERE belnr NE itab-accdoc.

  DELETE i_bset WHERE bukrs NE bukrs-low.

  DELETE i_bset WHERE gjahr NE itab-gjahr.

  i_irseg[] = irseg[].

  DELETE i_irseg WHERE belnr NE irseg-belnr.
  DELETE i_irseg WHERE gjahr NE irseg-gjahr.
  DELETE i_irseg WHERE kschl IS NOT INITIAL.
  SORT i_irseg BY buzei DESCENDING.

  CLEAR : wa_rseg.
  READ TABLE i_irseg INTO wa_rseg INDEX 1.
  IF irseg-buzei LT wa_rseg-buzei.
    DELETE i_bset WHERE taxps NE irseg-buzei.
  ELSE.
    DELETE i_bset WHERE taxps LT irseg-buzei.
  ENDIF.
  LOOP AT i_bset.

      IF i_bset-shkzg = 'H'.
        i_bset-hwste = i_bset-hwste * -1.
      ENDIF.

    CASE i_bset-kschl.
**for excise duty
      WHEN 'JMOP' OR 'JMOQ'.
        itab-exduty = itab-exduty + i_bset-hwste.
*        if i_bset-shkzg = 'H'.
*          itab-exduty = itab-exduty * -1.
*         endif.

*added on 020914 issue 2013007263
      WHEN 'JAOP' OR 'JAOQ'.
        itab-exduty = itab-exduty + i_bset-hwste.
        v_bedaed = itab-exduty.
*        if i_bset-shkzg = 'H'.
*          itab-exduty = itab-exduty * -1.
*         endif.
*end

      WHEN 'JEC1'.
        itab-exduty = i_bset-hwste + itab-exduty.
*        IF i_bset-shkzg = 'H'.
*          itab-exduty = itab-exduty * -1.
*        ENDIF.

      WHEN 'JSEP'.
        itab-exduty = i_bset-hwste + itab-exduty.
*        IF i_bset-shkzg = 'H'.
*          itab-exduty = itab-exduty * -1.
*        ENDIF.

      WHEN 'JVRD'.
        itab-kschl = i_bset-kschl.
        itab-vatded = itab-vatded + i_bset-hwste.
        itab-per    = i_bset-kbetr / 10.
        IF i_bset-hwste IS NOT INITIAL.
          itab-tax_amt = itab-tax_amt + i_bset-hwbas.
        ENDIF.
*        IF i_bset-shkzg = 'H'.
*          itab-vatded = itab-vatded * -1.
*        ENDIF.
      WHEN 'JVCD'.
        itab-kschl = i_bset-kschl.
**************md by hari on 1.09.2005
        IF itab-vatded = 0.
          itab-vatded = i_bset-hwste.
          IF i_bset-hwste IS NOT INITIAL.
            itab-tax_amt = itab-tax_amt + i_bset-hwbas.
          ENDIF.
        ENDIF.
*************************************
        itab-per    = i_bset-kbetr / 10.
*        IF i_bset-shkzg = 'H'.
*          itab-vatded = itab-vatded * -1.
*        ENDIF.

      WHEN 'JVRN'.
        itab-kschl = i_bset-kschl.
        itab-vatnd = itab-vatnd + i_bset-hwste.
        itab-per    = i_bset-kbetr / 10.
        IF i_bset-hwste IS NOT INITIAL.
          itab-tax_amt = itab-tax_amt + i_bset-hwbas.
        ENDIF.
*        IF i_bset-shkzg = 'H'.
*          itab-vatded = itab-vatnd * -1.
*        ENDIF.

      WHEN 'JVCN'.
        itab-kschl = i_bset-kschl.
        itab-vatnd = itab-vatnd + i_bset-hwste.
        itab-per    = i_bset-kbetr / 10.
        IF i_bset-hwste IS NOT INITIAL.
          itab-tax_amt = itab-tax_amt + i_bset-hwbas.
        ENDIF.
*        IF i_bset-shkzg = 'H'.
*          itab-vatded = itab-vatnd * -1.
*        ENDIF.
      WHEN 'JVCS'.
        itab-kschl = i_bset-kschl.
        itab-cst = itab-cst + i_bset-hwste.
        itab-per    = i_bset-kbetr / 10.
*        IF i_bset-hwste IS NOT INITIAL.
          itab-tax_amt = itab-tax_amt + i_bset-hwbas.
*        ENDIF.
*        IF i_bset-shkzg = 'H'.
*          itab-cst = itab-cst * -1.
*        ENDIF.

      WHEN 'JSRT'.
*        itab-kschl = i_bset-kschl.
        itab-stax = itab-stax + i_bset-hwste.
        itab-per    = i_bset-kbetr / 10.
*        IF i_bset-shkzg = 'H'.
*          itab-stax = itab-stax * -1.
*        ENDIF.

      WHEN 'JEC3'.
        itab-stax = i_bset-hwste + itab-stax.
*        IF i_bset-shkzg = 'H'.
*          itab-stax = itab-stax * -1.
*        ENDIF.

      WHEN 'JES3'.
        itab-stax = i_bset-hwste + itab-stax.

      WHEN 'ZSRT'.
        itab-stax = i_bset-hwste + itab-stax.
    ENDCASE.
  ENDLOOP.



ENDFORM.                    " taxcalculation


*---------------------------------------------------------------------*
*       FORM TOPOFPAGE                                                *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM topofpage.
  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = fheader[]
*     I_LOGO             =
*     I_END_OF_LIST_GRID =
    .


ENDFORM.                    "TOPOFPAGE

*---------------------------------------------------------------------*
*       FORM USER_COMMAND                                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  R_UCOMM                                                       *
*  -->  RS_SELFIELD                                                   *
*---------------------------------------------------------------------*
FORM user_command USING r_ucomm LIKE sy-ucomm
                          rs_selfield TYPE slis_selfield.
  IF r1 = 'X'.
    CASE rs_selfield-fieldname.
      WHEN 'BELNR'.
        READ TABLE itab1 INDEX rs_selfield-tabindex.
        IF sy-subrc = 0.
          SET PARAMETER ID 'RBN' FIELD itab1-belnr.
          SET PARAMETER ID 'GJR' FIELD itab1-gjahr.
          CALL TRANSACTION 'MIR4' AND SKIP FIRST SCREEN.

        ENDIF.
      WHEN 'ACCDOC'.
        READ TABLE itab1 INDEX rs_selfield-tabindex.
        IF sy-subrc = 0.
          SELECT SINGLE * FROM bkpf WHERE belnr = itab1-accdoc AND gjahr =
                                              itab1-gjahr AND blart = 'RE'.
          SET PARAMETER ID 'BLN' FIELD itab1-accdoc.
          SET PARAMETER ID 'BUK' FIELD bkpf-bukrs.
          SET PARAMETER ID 'GJR' FIELD bkpf-gjahr.
          CALL TRANSACTION 'FB03' AND SKIP FIRST SCREEN.
        ENDIF.
      WHEN 'EBELN'.
        READ TABLE itab1 INDEX rs_selfield-tabindex.
        IF sy-subrc = 0.
          SET PARAMETER ID 'BES' FIELD itab1-ebeln.
          CALL TRANSACTION 'ME23N' AND SKIP FIRST SCREEN.
        ENDIF.
      WHEN 'LFBNR'.
        READ TABLE itab1 INDEX rs_selfield-tabindex.
        IF sy-subrc = 0.
          SET PARAMETER ID 'MBN' FIELD itab1-lfbnr.
          SET PARAMETER ID 'MJA' FIELD itab1-lfgja.
          CALL TRANSACTION 'MB03' AND SKIP FIRST SCREEN.

        ENDIF.
    ENDCASE.

  ELSEIF r3 = 'X'.

      CASE rs_selfield-fieldname.
      WHEN 'BELNR'.
        READ TABLE itab INDEX rs_selfield-tabindex.
        IF sy-subrc = 0.
          SET PARAMETER ID 'RBN' FIELD itab-belnr.
          SET PARAMETER ID 'GJR' FIELD itab-gjahr.
          CALL TRANSACTION 'MIR4' AND SKIP FIRST SCREEN.

        ENDIF.
      WHEN 'ACCDOC'.
        READ TABLE itab INDEX rs_selfield-tabindex.
        IF sy-subrc = 0.
          SELECT SINGLE * FROM bkpf WHERE belnr = itab-accdoc AND gjahr =
                                              itab-gjahr AND blart = 'RE'.
          SET PARAMETER ID 'BLN' FIELD itab-accdoc.
          SET PARAMETER ID 'BUK' FIELD bkpf-bukrs.
          SET PARAMETER ID 'GJR' FIELD bkpf-gjahr.
          CALL TRANSACTION 'FB03' AND SKIP FIRST SCREEN.
        ENDIF.
      WHEN 'EBELN'.
        READ TABLE itab INDEX rs_selfield-tabindex.
        IF sy-subrc = 0.
          SET PARAMETER ID 'BES' FIELD itab-ebeln.
          CALL TRANSACTION 'ME23N' AND SKIP FIRST SCREEN.
        ENDIF.
      WHEN 'LFBNR'.
        READ TABLE itab INDEX rs_selfield-tabindex.
        IF sy-subrc = 0.
          SET PARAMETER ID 'MBN' FIELD itab-lfbnr.
          SET PARAMETER ID 'MJA' FIELD itab-lfgja.
          CALL TRANSACTION 'MB03' AND SKIP FIRST SCREEN.

        ENDIF.
    ENDCASE.

  ELSEIF r2 = 'X'.
    CASE rs_selfield-fieldname.

      WHEN 'BELNR'.
        READ TABLE ftab INDEX rs_selfield-tabindex.
        IF sy-subrc = 0.
          SET PARAMETER ID 'RBN' FIELD ftab-belnr.
          SET PARAMETER ID 'GJR' FIELD ftab-gjahr.
          CALL TRANSACTION 'MIR4' AND SKIP FIRST SCREEN.
        ENDIF.
      WHEN 'ACCDOC'.
        READ TABLE ftab INDEX rs_selfield-tabindex.
        IF sy-subrc = 0.
          SELECT SINGLE * FROM bkpf WHERE belnr = ftab-accdoc AND gjahr =
                                              ftab-gjahr AND blart = 'RE'.
          SET PARAMETER ID 'BLN' FIELD ftab-accdoc.
          SET PARAMETER ID 'BUK' FIELD bkpf-bukrs.
          SET PARAMETER ID 'GJR' FIELD bkpf-gjahr.
          CALL TRANSACTION 'FB03' AND SKIP FIRST SCREEN.
        ENDIF.
      WHEN 'EBELN'.
        READ TABLE ftab INDEX rs_selfield-tabindex.
        IF sy-subrc = 0.
          SET PARAMETER ID 'BES' FIELD ftab-ebeln.
          CALL TRANSACTION 'ME23' AND SKIP FIRST SCREEN.
        ENDIF.
      WHEN 'LFBNR'.
        READ TABLE ftab INDEX rs_selfield-tabindex.
        IF sy-subrc = 0.
          SET PARAMETER ID 'MBN' FIELD ftab-lfbnr.
          SET PARAMETER ID 'MJA' FIELD ftab-lfgja.
          CALL TRANSACTION 'MB03' AND SKIP FIRST SCREEN.
        ENDIF.
    ENDCASE.
  ENDIF.
ENDFORM.                    "USER_COMMAND
*---------------------------------------------------------------------*
*       FORM FTOPOFPAGE                                               *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM ftopofpage.
  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = fheader[]
*     I_LOGO             =
*     I_END_OF_LIST_GRID =
    .


ENDFORM.                    "FTOPOFPAGE
*---------------------------------------------------------------------*
*       FORM FUSER_COMMAND                                            *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  R_UCOMM                                                       *
*  -->  RS_SELFIELD                                                   *
*---------------------------------------------------------------------*
FORM fuser_command USING r_ucomm LIKE sy-ucomm
                          rs_selfield TYPE slis_selfield.
ENDFORM.                    "FUSER_COMMAND

*INCLUDE ZMRPURTOP.

*{   INSERT         EBDK900278                                        1

*INCLUDE ZMRPURTOP.
*}   INSERT
