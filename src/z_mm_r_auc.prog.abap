*&---------------------------------------------------------------------*
*& Report  Z_MM_R_AUC
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT z_mm_r_auc.

************************************************************************
*                       Global Types                                   *
************************************************************************

TYPE-POOLS: slis.

************************************************************************
*                         Tables                                       *
************************************************************************
TABLES : ekko.

************************************************************************
*                       Types Declaration                              *
************************************************************************
TYPES: BEGIN OF t_ekko,
         ebeln  TYPE ekko-ebeln,
         bukrs  TYPE ekko-bukrs,
         lifnr  TYPE ekko-lifnr,
         ebelp  TYPE ekpo-ebelp,
         bedat  TYPE ekko-bedat,
         matnr  TYPE ekpo-matnr,
         txz01  TYPE ekpo-txz01,
         lands  TYPE ekko-lands,
       END OF t_ekko,

       BEGIN OF t_ekkn,
         ebeln TYPE ekkn-ebeln,
         ebelp TYPE ekkn-ebelp,
         sakto TYPE ekkn-sakto,
         anln1 TYPE	ekkn-anln1,
       END OF t_ekkn,

       BEGIN OF t_anla,
         bukrs TYPE anla-bukrs,
         anln1 TYPE anla-anln1,
         txt50 TYPE anla-txt50,
       END OF t_anla,

       BEGIN OF t_mseg,
         mblnr      TYPE mseg-mblnr,
         mjahr      TYPE mseg-mjahr,
         zeile      TYPE mseg-zeile,
         bwart      TYPE mseg-bwart,
         matnr      TYPE mseg-matnr,
         werks      TYPE mseg-werks,
         lifnr      TYPE mseg-lifnr,
         dmbtr      TYPE mseg-dmbtr,
         menge      TYPE mseg-menge,
         meins      TYPE mseg-meins,
         sjahr      TYPE mseg-sjahr,
         smbln      TYPE mseg-smbln,
         smblp      TYPE mseg-smblp,
         ebeln      TYPE ekko-ebeln,
         ebelp      TYPE ekpo-ebelp,
         aufnr      TYPE mseg-aufnr,
         budat_mkpf TYPE mseg-budat_mkpf,
       END OF t_mseg,

       BEGIN OF t_ex,
         trntyp     TYPE j_1iexchdr-trntyp,
         docyr      TYPE j_1iexchdr-docyr,
         docno      TYPE j_1iexchdr-docno,
         rdoc       TYPE j_1iexchdr-rdoc,
         ryear      TYPE j_1iexchdr-ryear,
         exbed      TYPE j_1iexchdr-exbed ,
         ecs        TYPE j_1iexchdr-ecs,
         exaddtax1  TYPE j_1iexchdr-exaddtax1,
       END OF t_ex,

       BEGIN OF t_exi,
         trntyp     TYPE j_1iexcdtl-trntyp,
         docyr      TYPE j_1iexcdtl-docyr,
         docno      TYPE j_1iexcdtl-docno,
         exbed      TYPE j_1iexcdtl-exbed ,
         ecs        TYPE j_1iexcdtl-ecs,
         exaddtax1  TYPE j_1iexcdtl-exaddtax1,
         rdoc1      TYPE j_1iexcdtl-rdoc1 ,
         ryear1     TYPE j_1iexcdtl-ryear1,
         ritem1     TYPE j_1iexcdtl-ritem1,
         rind1      TYPE j_1iexcdtl-rind1 ,
         rdoc2      TYPE j_1iexcdtl-rdoc2 ,
         ryear2     TYPE j_1iexcdtl-ryear2,
         ritem2     TYPE j_1iexcdtl-ritem2,
         rind2      TYPE j_1iexcdtl-rind2 ,
       END OF t_exi,

       BEGIN OF t_rseg,
         belnr TYPE rseg-belnr,
         gjahr TYPE rseg-gjahr,
         buzei TYPE rseg-buzei,
         ebeln TYPE rseg-ebeln,
         ebelp TYPE rseg-ebelp,
         wrbtr TYPE rseg-wrbtr,
         menge TYPE mseg-menge,
         meins TYPE mseg-meins,
         lfbnr TYPE rseg-lfbnr,
         lfgja TYPE rseg-lfgja,
         lfpos TYPE rseg-lfpos,
         awkey TYPE bkpf-awkey,
         taxps TYPE bseg-taxps,
         read  TYPE c,
       END OF t_rseg,

       BEGIN OF t_rbkp,
         belnr TYPE rbkp-belnr,
         gjahr TYPE rbkp-gjahr,
         kursf TYPE rbkp-kursf,
         xblnr TYPE rbkp-xblnr,
         ivtyp TYPE rbkp-ivtyp,
       END OF t_rbkp,

       BEGIN OF t_bkpf,
         bukrs  TYPE bkpf-bukrs,
         belnr  TYPE bkpf-belnr,
         gjahr  TYPE bkpf-gjahr,
         blart  TYPE bkpf-blart,
         budat  TYPE bkpf-budat,
         tcode  TYPE bkpf-tcode,
         xblnr  TYPE bkpf-xblnr,
         stblg  TYPE bkpf-stblg,
         stjah  TYPE bkpf-stjah,
         awkey  TYPE bkpf-awkey,
         xrev   TYPE bkpf-xreversal,
       END OF t_bkpf,

       BEGIN OF t_lfa1,
         lifnr TYPE lfa1-lifnr,
         name1 TYPE lfa1-name1,
       END OF t_lfa1,

       BEGIN OF t_bseg,
         bukrs  TYPE bseg-bukrs,
         belnr  TYPE bseg-belnr,
         gjahr  TYPE bseg-gjahr,
         buzei  TYPE bseg-buzei,
         buzid  TYPE bseg-buzid,
         augdt  TYPE bseg-augdt,
         augbl  TYPE bseg-augbl,
         bschl  TYPE bseg-bschl,
         koart  TYPE bseg-koart,
         shkzg  TYPE bseg-shkzg,
         dmbtr  TYPE bseg-dmbtr,
         wrbtr  TYPE bseg-wrbtr,
         ktosl  TYPE bseg-ktosl,
         zuonr  TYPE bseg-zuonr,
         aufnr  TYPE bseg-aufnr,
         anln1  TYPE bseg-anln1,
         lifnr  TYPE bseg-lifnr,
         hkont  TYPE bseg-hkont,
         rebzg  TYPE bseg-rebzg,
         rebzj  TYPE bseg-rebzj,
         rebzz  TYPE bseg-rebzz,
         ebeln  TYPE bseg-ebeln,
         ebelp  TYPE bseg-ebelp,
         auggj  TYPE bseg-auggj,
         taxps  TYPE bseg-taxps,
         read   TYPE c,
       END OF t_bseg,

       BEGIN OF t_bsik,
         bukrs    TYPE bsik-bukrs,
         lifnr    TYPE bsik-lifnr,
         umsks    TYPE bsik-umsks,
         umskz    TYPE bsik-umskz,
         augdt    TYPE bsik-augdt,
         augbl    TYPE bsik-augbl,
         zuonr    TYPE bsik-zuonr,
         gjahr    TYPE bsik-gjahr,
         belnr    TYPE bsik-belnr,
         buzei    TYPE bsik-buzei,
         budat    TYPE bsik-budat,
         blart    TYPE bsik-blart,
         shkzg    TYPE bsik-shkzg,
         dmbtr    TYPE bsik-dmbtr,
         wrbtr    TYPE bsik-wrbtr,
         ebeln    TYPE bsik-ebeln,
         ebelp    TYPE bsik-ebelp,
         rebzg    TYPE bsik-rebzg,
         rebzj    TYPE bsik-rebzj,
         rebzz    TYPE bsik-rebzz,
         auggj    TYPE bsik-auggj,
         read     TYPE c,
       END OF t_bsik.

************************************************************************
*--DECLARATION OF INTERNAL TABLES USED FOR ALV DISPLAY.                *
************************************************************************
*---INTERNAL TABLE USED FOR FIELD CATALOG

DATA: it_fcat    TYPE TABLE OF slis_fieldcat_alv WITH NON-UNIQUE
                          DEFAULT KEY WITH HEADER LINE INITIAL SIZE 0,

*---INTERNAL TABLE USED FOR ALV LAYOUT
      it_layo    TYPE slis_layout_alv,

*---INTERBAL TABLE USED FOR ALV HEADER.
      it_header  TYPE TABLE OF slis_listheader WITH NON-UNIQUE DEFAULT
                          KEY WITH HEADER LINE INITIAL SIZE 0,

*---INTERNAL TABLE USED FOR ALV EVENTS.
      it_fevents TYPE TABLE OF slis_alv_event WITH NON-UNIQUE DEFAULT
                          KEY  WITH HEADER LINE INITIAL SIZE 0,

*---INTERNAL TABLE TO SPECIFY THE SORT FIELDS
      it_sort TYPE slis_t_sortinfo_alv.
DATA : wa_header  LIKE LINE OF it_header.

************************************************************************
*                       Internal Tables                                *
************************************************************************
DATA: BEGIN OF i_final OCCURS 0,
        bukrs       LIKE bkpf-bukrs,
        belnr       LIKE bkpf-belnr,
        gjahr       LIKE bkpf-gjahr,
        budat       LIKE bkpf-budat,
        ebeln       LIKE ekko-ebeln,
        ebelp       LIKE ekpo-ebelp,
        mblnr       LIKE mseg-mblnr,
        budat_mkpf  LIKE mseg-budat_mkpf,
        blart       LIKE bkpf-blart,
        werks       LIKE mseg-werks,
        aufnr       LIKE mseg-aufnr,
        sakto       LIKE ekkn-sakto,
        anln1       LIKE ekkn-anln1,
        txt50       LIKE anla-txt50,
        matnr       LIKE ekpo-matnr,
        txz01       LIKE ekpo-txz01,
        menge       LIKE mseg-menge,
        meins       LIKE mseg-meins,
        xblnr       LIKE bkpf-xblnr,
        lifnr       LIKE ekko-lifnr,
        name1       LIKE lfa1-name1,
        wrbtr       LIKE rseg-wrbtr,
        examount    LIKE rseg-wrbtr,
        iamount     LIKE rseg-wrbtr,
        vamount     LIKE rseg-wrbtr,
        samount     LIKE rseg-wrbtr,
        wamount     LIKE rseg-wrbtr,
        tdamount    LIKE rseg-wrbtr,
        dcost       LIKE rseg-wrbtr,
        gtaamt      LIKE rseg-wrbtr,
        tamount     LIKE rseg-wrbtr,
        pbelnr      LIKE bsas-belnr,
        pgjahr      LIKE bkpf-gjahr,
        pbudat      LIKE bsas-budat,
        pwrbtr      LIKE bsas-wrbtr,
        dbelnr      LIKE bsas-belnr,
        dgjahr      LIKE bkpf-gjahr,
        dbudat      LIKE bsas-budat,
        dwrbtr      LIKE bsas-wrbtr,
        twrbtr      LIKE bsas-wrbtr,
      END OF i_final.

DATA : w_final LIKE LINE OF i_final.

DATA : i_ekko   TYPE TABLE OF t_ekko,
       w_ekko   TYPE t_ekko.
DATA : i_ekbz   TYPE TABLE OF ekbz,
       w_ekbz   TYPE ekbz.
DATA : i_ekbe   TYPE TABLE OF ekbe,
       it_ekbe  TYPE TABLE OF ekbe,
       wa_ekbe  TYPE ekbe,
       w_ekbe   TYPE ekbe.
DATA : i_lfa1   TYPE TABLE OF t_lfa1,
       it_lfa1  TYPE TABLE OF t_lfa1,
       w_lfa1   TYPE t_lfa1.
DATA : i_ekkn   TYPE TABLE OF t_ekkn,
       it_ekkn  TYPE TABLE OF t_ekkn,
       w_ekkn   TYPE t_ekkn.
DATA : i_anla   TYPE TABLE OF t_anla,
       it_anla  TYPE TABLE OF t_anla,
       w_anla   TYPE t_anla.
DATA : i_mseg   TYPE TABLE OF t_mseg,
       w_mseg   TYPE t_mseg.
DATA : i_ex     TYPE TABLE OF t_ex,
       w_ex     TYPE t_ex.
DATA : i_exi    TYPE TABLE OF t_exi,
       w_exi    TYPE t_exi.
DATA : i_rseg   TYPE TABLE OF t_rseg,
       w_rseg   TYPE t_rseg.
DATA : i_rbkp   TYPE TABLE OF t_rbkp,
       w_rbkp   TYPE t_rbkp.
DATA : i_bkpf   TYPE TABLE OF t_bkpf,
       it_bkpf  TYPE TABLE OF t_bkpf,
       i_dbkpf  TYPE TABLE OF t_bkpf,
       wa_bkpf  TYPE t_bkpf,
       w_bkpf   TYPE t_bkpf.
DATA : i_bseg   TYPE TABLE OF t_bseg,
       i_dcost  TYPE TABLE OF t_bseg,
       it_dcost TYPE TABLE OF t_bseg,
       it_bseg  TYPE TABLE OF t_bseg,
       i_dbseg  TYPE TABLE OF t_bseg,
       it_dbseg TYPE TABLE OF t_bseg,
       it_tbseg TYPE TABLE OF t_bseg,
       w_bseg   TYPE t_bseg,
       w_dbseg  TYPE t_bseg,
       wa_bseg  TYPE t_bseg.

DATA : i_bsik   TYPE TABLE OF t_bsik,
       i_dbsik  TYPE TABLE OF t_bsik,
       w_bsik   TYPE t_bsik.

DATA: lwa_layout   TYPE slis_layout_alv.

DATA : w_repid  LIKE  sy-repid,
       v_amt    LIKE  bseg-wrbtr,
       v_bamt   LIKE  bseg-wrbtr,
       v_bal    LIKE  bseg-wrbtr,
       v_lamt   LIKE  bseg-wrbtr,
       v_tamt   LIKE  bseg-wrbtr,
       v_wamt   LIKE  bseg-wrbtr,
       v_item   LIKE  bseg-taxps,
       v_awkey  LIKE  bkpf-awkey,
       v_buzei  LIKE  rseg-buzei.

FIELD-SYMBOLS : <fs_bseg>     LIKE LINE OF i_bseg,
                <fs_rseg>     LIKE LINE OF i_rseg,
                <fs_bsik>     LIKE LINE OF i_bsik.

RANGES : r_bukrs     FOR ekko-bukrs.

************************************************************************
*                      Selection Screen                                *
***********************************************************************
SELECTION-SCREEN BEGIN OF BLOCK blk1 WITH FRAME TITLE text-s01.

SELECT-OPTIONS: s_ebeln FOR ekko-ebeln,
                s_bedat FOR ekko-bedat OBLIGATORY.

PARAMETER : c_fi        TYPE c AS CHECKBOX DEFAULT 'X'.
SELECTION-SCREEN END OF BLOCK blk1.

LOAD-OF-PROGRAM.
  MOVE sy-repid TO w_repid.

START-OF-SELECTION.
* For Selecting Data
  PERFORM select_data.
  CHECK i_ekko[]  IS NOT INITIAL OR
        i_dbseg[] IS NOT INITIAL.
* For Processing Data
  PERFORM process_data.
* For ALV Merge
  PERFORM alv_merge_auc.
* For Building Field Catalog
  PERFORM alv_fcat_auc.
* For Building Events
  PERFORM alv_events_auc.
* For Displaying Data
  PERFORM alv_display_auc.

*&---------------------------------------------------------------------*
*&      Form  SELECT_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM select_data .
  SELECT a~ebeln
         a~bukrs
         lifnr
         ebelp
         bedat
         matnr
         txz01
         lands
    INTO TABLE i_ekko
    FROM ekko AS a
   INNER JOIN ekpo AS b
    ON   a~ebeln = b~ebeln
    WHERE a~ebeln IN s_ebeln
    AND   b~knttp EQ 'A'
    AND   bedat   IN s_bedat
    AND   b~loekz EQ ''.

  SORT i_ekko BY ebeln ebelp.

  IF i_ekko[] IS NOT INITIAL.
    SELECT lifnr
           name1
      FROM lfa1
      INTO TABLE i_lfa1
       FOR ALL ENTRIES IN i_ekko
     WHERE lifnr = i_ekko-lifnr.

    SELECT ebeln
           ebelp
           sakto
           anln1
      FROM ekkn
      INTO TABLE i_ekkn
       FOR ALL ENTRIES IN i_ekko
     WHERE ebeln = i_ekko-ebeln
      AND  ebelp = i_ekko-ebelp.

    it_ekkn[] = i_ekkn[].

    DELETE i_ekkn WHERE sakto NE '0021119000'.

    DELETE it_ekkn WHERE sakto EQ '0021119000'.

    LOOP AT it_ekkn INTO w_ekkn.
      DELETE i_ekko WHERE ebeln EQ w_ekkn-ebeln
                     AND  ebelp EQ w_ekkn-ebelp.
    ENDLOOP.

    IF NOT i_ekkn[] IS INITIAL.
      SELECT bukrs
             anln1
             txt50
        FROM anla
        INTO TABLE i_anla
         FOR ALL ENTRIES IN i_ekkn
       WHERE anln1 = i_ekkn-anln1.
    ENDIF.

    IF NOT i_ekko[] IS INITIAL.
      SELECT *
        FROM ekbe
        INTO TABLE i_ekbe
         FOR ALL ENTRIES IN i_ekko
       WHERE ebeln EQ i_ekko-ebeln
        AND  ebelp EQ i_ekko-ebelp.

      it_ekbe[] = i_ekbe[].

      DELETE it_ekbe WHERE vgabe NE '1'.

      SELECT *
        FROM ekbz
        INTO TABLE i_ekbz
         FOR ALL ENTRIES IN i_ekko
       WHERE ebeln EQ i_ekko-ebeln
        AND  ebelp EQ i_ekko-ebelp.

      DELETE i_ekbz WHERE vgabe NE '2'.

      IF NOT it_ekbe[] IS INITIAL.
        SELECT mblnr
               mjahr
               zeile
               bwart
               matnr
               werks
               lifnr
               dmbtr
               menge
               meins
               sjahr
               smbln
               smblp
               ebeln
               ebelp
               aufnr
               budat_mkpf
          FROM mseg
          INTO TABLE i_mseg
           FOR ALL ENTRIES IN it_ekbe
         WHERE mblnr EQ it_ekbe-belnr
          AND  mjahr EQ it_ekbe-gjahr.

        LOOP AT i_mseg INTO w_mseg WHERE smbln IS NOT INITIAL.
          DELETE i_mseg WHERE mblnr = w_mseg-smbln
                         AND  mjahr = w_mseg-sjahr
                         AND  zeile = w_mseg-smblp.

          DELETE i_mseg WHERE mblnr = w_mseg-mblnr
                         AND  mjahr = w_mseg-mjahr
                         AND  zeile = w_mseg-zeile.
        ENDLOOP.

        IF NOT i_mseg[] IS INITIAL.
          SELECT trntyp
                 docyr
                 docno
                 rdoc
                 ryear
                 exbed
                 ecs
                 exaddtax1
            FROM j_1iexchdr
            INTO TABLE i_ex
             FOR ALL ENTRIES IN i_mseg
           WHERE rdoc = i_mseg-mblnr .

          IF i_ex[] IS NOT INITIAL.
            SELECT trntyp
                   docyr
                   docno
                   exbed
                   ecs
                   exaddtax1
                   rdoc1
                   ryear1
                   ritem1
                   rind1
                   rdoc2
                   ryear2
                   ritem2
                   rind2
              FROM j_1iexcdtl
              INTO TABLE i_exi
               FOR ALL ENTRIES IN i_ex
             WHERE trntyp EQ i_ex-trntyp
              AND  docyr  EQ i_ex-docyr
              AND  docno  EQ i_ex-docno.
          ENDIF.
        ENDIF.
      ENDIF.

      it_ekbe[] = i_ekbe[].

      DELETE it_ekbe WHERE vgabe NE '2'.

      IF NOT it_ekbe[] IS INITIAL.
        SELECT belnr
               gjahr
               buzei
               ebeln
               ebelp
               wrbtr
               menge
               meins
               lfbnr
               lfgja
               lfpos
          FROM rseg
          INTO TABLE i_rseg
           FOR ALL ENTRIES IN it_ekbe
         WHERE belnr = it_ekbe-belnr
          AND  gjahr = it_ekbe-gjahr.

        IF NOT i_ekbz[] IS INITIAL.
          SELECT belnr
                 gjahr
                 buzei
                 ebeln
                 ebelp
                 wrbtr
                 menge
                 meins
                 lfbnr
                 lfgja
                 lfpos
            FROM rseg
       APPENDING TABLE i_rseg
             FOR ALL ENTRIES IN i_ekbz
           WHERE belnr = i_ekbz-belnr
            AND  gjahr = i_ekbz-gjahr.
        ENDIF.

        CLEAR : v_item.
        LOOP AT i_rseg INTO w_rseg.
          CONCATENATE w_rseg-belnr w_rseg-gjahr INTO w_rseg-awkey.
          IF v_awkey NE w_rseg-awkey.
            CLEAR : v_item.
          ENDIF.
          v_awkey = w_rseg-awkey.
          v_item = v_item + 1.
          w_rseg-taxps = v_item.
          MODIFY i_rseg FROM w_rseg INDEX sy-tabix.
          CLEAR : w_rseg.
        ENDLOOP.

        IF i_rseg[] IS NOT INITIAL.
          SELECT belnr
                 gjahr
                 kursf
                 xblnr
                 ivtyp
            FROM rbkp
            INTO TABLE i_rbkp
             FOR ALL ENTRIES IN i_rseg
           WHERE belnr EQ i_rseg-belnr
            AND  gjahr EQ i_rseg-gjahr.

          SELECT bukrs
                 belnr
                 gjahr
                 blart
                 budat
                 tcode
                 xblnr
                 stblg
                 stjah
                 awkey
                 xreversal
            FROM bkpf
            INTO TABLE i_bkpf
             FOR ALL ENTRIES IN i_rseg
           WHERE awtyp = 'RMRP'
            AND  awkey = i_rseg-awkey.

          it_bkpf[] = i_bkpf[].

          DELETE it_bkpf WHERE blart NE 'KA'.

          DELETE i_bkpf WHERE blart NE 'RE'.

          IF i_bkpf[] IS NOT INITIAL.
            SELECT bukrs
                   belnr
                   gjahr
                   buzei
                   buzid
                   augdt
                   augbl
                   bschl
                   koart
                   shkzg
                   dmbtr
                   wrbtr
                   ktosl
                   zuonr
                   aufnr
                   anln1
                   lifnr
                   hkont
                   rebzg
                   rebzj
                   rebzz
                   ebeln
                   ebelp
                   auggj
                   taxps
              FROM bseg
              INTO TABLE i_bseg
               FOR ALL ENTRIES IN i_bkpf
             WHERE bukrs EQ i_bkpf-bukrs
              AND  belnr EQ i_bkpf-belnr
              AND  gjahr EQ i_bkpf-gjahr.

            SELECT bukrs
                   lifnr
                   umsks
                   umskz
                   augdt
                   augbl
                   zuonr
                   gjahr
                   belnr
                   buzei
                   budat
                   blart
                   shkzg
                   dmbtr
                   wrbtr
                   ebeln
                   ebelp
                   rebzg
                   rebzj
                   rebzz
                   auggj
              FROM bsik
              INTO TABLE i_bsik
               FOR ALL ENTRIES IN i_bkpf
             WHERE bukrs EQ i_bkpf-bukrs
              AND  rebzg EQ i_bkpf-belnr
              AND  rebzj EQ i_bkpf-gjahr.

            it_bseg[] = i_bseg[].

            DELETE it_bseg WHERE augbl IS INITIAL.

            IF NOT it_bseg[] IS INITIAL.
              SELECT bukrs
                     lifnr
                     umsks
                     umskz
                     augdt
                     augbl
                     zuonr
                     gjahr
                     belnr
                     buzei
                     budat
                     blart
                     shkzg
                     dmbtr
                     wrbtr
                     ebeln
                     ebelp
                     rebzg
                     rebzj
                     rebzz
                     auggj
                FROM bsak
           APPENDING TABLE i_bsik
                 FOR ALL ENTRIES IN it_bseg
               WHERE bukrs EQ it_bseg-bukrs
                AND  augbl EQ it_bseg-augbl
                AND  auggj EQ it_bseg-auggj.
            ENDIF.

            DELETE i_bsik WHERE blart NE 'KZ'
*                           AND  blart NE 'KA'
                           AND  blart NE 'SA'
                           AND  blart NE 'ZP'.
          ENDIF.
        ENDIF.
      ENDIF.

      IF NOT it_bkpf[] IS INITIAL.
        SELECT bukrs
               belnr
               gjahr
               buzei
               buzid
               augdt
               augbl
               bschl
               koart
               shkzg
               dmbtr
               wrbtr
               ktosl
               zuonr
               aufnr
               anln1
               lifnr
               hkont
               rebzg
               rebzj
               rebzz
               ebeln
               ebelp
               auggj
               taxps
          FROM bseg
          INTO TABLE it_bseg
           FOR ALL ENTRIES IN it_bkpf
         WHERE bukrs EQ it_bkpf-bukrs
          AND  belnr EQ it_bkpf-belnr
          AND  gjahr EQ it_bkpf-gjahr.
      ENDIF.
    ENDIF.
  ENDIF.

* For Direct FI Postings Details
  IF NOT c_fi IS INITIAL.
    SELECT bukrs
           belnr
           gjahr
           blart
           budat
           tcode
           xblnr
           stblg
           stjah
           awkey
           xreversal
      FROM bkpf
      INTO TABLE i_dbkpf
     WHERE blart IN ('KR' , 'SA' , 'AA')
      AND  budat IN s_bedat.

*    DELETE i_dbkpf WHERE xrev IS NOT INITIAL.

    DELETE i_dbkpf WHERE tcode NE 'FB01'.

    IF NOT i_dbkpf[] IS INITIAL.
      SELECT bukrs
             belnr
             gjahr
             buzei
             buzid
             augdt
             augbl
             bschl
             koart
             shkzg
             dmbtr
             wrbtr
             ktosl
             zuonr
             aufnr
             anln1
             lifnr
             hkont
             rebzg
             rebzj
             rebzz
             ebeln
             ebelp
             auggj
             taxps
        FROM bseg
        INTO TABLE it_dbseg
         FOR ALL ENTRIES IN i_dbkpf
       WHERE bukrs EQ i_dbkpf-bukrs
        AND  belnr EQ i_dbkpf-belnr
        AND  gjahr EQ i_dbkpf-gjahr.

      i_dbseg[] = it_dbseg[].

      DELETE i_dbseg WHERE lifnr IS INITIAL.

      SORT i_dbseg BY lifnr.

      DELETE ADJACENT DUPLICATES FROM i_dbseg COMPARING lifnr.

      IF NOT i_dbseg[] IS INITIAL.
        SELECT lifnr
               name1
          FROM lfa1
          INTO TABLE it_lfa1
           FOR ALL ENTRIES IN i_dbseg
         WHERE lifnr = i_dbseg-lifnr.
      ENDIF.

      i_dbseg[] = it_dbseg[].

      DELETE i_dbseg WHERE anln1 IS INITIAL.

      SORT i_dbseg BY anln1.

      DELETE ADJACENT DUPLICATES FROM i_dbseg COMPARING anln1.

      IF NOT i_dbseg[] IS INITIAL.
        SELECT bukrs
               anln1
               txt50
          FROM anla
          INTO TABLE it_anla
           FOR ALL ENTRIES IN i_dbseg
         WHERE anln1 = i_dbseg-anln1.
      ENDIF.

      i_dbseg[] = it_dbseg[].

      DELETE i_dbseg WHERE hkont NE '0021119000'
                      OR   koart NE 'A'.

      DELETE i_dbseg WHERE bschl NE '70'
                      AND  bschl NE '75'.

      IF NOT i_dbseg[] IS INITIAL.
        SELECT bukrs
               lifnr
               umsks
               umskz
               augdt
               augbl
               zuonr
               gjahr
               belnr
               buzei
               budat
               blart
               shkzg
               dmbtr
               wrbtr
               ebeln
               ebelp
               rebzg
               rebzj
               rebzz
               auggj
          FROM bsik
          INTO TABLE i_dbsik
           FOR ALL ENTRIES IN i_dbkpf
         WHERE bukrs EQ i_dbkpf-bukrs
          AND  rebzg EQ i_dbkpf-belnr
          AND  rebzj EQ i_dbkpf-gjahr.

        it_tbseg[] = it_dbseg[].

        DELETE it_tbseg WHERE augbl IS INITIAL.

        IF NOT it_tbseg[] IS INITIAL.
          SELECT bukrs
                 lifnr
                 umsks
                 umskz
                 augdt
                 augbl
                 zuonr
                 gjahr
                 belnr
                 buzei
                 budat
                 blart
                 shkzg
                 dmbtr
                 wrbtr
                 ebeln
                 ebelp
                 rebzg
                 rebzj
                 rebzz
                 auggj
            FROM bsak
       APPENDING TABLE i_dbsik
             FOR ALL ENTRIES IN it_tbseg
           WHERE bukrs EQ it_tbseg-bukrs
            AND  augbl EQ it_tbseg-augbl
            AND  auggj EQ it_tbseg-auggj.
        ENDIF.

        DELETE i_dbsik WHERE blart NE 'KZ'
*                        AND  blart NE 'KA'
                        AND  blart NE 'SA'
                        AND  blart NE 'ZP'.
      ENDIF.
    ENDIF.
  ENDIF.
  IF i_ekko[]  IS INITIAL AND
     i_dbseg[] IS INITIAL.
    MESSAGE i008(zmsg) WITH 'No Data Exists for given selection'.
  ENDIF.
ENDFORM.                    "select_data

*&---------------------------------------------------------------------*
*&      Form  PROCESS_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM process_data .
  CLEAR : it_dcost[],
          i_dcost[].

  it_dcost[] = i_bseg[].

  DELETE it_dcost WHERE buzid NE 'G'.

  DELETE it_dcost WHERE ebeln IS INITIAL.

  DELETE it_dcost WHERE ebelp IS INITIAL.

  CLEAR : w_bseg.
  LOOP AT it_dcost INTO w_bseg.
    MOVE : w_bseg-bukrs          TO wa_bseg-bukrs,
           w_bseg-belnr          TO wa_bseg-belnr,
           w_bseg-gjahr          TO wa_bseg-gjahr,
           w_bseg-wrbtr          TO wa_bseg-wrbtr,
           w_bseg-ebeln          TO wa_bseg-ebeln,
           w_bseg-ebelp          TO wa_bseg-ebelp.

    COLLECT wa_bseg INTO i_dcost.

    CLEAR : w_bseg,
            wa_bseg.
  ENDLOOP.

  CLEAR : w_ekko.
  LOOP AT i_ekko INTO w_ekko.
    MOVE : w_ekko-ebeln      TO w_final-ebeln,
           w_ekko-ebelp      TO w_final-ebelp,
           w_ekko-lifnr      TO w_final-lifnr,
           w_ekko-matnr      TO w_final-matnr,
           w_ekko-txz01      TO w_final-txz01.

    CLEAR : w_lfa1.
    READ TABLE i_lfa1 INTO w_lfa1
                      WITH KEY lifnr = w_ekko-lifnr.
    IF sy-subrc EQ 0.
      w_final-name1 = w_lfa1-name1.
    ENDIF.

    CLEAR : w_ekkn.
    READ TABLE i_ekkn INTO w_ekkn
                      WITH KEY ebeln = w_ekko-ebeln
                               ebelp = w_ekko-ebelp.
    IF sy-subrc EQ 0.
      w_final-sakto = w_ekkn-sakto.
      w_final-anln1 = w_ekkn-anln1.
      CLEAR : w_anla.
      READ TABLE i_anla INTO w_anla
                        WITH KEY anln1 = w_ekkn-anln1.
      IF sy-subrc EQ 0.
        w_final-txt50 = w_anla-txt50.
      ENDIF.
    ENDIF.

    CLEAR : w_ekbe.
    LOOP AT i_ekbe INTO w_ekbe WHERE ebeln EQ w_ekko-ebeln
                                AND  ebelp EQ w_ekko-ebelp
                                AND  vgabe EQ '2'.
      v_buzei = w_ekbe-buzei.
      w_final-menge = w_ekbe-menge.
      CLEAR : w_rseg.
      READ TABLE i_rseg ASSIGNING <fs_rseg> "INTO w_rseg
                        WITH KEY belnr = w_ekbe-belnr
                                 gjahr = w_ekbe-gjahr
                                 buzei = v_buzei.
      IF <fs_rseg> IS ASSIGNED. "sy-subrc IS INITIAL.
        w_final-wrbtr = <fs_rseg>-wrbtr.
*        w_final-menge = w_rseg-menge.
        w_final-meins = <fs_rseg>-meins.
        w_final-mblnr = <fs_rseg>-lfbnr.

        CLEAR : w_rbkp.
        READ TABLE i_rbkp INTO w_rbkp
                          WITH KEY belnr = <fs_rseg>-belnr
                                   gjahr = <fs_rseg>-gjahr.
        IF sy-subrc IS INITIAL.
          w_final-xblnr = w_rbkp-xblnr.
          w_final-wrbtr = w_final-wrbtr * w_rbkp-kursf.
        ENDIF.

        CLEAR : w_mseg.
        READ TABLE i_mseg INTO w_mseg
                          WITH KEY mblnr = <fs_rseg>-lfbnr
                                   mjahr = <fs_rseg>-lfgja
                                   zeile = <fs_rseg>-lfpos.
        IF sy-subrc EQ 0.
          w_final-aufnr = w_mseg-aufnr.
          w_final-werks = w_mseg-werks.
          w_final-budat_mkpf = w_mseg-budat_mkpf.

          IF <fs_rseg>-read IS INITIAL.
            CLEAR : w_exi.
            READ TABLE i_exi INTO w_exi
                             WITH KEY rdoc2  = w_mseg-mblnr
                                      ryear2 = w_mseg-mjahr
                                      ritem2 = w_mseg-zeile.
            IF sy-subrc IS INITIAL.
              w_final-examount = w_exi-exbed +
                                 w_exi-ecs   +
                                 w_exi-exaddtax1.
            ENDIF.
          ENDIF.
        ENDIF.

        CLEAR : w_bkpf.
        READ TABLE i_bkpf INTO w_bkpf
                          WITH KEY awkey = <fs_rseg>-awkey.
        IF sy-subrc IS INITIAL.
          MOVE : w_bkpf-belnr     TO w_final-belnr,
                 w_bkpf-gjahr     TO w_final-gjahr,
                 w_bkpf-bukrs     TO w_final-bukrs,
                 w_bkpf-blart     TO w_final-blart,
                 w_bkpf-budat     TO w_final-budat.

          IF <fs_rseg>-read IS INITIAL.

            CLEAR : w_bseg.
            READ TABLE i_dcost INTO w_bseg
                               WITH KEY bukrs = w_bkpf-bukrs
                                        belnr = w_bkpf-belnr
                                        gjahr = w_bkpf-gjahr
                                        ebeln = w_ekbe-ebeln
                                        ebelp = w_ekbe-ebelp.
            IF sy-subrc IS INITIAL.
              w_final-dcost = w_bseg-dmbtr.
            ENDIF.

            CLEAR : w_bseg.
            READ TABLE i_bseg INTO w_bseg
                              WITH KEY bukrs = w_bkpf-bukrs
                                       belnr = w_bkpf-belnr
                                       gjahr = w_bkpf-gjahr
                                       buzid = 'W'
                                       taxps = <fs_rseg>-taxps.
            IF sy-subrc IS INITIAL.
              w_final-iamount = w_bseg-dmbtr - w_final-wrbtr.
            ENDIF.

            CLEAR : w_bseg.
            READ TABLE i_bseg INTO w_bseg
                              WITH KEY bukrs = w_bkpf-bukrs
                                       belnr = w_bkpf-belnr
                                       gjahr = w_bkpf-gjahr
                                       hkont = w_final-sakto
                                       taxps = <fs_rseg>-taxps.
            IF sy-subrc IS INITIAL.
              IF w_bseg-shkzg EQ 'H'.
                w_bseg-dmbtr = w_bseg-dmbtr * -1.
              ENDIF.
              w_final-iamount = w_bseg-dmbtr + w_final-iamount.
            ENDIF.

            CLEAR : wa_bseg.
            READ TABLE i_bseg INTO wa_bseg
                              WITH KEY bukrs = w_bkpf-bukrs
                                       belnr = w_bkpf-belnr
                                       gjahr = w_bkpf-gjahr
                                       koart = 'K'.
            IF sy-subrc IS INITIAL.
              v_lamt = wa_bseg-dmbtr.
            ENDIF.

            CLEAR : w_bseg.
            READ TABLE i_bseg INTO w_bseg
                              WITH KEY bukrs = w_bkpf-bukrs
                                       belnr = w_bkpf-belnr
                                       gjahr = w_bkpf-gjahr
                                       hkont = '0016200010'
                                       taxps = <fs_rseg>-taxps.
            IF sy-subrc IS INITIAL.
              w_final-vamount = w_bseg-dmbtr.
            ENDIF.

            CLEAR : w_bseg,
                    w_final-samount.
            READ TABLE i_bseg INTO w_bseg
                              WITH KEY bukrs = w_bkpf-bukrs
                                       belnr = w_bkpf-belnr
                                       gjahr = w_bkpf-gjahr
                                       hkont = '0025110150'
                                       taxps = <fs_rseg>-taxps.
            IF sy-subrc IS INITIAL.
              w_final-samount = w_bseg-dmbtr.
            ENDIF.

            CLEAR : w_bseg.
            READ TABLE i_bseg INTO w_bseg
                              WITH KEY bukrs = w_bkpf-bukrs
                                       belnr = w_bkpf-belnr
                                       gjahr = w_bkpf-gjahr
                                       hkont = '0025110151'
                                       taxps = <fs_rseg>-taxps.
            IF sy-subrc IS INITIAL.
              w_final-samount = w_final-samount + w_bseg-dmbtr.
            ENDIF.

            CLEAR : w_bseg.
            READ TABLE i_bseg INTO w_bseg
                              WITH KEY bukrs = w_bkpf-bukrs
                                       belnr = w_bkpf-belnr
                                       gjahr = w_bkpf-gjahr
                                       hkont = '0025110152'
                                       taxps = <fs_rseg>-taxps.
            IF sy-subrc IS INITIAL.
              w_final-samount = w_final-samount + w_bseg-dmbtr.
            ENDIF.

            v_amt = w_final-wrbtr    +
                    w_final-examount +
                    w_final-iamount  +
                    w_final-samount  +
                    w_final-dcost    +
                    w_final-vamount.

            CLEAR : w_bseg,
                    v_wamt.
            READ TABLE i_bseg INTO w_bseg
                              WITH KEY bukrs = w_bkpf-bukrs
                                       belnr = w_bkpf-belnr
                                       gjahr = w_bkpf-gjahr
                                       hkont = '0016210000'.
            IF sy-subrc IS INITIAL.
              v_wamt = w_bseg-dmbtr.
            ENDIF.

            CLEAR : w_bseg,
                    v_tamt.
            READ TABLE i_bseg INTO w_bseg
                              WITH KEY bukrs = w_bkpf-bukrs
                                       belnr = w_bkpf-belnr
                                       gjahr = w_bkpf-gjahr
                                       hkont = '0016210010'.
            IF sy-subrc IS INITIAL.
              v_tamt = w_bseg-dmbtr.
            ELSE.
              CLEAR : w_bseg.
              READ TABLE i_bseg INTO w_bseg
                                WITH KEY bukrs = w_bkpf-bukrs
                                         belnr = w_bkpf-belnr
                                         gjahr = w_bkpf-gjahr
                                         hkont = '0016210020'.
              IF sy-subrc IS INITIAL.
                v_tamt = w_bseg-dmbtr.
              ELSE.
                CLEAR : w_bseg.
                READ TABLE i_bseg INTO w_bseg
                                  WITH KEY bukrs = w_bkpf-bukrs
                                           belnr = w_bkpf-belnr
                                           gjahr = w_bkpf-gjahr
                                           hkont = '0016210030'.
                IF sy-subrc IS INITIAL.
                  v_tamt = w_bseg-dmbtr.
                ELSE.
                  CLEAR : w_bseg.
                  READ TABLE i_bseg INTO w_bseg
                                    WITH KEY bukrs = w_bkpf-bukrs
                                             belnr = w_bkpf-belnr
                                             gjahr = w_bkpf-gjahr
                                             hkont = '0016210040'.
                  IF sy-subrc IS INITIAL.
                    v_tamt = w_bseg-dmbtr.
                  ELSE.
                    CLEAR : w_bseg.
                    READ TABLE i_bseg INTO w_bseg
                                      WITH KEY bukrs = w_bkpf-bukrs
                                               belnr = w_bkpf-belnr
                                               gjahr = w_bkpf-gjahr
                                               hkont = '0016210050'.
                    IF sy-subrc IS INITIAL.
                      v_tamt = w_bseg-dmbtr.
                    ELSE.
                      CLEAR : w_bseg.
                      READ TABLE i_bseg INTO w_bseg
                                        WITH KEY bukrs = w_bkpf-bukrs
                                                 belnr = w_bkpf-belnr
                                                 gjahr = w_bkpf-gjahr
                                                 hkont = '0016210060'.
                      IF sy-subrc IS INITIAL.
                        v_tamt = w_bseg-dmbtr.
                      ELSE.
                        CLEAR : w_bseg.
                        READ TABLE i_bseg INTO w_bseg
                                          WITH KEY bukrs = w_bkpf-bukrs
                                                   belnr = w_bkpf-belnr
                                                   gjahr = w_bkpf-gjahr
                                                   hkont = '0016210070'.
                        IF sy-subrc IS INITIAL.
                          v_tamt = w_bseg-dmbtr.
                        ELSE.
                          CLEAR : w_bseg.
                          READ TABLE i_bseg
                                INTO w_bseg
                                WITH KEY bukrs = w_bkpf-bukrs
                                         belnr = w_bkpf-belnr
                                         gjahr = w_bkpf-gjahr
                                         hkont = '0016210080'.
                          IF sy-subrc IS INITIAL.
                            v_tamt = w_bseg-dmbtr.
                          ENDIF.
                        ENDIF.
                      ENDIF.
                    ENDIF.
                  ENDIF.
                ENDIF.
              ENDIF.
            ENDIF.

            IF NOT v_wamt IS INITIAL OR
               NOT v_tamt IS INITIAL.

              v_lamt = v_lamt + v_wamt + v_tamt.

              w_final-wamount = ( v_amt / v_lamt ) * v_wamt.

              w_final-tdamount = ( v_amt / v_lamt ) * v_tamt.
            ENDIF.

            w_final-tamount = w_final-wrbtr    +
                              w_final-examount +
                              w_final-iamount  +
                              w_final-samount  +
                              w_final-dcost    +
                              w_final-vamount  -
                              w_final-wamount  -
                              w_final-tdamount.
          ENDIF.
        ENDIF.

        IF w_rbkp-ivtyp EQ '5'.
          w_final-wrbtr     =  w_final-wrbtr    * -1.
          w_final-examount  =  w_final-examount * -1.
          w_final-iamount   =  w_final-iamount  * -1.
          w_final-samount   =  w_final-samount  * -1.
          w_final-dcost     =  w_final-dcost    * -1.
          w_final-vamount   =  w_final-vamount  * -1.
          w_final-wamount   =  w_final-wamount  * -1.
          w_final-tdamount  =  w_final-tdamount * -1.
          w_final-tamount   =  w_final-tamount  * -1.
          w_final-menge     =  w_final-menge    * -1.
        ENDIF.

        IF <fs_rseg>-read IS INITIAL.
          v_bamt = w_final-tamount. " - w_final-dwrbtr.
        ENDIF.

        CLEAR : wa_bkpf.
        READ TABLE it_bkpf INTO wa_bkpf
                          WITH KEY awkey = <fs_rseg>-awkey.
        IF sy-subrc IS INITIAL.
          CLEAR : wa_ekbe.
          READ TABLE i_ekbe INTO wa_ekbe
                            WITH KEY ebeln = w_ekko-ebeln
                                     ebelp = w_ekko-ebelp
                                     vgabe = '4'.
          IF sy-subrc IS INITIAL.
            CLEAR : w_dbseg.
            READ TABLE it_bseg INTO w_dbseg
                               WITH KEY bukrs = wa_bkpf-bukrs
                                        belnr = wa_bkpf-belnr
                                        gjahr = wa_bkpf-gjahr
                                        rebzg = wa_ekbe-belnr
                                        rebzj = wa_ekbe-gjahr
                                        rebzz = wa_ekbe-buzei.
            IF sy-subrc IS INITIAL.
              w_final-dbelnr = wa_ekbe-belnr.
              w_final-dgjahr = wa_ekbe-gjahr.
              w_final-dbudat = wa_ekbe-budat.
              w_final-dwrbtr = w_dbseg-dmbtr.

              IF  v_bamt LE w_dbseg-dmbtr.
                CLEAR : v_bamt.
              ELSE.
                v_bamt = v_bamt - w_dbseg-dmbtr.
              ENDIF.

              DELETE i_bsik WHERE bukrs EQ wa_bkpf-bukrs
                             AND  belnr EQ wa_ekbe-belnr
                             AND  gjahr EQ wa_ekbe-gjahr.
            ENDIF.
          ENDIF.
        ENDIF.

        READ TABLE i_bsik ASSIGNING <fs_bsik>
                           WITH KEY bukrs = wa_bseg-bukrs
                                    rebzg = wa_bseg-belnr
                                    rebzj = wa_bseg-gjahr
                                    rebzz = wa_bseg-buzei
*                                    ebeln = w_ekko-ebeln
*                                    ebelp = w_ekko-ebelp
                                    read  = ''.
        IF <fs_bsik> IS ASSIGNED.
          w_final-pbelnr = <fs_bsik>-belnr.
          w_final-pgjahr = <fs_bsik>-rebzj.
          w_final-pbudat = <fs_bsik>-budat.

          v_bal = v_bamt.

          IF  v_bamt LE <fs_bsik>-dmbtr.
            w_final-pwrbtr = v_bamt.
            CLEAR : v_bamt.
          ELSE.
            w_final-pwrbtr = <fs_bsik>-dmbtr.
            v_bamt = v_bamt - <fs_bsik>-dmbtr.
          ENDIF.

*          <fs_bsik>-read = 'X'.
          IF <fs_bsik>-dmbtr GE v_bal. "w_final-tamount.
            <fs_bsik>-dmbtr = <fs_bsik>-dmbtr - v_bal.
          ELSE.
            <fs_bsik>-read = 'X'.
            CLEAR <fs_bsik>-dmbtr.
          ENDIF.

          UNASSIGN <fs_bsik>.
        ELSEIF wa_bseg-augbl IS NOT INITIAL.
          READ TABLE i_bsik ASSIGNING <fs_bsik>
                             WITH KEY bukrs = wa_bseg-bukrs
                                      augbl = wa_bseg-augbl
                                      auggj = wa_bseg-auggj
*                                      ebeln = w_ekko-ebeln
*                                      ebelp = w_ekko-ebelp
                                      read  = ''.
          IF <fs_bsik> IS ASSIGNED.
            w_final-pbelnr = <fs_bsik>-belnr.
            w_final-pgjahr = <fs_bsik>-auggj.
            w_final-pbudat = <fs_bsik>-budat.

            v_bal = v_bamt.

            IF  v_bamt LE <fs_bsik>-dmbtr.
              w_final-pwrbtr = v_bamt.
              CLEAR : v_bamt.
            ELSE.
              w_final-pwrbtr = <fs_bsik>-dmbtr.
              v_bamt = v_bamt - <fs_bsik>-dmbtr.
            ENDIF.

*            <fs_bsik>-read = 'X'.
            IF <fs_bsik>-dmbtr GE v_bal. "w_final-tamount.
              <fs_bsik>-dmbtr = <fs_bsik>-dmbtr - v_bal.
            ELSE.
              <fs_bsik>-read = 'X'.
              CLEAR <fs_bsik>-dmbtr.
            ENDIF.

            UNASSIGN <fs_bsik>.
          ENDIF.
        ENDIF.

        w_final-twrbtr = w_final-pwrbtr + w_final-dwrbtr.

        APPEND w_final TO i_final.
        CLEAR : w_final-wrbtr,
                w_final-menge,
                w_final-examount,
                w_final-iamount,
                w_final-vamount,
                w_final-samount,
                w_final-wamount,
                w_final-tdamount,
                w_final-dcost,
                w_final-tamount,
                w_final-meins,
                w_final-pbelnr,
                w_final-pgjahr,
                w_final-pwrbtr,
                w_final-pbudat,
                w_final-dbelnr,
                w_final-dgjahr,
                w_final-dwrbtr,
                w_final-dbudat,
                v_amt,
                v_lamt,
                v_tamt,
                v_wamt.

        IF NOT v_bamt IS INITIAL.
          LOOP AT i_bsik ASSIGNING <fs_bsik>
                             WHERE bukrs = wa_bseg-bukrs
                              AND  rebzg = wa_bseg-belnr
                              AND  rebzj = wa_bseg-gjahr
                              AND  rebzz = wa_bseg-buzei
*                              AND  ebeln = w_ekko-ebeln
*                              AND  ebelp = w_ekko-ebelp
                              AND  read  = ''.
            w_final-pbelnr = <fs_bsik>-belnr.
            w_final-pgjahr = <fs_bsik>-rebzj.
            w_final-pbudat = <fs_bsik>-budat.

            IF  v_bamt LE <fs_bsik>-dmbtr.
              w_final-pwrbtr = v_bamt.
              CLEAR : v_bamt.
            ELSE.
              w_final-pwrbtr = <fs_bsik>-dmbtr.
              v_bamt = v_bamt - <fs_bsik>-dmbtr.
            ENDIF.

*            <fs_bsik>-read = 'X'.
            IF <fs_bsik>-dmbtr GT v_bal. "w_final-tamount.
              <fs_bsik>-dmbtr = <fs_bsik>-dmbtr - v_bal.
            ELSE.
              <fs_bsik>-read = 'X'.
              CLEAR <fs_bsik>-dmbtr.
            ENDIF.

            w_final-twrbtr = w_final-pwrbtr + w_final-dwrbtr.

            APPEND w_final TO i_final.
            CLEAR : w_final-pbelnr,
                    w_final-pwrbtr,
                    w_final-pbudat.

            IF v_bamt IS INITIAL.
              EXIT.
            ENDIF.
          ENDLOOP.
*          IF NOT sy-subrc IS INITIAL.
          IF NOT v_bamt IS INITIAL.
            IF NOT wa_bseg-augbl IS INITIAL.
              LOOP AT i_bsik ASSIGNING <fs_bsik>
                                 WHERE bukrs = wa_bseg-bukrs
                                  AND  augbl = wa_bseg-augbl
                                  AND  auggj = wa_bseg-auggj
*                                  AND  ebeln = w_ekko-ebeln
*                                  AND  ebelp = w_ekko-ebelp
                                  AND  read  = ''.
                w_final-pbelnr = <fs_bsik>-belnr.
                w_final-pgjahr = <fs_bsik>-auggj.
                w_final-pbudat = <fs_bsik>-budat.

                v_bal = v_bamt.

                IF  v_bamt LE <fs_bsik>-dmbtr.
                  w_final-pwrbtr = v_bamt.
                  CLEAR : v_bamt.
                ELSE.
                  w_final-pwrbtr = <fs_bsik>-dmbtr.
                  v_bamt = v_bamt - <fs_bsik>-dmbtr.
                ENDIF.

*                <fs_bsik>-read = 'X'.
                IF <fs_bsik>-dmbtr GE v_bal. "w_final-tamount.
                  <fs_bsik>-dmbtr = <fs_bsik>-dmbtr - v_bal.
                ELSE.
                  <fs_bsik>-read = 'X'.
                  CLEAR <fs_bsik>-dmbtr.
                ENDIF.

                w_final-twrbtr = w_final-pwrbtr + w_final-dwrbtr.

                APPEND w_final TO i_final.
                CLEAR : w_final-pbelnr,
                        w_final-pwrbtr,
                        w_final-pbudat.

                IF v_bamt IS INITIAL.
                  EXIT.
                ENDIF.
              ENDLOOP.
            ENDIF.
          ENDIF.
        ENDIF.
        IF <fs_bsik> IS ASSIGNED.
          UNASSIGN <fs_bsik>.
        ENDIF.
        IF <fs_rseg>-read IS INITIAL.
          <fs_rseg>-read = 'X'.
        ENDIF.
        UNASSIGN <fs_rseg>.
      ENDIF.
      CLEAR : w_ekbe.

      CLEAR : w_bsik-read.
      MODIFY i_bsik FROM w_bsik TRANSPORTING read
                                       WHERE bukrs = wa_bseg-bukrs
                                        AND  rebzg = wa_bseg-belnr
                                        AND  rebzj = wa_bseg-gjahr.

      IF NOT wa_bseg-augbl IS INITIAL.
        MODIFY i_bsik FROM w_bsik TRANSPORTING read
                                         WHERE bukrs = wa_bseg-bukrs
                                          AND  augbl = wa_bseg-augbl
                                          AND  auggj = wa_bseg-auggj.
      ENDIF.

      DELETE i_bsik WHERE dmbtr LE '0.00'.

      CLEAR v_bamt.
    ENDLOOP.

    CLEAR : w_ekbz.
    LOOP AT i_ekbz INTO w_ekbz WHERE ebeln EQ w_ekko-ebeln
                                AND  ebelp EQ w_ekko-ebelp.
      v_buzei = w_ekbz-buzei.
      w_final-menge = w_ekbz-menge.
      CLEAR : w_rseg.
      READ TABLE i_rseg ASSIGNING <fs_rseg>
                        WITH KEY belnr = w_ekbz-belnr
                                 gjahr = w_ekbz-gjahr
                                 buzei = v_buzei.
      IF <fs_rseg> IS ASSIGNED.
        w_final-wrbtr = <fs_rseg>-wrbtr.
        w_final-meins = <fs_rseg>-meins.
        w_final-mblnr = <fs_rseg>-lfbnr.

        CLEAR : w_rbkp.
        READ TABLE i_rbkp INTO w_rbkp
                          WITH KEY belnr = <fs_rseg>-belnr
                                   gjahr = <fs_rseg>-gjahr.
        IF sy-subrc IS INITIAL.
          w_final-xblnr = w_rbkp-xblnr.
          w_final-wrbtr = w_final-wrbtr * w_rbkp-kursf.
          w_final-tamount = w_final-wrbtr.
        ENDIF.

        CLEAR : w_bkpf.
        READ TABLE i_bkpf INTO w_bkpf
                          WITH KEY awkey = <fs_rseg>-awkey.
        IF sy-subrc IS INITIAL.
          MOVE : w_bkpf-belnr     TO w_final-belnr,
                 w_bkpf-gjahr     TO w_final-gjahr,
                 w_bkpf-bukrs     TO w_final-bukrs,
                 w_bkpf-blart     TO w_final-blart,
                 w_bkpf-budat     TO w_final-budat.

          CLEAR : wa_bseg.
          READ TABLE i_bseg INTO wa_bseg
                            WITH KEY bukrs = w_bkpf-bukrs
                                     belnr = w_bkpf-belnr
                                     gjahr = w_bkpf-gjahr
                                     koart = 'K'.
          IF sy-subrc IS INITIAL.
            v_lamt = wa_bseg-dmbtr.
          ENDIF.

          CLEAR : w_bseg.
          READ TABLE i_bseg INTO w_bseg
                            WITH KEY bukrs = w_bkpf-bukrs
                                     belnr = w_bkpf-belnr
                                     gjahr = w_bkpf-gjahr
                                     hkont = '0016210200'
                                     taxps = <fs_rseg>-taxps.
          IF sy-subrc IS INITIAL.
            w_final-gtaamt = w_final-gtaamt + w_bseg-dmbtr.
          ENDIF.

          CLEAR : w_bseg.
          READ TABLE i_bseg INTO w_bseg
                            WITH KEY bukrs = w_bkpf-bukrs
                                     belnr = w_bkpf-belnr
                                     gjahr = w_bkpf-gjahr
                                     hkont = '0016210341'
                                     taxps = <fs_rseg>-taxps.
          IF sy-subrc IS INITIAL.
            w_final-gtaamt = w_final-gtaamt + w_bseg-dmbtr.
          ENDIF.

          IF w_rbkp-ivtyp EQ '5'.
            w_final-wrbtr     =  w_final-wrbtr    * -1.
            w_final-tamount   =  w_final-tamount  * -1.
            w_final-gtaamt    =  w_final-gtaamt   * -1.
            w_final-menge     =  w_final-menge    * -1.
          ENDIF.

          IF <fs_rseg>-read IS INITIAL.
            v_bamt = w_final-tamount.
          ENDIF.

          READ TABLE i_bsik ASSIGNING <fs_bsik>
                             WITH KEY bukrs = wa_bseg-bukrs
                                      rebzg = wa_bseg-belnr
                                      rebzj = wa_bseg-gjahr
                                      rebzz = wa_bseg-buzei
                                      read  = ''.
          IF <fs_bsik> IS ASSIGNED.
            w_final-pbelnr = <fs_bsik>-belnr.
            w_final-pgjahr = <fs_bsik>-rebzj.
            w_final-pbudat = <fs_bsik>-budat.

            v_bal = v_bamt.

            IF  v_bamt LE <fs_bsik>-dmbtr.
              w_final-pwrbtr = v_bamt.
              CLEAR : v_bamt.
            ELSE.
              w_final-pwrbtr = <fs_bsik>-dmbtr.
              v_bamt = v_bamt - <fs_bsik>-dmbtr.
            ENDIF.

            IF <fs_bsik>-dmbtr GE v_bal.
              <fs_bsik>-dmbtr = <fs_bsik>-dmbtr - v_bal.
            ELSE.
              <fs_bsik>-read = 'X'.
              CLEAR <fs_bsik>-dmbtr.
            ENDIF.

            UNASSIGN <fs_bsik>.
          ELSEIF wa_bseg-augbl IS NOT INITIAL.
            READ TABLE i_bsik ASSIGNING <fs_bsik>
                               WITH KEY bukrs = wa_bseg-bukrs
                                        augbl = wa_bseg-augbl
                                        auggj = wa_bseg-auggj
                                        read  = ''.
            IF <fs_bsik> IS ASSIGNED.
              w_final-pbelnr = <fs_bsik>-belnr.
              w_final-pgjahr = <fs_bsik>-auggj.
              w_final-pbudat = <fs_bsik>-budat.

              v_bal = v_bamt.

              IF  v_bamt LE <fs_bsik>-dmbtr.
                w_final-pwrbtr = v_bamt.
                CLEAR : v_bamt.
              ELSE.
                w_final-pwrbtr = <fs_bsik>-dmbtr.
                v_bamt = v_bamt - <fs_bsik>-dmbtr.
              ENDIF.

              IF <fs_bsik>-dmbtr GE w_final-tamount.
                <fs_bsik>-dmbtr = <fs_bsik>-dmbtr - v_bal.
              ELSE.
                <fs_bsik>-read = 'X'.
                CLEAR <fs_bsik>-dmbtr.
              ENDIF.

              UNASSIGN <fs_bsik>.
            ENDIF.
          ENDIF.

          w_final-twrbtr = w_final-pwrbtr + w_final-dwrbtr.

          APPEND w_final TO i_final.
          CLEAR : w_final-wrbtr,
                  w_final-menge,
                  w_final-examount,
                  w_final-iamount,
                  w_final-vamount,
                  w_final-samount,
                  w_final-wamount,
                  w_final-tdamount,
                  w_final-dcost,
                  w_final-tamount,
                  w_final-meins,
                  w_final-pbelnr,
                  w_final-pgjahr,
                  w_final-pwrbtr,
                  w_final-pbudat,
                  w_final-dbelnr,
                  w_final-dgjahr,
                  w_final-dwrbtr,
                  w_final-dbudat,
                  v_lamt.

          IF NOT v_bamt IS INITIAL.
            LOOP AT i_bsik ASSIGNING <fs_bsik>
                               WHERE bukrs = wa_bseg-bukrs
                                AND  rebzg = wa_bseg-belnr
                                AND  rebzj = wa_bseg-gjahr
                                AND  rebzz = wa_bseg-buzei
                                AND  read  = ''.
              w_final-pbelnr = <fs_bsik>-belnr.
              w_final-pgjahr = <fs_bsik>-rebzj.
              w_final-pbudat = <fs_bsik>-budat.

              v_bal = v_bamt.

              IF  v_bamt LE <fs_bsik>-dmbtr.
                w_final-pwrbtr = v_bamt.
                CLEAR : v_bamt.
              ELSE.
                w_final-pwrbtr = <fs_bsik>-dmbtr.
                v_bamt = v_bamt - <fs_bsik>-dmbtr.
              ENDIF.

              IF <fs_bsik>-dmbtr GT v_bal. "w_final-tamount.
                <fs_bsik>-dmbtr = <fs_bsik>-dmbtr - v_bal.
              ELSE.
                <fs_bsik>-read = 'X'.
                CLEAR <fs_bsik>-dmbtr.
              ENDIF.

              w_final-twrbtr = w_final-pwrbtr + w_final-dwrbtr.

              APPEND w_final TO i_final.
              CLEAR : w_final-pbelnr,
                      w_final-pwrbtr,
                      w_final-pbudat.

              IF v_bamt IS INITIAL.
                EXIT.
              ENDIF.
            ENDLOOP.
            IF NOT v_bamt IS INITIAL.
              IF NOT wa_bseg-augbl IS INITIAL.
                LOOP AT i_bsik ASSIGNING <fs_bsik>
                                   WHERE bukrs = wa_bseg-bukrs
                                    AND  augbl = wa_bseg-augbl
                                    AND  auggj = wa_bseg-auggj
                                    AND  read  = ''.
                  w_final-pbelnr = <fs_bsik>-belnr.
                  w_final-pgjahr = <fs_bsik>-auggj.
                  w_final-pbudat = <fs_bsik>-budat.

                  v_bal = v_bamt.

                  IF  v_bamt LE <fs_bsik>-dmbtr.
                    w_final-pwrbtr = v_bamt.
                    CLEAR : v_bamt.
                  ELSE.
                    w_final-pwrbtr = <fs_bsik>-dmbtr.
                    v_bamt = v_bamt - <fs_bsik>-dmbtr.
                  ENDIF.

*                <fs_bsik>-read = 'X'.
                  IF <fs_bsik>-dmbtr GE v_bal. "w_final-tamount.
                    <fs_bsik>-dmbtr = <fs_bsik>-dmbtr - v_bal.
                  ELSE.
                    <fs_bsik>-read = 'X'.
                    CLEAR <fs_bsik>-dmbtr.
                  ENDIF.

                  w_final-twrbtr = w_final-pwrbtr + w_final-dwrbtr.

                  APPEND w_final TO i_final.
                  CLEAR : w_final-pbelnr,
                          w_final-pwrbtr,
                          w_final-pbudat.

                  IF v_bamt IS INITIAL.
                    EXIT.
                  ENDIF.
                ENDLOOP.
              ENDIF.
            ENDIF.
          ENDIF.
          IF <fs_bsik> IS ASSIGNED.
            UNASSIGN <fs_bsik>.
          ENDIF.
          IF <fs_rseg>-read IS INITIAL.
            <fs_rseg>-read = 'X'.
          ENDIF.
          UNASSIGN <fs_rseg>.
        ENDIF.
      ENDIF.

      CLEAR : w_bsik-read.
      MODIFY i_bsik FROM w_bsik TRANSPORTING read
                                       WHERE bukrs = wa_bseg-bukrs
                                        AND  rebzg = wa_bseg-belnr
                                        AND  rebzj = wa_bseg-gjahr.

      IF NOT wa_bseg-augbl IS INITIAL.
        MODIFY i_bsik FROM w_bsik TRANSPORTING read
                                         WHERE bukrs = wa_bseg-bukrs
                                          AND  augbl = wa_bseg-augbl
                                          AND  auggj = wa_bseg-auggj.
      ENDIF.

      DELETE i_bsik WHERE dmbtr LE '0.00'.

      CLEAR v_bamt.
    ENDLOOP.

    CLEAR : w_ekko,
            w_final,
            v_amt,
            v_lamt,
            v_tamt,
            v_wamt.
  ENDLOOP.

* Processing Direct FI Postings
  IF NOT c_fi IS INITIAL.
    CLEAR : w_dbseg.
    LOOP AT i_dbseg INTO w_dbseg.
      IF w_dbseg-shkzg EQ 'H'.
        w_dbseg-dmbtr = w_dbseg-dmbtr * -1.
      ENDIF.
      MOVE : w_dbseg-bukrs      TO w_final-bukrs,
             w_dbseg-belnr      TO w_final-belnr,
             w_dbseg-gjahr      TO w_final-gjahr,
             w_dbseg-hkont      TO w_final-sakto,
             w_dbseg-dmbtr      TO w_final-wrbtr.

      w_final-anln1 = w_dbseg-anln1.
      CLEAR : w_anla.
      READ TABLE it_anla INTO w_anla
                        WITH KEY anln1 = w_dbseg-anln1.
      IF sy-subrc EQ 0.
        w_final-txt50 = w_anla-txt50.
      ENDIF.

      CLEAR : w_bkpf.
      READ TABLE i_dbkpf INTO w_bkpf
                         WITH KEY bukrs = w_dbseg-bukrs
                                  belnr = w_dbseg-belnr
                                  gjahr = w_dbseg-gjahr.
      IF sy-subrc IS INITIAL.
        MOVE : w_bkpf-blart     TO w_final-blart,
               w_bkpf-xblnr     TO w_final-xblnr,
               w_bkpf-budat     TO w_final-budat.
      ENDIF.

      CLEAR : wa_bseg.
      READ TABLE it_dbseg INTO wa_bseg
                         WITH KEY bukrs = w_dbseg-bukrs
                                  belnr = w_dbseg-belnr
                                  gjahr = w_dbseg-gjahr
                                  koart = 'K'.
      IF sy-subrc IS INITIAL.
        IF w_dbseg-shkzg EQ 'H'.
          wa_bseg-dmbtr = wa_bseg-dmbtr * -1.
        ENDIF.
        w_final-tamount = wa_bseg-dmbtr.

        CLEAR : w_lfa1.
        READ TABLE it_lfa1 INTO w_lfa1
                           WITH KEY lifnr = wa_bseg-lifnr.
        IF sy-subrc EQ 0.
          w_final-lifnr = w_lfa1-lifnr.
          w_final-name1 = w_lfa1-name1.
        ENDIF.
      ENDIF.

      CLEAR : w_bseg,
              w_final-examount.
      READ TABLE it_dbseg INTO w_bseg
                          WITH KEY bukrs = w_dbseg-bukrs
                                   belnr = w_dbseg-belnr
                                   gjahr = w_dbseg-gjahr
                                   ktosl = 'ZS7'.
      IF sy-subrc IS INITIAL.
        IF w_bseg-shkzg EQ 'H'.
          w_bseg-dmbtr = w_bseg-dmbtr * -1.
        ENDIF.
        IF w_dbseg-shkzg EQ 'H'.
          w_bseg-dmbtr = w_bseg-dmbtr * -1.
        ENDIF.
        w_final-examount = w_bseg-dmbtr.
      ENDIF.

      CLEAR : w_bseg.
      READ TABLE it_dbseg INTO w_bseg
                          WITH KEY bukrs = w_dbseg-bukrs
                                   belnr = w_dbseg-belnr
                                   gjahr = w_dbseg-gjahr
                                   ktosl = 'ZS8'.
      IF sy-subrc IS INITIAL.
        IF w_bseg-shkzg EQ 'H'.
          w_bseg-dmbtr = w_bseg-dmbtr * -1.
        ENDIF.
        IF w_dbseg-shkzg EQ 'H'.
          w_bseg-dmbtr = w_bseg-dmbtr * -1.
        ENDIF.
        w_final-examount = w_final-examount + w_bseg-dmbtr.
      ENDIF.

      CLEAR : w_bseg.
      READ TABLE it_dbseg INTO w_bseg
                          WITH KEY bukrs = w_dbseg-bukrs
                                   belnr = w_dbseg-belnr
                                   gjahr = w_dbseg-gjahr
                                   ktosl = 'ZS9'.
      IF sy-subrc IS INITIAL.
        IF w_bseg-shkzg EQ 'H'.
          w_bseg-dmbtr = w_bseg-dmbtr * -1.
        ENDIF.
        IF w_dbseg-shkzg EQ 'H'.
          w_bseg-dmbtr = w_bseg-dmbtr * -1.
        ENDIF.
        w_final-examount = w_final-examount + w_bseg-dmbtr.
      ENDIF.

      CLEAR : w_bseg.
      READ TABLE it_dbseg INTO w_bseg
                          WITH KEY bukrs = w_dbseg-bukrs
                                   belnr = w_dbseg-belnr
                                   gjahr = w_dbseg-gjahr
                                   hkont = '0016200010'.
      IF sy-subrc IS INITIAL.
        IF w_dbseg-shkzg EQ 'H'.
          w_bseg-dmbtr = w_bseg-dmbtr * -1.
        ENDIF.
        w_final-vamount = w_bseg-dmbtr.
      ENDIF.

      CLEAR : w_bseg,
              w_final-samount.
      READ TABLE it_dbseg INTO w_bseg
                          WITH KEY bukrs = w_dbseg-bukrs
                                   belnr = w_dbseg-belnr
                                   gjahr = w_dbseg-gjahr
                                   hkont = '0025110150'.
      IF sy-subrc IS INITIAL.
        w_final-samount = w_bseg-dmbtr.
      ENDIF.

      CLEAR : w_bseg.
      READ TABLE it_dbseg INTO w_bseg
                          WITH KEY bukrs = w_dbseg-bukrs
                                   belnr = w_dbseg-belnr
                                   gjahr = w_dbseg-gjahr
                                   hkont = '0025110151'.
      IF sy-subrc IS INITIAL.
        w_final-samount = w_final-samount + w_bseg-dmbtr.
      ENDIF.

      CLEAR : w_bseg.
      READ TABLE it_dbseg INTO w_bseg
                          WITH KEY bukrs = w_dbseg-bukrs
                                   belnr = w_dbseg-belnr
                                   gjahr = w_dbseg-gjahr
                                   hkont = '0025110152'.
      IF sy-subrc IS INITIAL.
        w_final-samount = w_final-samount + w_bseg-dmbtr.
      ENDIF.

      CLEAR : w_bseg.
      READ TABLE it_dbseg INTO w_bseg
                         WITH KEY bukrs = w_dbseg-bukrs
                                  belnr = w_dbseg-belnr
                                  gjahr = w_dbseg-gjahr
                                  hkont = '0016210000'.
      IF sy-subrc IS INITIAL.
        IF w_dbseg-shkzg EQ 'H'.
          w_bseg-dmbtr = w_bseg-dmbtr * -1.
        ENDIF.
        w_final-wamount = w_bseg-dmbtr.
      ENDIF.

      CLEAR : w_bseg.
      READ TABLE it_dbseg INTO w_bseg
                          WITH KEY bukrs = w_dbseg-bukrs
                                   belnr = w_dbseg-belnr
                                   gjahr = w_dbseg-gjahr
                                   hkont = '0016210010'.
      IF sy-subrc IS INITIAL.
        IF w_dbseg-shkzg EQ 'H'.
          w_bseg-dmbtr = w_bseg-dmbtr * -1.
        ENDIF.
        w_final-tdamount = w_bseg-dmbtr.
      ELSE.
        CLEAR : w_bseg.
        READ TABLE it_dbseg INTO w_bseg
                            WITH KEY bukrs = w_bkpf-bukrs
                                     belnr = w_bkpf-belnr
                                     gjahr = w_bkpf-gjahr
                                     hkont = '0016210020'.
        IF sy-subrc IS INITIAL.
          IF w_dbseg-shkzg EQ 'H'.
            w_bseg-dmbtr = w_bseg-dmbtr * -1.
          ENDIF.
          w_final-tdamount = w_bseg-dmbtr.
        ELSE.
          CLEAR : w_bseg.
          READ TABLE it_dbseg INTO w_bseg
                              WITH KEY bukrs = w_bkpf-bukrs
                                       belnr = w_bkpf-belnr
                                       gjahr = w_bkpf-gjahr
                                       hkont = '0016210030'.
          IF sy-subrc IS INITIAL.
            IF w_dbseg-shkzg EQ 'H'.
              w_bseg-dmbtr = w_bseg-dmbtr * -1.
            ENDIF.
            w_final-tdamount = w_bseg-dmbtr.
          ELSE.
            CLEAR : w_bseg.
            READ TABLE it_dbseg INTO w_bseg
                                WITH KEY bukrs = w_bkpf-bukrs
                                         belnr = w_bkpf-belnr
                                         gjahr = w_bkpf-gjahr
                                         hkont = '0016210040'.
            IF sy-subrc IS INITIAL.
              IF w_dbseg-shkzg EQ 'H'.
                w_bseg-dmbtr = w_bseg-dmbtr * -1.
              ENDIF.
              w_final-tdamount = w_bseg-dmbtr.
            ELSE.
              CLEAR : w_bseg.
              READ TABLE it_dbseg INTO w_bseg
                                  WITH KEY bukrs = w_bkpf-bukrs
                                           belnr = w_bkpf-belnr
                                           gjahr = w_bkpf-gjahr
                                           hkont = '0016210050'.
              IF sy-subrc IS INITIAL.
                IF w_dbseg-shkzg EQ 'H'.
                  w_bseg-dmbtr = w_bseg-dmbtr * -1.
                ENDIF.
                w_final-tdamount = w_bseg-dmbtr.
              ELSE.
                CLEAR : w_bseg.
                READ TABLE it_dbseg INTO w_bseg
                                    WITH KEY bukrs = w_bkpf-bukrs
                                             belnr = w_bkpf-belnr
                                             gjahr = w_bkpf-gjahr
                                             hkont = '0016210060'.
                IF sy-subrc IS INITIAL.
                  IF w_dbseg-shkzg EQ 'H'.
                    w_bseg-dmbtr = w_bseg-dmbtr * -1.
                  ENDIF.
                  w_final-tdamount = w_bseg-dmbtr.
                ELSE.
                  CLEAR : w_bseg.
                  READ TABLE it_dbseg INTO w_bseg
                                      WITH KEY bukrs = w_bkpf-bukrs
                                               belnr = w_bkpf-belnr
                                               gjahr = w_bkpf-gjahr
                                               hkont = '0016210070'.
                  IF sy-subrc IS INITIAL.
                    IF w_dbseg-shkzg EQ 'H'.
                      w_bseg-dmbtr = w_bseg-dmbtr * -1.
                    ENDIF.
                    w_final-tdamount = w_bseg-dmbtr.
                  ELSE.
                    CLEAR : w_bseg.
                    READ TABLE it_dbseg INTO w_bseg
                                        WITH KEY bukrs = w_bkpf-bukrs
                                                 belnr = w_bkpf-belnr
                                                 gjahr = w_bkpf-gjahr
                                                 hkont = '0016210080'.
                    IF sy-subrc IS INITIAL.
                      IF w_dbseg-shkzg EQ 'H'.
                        w_bseg-dmbtr = w_bseg-dmbtr * -1.
                      ENDIF.
                      w_final-tdamount = w_bseg-dmbtr.
                    ENDIF.
                  ENDIF.
                ENDIF.
              ENDIF.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.

      v_bamt = w_final-tamount.

      READ TABLE i_dbsik ASSIGNING <fs_bsik>
                          WITH KEY bukrs = wa_bseg-bukrs
                                   rebzg = wa_bseg-belnr
                                   rebzj = wa_bseg-gjahr
                                   rebzz = wa_bseg-buzei
                                   read  = ''.
      IF <fs_bsik> IS ASSIGNED.
        w_final-pbelnr = <fs_bsik>-belnr.
        w_final-pgjahr = <fs_bsik>-rebzj.
        w_final-pbudat = <fs_bsik>-budat.

        IF  v_bamt LE <fs_bsik>-dmbtr.
          w_final-pwrbtr = v_bamt.
          CLEAR : v_bamt.
        ELSE.
          w_final-pwrbtr = <fs_bsik>-dmbtr.
          v_bamt = v_bamt - <fs_bsik>-dmbtr.
        ENDIF.


        <fs_bsik>-read = 'X'.
        IF <fs_bsik>-dmbtr GE w_final-tamount.
          <fs_bsik>-dmbtr = <fs_bsik>-dmbtr - w_final-tamount.
        ELSE.
          CLEAR <fs_bsik>-dmbtr.
        ENDIF.

        UNASSIGN <fs_bsik>.
      ELSEIF wa_bseg-augbl IS NOT INITIAL.
        READ TABLE i_dbsik ASSIGNING <fs_bsik>
                            WITH KEY bukrs = wa_bseg-bukrs
                                     augbl = wa_bseg-augbl
                                     auggj = wa_bseg-auggj
                                     read  = ''.
        IF <fs_bsik> IS ASSIGNED.
          w_final-pbelnr = <fs_bsik>-belnr.
          w_final-pgjahr = <fs_bsik>-auggj.
          w_final-pbudat = <fs_bsik>-budat.

          IF  v_bamt LE <fs_bsik>-dmbtr.
            w_final-pwrbtr = v_bamt.
            CLEAR : v_bamt.
          ELSE.
            w_final-pwrbtr = <fs_bsik>-dmbtr.
            v_bamt = v_bamt - <fs_bsik>-dmbtr.
          ENDIF.

          <fs_bsik>-read = 'X'.
          IF <fs_bsik>-dmbtr GE w_final-tamount.
            <fs_bsik>-dmbtr = <fs_bsik>-dmbtr - w_final-tamount.
          ELSE.
            CLEAR <fs_bsik>-dmbtr.
          ENDIF.

          UNASSIGN <fs_bsik>.
        ENDIF.
      ENDIF.

      APPEND w_final TO i_final.

      CLEAR : w_final-wrbtr,
              w_final-menge,
              w_final-examount,
              w_final-iamount,
              w_final-vamount,
              w_final-samount,
              w_final-wamount,
              w_final-tdamount,
              w_final-tamount,
              w_final-meins,
              w_final-pbelnr,
              w_final-pgjahr,
              w_final-pwrbtr,
              w_final-pbudat,
              w_final-dbelnr,
              w_final-dgjahr,
              w_final-dwrbtr,
              w_final-dbudat,
              v_amt,
              v_lamt,
              v_tamt,
              v_wamt.

      IF NOT v_bamt IS INITIAL.
        LOOP AT i_dbsik ASSIGNING <fs_bsik>
                            WHERE bukrs = wa_bseg-bukrs
                             AND  rebzg = wa_bseg-belnr
                             AND  rebzj = wa_bseg-gjahr
                             AND  rebzz = wa_bseg-buzei
                             AND  read  = ''.
          w_final-pbelnr = <fs_bsik>-belnr.
          w_final-pgjahr = <fs_bsik>-rebzj.
          w_final-pbudat = <fs_bsik>-budat.

          IF  v_bamt LE <fs_bsik>-dmbtr.
            w_final-pwrbtr = v_bamt.
            CLEAR : v_bamt.
          ELSE.
            w_final-pwrbtr = <fs_bsik>-dmbtr.
            v_bamt = v_bamt - <fs_bsik>-dmbtr.
          ENDIF.

          <fs_bsik>-read = 'X'.
          IF <fs_bsik>-dmbtr GT w_final-tamount.
            <fs_bsik>-dmbtr = <fs_bsik>-dmbtr - w_final-tamount.
          ELSE.
            CLEAR <fs_bsik>-dmbtr.
          ENDIF.

          APPEND w_final TO i_final.
          CLEAR : w_final-pbelnr,
                  w_final-pwrbtr,
                  w_final-pbudat.

          IF v_bamt IS INITIAL.
            EXIT.
          ENDIF.
        ENDLOOP.
        IF NOT sy-subrc IS INITIAL.
          IF NOT wa_bseg-augbl IS INITIAL.
            LOOP AT i_dbsik ASSIGNING <fs_bsik>
                               WHERE bukrs = wa_bseg-bukrs
                                AND  augbl = wa_bseg-augbl
                                AND  auggj = wa_bseg-auggj
                                AND  read  = ''.
              w_final-pbelnr = <fs_bsik>-belnr.
              w_final-pgjahr = <fs_bsik>-auggj.
              w_final-pbudat = <fs_bsik>-budat.

              IF  v_bamt LE <fs_bsik>-dmbtr.
                w_final-pwrbtr = v_bamt.
                CLEAR : v_bamt.
              ELSE.
                w_final-pwrbtr = <fs_bsik>-dmbtr.
                v_bamt = v_bamt - <fs_bsik>-dmbtr.
              ENDIF.

              <fs_bsik>-read = 'X'.
              IF <fs_bsik>-dmbtr GE w_final-tamount.
                <fs_bsik>-dmbtr = <fs_bsik>-dmbtr - w_final-tamount.
              ELSE.
                CLEAR <fs_bsik>-dmbtr.
              ENDIF.

              APPEND w_final TO i_final.
              CLEAR : w_final-pbelnr,
                      w_final-pwrbtr,
                      w_final-pbudat.

              IF v_bamt IS INITIAL.
                EXIT.
              ENDIF.
            ENDLOOP.
          ENDIF.
        ENDIF.
      ENDIF.
      IF <fs_bsik> IS ASSIGNED.
        UNASSIGN <fs_bsik>.
      ENDIF.
      CLEAR : w_ekbe.

      CLEAR : w_bsik-read.
      MODIFY i_dbsik FROM w_bsik TRANSPORTING read
                                        WHERE bukrs = wa_bseg-bukrs
                                         AND  rebzg = wa_bseg-belnr
                                         AND  rebzj = wa_bseg-gjahr.

      IF NOT wa_bseg-augbl IS INITIAL.
        MODIFY i_dbsik FROM w_bsik TRANSPORTING read
                                          WHERE bukrs = wa_bseg-bukrs
                                           AND  augbl = wa_bseg-augbl
                                           AND  auggj = wa_bseg-auggj.
      ENDIF.

      DELETE i_dbsik WHERE dmbtr LE '0.00'.

      CLEAR v_bamt.

      CLEAR : w_dbseg,
              w_final.

    ENDLOOP.
  ENDIF.
ENDFORM.                    "process_data

*&---------------------------------------------------------------------*
*&      Form  ALV_MERGE_AUC
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM alv_merge_auc .

  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
    EXPORTING
      i_program_name         = w_repid
      i_internal_tabname     = 'I_FINAL'
      i_inclname             = w_repid
    CHANGING
      ct_fieldcat            = it_fcat[]
    EXCEPTIONS
      inconsistent_interface = 1
      program_error          = 2
      OTHERS                 = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

  DELETE it_fcat WHERE fieldname = 'BUKRS'
                   OR  fieldname = 'GJAHR'
                   OR  fieldname = 'PGJAHR'
                   OR  fieldname = 'DGJAHR'.
ENDFORM.                    " ALV_MERGE_AUC

*&---------------------------------------------------------------------*
*&      Form  ALV_FCAT_AUC
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM alv_fcat_auc .
  READ TABLE it_fcat WITH KEY fieldname = 'BELNR'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Invoice No.'.
    it_fcat-seltext_m = 'Invoice No.'.
    it_fcat-seltext_s = 'Invoice No.'.
    it_fcat-key       =  ''.
    it_fcat-col_pos    = 1.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'BUDAT'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Invoice Dt.'.
    it_fcat-seltext_m = 'Invoice Dt.'.
    it_fcat-seltext_s = 'Invoice Dt.'.
    it_fcat-col_pos    = 2.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'EBELN'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'PO No.'.
    it_fcat-seltext_m = 'PO No.'.
    it_fcat-seltext_s = 'PO No.'.
    it_fcat-key       =  ' '.
    it_fcat-col_pos    = 3.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'EBELP'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'PO Item'.
    it_fcat-seltext_m = 'PO Item'.
    it_fcat-seltext_s = 'PO Item'.
    it_fcat-key       =  ' '.
    it_fcat-col_pos    = 4.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.

  READ TABLE it_fcat WITH KEY fieldname = 'MBLNR'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'GRN No.'.
    it_fcat-seltext_m = 'GRN No.'.
    it_fcat-seltext_s = 'GRN No.'.
    it_fcat-reptext_ddic = 'GRN No.'.
    it_fcat-key       =  ' '.
    it_fcat-col_pos    = 5.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'BUDAT_MKPF'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'GRN Dt.'.
    it_fcat-seltext_m = 'GRN Dt.'.
    it_fcat-seltext_s = 'GRN Dt.'.
    it_fcat-reptext_ddic = 'GRN Dt.'.
    it_fcat-col_pos    = 6.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.

  READ TABLE it_fcat WITH KEY fieldname = 'BLART'.
  IF sy-subrc IS INITIAL.
    it_fcat-col_pos    = 7.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'WERKS'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Plant'.
    it_fcat-seltext_m = 'Plant'.
    it_fcat-seltext_s = 'Plant'.
    it_fcat-reptext_ddic = 'Plant'.
    it_fcat-col_pos    = 8.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'AUFNR'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Order No.'.
    it_fcat-seltext_m = 'Order No.'.
    it_fcat-seltext_s = 'Order No.'.
    it_fcat-col_pos    = 9.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'SAKTO'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'GL in MIGO'.
    it_fcat-seltext_m = 'GL in MIGO'.
    it_fcat-seltext_s = 'GL in MIGO'.
    it_fcat-col_pos    = 10.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'ANLN1'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Asset'.
    it_fcat-seltext_m = 'Asset'.
    it_fcat-seltext_s = 'Asset'.
    it_fcat-col_pos    = 11.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'TXT50'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Asset Description '.
    it_fcat-seltext_m = 'Asset Description '.
    it_fcat-seltext_s = 'Asset Description '.
    it_fcat-col_pos    = 12.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.

  READ TABLE it_fcat WITH KEY fieldname = 'MATNR'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Material No.'.
    it_fcat-seltext_m = 'Material No.'.
    it_fcat-seltext_s = 'Material No.'.
    it_fcat-col_pos    = 13.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.

  READ TABLE it_fcat WITH KEY fieldname = 'TXZ01'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Material Desc.'.
    it_fcat-seltext_m = 'Material Desc.'.
    it_fcat-seltext_s = 'Material Desc.'.
    it_fcat-col_pos    = 14.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.

  READ TABLE it_fcat WITH KEY fieldname = 'MENGE'.
  IF sy-subrc IS INITIAL.
    it_fcat-col_pos    = 15.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.

  READ TABLE it_fcat WITH KEY fieldname = 'MEINS'.
  IF sy-subrc IS INITIAL.
    it_fcat-col_pos    = 16.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.

  READ TABLE it_fcat WITH KEY fieldname = 'XBLNR'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Reference'.
    it_fcat-seltext_m = 'Reference'.
    it_fcat-seltext_s = 'Reference'.
    it_fcat-key       =  ''.
    it_fcat-col_pos    = 17.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.

  READ TABLE it_fcat WITH KEY fieldname = 'LIFNR'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Vendor Code'.
    it_fcat-seltext_m = 'Vendor Code'.
    it_fcat-seltext_s = 'Vendor Code'.
    it_fcat-col_pos    = 18.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'NAME1'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Supplier Name '.
    it_fcat-seltext_m = 'Supplier Name '.
    it_fcat-seltext_s = 'Supplier Name '.
    it_fcat-col_pos    = 19.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'WRBTR'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Amount Debited'.
    it_fcat-seltext_m = 'Amount Debited'.
    it_fcat-seltext_s = 'Amount Debited'.
    it_fcat-col_pos    = 20.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.

  READ TABLE it_fcat WITH KEY fieldname = 'EXAMOUNT'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Excise Amount'.
    it_fcat-seltext_m = 'Excise Amount'.
    it_fcat-seltext_s = 'Excise Amount'.
    it_fcat-col_pos    = 21.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'IAMOUNT'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Inv. Tax Amt'.
    it_fcat-seltext_m = 'Inv. Tax Amt'.
    it_fcat-seltext_s = 'Inv. Tax Amt'.
    it_fcat-col_pos    = 22.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'VAMOUNT'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Vat Amount'.
    it_fcat-seltext_m = 'Vat Amount'.
    it_fcat-seltext_s = 'Vat Amount'.
    it_fcat-col_pos    = 23.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'SAMOUNT'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'S.Tax Amt.'.
    it_fcat-seltext_m = 'S.Tax Amt.'.
    it_fcat-seltext_s = 'S.Tax Amt.'.
    it_fcat-col_pos    = 24.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'WAMOUNT'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'WCT Amount'.
    it_fcat-seltext_m = 'WCT Amount'.
    it_fcat-seltext_s = 'WCT Amount'.
    it_fcat-col_pos    = 25.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'TDAMOUNT'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'TDS Amount'.
    it_fcat-seltext_m = 'TDS Amount'.
    it_fcat-seltext_s = 'TDS Amount'.
    it_fcat-col_pos    = 26.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'DCOST'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Delivery Costs'.
    it_fcat-seltext_m = 'Delivery Costs'.
    it_fcat-seltext_s = 'Delivery Costs'.
    it_fcat-do_sum = 'X'.
    it_fcat-col_pos    = 27.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'GTAAMT'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'GTA Amount'.
    it_fcat-seltext_m = 'GTA Amount'.
    it_fcat-seltext_s = 'GTA Amount'.
    it_fcat-do_sum = 'X'.
    it_fcat-col_pos    = 28.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'TAMOUNT'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Vendor Liability'.
    it_fcat-seltext_m = 'Vendor Liability'.
    it_fcat-seltext_s = 'Vendor Liability'.
    it_fcat-do_sum = 'X'.
    it_fcat-col_pos    = 29.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'PBELNR'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Payment Doc.'.
    it_fcat-seltext_m = 'Payment Doc.'.
    it_fcat-seltext_s = 'Payment Doc.'.
    it_fcat-key       =  ' '.
    it_fcat-col_pos    = 30.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'PBUDAT'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Payment Dt.'.
    it_fcat-seltext_m = 'Payment Dt.'.
    it_fcat-seltext_s = 'Payment Dt.'.
    it_fcat-col_pos    = 31.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'PWRBTR'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Amount Paid'.
    it_fcat-seltext_m = 'Amount Paid'.
    it_fcat-seltext_s = 'Amount Paid'.
    it_fcat-col_pos    = 32.
    it_fcat-do_sum = 'X'.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'DBELNR'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Down Pay. Doc.'.
    it_fcat-seltext_m = 'Down Pay. Doc.'.
    it_fcat-seltext_s = 'Down Pay. Doc.'.
    it_fcat-key       =  ' '.
    it_fcat-col_pos    = 33.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'DBUDAT'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Down Pay. Dt.'.
    it_fcat-seltext_m = 'Down Pay. Dt.'.
    it_fcat-seltext_s = 'Down Pay. Dt.'.
    it_fcat-col_pos    = 34.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'DWRBTR'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Down Pay. Paid'.
    it_fcat-seltext_m = 'Down Pay. Paid'.
    it_fcat-seltext_s = 'Down Pay. Paid'.
    it_fcat-col_pos    = 35.
    it_fcat-do_sum = 'X'.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
  READ TABLE it_fcat WITH KEY fieldname = 'TWRBTR'.
  IF sy-subrc IS INITIAL.
    it_fcat-seltext_l = 'Total Amt. Paid'.
    it_fcat-seltext_m = 'Total Amt. Paid'.
    it_fcat-seltext_s = 'Total Amt. Paid'.
    it_fcat-col_pos    = 36.
    it_fcat-do_sum = 'X'.
    MODIFY it_fcat INDEX sy-tabix.
    CLEAR it_fcat.
  ENDIF.
ENDFORM.                    " ALV_FCAT_AUC

*&---------------------------------------------------------------------*
*&      Form  ALV_EVENTS_AUC
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM alv_events_auc .
  DATA : it_sort      TYPE slis_t_sortinfo_alv,
         wa_sort      TYPE slis_sortinfo_alv.
  DATA : lv_fdat      TYPE char10,
         lv_tdat      TYPE char10.
  wa_sort-spos      = 1.
  wa_sort-fieldname = 'BELNR'.
  wa_sort-up        = 'X'.
  wa_sort-subtot    = 'X'.
  APPEND wa_sort TO it_sort.
  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
    EXPORTING
      i_list_type     = 0
    IMPORTING
      et_events       = it_fevents[]
    EXCEPTIONS
      list_type_wrong = 1
      OTHERS          = 2.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.


  READ TABLE it_fevents WITH KEY name = 'TOP_OF_PAGE'.
  IF sy-subrc = 0 .
    it_fevents-form = 'TOPOFPAGE'.
    MODIFY it_fevents INDEX sy-tabix.
    CLEAR it_fevents.
  ENDIF.
  READ TABLE it_fevents WITH KEY name = 'USER_COMMAND'.
  IF sy-subrc = 0.
    it_fevents-form = 'USER_COMMAND'.
    MODIFY it_fevents INDEX sy-tabix.
    CLEAR it_fevents.
  ENDIF.
*--- Append header information to be displayed
  CLEAR lwa_layout.
  lwa_layout-cell_merge        = 'X'.
  lwa_layout-info_fieldname    = 'COLOR'.

  wa_header-typ  = 'H'.
  DATA v_head TYPE string.

  CONCATENATE s_bedat-low+6(2)
              s_bedat-low+4(2)
              s_bedat-low+0(4)
         INTO lv_fdat
    SEPARATED BY '.'.

  CONCATENATE s_bedat-high+6(2)
              s_bedat-high+4(2)
              s_bedat-high+0(4)
         INTO lv_tdat
    SEPARATED BY '.'.
  CONCATENATE 'AUC Report From :'
              lv_fdat
              'To'
              lv_tdat
         INTO v_head
    SEPARATED BY space.
  wa_header-info = v_head.
  APPEND wa_header TO it_header.
  CLEAR wa_header.
ENDFORM.                    " ALV_EVENTS_AUC

*&---------------------------------------------------------------------*
*&      Form  ALV_DISPLAY_AUC
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM alv_display_auc .

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      i_callback_program      = w_repid
      i_callback_user_command = 'USER_COMMAND'
      is_layout               = lwa_layout
      i_structure_name        = 'I_FINAL'
*     is_layout               = it_layo
      it_fieldcat             = it_fcat[]
      it_sort                 = it_sort
*     i_default               = ' '
      i_save                  = 'A'
      it_events               = it_fevents[]
    TABLES
      t_outtab                = i_final[].
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.
ENDFORM.                    " ALV_DISPLAY_AUC

*&--------------------------------------------------------------------*
*&      Form  TOPOFPAGE
*&--------------------------------------------------------------------*
FORM topofpage .
  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = it_header[].

ENDFORM.                    " TOP-OF-PAGE

*&---------------------------------------------------------------------*
*&      Form  user_command
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM user_command USING r_ucomm LIKE sy-ucomm
                          rs_selfield TYPE slis_selfield.
  CASE rs_selfield-fieldname.
    WHEN 'EBELN'.
      READ TABLE i_final INDEX rs_selfield-tabindex.
      IF sy-subrc = 0.
        SET PARAMETER ID 'BES' FIELD i_final-ebeln.
        CALL TRANSACTION 'ME23N' AND SKIP FIRST SCREEN.
      ENDIF.
    WHEN 'BELNR'.
      READ TABLE i_final INDEX rs_selfield-tabindex.
      IF sy-subrc = 0.
        SET PARAMETER ID 'BLN' FIELD i_final-belnr.
        SET PARAMETER ID 'BUK' FIELD i_final-bukrs.
        SET PARAMETER ID 'GJR' FIELD i_final-gjahr.
        CALL TRANSACTION 'FB03' AND SKIP FIRST SCREEN.
      ENDIF.
    WHEN 'PBELNR'.
      READ TABLE i_final INDEX rs_selfield-tabindex.
      IF sy-subrc = 0.
        SET PARAMETER ID 'BLN' FIELD i_final-pbelnr.
        SET PARAMETER ID 'BUK' FIELD i_final-bukrs.
        SET PARAMETER ID 'GJR' FIELD i_final-pgjahr.
        CALL TRANSACTION 'FB03' AND SKIP FIRST SCREEN.
      ENDIF.
    WHEN 'DBELNR'.
      READ TABLE i_final INDEX rs_selfield-tabindex.
      IF sy-subrc = 0.
        SET PARAMETER ID 'BLN' FIELD i_final-dbelnr.
        SET PARAMETER ID 'BUK' FIELD i_final-bukrs.
        SET PARAMETER ID 'GJR' FIELD i_final-dgjahr.
        CALL TRANSACTION 'FB03' AND SKIP FIRST SCREEN.
      ENDIF.
    WHEN 'MBLNR'.
      READ TABLE i_final INDEX rs_selfield-tabindex.
      IF sy-subrc = 0.
        SET PARAMETER ID 'MBN' FIELD i_final-mblnr.
        CALL TRANSACTION 'MB03' AND SKIP FIRST SCREEN.
      ENDIF.
  ENDCASE.
ENDFORM.                    "user_command
