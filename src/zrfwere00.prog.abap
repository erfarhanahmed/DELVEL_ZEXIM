*      RFWERE00  -  balance the GR/IR Accounts                        *
*                -  post Aqusiition tax (in local currency)           *
*                -  post 'V' Tax                                      *
************************************************************************

REPORT zrfwere00       " LINE-SIZE 080
                        NO STANDARD PAGE HEADING
                        MESSAGE-ID fr.

TABLES:    bsis.
TABLES:    b0sg,
           bseg, bkpf,
           ekko,
           ekpo,
           skb1,
           lfa1,
           lfb1.

TABLES:  t001,
         t005,
         t003,
         x001,
         t007a,
         t030b,
         t030,
         t030u,
         t030k,
         rfpdo3,
         sscrfields,
         fimsg,
         bhdgd.                                             "#EC NEEDED

* type pool declarations
TYPE-POOLS: slis,
            glt0.

* extra dimensions
DATA: BEGIN OF sl_incl. "these are the names in GL
        INCLUDE STRUCTURE sapf100_outin.
DATA: END OF sl_incl.
DATA: sl_incl_ccode_active.

DATA: BEGIN OF bsis_tab OCCURS 10,     "POSTEN-Tabelle
         bukrs LIKE bsis-bukrs,
         hkont LIKE bseg-hkont,
         ebeln LIKE bseg-ebeln,
         ebelp LIKE bseg-ebelp,
         waers LIKE bsis-waers,
         gsber LIKE bseg-gsber,
         belnr LIKE bseg-belnr,
         buzei LIKE bseg-buzei,
         gjahr LIKE bseg-gjahr,
  "added on 08.12.2015
         werks LIKE bseg-werks,
*         mblnr like mkpf-mblnr,
*         budat1 like ekbe-budat,
         menge LIKE bseg-menge,
         matnr LIKE bseg-matnr,
*         awkey like bkpf-awkey,
  "ended on 08.12.2015
         budat LIKE bkpf-budat,
         blart LIKE bsis-blart.
        INCLUDE STRUCTURE sl_incl.

DATA:    dmbtr(12) TYPE p,
         wrbtr(12) TYPE p,
         dmbe2(12) TYPE p,
         dmbe3(12) TYPE p,
      END OF bsis_tab.

DATA: BEGIN OF extract OCCURS 10.
        INCLUDE STRUCTURE bsis_tab.
*        these data are read when the EKKO is read
DATA:    lifnr LIKE lfb1-lifnr,
         akont LIKE lfb1-akont,
         vbund LIKE lfa1-vbund,
         mwskz LIKE bseg-mwskz,
         awtyp LIKE bkpf-awtyp,
         "added on 10.12.2015
         mblnr LIKE mkpf-mblnr,
         budat1 LIKE mkpf-budat,
         maktx LIKE makt-maktx,
         txt50 LIKE skat-txt50,
         txt51 LIKE skat-txt50,
         name1 LIKE lfa1-name1,
         XBLNR like bkpf-XBLNR."added by surabhi 1/10/2021
"ended on 10.12.2015
DATA: END OF extract.

DATA: BEGIN OF ekpo_tab OCCURS 10,
       ebeln LIKE ekpo-ebeln,
       ebelp LIKE ekpo-ebelp,
       mwskz LIKE ekpo-mwskz,
       retpo LIKE ekpo-retpo,
      END OF ekpo_tab.
*
"added on 09.12.2015

DATA :v_matnr TYPE mara-matnr,
      v_bwart TYPE ekbe-bwart.
"ended on 09.12.2015

* in here are all aquisition tax codes
DATA: BEGIN OF tab007z OCCURS 10,
        kalsm LIKE t007a-kalsm,
        mwskz LIKE t007a-mwskz,
      END OF tab007z.

DATA: BEGIN OF tab007 OCCURS 10,
          mwskz LIKE t007a-mwskz,
        END OF tab007.

* batch-input
DATA: BEGIN OF ftpost OCCURS 20.
        INCLUDE STRUCTURE ftpost.
DATA: END OF ftpost.

* extra table for postings Gr_IR
DATA:
     BEGIN OF post_collect  OCCURS 50, "Post the results
        bukrs   LIKE extract-bukrs,
        rev_flag,                      "      Flag für Stornbuchung
*       action LIKE action,
        ktosl LIKE t030u-ktosl,   "used for posting
        drcrs   LIKE bseg-shkzg,                   "debit/credit sign
        hkont   LIKE bseg-hkont,
        gsber   LIKE bseg-gsber,
         akont LIKE lfb1-akont.
*hier kommt der Variable Teil
*       INCLUDE STRUCTURE RFSBEW_INCL.
        INCLUDE STRUCTURE sl_incl.
DATA:   addaa   TYPE glt0_addaa.
DATA:
        waers   LIKE bsis-waers,
        vbund   LIKE bseg-vbund,                            "n1761582
        wrbtr(12) TYPE p,                                   "n1761582
*        WRBTR(12) type p,
*        VBUND   LIKE BSEG-VBUND,
        xnew_doc,                      "Flag: als Einzelbeleg buchen
        dmbtr(12) TYPE p,
        dmbe2(12) TYPE p,
        dmbe3(12) TYPE p,
        hwaer   LIKE tcurd-hwaer,
        hwae2   LIKE tcurd-hwaer,
        hwae3   LIKE tcurd-hwaer,
        mwskz LIKE bseg-mwskz,
        hwtyp(1),
      END OF post_collect.

* store data for aquisition tax
DATA:
      BEGIN OF aqtax_collect OCCURS 10,
       bukrs  LIKE    bsis-bukrs,
       hkont  LIKE    bsis-hkont,
       mwskz  LIKE    bseg-mwskz,
       gsber  LIKE    bseg-gsber,
       addaa  TYPE    glt0_addaa,
       dmbtr(12) TYPE p,
       mwsts  LIKE    bseg-dmbtr,
      END  OF  aqtax_collect.



DATA: BEGIN OF postings OCCURS 100,
        ldgrp   LIKE bkpf-ldgrp,        "Ledgergruppe
        bukrs   LIKE bsis-bukrs,
        rev_flag,
        action(3),
        ktosl LIKE t030u-ktosl,        "used for posting

* additional data for posting
*      curtp   LIKE t001a-curtp,
       bldat   LIKE bkpf-bldat,
       budat   LIKE bkpf-budat,
       monat   LIKE bkpf-monat,
       blart   LIKE bkpf-blart,
       belnr   LIKE bkpf-belnr,        "result from posting
       post(6) TYPE p,       "Zaehler / Schl. fuer Belege
       bschl1  LIKE bseg-bschl,
       shkzg1  LIKE bseg-shkzg,
       konto1  LIKE bseg-hkont,
       mwskz1  LIKE bseg-mwskz,
       bschl2  LIKE bseg-bschl,
       shkzg2  LIKE bseg-shkzg,
       konto2  LIKE bseg-hkont,
       vbund2  LIKE bseg-vbund,
       mwskz2  LIKE bseg-mwskz,
       bktxt  LIKE bkpf-bktxt,
       sgtxt LIKE bseg-sgtxt,
        hkont   LIKE bseg-hkont,
        gsber   LIKE bseg-gsber.
*hier kommt der Variable Teil
*       INCLUDE STRUCTURE RFSBEW_INCL.
        INCLUDE STRUCTURE sl_incl.
DATA:  addaa   TYPE glt0_addaa.
DATA:
        waers   LIKE bkpf-waers,
        wrbtr   LIKE bseg-wrbtr,
        vbund   LIKE bseg-vbund,
        dmbtr(12) TYPE p,
        mwsts(12) TYPE p,
        hwaer   LIKE tcurd-hwaer,
        dmbe2(12) TYPE p,
        hwae2   LIKE x001-hwae2,
        dmbe3(12) TYPE p,
        hwae3   LIKE x001-hwae3,
        mwst2(12) TYPE p,              "tax amount 2nd LC
        mwst3(12) TYPE p,              "tax amount 3rd LC
        wmwst(12) TYPE p,              "tax amount document currency
      END OF postings.

DATA: post_line LIKE ftpost-count,     "zaehler buchungszeilen
      post_count(6) TYPE p,            "anzahl gebuchter Belege
      post_now(1).                     "wenn buchen

DATA:   zwkonto    LIKE rfpdo1-werezwkt.

*Definitions for postings in SL
DATA: t_bkpf LIKE bkpf OCCURS 0.
DATA: t_bseg LIKE bseg OCCURS 0.
* Activation flag for GNB/BNG assignment only based on D/C indicator
DATA gd_modif_n1643120   TYPE c VALUE 'X'.                  "n1643120


*------- alv

* definitionen fuer List tool
INCLUDE <line>.
DATA: h_variant        LIKE disvariant.
DATA: selkey LIKE sy-tabix.            "counter fuer Konten
DATA:   t_fieldcat       TYPE slis_t_fieldcat_alv WITH HEADER LINE,
        t_events         TYPE slis_t_event WITH HEADER LINE,
        t_event_exit     TYPE slis_t_event_exit WITH HEADER LINE,
        t_slis_sort   TYPE slis_t_sortinfo_alv,
        t_slis_layout_alv TYPE slis_layout_alv,
        t_slis_print_alv TYPE slis_print_alv,
        gt_list_top_of_page TYPE slis_t_listheader,
*H_TABNAME_HEADER TYPE SLIS_TABNAME ,
h_tabname_item   TYPE slis_tabname ,
*H_KEYINFO        TYPE SLIS_KEYINFO_ALV,

h_repid LIKE sy-repid,
        h_user_command   TYPE slis_formname,
        h_set_pf_status  TYPE slis_formname.
* zweite tabelle (Druck Buchungen)
DATA: caller(40).
DATA:   t2_fieldcat       TYPE slis_t_fieldcat_alv WITH HEADER LINE.
* dritte tabelle Druck der Meldungen
DATA:   t3_fieldcat       TYPE slis_t_fieldcat_alv WITH HEADER LINE.

DATA: BEGIN OF disp_fimsg OCCURS 5,
        msgid LIKE fimsg-msgid,
        msgty LIKE fimsg-msgty,
        msgno LIKE fimsg-msgno,
        text LIKE t100-text.
DATA: END OF disp_fimsg.

"added on 30.12.2015
TYPES : BEGIN OF ty_bkpf,
         bukrs TYPE bkpf-bukrs,
         belnr TYPE bkpf-belnr,
         gjahr TYPE bkpf-gjahr,
         awkey TYPE bkpf-awkey,
         awtyp TYPE bkpf-awtyp,
         XBLNR TYPE bkpf-XBLNR,"added by surabhi
        END OF ty_bkpf,

        BEGIN OF ty_makt,
         matnr TYPE makt-matnr,
         spras TYPE makt-spras,
         maktx TYPE makt-maktx,
        END OF ty_makt,

         BEGIN OF ty_ekpo,
          ebeln TYPE ekpo-ebeln,
          ebelp TYPE ekpo-ebelp,
          matnr TYPE ekpo-matnr,
         END OF ty_ekpo.

DATA : it_bkpf TYPE TABLE OF ty_bkpf,
       it_makt TYPE TABLE OF ty_makt,
       it_ekpo TYPE TABLE OF ty_ekpo,
       wa_bkpf TYPE ty_bkpf,
       wa_makt TYPE ty_makt,
       wa_ekpo TYPE ty_ekpo.

"ended on 30.12.2015

*------------- Main list -----------------------------------------------
* narrow table, because it may be a lot of items
DATA: BEGIN OF list_item OCCURS 100,
      bukrs  LIKE bseg-bukrs,
      hkont  LIKE bsis-hkont,
      ebeln  LIKE bseg-ebeln,
      ebelp  LIKE bseg-ebelp,
      ktosl LIKE t030u-ktosl,   "used for posting
* hier kommen die Belege
      waers LIKE ekko-waers,    "bestellwaerhugn
      blart LIKE bkpf-blart,
      belnr LIKE bseg-belnr,
      buzei LIKE bseg-buzei,
*
      wrbtr(12) TYPE p,
      dmbtr(12) TYPE p,
      mwsts(12) TYPE p,
      mwskz LIKE bseg-mwskz,
      gjahr LIKE bkpf-gjahr,
      vbund  LIKE lfa1-vbund,
      lifnr LIKE bseg-lifnr,
      akont LIKE lfb1-akont,
      budat LIKE bkpf-budat,
      gsber LIKE bseg-gsber,
  "added on 08.12.2015
      werks LIKE bseg-werks,
      mblnr LIKE mkpf-mblnr,
      budat1 LIKE ekbe-budat,
      menge LIKE bseg-menge,
      matnr LIKE bseg-matnr,
      maktx LIKE makt-maktx,
      txt50 LIKE skat-txt50,
      txt51 LIKE skat-txt50,
      name1 LIKE lfa1-name1,
      XBLNR LIKE bkpf-XBLNR."added by surabhi
"ended on 08.12.2015
* variabler teil
*       INCLUDE STRUCTURE RFSBEW_INCL.
        INCLUDE STRUCTURE sl_incl.
DATA:
      hwaer      LIKE tcurd-hwaer,
      dmbe2(12) TYPE p,
      hwae2   LIKE x001-hwae2,
      dmbe3(12) TYPE p,
      hwae3   LIKE x001-hwae3,
      selkey      LIKE sy-tabix,
  END OF list_item.

* ende alv
INCLUDE zrkasmawf.
*include rkasmawf.

* Kennzeichen: Konto ist WE/RE-Konto
DATA: gf_grir_flag(1)  TYPE c.           " 'X' = Konto ist WE/RE-Konto

* Flag fuer Pruefung bei F4-Hilfe
DATA: no_f4(1)      TYPE c.

* Flag für G/L in mySAP-ERP
DATA: x_glflex_active.                         "X: GLFlex ist aktiv

*-----------------------------------------------------------------------
SELECTION-SCREEN BEGIN OF SCREEN 1010 AS SUBSCREEN.
PARAMETERS:     stichtag LIKE rfpdo-f100stag.
* SELECT-OPTIONS:      <<<NOW LOGICAL DB
*                BUKRS    FOR SKB1-BUKRS,
*                SAKNR    FOR skb1-saknr  MATCHCODE OBJECT SAKO.
PARAMETERS: xwere      LIKE rfpdo1-werexwer DEFAULT 'X'.
* alv
PARAMETERS:  p_lvar   LIKE h_variant-variant DEFAULT space.
PARAMETERS:  title    LIKE rfpdo-allgline.
SELECTION-SCREEN END OF SCREEN 1010.

*-----------------------------------------------------------------------
SELECTION-SCREEN BEGIN OF SCREEN 1060 AS SUBSCREEN.
PARAMETERS: p_aqtax     LIKE rfpdo1-wereerst.
SELECT-OPTIONS:  aqtaxkz  FOR    t007a-mwskz,
                 sel_lstm FOR   t007a-lstml  "Steuermeldeland
                   NO-EXTENSION NO INTERVALS MODIF ID wia.
PARAMETERS: aqtaxtag    LIKE rfpdo1-wereetag.
SELECTION-SCREEN END OF SCREEN 1060.
*-----------------------------------------------------------------------
SELECTION-SCREEN BEGIN OF SCREEN 1020 AS SUBSCREEN.
SELECTION-SCREEN BEGIN OF BLOCK binput.

PARAMETERS: par_bi LIKE rfpdo-allgbinp  DEFAULT ' ',
            par_bnam  LIKE rfpdo-allgbina,
            p_ldgrp   LIKE fagl_tldgrp-ldgrp DEFAULT ' '   "Ledgergruppe
                                             MODIF ID glf,
            p_bldat   LIKE rfpdo-allgedat,
            p_blart   LIKE rfpdo-allgblar,
            p_bbudat LIKE rfpdo-allgbdat,    "Buchungsdatum
            p_bbupem LIKE rfpdo-allgbupe,    "Buper-Monat
            p_sbudat LIKE rfpdo-allgsdat,    "Buchungsdatum storno
            p_sbupem LIKE rfpdo-allgsbup,    "Buper-Monat   storno
      p_bktxt         LIKE bkpf-bktxt.
*----flex hauptbuch
*SELECT-OPTIONS:
*  INCL_FLD  FOR RFPDO3-SBEWFNAM        "Feldnamen
*            NO INTERVALS.
PARAMETERS: vorst      LIKE rfpdo1-werexvst. "vorsteuer bei WE/RE
PARAMETERS: vor_null   LIKE rfpdo1-werenull,
            vor_eins   LIKE rfpdo1-wereeins.
SELECTION-SCREEN END OF BLOCK binput.
SELECTION-SCREEN END OF SCREEN 1020.
*-----------------------------------------------------------------------
*-----------------------------------------------------------------------
SELECTION-SCREEN BEGIN OF SCREEN 1050 AS SUBSCREEN.
PARAMETERS:
            xnopl  LIKE b0sg-xnopl.
SELECT-OPTIONS: waehrung FOR ekko-waers.
SELECT-OPTIONS: "BELNR    FOR BSIS-BELNR,
                "S_ZUONR  FOR BSIS-ZUONR,
                s_mwskz  FOR ekpo-mwskz,
                verbund  FOR bseg-vbund, "VBUND-Kennzeichen
                akonto   FOR bseg-hkont  MATCHCODE OBJECT sako,
                s_lifnr    FOR lfb1-lifnr.
"GESBER   FOR BSEG-GSBER.
SELECT-OPTIONS: s_gracc  FOR rfpdo3-f100graccts. "Kto.WE/RE-Bezg.Kosten
SELECTION-SCREEN END OF SCREEN 1050.
*-----------------------------------------------------------------------

SELECTION-SCREEN BEGIN OF TABBED BLOCK tabbl FOR 12 LINES.
SELECTION-SCREEN TAB (15) tabs1010 USER-COMMAND ucom1010
                      DEFAULT SCREEN 1010.
SELECTION-SCREEN TAB (15) tabs1020 USER-COMMAND ucom1020
                      DEFAULT SCREEN 1020.
SELECTION-SCREEN TAB (15) tabs1050 USER-COMMAND ucom1050
                      DEFAULT SCREEN 1050.
SELECTION-SCREEN TAB (15) tabs1060 USER-COMMAND ucom1060
                      DEFAULT SCREEN 1060.
SELECTION-SCREEN END OF BLOCK tabbl.


************************************************************************

INITIALIZATION.
  tabs1010 = 'Parameter'(008).
  tabs1060 = 'Erwerbsteuer'(001).
  tabs1020 = 'Buchungen'(002).
  tabs1050 = 'Selektionen'(007).



* qia
*--alv used for F4
  h_repid = sy-repid.
  h_variant-report     = h_repid.
  h_variant-log_group  = '0001'.
* Setzen Default-Sichtag
  stichtag = sy-datlo.
  stichtag+6(2) = '01'.
  stichtag = stichtag - 1.
  p_bbudat  = stichtag.
  p_bldat  = stichtag.
  p_sbudat = stichtag + 1.
* previos month for aqtax
  aqtaxtag = stichtag.
  aqtaxtag+6(2) = '01'.
  aqtaxtag = aqtaxtag - 1.

* check whether GLFlex is activated
  PERFORM check_glflex_active CHANGING x_glflex_active.

* Set standard value of flags for modified processing logic
  CLEAR gd_modif_n1643120.                                  "n1643120

*---------------------------------------------------------------------
AT SELECTION-SCREEN OUTPUT.
  PERFORM modif_screen USING x_glflex_active.

AT SELECTION-SCREEN ON stichtag.
  IF stichtag IS INITIAL.
    MESSAGE e361.
  ENDIF.

AT SELECTION-SCREEN.
  CHECK sscrfields-ucomm = 'ONLI' OR sscrfields-ucomm = 'PRIN'.
  READ TABLE sd_saknr INDEX 1.
  IF sy-subrc NE 0.
    CLEAR sscrfields.
    MESSAGE e600 WITH text-303.
  ENDIF.

* check parameter p_ldgrp
  IF NOT p_ldgrp IS INITIAL.
    IF x_glflex_active IS INITIAL.
      MESSAGE e600 WITH text-403.
    ENDIF.
  ENDIF.

AT SELECTION-SCREEN ON BLOCK tabbl.

AT SELECTION-SCREEN ON BLOCK binput.
  IF vorst <> space AND p_ldgrp <> space.
    MESSAGE e868.
  ENDIF.

*AT SELECTION-SCREEN ON P_BLART. "n1619227
* check document type
  IF NOT p_blart IS INITIAL.
    SELECT SINGLE * FROM t003 WHERE blart = p_blart.
    IF sy-subrc <> 0.
      MESSAGE e388 WITH p_blart.
    ENDIF.
  ENDIF.

  IF par_bi = 'X'.
    IF vor_null IS INITIAL
       AND ( vorst <> space OR p_aqtax <> space ).
      SET CURSOR FIELD 'VOR_NULL'.
      MESSAGE e373.
    ENDIF.
    IF vorst NE space AND vor_eins IS INITIAL.
*        Vorsteuerkennzeichen fehlt.
      SET CURSOR FIELD 'VOR_EINS'.
      MESSAGE e373.
    ENDIF.
    IF p_blart IS INITIAL.
      SET CURSOR FIELD 'P_BLART'.
      MESSAGE e223.
    ENDIF.
    IF par_bnam IS INITIAL.
      par_bnam = sy-repid.
    ENDIF.
    IF p_bbudat IS INITIAL.
      p_bbudat = stichtag.
    ENDIF.
    IF p_bbudat LT stichtag.
      MESSAGE w600 WITH text-304.
    ENDIF.
    IF p_sbudat IS INITIAL.
      p_sbudat = stichtag + 1 .
    ENDIF.
    IF p_bbudat GT p_sbudat.
      MESSAGE e221.
    ENDIF.

  ENDIF.



AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_lvar.
* check if parameter p_lvar is protected in report variant
  CLEAR no_f4.
  LOOP AT SCREEN.
    IF screen-name = 'P_LVAR'.
      IF screen-input = 0.
        no_f4 = 'X'.
      ENDIF.
    ENDIF.
  ENDLOOP.

  h_variant-variant = p_lvar.
  PERFORM f4_for_s_lvar(sapf100)   CHANGING  h_variant.
  IF no_f4 EQ space.
    p_lvar = h_variant-variant.
  ENDIF.


START-OF-SELECTION.
* ALV - save variant
  h_variant-variant    = p_lvar.

*selection
  b0sg-xnopl = xnopl.
* note 1816194: use always variant 1 in log. database SDF
  sd_apopt = space.

  sd_stida = stichtag.
  PERFORM schedman_start_stop USING 'START'.
* perform log_time using text-003.
*--------
GET skb1.
  CHECK skb1-xopvw =  'X'.
  PERFORM gr_ir_check CHANGING gf_grir_flag.
  CHECK gf_grir_flag = 'X'.


GET bsis FIELDS
                bukrs
                shkzg
                waers
                budat
                blart
                dmbtr
                augdt.


  CHECK: bsis-augdt IS INITIAL OR
         bsis-augdt GT stichtag.


  CHECK: bsis-dmbtr NE 0.            "Betrag ungleich Null

GET bseg.
*
*  get bseg fields BUKRS
*                  HKONT
*                  EBELN
*                  EBELP
*                  GSBER
*                  BELNR
*                  BUZEI
*                  GJAHR
*                  DMBTR
*                  WRBTR
*                  DMBE2
*                  DMBE3.
*
*   CHECK: NOT BSEG-EBELN IS INITIAL.
  MOVE-CORRESPONDING bseg TO bsis_tab.
  bsis_tab-waers = bsis-waers.
  bsis_tab-budat = bsis-budat.
  bsis_tab-blart = bsis-blart.

  IF bsis-shkzg = 'H'.
    bsis_tab-dmbtr = 0 - bseg-dmbtr.
    bsis_tab-dmbe2 = 0 - bseg-dmbe2.
    bsis_tab-dmbe3 = 0 - bseg-dmbe3.
    bsis_tab-wrbtr = 0 - bseg-wrbtr.
  ENDIF.

  APPEND bsis_tab.

END-OF-SELECTION.
* perform log_time using text-004.
*--------------------------------------------------------------

  IF p_aqtax = 'X'.
    PERFORM aqtax00.
  ENDIF.
  PERFORM gr_ir_main.
  PERFORM posting.
* perform log_time using text-005.
  PERFORM schedman_start_stop USING 'STOP'.
  PERFORM liste.
*  perform log_time using 'LISTE'.
  SET PF-STATUS '     '.

*---------------------------------------------------------------------*
*       FORM GR_IR_MAIN                                               *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM gr_ir_main.
  SORT bsis_tab.

* Delete duplicate entries that may result in case relevant GR/IR
* items have been cleared in parallel during the program run of
* RFWERE00 and thus have been selected from BSIS and BSAS to prevent
* double consideration.
  DELETE ADJACENT DUPLICATES                                "n1731480
    FROM bsis_tab                                           "n1731480
    COMPARING                                               "n1731480
      bukrs                                                 "n1731480
      hkont                                                 "n1731480
      ebeln                                                 "n1731480
      ebelp                                                 "n1731480
      waers                                                 "n1731480
      gsber                                                 "n1731480
      belnr                                                 "n1731480
      buzei                                                 "n1731480
      gjahr                                                 "n1731480
      budat                                                 "n1731480
      blart.                                                "n1731480

  "added on 30.12.2015
  IF bsis_tab[] IS NOT INITIAL.

    SELECT bukrs
           belnr
           gjahr
           awkey
           awtyp
           xblnr "added by surabhi
      FROM bkpf
      INTO TABLE it_bkpf
      FOR ALL ENTRIES IN bsis_tab
      WHERE bukrs EQ bsis_tab-bukrs
      AND belnr EQ bsis_tab-belnr
      AND gjahr EQ bsis_tab-gjahr.

    SELECT ebeln
           ebelp
           matnr
      FROM ekpo
      INTO TABLE it_ekpo
      FOR ALL ENTRIES IN bsis_tab
      WHERE ebeln EQ bsis_tab-ebeln
        AND ebelp EQ bsis_tab-ebelp.

  ENDIF.

  IF it_ekpo[] IS NOT INITIAL.

    SELECT matnr
           spras
           maktx
      FROM makt
      INTO TABLE it_makt
      FOR ALL ENTRIES IN it_ekpo
      WHERE matnr EQ it_ekpo-matnr
      AND spras EQ 'EN'.

  ENDIF.

  "ended on 30.12.2015

  LOOP AT bsis_tab.
    AT NEW bukrs.
      SELECT SINGLE * FROM t001 WHERE bukrs = bsis_tab-bukrs.
      PERFORM get_currency_info USING    bsis_tab-bukrs
                                CHANGING x001.
      PERFORM posting_sl_fields_active USING bsis_tab-bukrs
                                CHANGING sl_incl_ccode_active.
    ENDAT.
* assumption: same zuonr means same order
    AT NEW ebelp.
      REFRESH extract.
    ENDAT.
    MOVE-CORRESPONDING bsis_tab TO extract.
    CLEAR: extract-lifnr, extract-akont, extract-vbund,
           extract-mwskz.

* Read reference type AWTYP from document header and store it in
* the data extract for later analysis in FORM GR_IR_DO

    "commented on 30.12.2015
*    SELECT SINGLE awtyp FROM bkpf INTO extract-awtyp
*                        WHERE bukrs = extract-bukrs
*                          AND belnr = extract-belnr
*                          AND gjahr = extract-gjahr.
    "ended on 30.12.2015

    "added on 10.12.2015

    "commented on 30.12.2015
*    SELECT SINGLE awkey FROM bkpf INTO extract-mblnr
*      WHERE bukrs = extract-bukrs
*                          AND belnr = extract-belnr
*                          AND gjahr = extract-gjahr.

* SELECT SINGLE matnr FROM bseg INTO v_matnr
*      WHERE  ebeln = extract-ebeln
*      AND ebelp = extract-ebelp.
*
*    IF v_matnr IS NOT INITIAL.
*
*      SELECT SINGLE maktx FROM makt INTO extract-maktx
*        WHERE matnr = v_matnr
*        AND spras = 'EN'.
*
*    ENDIF.
    "ended on 30.12.2015

    "added on 30.12.2015


    READ TABLE it_bkpf INTO wa_bkpf WITH KEY bukrs = extract-bukrs
                                             belnr = extract-belnr
                                             gjahr = extract-gjahr.
    IF sy-subrc IS INITIAL.
      extract-awtyp = wa_bkpf-awtyp.
      extract-mblnr = wa_bkpf-awkey.
      EXTRACT-XBLNR = WA_BKPF-XBLNR. "added by surabhi
    ENDIF.

    READ TABLE it_ekpo INTO wa_ekpo WITH KEY ebeln = extract-ebeln
                                             ebelp = extract-ebelp.
    IF sy-subrc IS INITIAL.
      READ TABLE it_makt INTO wa_makt WITH KEY matnr = wa_ekpo-matnr.
      IF sy-subrc IS INITIAL.
        extract-maktx = wa_makt-maktx.
      ENDIF.
    ENDIF.
    "ended on 30.12.2015

*    SELECT SINGLE budat FROM mkpf INTO extract-budat1
*      WHERE mblnr = extract-mblnr.
************* SOC by madhuri givven by mahesh...19/05/2025
data: lv_budat TYPE mkpf-budat.
CLEAR: lv_budat.
    SELECT SINGLE budat FROM mkpf INTO lv_budat  " extract-budat1
      WHERE mblnr = extract-mblnr.
      IF sy-subrc = 0.
  extract-budat1 = lv_budat.
      ENDIF.
      IF extract-budat1 is INITIAL .
SELECT SINGLE budat from rbkp INTO extract-budat1
   WHERE BELNR = extract-mblnr and GJAHR = wa_bkpf-awkey+10(4).
     endif.

************* EOC by madhuri givven by mahesh...19/05/2025
    SELECT SINGLE bwart FROM ekbe INTO v_bwart
      WHERE ebeln = extract-ebeln
          AND ebelp = extract-ebelp
          AND belnr = extract-mblnr.

    IF v_bwart EQ '102' OR v_bwart EQ '122' OR v_bwart EQ '142'.
      extract-menge = extract-menge * -1.
    ENDIF.

    "ended on 10.12.2015

    APPEND extract.

    AT END OF ebelp.
      SUM.
      IF bsis_tab-dmbtr = 0
         AND bsis_tab-dmbe2 = 0
         AND bsis_tab-dmbe3 = 0.
        REFRESH extract.
      ELSE.
* do something

        PERFORM gr_ir_do.

        IF p_aqtax NE space.
          PERFORM aquisition_tax.
        ENDIF.
      ENDIF.
    ENDAT.
    CLEAR: extract.
  ENDLOOP.
*-----------------------
ENDFORM.                    "GR_IR_MAIN

*---------------------------------------------------------------------*
*       FORM GR_IR_DO                                                 *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM gr_ir_do.
  DATA: ktosl1 LIKE post_collect-ktosl.     "local currency 1
  DATA: ktosl2 LIKE post_collect-ktosl.     "local currency 2
  DATA: ktosl3 LIKE post_collect-ktosl.     "local currency 3

  DATA: l_ktosl1 LIKE post_collect-ktosl.   "local currency 1
  DATA: l_ktosl2 LIKE post_collect-ktosl.   "local currency 2
  DATA: l_ktosl3 LIKE post_collect-ktosl.   "local currency 3


  DATA: shkzg1     LIKE bseg-shkzg,
        shkzg2     LIKE bseg-shkzg,
        shkzg3     LIKE bseg-shkzg,
        xuse_shkzg TYPE c.

* local data structures for split info in New G/L
  DATA: ls_spl_item   TYPE glt0_s_spl_doc,
        lt_spl_doc    TYPE glt0_t_spl_doc.
  DATA: ld_spl_subrc  LIKE sy-subrc.
  DATA: BEGIN OF ls_lcamounts,
          wrbtr  TYPE wrbtr,
          dmbtr  TYPE dmbtr,
          dmbe2  TYPE dmbe2,
          dmbe3  TYPE dmbe3,
        END OF ls_lcamounts.

  DATA: lf_unique_awtyp LIKE extract-awtyp.
  DATA: lf_xfirst       TYPE c.
  DATA  ld_retpo        TYPE retpo.                         "n1630482

* Check GR/IR records of PO items regarding the reference types
* (AWTYP) concerned in this BNG/GNB analysis in order to identify
* a 'return delivery without good issue'.
  lf_xfirst = 'X'.
  LOOP AT extract.
    IF lf_xfirst NE space.
      lf_unique_awtyp = extract-awtyp.
    ENDIF.
    CLEAR lf_xfirst.
    IF extract-awtyp NE lf_unique_awtyp.
      CLEAR lf_unique_awtyp.
      EXIT.
    ENDIF.
  ENDLOOP.

* all Documents of one order
* read additional data

* for all three local currrencies.

  LOOP AT extract.
    AT FIRST.
      SUM.
* define the ktosl for each currency type
      PERFORM get_ktosl USING extract-dmbtr
                        CHANGING ktosl1.
      PERFORM get_ktosl USING extract-dmbe2
                        CHANGING ktosl2.
      PERFORM get_ktosl USING extract-dmbe3
                        CHANGING ktosl3.

* get signs of amounts in local/parallel currencies
      MOVE-CORRESPONDING extract TO ls_lcamounts.           "n1522849
      PERFORM get_shkzg                                     "n1522849
        USING                                               "n1522849
          ls_lcamounts-dmbtr                                "n1522849
        CHANGING                                            "n1522849
          shkzg1.                                           "n1522849

      PERFORM get_shkzg                                     "n1522849
        USING                                               "n1522849
          ls_lcamounts-dmbe2                                "n1522849
        CHANGING                                            "n1522849
          shkzg2.                                           "n1522849

      PERFORM get_shkzg                                     "n1522849
        USING                                               "n1522849
          ls_lcamounts-dmbe3                                "n1522849
        CHANGING                                            "n1522849
          shkzg3.                                           "n1522849

* In case of different amount signs determine the LC amount   "n1522849
* that should be decisive for the assignment of BNG/GNB       "n1522849
      IF ( shkzg1 NE shkzg2 AND extract-dmbe2 <> 0 )        "n1522849
      OR ( shkzg1 NE shkzg3 AND extract-dmbe3 <> 0 ).       "n1522849
        IF     extract-dmbtr <> 0.                          "n1522849
          ktosl2 = ktosl3 = ktosl1.                         "n1522849
        ELSEIF extract-dmbe2 <> 0.                          "n1522849
          ktosl1 = ktosl3 = ktosl2.                         "n1522849
        ELSEIF extract-dmbe3 <> 0.                          "n1522849
          ktosl1 = ktosl2 = ktosl3.                         "n1522849
        ELSE.                                               "n1522849
          ktosl2 = ktosl3 = ktosl1.                         "n1522849
        ENDIF.                                              "n1522849
        xuse_shkzg = 'X'.                                   "n1522849
      ELSE.                                                 "n1522849
        CLEAR xuse_shkzg.                                   "n1522849
        CLEAR shkzg1.                                       "n1522849
        CLEAR shkzg2.                                       "n1522849
        CLEAR shkzg3.                                       "n1522849
      ENDIF.                                                "n1522849
      l_ktosl1 = ktosl1.                                    "n1745483
      l_ktosl2 = ktosl2.                                    "n1745483
      l_ktosl3 = ktosl3.                                    "n1745483
    ENDAT.

    ktosl1 = l_ktosl1.                                      "n1745483
    ktosl2 = l_ktosl2.                                      "n1745483
    ktosl3 = l_ktosl3.                                      "n1745483

    IF extract-ebeln IS INITIAL.   "no purchase doc. in item
      CLEAR: lfa1-lifnr,
             lfa1-vbund,
             lfb1-bukrs,
             lfb1-lifnr,
             lfb1-akont,
             ekko-lifnr,
             ekko-ebeln.
      ekko-waers = extract-waers.
    ENDIF.

    IF ekko-ebeln NE extract-ebeln.
      PERFORM read_order CHANGING ekko-waers.
    ENDIF.

    IF NOT    ekko-waers IN waehrung.
      DELETE extract. CHECK 0 = 1.
    ENDIF.
    IF NOT ekko-lifnr IN s_lifnr.
      DELETE extract. CHECK 0 = 1.
    ENDIF.
* get vendor
    IF extract-bukrs NE lfb1-bukrs OR lfa1-lifnr NE ekko-lifnr.
      PERFORM get_vendor.
    ENDIF.

*   CHECK LFB1-AKONT IN AKONTO.

    IF NOT lfb1-akont IN akonto.
      DELETE extract. CHECK 0 = 1.
    ENDIF.
    IF NOT lfb1-lifnr IN s_lifnr.
      DELETE extract. CHECK 0 = 1.
    ENDIF.
    IF NOT lfa1-vbund IN verbund.
      DELETE extract. CHECK 0 = 1.
    ENDIF.
    extract-akont  = lfb1-akont.
    extract-vbund  = lfa1-vbund.
    extract-lifnr = lfb1-lifnr.

    "added on 10.12.2015

    SELECT SINGLE name1 FROM lfa1 INTO extract-name1
  WHERE lifnr = extract-lifnr.

    SELECT SINGLE txt50 FROM skat INTO extract-txt50
  WHERE saknr = extract-akont
  AND spras = 'EN'.

    SELECT SINGLE txt50 FROM skat INTO extract-txt51
WHERE saknr = extract-hkont
AND spras = 'EN'.
    "ended on 10.12.2015

* read mwskz
    READ TABLE ekpo_tab WITH KEY ebeln = extract-ebeln
                            ebelp = extract-ebelp.

    IF sy-subrc = 0.
      extract-mwskz = ekpo_tab-mwskz.
      ld_retpo = ekpo_tab-retpo.                            "n1630482
    ELSE.
      CLEAR extract-mwskz.
      CLEAR ld_retpo.                                       "n1630482
    ENDIF.

    IF extract-mwskz IN s_mwskz.
      MODIFY extract.
    ELSE.
      DELETE extract. CHECK 0 = 1.
    ENDIF.

    IF gd_modif_n1643120 IS INITIAL.                        "n1643120
* In case selected items have credit balance but only        "n1630482
* consist of reference type RMRP -> set trans.type BNG       "n1630482
* e.g. in case of 'return delivery without goods issue'      "n1630482
      IF lf_unique_awtyp = 'RMRP' AND ktosl1 = 'GNB'.       "n1630482
        ktosl3 = ktosl2 = ktosl1 = 'BNG'.                   "n1630482
        xuse_shkzg = 'X'.                                   "n1630482
* In case selected items have debit balance but only consist "n1630482
* of reference type MKPF -> set trans.type GNB               "n1630482
      ELSEIF lf_unique_awtyp = 'MKPF' AND ktosl1 = 'BNG'.   "n1630482
        ktosl3 = ktosl2 = ktosl1 = 'GNB'.                   "n1630482
        xuse_shkzg = 'X'.                                   "n1630482
* In case of return item (retoure) set trans.type GNB        "n1630482
      ELSEIF ld_retpo NE space AND ktosl1 = 'BNG'.          "n1630482
        ktosl3 = ktosl2 = ktosl1 = 'GNB'.                   "n1630482
        xuse_shkzg = 'X'.                                   "n1630482
      ENDIF.                                                "n1630482
    ENDIF.                                                  "n1643120

    MOVE-CORRESPONDING extract TO post_collect.

    IF vorst = space.  post_collect-mwskz = space. ENDIF.

    IF ktosl1 = 'BNG'.  "decide on balance of lc      H336488
      post_collect-mwskz = space. "bei rechnungseingang keine vorsteuer
    ENDIF.

    post_collect-waers = t001-waers.

*
    MOVE-CORRESPONDING  extract TO list_item.
*   do not show MWSKZ for Invoice received
*   if ktosl1 = 'BNG'. clear list_item-mwskz.
*   endif.
    list_item-ktosl = ktosl1.
    list_item-hwaer = t001-waers.
    list_item-hwae2 = x001-hwae2.
    list_item-hwae3 = x001-hwae3.
    ADD 1 TO selkey.
    list_item-selkey = selkey.

    APPEND list_item.

    CHECK xwere NE space.
    post_collect-hwaer = t001-waers.
    post_collect-hwae2 = x001-hwae2.
    post_collect-hwae3 = x001-hwae3.

* New G/L: get split information
    CLEAR   ls_spl_item.
    REFRESH lt_spl_doc.
    ls_spl_item-bukrs = extract-bukrs.
    ls_spl_item-gjahr = extract-gjahr.
    ls_spl_item-belnr = extract-belnr.
    ls_spl_item-buzei = extract-buzei.
    ls_spl_item-wrbtr = extract-wrbtr.
    ls_spl_item-dmbtr = extract-dmbtr.
    ls_spl_item-dmbe2 = extract-dmbe2.
    ls_spl_item-dmbe3 = extract-dmbe3.

    IF NOT x_glflex_active IS INITIAL.
      CALL FUNCTION 'FI_SPLIT_FROM_ITEM'
        EXPORTING
          is_item        = ls_spl_item
*         ID_LEDGER      = ' '
        IMPORTING
          et_spldoc      = lt_spl_doc
        EXCEPTIONS
*         INTERNAL_ERROR = 1
          OTHERS         = 2.
      ld_spl_subrc = sy-subrc.
    ENDIF.

    IF ld_spl_subrc <> 0 OR lt_spl_doc IS INITIAL.
      APPEND ls_spl_item TO lt_spl_doc.
    ENDIF.

    LOOP AT lt_spl_doc INTO ls_spl_item.
      IF xuse_shkzg NE space.             "fill signs for LC1/LC2/LC3
        PERFORM get_shkzg USING ls_spl_item-dmbtr
                          CHANGING shkzg1.
        PERFORM get_shkzg USING ls_spl_item-dmbe2
                          CHANGING shkzg2.
        PERFORM get_shkzg USING ls_spl_item-dmbe3
                          CHANGING shkzg3.
      ELSE.
        CLEAR: shkzg1, shkzg2, shkzg3.
      ENDIF.
*
      post_collect-addaa = ls_spl_item-addaa.
*
      post_collect-dmbe2 = 0. post_collect-dmbe3 = 0.
      post_collect-dmbtr = 0.                               "H313294
      post_collect-wrbtr = 0.                               "H313294
      IF extract-dmbtr NE 0.
        post_collect-ktosl = ktosl1.
        post_collect-drcrs = shkzg1.
        post_collect-dmbtr = ls_spl_item-dmbtr.
        post_collect-wrbtr = ls_spl_item-dmbtr.
        COLLECT post_collect.
        post_collect-wrbtr = 0.                             "H313294
      ENDIF.
      post_collect-dmbe2 = 0. post_collect-dmbe3 = 0.       "H313294
      IF extract-dmbe2 NE 0.
        post_collect-ktosl = ktosl2.
        post_collect-drcrs = shkzg2.
        post_collect-dmbe2 = ls_spl_item-dmbe2.
        post_collect-dmbtr = 0.
        COLLECT post_collect.
      ENDIF.
      post_collect-dmbe2 = 0. post_collect-dmbe3 = 0.       "H313294
      IF extract-dmbe3 NE 0.
        post_collect-ktosl = ktosl3.
        post_collect-drcrs = shkzg3.
        post_collect-dmbe3 = ls_spl_item-dmbe3.
        post_collect-dmbtr = 0.
        COLLECT post_collect.
      ENDIF.
    ENDLOOP.
  ENDLOOP.
ENDFORM.                    "GR_IR_DO

*&---------------------------------------------------------------------*
*&      Form  GET_KTOSL
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IAMOUNT    text
*      -->EKTOSL     text
*----------------------------------------------------------------------*
FORM get_ktosl USING iamount   LIKE extract-dmbtr
               CHANGING ektosl LIKE post_collect-ktosl.
  IF iamount <  0.
    ektosl = 'GNB'.
  ELSE.
    ektosl = 'BNG'.
  ENDIF.
ENDFORM.                    "GET_KTOSL


*&---------------------------------------------------------------------*
*&      Form  AQUISITION_TAX
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM aquisition_tax.
* all Documents of one order
* read additional data
  DATA: BEGIN OF extract_aqtax OCCURS 30.
          INCLUDE STRUCTURE extract.
  DATA: END OF extract_aqtax.

* local data structures for split info in New G/L
  DATA: ls_spl_item   TYPE glt0_s_spl_doc,
        lt_spl_doc    TYPE glt0_t_spl_doc.
  DATA: ld_spl_subrc  LIKE sy-subrc.


  LOOP AT extract WHERE mwskz IN aqtaxkz.
* use WE only before the target date
    IF extract-dmbtr < 0.
      CHECK: extract-budat <= aqtaxtag.
    ENDIF.
    READ TABLE tab007 WITH KEY mwskz = extract-mwskz.
    CHECK sy-subrc = 0.
    MOVE-CORRESPONDING extract TO extract_aqtax.
    APPEND extract_aqtax.
  ENDLOOP.


  LOOP AT extract_aqtax.
    AT FIRST.
      SUM.
* the local curreny determines the target account !
      IF extract_aqtax-dmbtr > 0.
        EXIT.
      ENDIF.
    ENDAT.

* New G/L: get split information
    CLEAR   ls_spl_item.
    REFRESH lt_spl_doc.
    ls_spl_item-bukrs = extract_aqtax-bukrs.
    ls_spl_item-gjahr = extract_aqtax-gjahr.
    ls_spl_item-belnr = extract_aqtax-belnr.
    ls_spl_item-buzei = extract_aqtax-buzei.
    ls_spl_item-wrbtr = extract_aqtax-wrbtr.
    ls_spl_item-dmbtr = extract_aqtax-dmbtr.
    ls_spl_item-dmbe2 = extract_aqtax-dmbe2.
    ls_spl_item-dmbe3 = extract_aqtax-dmbe3.

    IF NOT x_glflex_active IS INITIAL.
      CALL FUNCTION 'FI_SPLIT_FROM_ITEM'
        EXPORTING
          is_item        = ls_spl_item
*         ID_LEDGER      = ' '
        IMPORTING
          et_spldoc      = lt_spl_doc
        EXCEPTIONS
*         INTERNAL_ERROR = 1
          OTHERS         = 2.
      ld_spl_subrc = sy-subrc.
    ENDIF.

    IF ld_spl_subrc <> 0 OR lt_spl_doc IS INITIAL.
      APPEND ls_spl_item TO lt_spl_doc.
    ENDIF.

    LOOP AT lt_spl_doc INTO ls_spl_item.
      MOVE-CORRESPONDING extract_aqtax TO aqtax_collect.
      aqtax_collect-addaa = ls_spl_item-addaa.
      COLLECT aqtax_collect.
    ENDLOOP.

  ENDLOOP.
ENDFORM.                    "AQUISITION_TAX


*       FORM SETZEN                                                   *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  FELDNAME                                                      *
*  -->  FELDINHALT                                                    *
*---------------------------------------------------------------------*
FORM setzen       USING feldname   TYPE c
                        feldinhalt TYPE any.
  FIELD-SYMBOLS: <f1>.
  CHECK feldinhalt NE space.
  ftpost-fnam = feldname.
  ftpost-fval = feldinhalt.
  APPEND  ftpost.
ENDFORM.                    "SETZEN


*&---------------------------------------------------------------------*
*&      Form  AQTAX00
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM aqtax00.
* build table with acquisition tax only
  SELECT * FROM t007a INTO CORRESPONDING FIELDS OF TABLE tab007
                      WHERE mwart = 'V' AND mwskz IN aqtaxkz
                                        AND lstml IN sel_lstm.
  SORT tab007.
ENDFORM.                    "AQTAX00




* Vorsteuer berechnen
************************************************************************
FORM tax_calculate USING ibas  LIKE postings-dmbtr
                         imwskz LIKE post_collect-mwskz
                            iwaers LIKE t001-waers
                   CHANGING emwsts LIKE postings-mwsts.

  DATA: BEGIN OF xmwdat OCCURS 2.
          INCLUDE STRUCTURE rtax1u15.
  DATA: END OF xmwdat.
  DATA: lwrbtr LIKE bseg-wrbtr.
  DATA:
        efwste LIKE bset-fwste,
        efwnav LIKE bset-fwste,
        efwnvv LIKE bset-fwste,
        efwast LIKE bset-fwste.
  DATA: calc(8) TYPE p.
  DATA: ls_t007b  LIKE t007b.

  CLEAR emwsts.
  lwrbtr = abs( ibas ).

  SELECT SINGLE * FROM t005  WHERE land1 = t001-land1.
  SELECT SINGLE * FROM t007a WHERE kalsm = t005-kalsm
                            AND   mwskz = imwskz.
  IF sy-subrc = 0 AND
        t007a-mwart = 'V'.

    CALL FUNCTION 'CALCULATE_TAX_FROM_NET_AMOUNT'
      EXPORTING
        i_bukrs       = t001-bukrs
        i_mwskz       = imwskz
        i_waers       = iwaers
        i_wrbtr       = lwrbtr
        i_prsdt       = p_bbudat
      IMPORTING
        e_fwnav       = efwnav
        e_fwnvv       = efwnvv
        e_fwste       = efwste
        e_fwast       = efwast
      TABLES
        t_mwdat       = xmwdat
      EXCEPTIONS
        error_message = 4
        OTHERS        = 4.
    IF sy-subrc NE 0.
      MOVE-CORRESPONDING syst TO fimsg.
      PERFORM log_fimsg USING '08'.
    ENDIF.
    IF ( efwnvv = 0 OR efwast = 0 ).
      emwsts = efwast.
    ELSE.
*  calculate net amount
      CLEAR xmwdat.
      LOOP AT xmwdat.
*       amount was probably NAV + WRBTR
*       nav + nvv = ste
        CLEAR emwsts.

* get attributes of process. key in field KTOSL and
* check for non-deductible tax portion
        CALL FUNCTION 'FI_TAX_GET_TAX_PROCESSINGS'
          EXPORTING
            i_ktosl         = xmwdat-ktosl
          IMPORTING
            e_t007b         = ls_t007b
          EXCEPTIONS
            ktosl_not_found = 1
            OTHERS          = 2.
        CHECK sy-subrc = 0.
        CHECK ls_t007b-stazf NE space AND
              ls_t007b-stbkz = '3'.       "3 = Verteilen auf zugehörige
        "    Aufwands-/Erlöszeilen
*
        calc = lwrbtr * 100000 / ( 100000 + xmwdat-msatz ) .
        lwrbtr = calc.
        CALL FUNCTION 'CALCULATE_TAX_FROM_NET_AMOUNT'
          EXPORTING
            i_bukrs       = t001-bukrs
            i_mwskz       = imwskz
            i_waers       = iwaers
            i_wrbtr       = lwrbtr
            i_prsdt       = p_bbudat
          IMPORTING
            e_fwnav       = efwnav
            e_fwnvv       = efwnvv
            e_fwste       = efwste
            e_fwast       = efwast
          TABLES
            t_mwdat       = xmwdat
          EXCEPTIONS
            error_message = 4
            OTHERS        = 4.
        IF sy-subrc = 0.
          emwsts = efwast.             "das ist die abzugsfähige VST
        ELSE.
          emwsts = 0.
        ENDIF.
        EXIT.
      ENDLOOP.
    ENDIF.
  ENDIF.
  IF ibas < 0. emwsts = emwsts * -1. ENDIF.
ENDFORM.                    "TAX_CALCULATE

*----------------------------------------------------------------------*
*  Lesen   Bestellung                                                  *
*----------------------------------------------------------------------*
FORM read_order CHANGING iwaers LIKE bkpf-waers.

  SELECT SINGLE * FROM ekko WHERE ebeln = extract-ebeln.
  IF sy-subrc NE 0.
    CLEAR ekko.
    iwaers = extract-waers.
  ELSE.
    iwaers = ekko-waers.
  ENDIF.
  REFRESH ekpo_tab.
  SELECT * FROM ekpo
                     INTO CORRESPONDING FIELDS OF TABLE ekpo_tab
                     WHERE ebeln = extract-ebeln.
  IF sy-subrc NE 0.
    CLEAR ekpo_tab.
  ENDIF.

ENDFORM.                    "READ_ORDER

*** Lesen in der T030U mit den Schluesseln GNB BNG

FORM read_t030u USING iktosl LIKE postings-ktosl
                      ihkont LIKE postings-hkont.
  CLEAR t030u.
  SELECT SINGLE * FROM t030b WHERE ktosl = iktosl.
  IF sy-subrc NE 0.
    CLEAR fimsg.
    fimsg-msgid = 'FR'.
    fimsg-msgty = 'E'.
    fimsg-msgno = '006'.
    fimsg-msgv1 = iktosl.
    fimsg-msgv2 = ihkont.
    fimsg-msgv3 = t001-ktopl.
    PERFORM log_fimsg USING '13'.

  ENDIF.


  SELECT SINGLE * FROM t030u WHERE ktopl = t001-ktopl
                             AND bwber   = space
                             AND hkont   = ihkont
                             AND ktosl   = iktosl.
  IF sy-subrc NE 0.
    CLEAR fimsg.
    fimsg-msgid = 'FR'.
    fimsg-msgty = 'E'.
    fimsg-msgno = '006'.
    fimsg-msgv1 = iktosl.
    fimsg-msgv2 = ihkont.
    fimsg-msgv3 = t001-ktopl.
    PERFORM log_fimsg USING '13'.

  ENDIF.
ENDFORM.                    "READ_T030U


*&---------------------------------------------------------------------*
*&      Form  LOG_FIMSG
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->ISORT      text
*----------------------------------------------------------------------*
FORM log_fimsg USING isort LIKE fimsg-msort.
  fimsg-msort = isort.

  CALL FUNCTION 'FI_MESSAGE_COLLECT'
    EXPORTING
      i_fimsg = fimsg
      i_xappn = ' '
    EXCEPTIONS
      OTHERS  = 0.
  IF sy-subrc NE 0.
  ENDIF.
ENDFORM.                    "LOG_FIMSG

*---------------------------------------------------------------------*
*       FORM GR_IR_CHECK                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  IOPVW                                                         *
*---------------------------------------------------------------------*
FORM gr_ir_check CHANGING gr_ir_flag TYPE c.
  IF t001-bukrs NE skb1-bukrs.
    SELECT SINGLE * FROM t001 WHERE bukrs = skb1-bukrs.
  ENDIF.

  SELECT * FROM t030 WHERE ktopl = t001-ktopl
                       AND ktosl = 'WRX'
                       AND konts = skb1-saknr.
    EXIT.
  ENDSELECT.
  IF sy-subrc NE 0.
* es ist kein we/re konto
    gr_ir_flag = space.
  ELSE.
    gr_ir_flag = 'X'.
  ENDIF.

* Prüfen, ob zusätzl. Konto für WE/RE-Bezugkosten
  IF gr_ir_flag = space.
    IF NOT s_gracc[] IS INITIAL AND skb1-saknr IN s_gracc.
      gr_ir_flag = 'X'.
    ENDIF.
  ENDIF.
ENDFORM.                    "GR_IR_CHECK


*---------------------------------------------------------------------*
*       FORM GET_VENDOR                                               *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM get_vendor.
  SELECT SINGLE * FROM lfa1 WHERE lifnr = ekko-lifnr.
  IF sy-subrc NE 0. lfa1-vbund = space. ENDIF.
  SELECT SINGLE * FROM lfb1 WHERE lifnr = ekko-lifnr
                          AND bukrs = extract-bukrs.
  IF sy-subrc NE 0.
    CLEAR lfb1.
    lfb1-lifnr = ekko-lifnr.
    CLEAR fimsg.
    fimsg-msgid = 'FR'.
    fimsg-msgty = 'I'.
    fimsg-msgno = '600'.
    fimsg-msgv1 = 'Lieferant fehlt im FI'(100).
    fimsg-msgv2 = t001-bukrs.
    fimsg-msgv3 = ekko-lifnr.
    IF fimsg-msgv3 = space. fimsg-msgv3 = extract-belnr. ENDIF.
    PERFORM log_fimsg USING '20'.
  ENDIF.
ENDFORM.                    "GET_VENDOR

*---------------------------------------------------------------------*
*       FORM GET_WRBTR                                                *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*


FORM posting.
*  PERFORM posting_reduce_flex_fields TABLES bu_waertab
*                                             fieldtab_glu1.

  DATA: tax_amnt  LIKE postings-dmbtr,  "gross amnt (incl. tax) 1st LC
        tax_amnt2 LIKE postings-dmbe2,  "gross amnt (incl. tax) 2nd LC
        tax_amnt3 LIKE postings-dmbe3.  "gross amnt (incl. tax) 3rt LC

  IF p_bbudat IS INITIAL. p_bbudat = stichtag.     ENDIF.
  IF p_bldat IS INITIAL. p_bldat = stichtag.       ENDIF.
  IF p_sbudat IS INITIAL. p_sbudat = stichtag + 1. ENDIF.

  PERFORM posting_gr_ir USING 'GR'.
  PERFORM posting_aqtax  USING 'EST'.


  LOOP AT postings.
    AT NEW bukrs.
      SELECT SINGLE * FROM t001 WHERE bukrs = postings-bukrs.
    ENDAT.

    AT NEW post.
      post_line = 0.
    ENDAT.

* Line 1          (191199 mit V1  100 DEM )
    PERFORM posting_linex USING
                         postings-bschl1
                         postings-konto1
                         postings-dmbtr
                         postings-dmbe2
                         postings-dmbe3
                         CHANGING post_line.
* extra Taxes
* setting of MWSKZ (0%) here in case of aquisition tax, since VAT tax
* >0% code is set in direct tax posting line item in POSTING_TAXLINE.
    IF postings-action = 'EST'.
      PERFORM setzen USING 'BSEG-MWSKZ' postings-mwskz1.
    ENDIF.
    APPEND bseg TO t_bseg.
    tax_amnt =  postings-dmbtr + postings-mwsts.
    tax_amnt2 =  postings-dmbe2 + postings-mwst2.
    tax_amnt3 =  postings-dmbe3 + postings-mwst3.

* line 2         (19110x          115-DEM )
    PERFORM posting_linex USING
                         postings-bschl2
                         postings-konto2
                         tax_amnt
                         tax_amnt2
                         tax_amnt3
                         CHANGING post_line.
* only for aqusition tax
    PERFORM setzen USING 'BSEG-MWSKZ' postings-mwskz2.
    APPEND bseg TO t_bseg.
*** begin of manual tax line    ( 15 DEM )
    IF vorst NE space AND postings-mwsts NE 0.

      PERFORM posting_taxline USING
                        postings-bschl1
                        CHANGING post_line.
      APPEND bseg TO t_bseg.

    ENDIF.

    AT END OF post.
*    finish one document
      PERFORM posting_document USING 'POST'.
      post_line = 0.
    ENDAT.

  ENDLOOP.

  PERFORM posting_document USING 'CLOSE'.



ENDFORM.                    "POSTING

*&---------------------------------------------------------------------*
*&      Form  posting_gr_ir
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IACTION    text
*----------------------------------------------------------------------*
FORM posting_gr_ir                                          "n1593098
  USING                                                     "n1593098
    iaction   LIKE  postings-action.                        "n1593098
*----------------------------------------------------------------------
  DATA ld_xpositive       TYPE c.                           "n1593098
  DATA ld_xnegative       TYPE c.                           "n1593098
  DATA ld_itimes          TYPE i.                           "n1593098
  DATA ls_postings_neg    LIKE postings.                    "n1593098
  DATA ls_postings_pos    LIKE postings.                    "n1593098
  DATA ld_do_index        LIKE sy-index.                    "n1593098
*----------------------------------------------------------------------
  DELETE post_collect
    WHERE dmbtr = 0
      AND dmbe2 = 0
      AND dmbe3 = 0.

  PERFORM posting_check_max.

  CLEAR postings.
  LOOP AT post_collect.
    CLEAR postings.

    MOVE-CORRESPONDING post_collect TO postings.
    postings-bukrs = post_collect-bukrs.

    AT NEW bukrs.
      SELECT SINGLE * FROM t001 WHERE bukrs = postings-bukrs.
    ENDAT.

    AT NEW vbund.
      post_now = 'X'.
    ENDAT.

    IF post_collect-xnew_doc = 'X'.
      post_now = 'X'.
    ENDIF.

    IF  post_line GE 300
    AND post_now = space.
      post_now = 'X'.
    ENDIF.

* Create posting
    CHECK postings-ktosl NE space.
    postings-action = iaction.

* Account determination
    PERFORM read_t030u
      USING
        postings-ktosl
        postings-hkont.

* Post in this order, because of the tax amount is added to konto2
    postings-konto1 = t030u-korrk.
    postings-konto2 = t030u-zielk.

* Check LC1/2/3 amount signs whether posting requires addt. line
    CLEAR ld_xpositive.                                     "n1593098
    CLEAR ld_xnegative.                                     "n1593098
    IF postings-dmbtr <> 0.                                 "n1593098
      IF postings-dmbtr > 0.                                "n1593098
        ld_xpositive = 'X'.                                 "n1593098
      ELSE.                                                 "n1593098
        ld_xnegative = 'X'.                                 "n1593098
      ENDIF.                                                "n1593098
    ENDIF.                                                  "n1593098

    IF postings-dmbe2 <> 0.                                 "n1593098
      IF postings-dmbe2 > 0.                                "n1593098
        ld_xpositive = 'X'.                                 "n1593098
      ELSE.                                                 "n1593098
        ld_xnegative = 'X'.                                 "n1593098
      ENDIF.                                                "n1593098
    ENDIF.                                                  "n1593098

    IF postings-dmbe3 <> 0.                                 "n1593098
      IF postings-dmbe3 > 0.                                "n1593098
        ld_xpositive = 'X'.                                 "n1593098
      ELSE.                                                 "n1593098
        ld_xnegative = 'X'.                                 "n1593098
      ENDIF.                                                "n1593098
    ENDIF.                                                  "n1593098

* >>> Begin Insert n1593098
* Prepare lines to be created due to different amount signs
    CLEAR ls_postings_pos.
    CLEAR ls_postings_neg.
    MOVE-CORRESPONDING postings TO ls_postings_pos.
    MOVE-CORRESPONDING postings TO ls_postings_neg.

    IF  NOT ld_xpositive IS INITIAL
    AND NOT ld_xnegative IS INITIAL.
      IF ls_postings_pos-dmbtr < 0.
        CLEAR ls_postings_pos-dmbtr.
      ELSE.
        CLEAR ls_postings_neg-dmbtr.
      ENDIF.

      IF ls_postings_pos-dmbe2 < 0.
        CLEAR ls_postings_pos-dmbe2.
      ELSE.
        CLEAR ls_postings_neg-dmbe2.
      ENDIF.

      IF ls_postings_pos-dmbe3 < 0.
        CLEAR ls_postings_pos-dmbe3.
      ELSE.
        CLEAR ls_postings_neg-dmbe3.
      ENDIF.
      ld_itimes = 2.
    ELSE.
      ld_itimes = 1.
    ENDIF.
* >>> End Insert n1593098
* Create posting lines
    DO ld_itimes TIMES.                                     "n1593098
      ld_do_index = sy-index.                               "n1593098
      IF ld_do_index = 1.                                   "n1593098
        MOVE-CORRESPONDING ls_postings_pos                  "n1593098
          TO postings.                                      "n1593098
      ELSEIF ld_do_index = 2.                               "n1593098
        MOVE-CORRESPONDING ls_postings_neg                  "n1593098
          TO postings.                                      "n1593098
      ELSE.                                                 "n1593098
        EXIT.                                               "n1593098
      ENDIF.                                                "n1593098

* Set posting key and debit/credit sign
      IF postings-dmbtr < 0
      OR ( postings-dmbtr = 0 AND postings-dmbe2 < 0 )
      OR ( postings-dmbtr = 0 AND postings-dmbe3 < 0 ).
        postings-bschl1 = t030b-bschs.
        postings-shkzg1 = 'S'.
        postings-bschl2 = t030b-bschh.
        postings-shkzg2 = 'H'.
      ELSE.
        postings-bschl1 = t030b-bschh.
        postings-shkzg1 = 'H'.
        postings-bschl2 = t030b-bschs.
        postings-shkzg2 = 'S'.
      ENDIF.

      postings-sgtxt = postings-ktosl.
      postings-budat = p_bbudat.
      postings-monat = p_bbupem.
      postings-blart = p_blart.
      postings-bldat = p_bldat.
      postings-ldgrp = p_ldgrp.
      postings-bktxt = p_bktxt.
      IF postings-bktxt = space.
        postings-bktxt = text-019.
      ENDIF.

* In case of posting trigger add 1 to post counter
      IF post_now = 'X'.
        IF ld_do_index = 1.                                 "n1593098
          post_now = space.
          ADD 1 TO post_count.
        ENDIF.                                              "n1593098
      ENDIF.
      postings-post  = post_count.

* In case input tax is requested -> set in put tax
      IF vorst NE space.
* calculate tax amount in 1st LC
        PERFORM tax_calculate
          USING
            postings-dmbtr
            post_collect-mwskz
            t001-waers
          CHANGING
            postings-mwsts.

* fill tax amount in document currency ( = LC1)
        IF postings-waers = t001-waers.
          postings-wmwst = postings-mwsts.
        ENDIF.

* calculate tax amount in 2nd LC
        IF  NOT postings-hwae2 IS INITIAL
        AND postings-dmbe2 NE 0.
          PERFORM tax_calculate
            USING
              postings-dmbe2
              post_collect-mwskz
              postings-hwae2
            CHANGING
              postings-mwst2.
        ENDIF.

* calculate tax amount in 3rd LC
        IF  NOT postings-hwae3 IS INITIAL
        AND postings-dmbe3 NE 0.
          PERFORM tax_calculate
            USING
              postings-dmbe3
              post_collect-mwskz
              postings-hwae3
            CHANGING
              postings-mwst3.
        ENDIF.

        CLEAR postings-mwskz2.
        IF postings-mwsts = 0.
          postings-mwskz1 = vor_null.
        ELSE.
          postings-mwskz1 = vor_eins.
        ENDIF.
      ENDIF.
      APPEND postings.
    ENDDO.                                                  "n1593098
  ENDLOOP.

* Create reversal postings
  PERFORM posting_reversal
    USING
      iaction.
ENDFORM.                    "POSTING_GR_IR
*&---------------------------------------------------------------------*
*&      Form  posting_check_max
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM posting_check_max.

*note 1761582 begin
  DATA: ld_max             LIKE post_collect-dmbtr,
        ld_max_neg         LIKE post_collect-dmbtr,
        ld_dmbtr_abs       LIKE post_collect-dmbtr,
        ld_dmbe2_abs       LIKE post_collect-dmbtr,
        ld_dmbe3_abs       LIKE post_collect-dmbtr,
        ld_dmbtr           LIKE post_collect-dmbtr,
        ld_dmbe2           LIKE post_collect-dmbtr,
        ld_dmbe3           LIKE post_collect-dmbtr,
        ld_dmbtr_rest      LIKE post_collect-dmbtr,
        ld_dmbe2_rest      LIKE post_collect-dmbtr,
        ld_dmbe3_rest      LIKE post_collect-dmbtr,
        ld_dmbtr_rest_antl TYPE f,
        ld_dmbe2_rest_antl TYPE f,
        ld_dmbe3_rest_antl TYPE f,
        ld_wrbtr_rest_antl TYPE f,
        ld_anzahl          TYPE i,
        ld_anzahl_save     TYPE i,
        ld_split_lc        TYPE i,
        ls_postings_ov     LIKE LINE OF post_collect,
        ls_post_collect_spl LIKE LINE OF post_collect,
        lt_post_collect_spl LIKE post_collect OCCURS 0.

  ld_max     = 999999999999.
  ld_max_neg = 0 - ld_max.

  LOOP AT post_collect WHERE dmbtr > ld_max
                          OR dmbe2 > ld_max
                          OR dmbe2 > ld_max
                          OR dmbtr < ld_max_neg
                          OR dmbe2 < ld_max_neg
                          OR dmbe3 < ld_max_neg.

    ls_postings_ov  = post_collect.
    DELETE post_collect.
    ld_dmbtr_abs = abs( ls_postings_ov-dmbtr ).
    ld_dmbe2_abs = abs( ls_postings_ov-dmbe2 ).
    ld_dmbe3_abs = abs( ls_postings_ov-dmbe3 ).

    IF ld_dmbtr_abs >= ld_dmbe2_abs AND
       ld_dmbtr_abs >= ld_dmbe3_abs.
      ld_split_lc = 1.
    ELSE.
      IF ld_dmbe2_abs >= ld_dmbe3_abs.
        ld_split_lc = 2.
      ELSE.
        ld_split_lc = 3.
      ENDIF.
    ENDIF.
    ls_post_collect_spl = ls_postings_ov.
    ls_post_collect_spl-xnew_doc = 'X'.
    CASE ld_split_lc.
      WHEN 1.
        ld_anzahl          = ld_dmbtr_abs DIV ld_max.
        ld_anzahl_save     = ld_anzahl.
        ld_dmbtr_rest      = ld_dmbtr_abs MOD ld_max.
        ld_dmbtr_rest_antl = ld_dmbtr_rest / ld_dmbtr_abs.
        ld_dmbe2_rest = ld_dmbtr_rest_antl * ld_dmbe2_abs.
        ld_dmbe3_rest = ld_dmbtr_rest_antl * ld_dmbe3_abs.
        IF ls_postings_ov-dmbe2 < 0.
          ld_dmbe2_rest = 0 - ld_dmbe2_rest.
        ENDIF.
        IF ls_postings_ov-dmbe3 < 0.
          ld_dmbe3_rest = 0 - ld_dmbe3_rest.
        ENDIF.
        ld_dmbe2 = ( ls_postings_ov-dmbe2 -
                     ld_dmbe2_rest ) / ld_anzahl.
        ld_dmbe3 = ( ls_postings_ov-dmbe3 -
                     ld_dmbe3_rest ) / ld_anzahl.
        WHILE ld_anzahl GT 0.
          ls_post_collect_spl-dmbe2 = ld_dmbe2.
          ls_post_collect_spl-dmbe3 = ld_dmbe3.
          IF ls_postings_ov-dmbtr > 0.
            ls_post_collect_spl-wrbtr = ld_max.
            ls_post_collect_spl-dmbtr = ld_max.
          ELSE.
            ls_post_collect_spl-wrbtr = ld_max_neg.
            ls_post_collect_spl-dmbtr = ld_max_neg.
          ENDIF.
          APPEND ls_post_collect_spl TO lt_post_collect_spl.
          ld_anzahl  = ld_anzahl - 1.
          CLEAR ls_post_collect_spl-xnew_doc.
        ENDWHILE.
        IF ld_dmbtr_rest NE 0.
          ls_post_collect_spl-dmbtr = ld_dmbtr_rest.
          ls_post_collect_spl-wrbtr = ld_dmbtr_rest.
*eventuell Rundungsdifferenzen abfangen
          ls_post_collect_spl-dmbe2 = ls_postings_ov-dmbe2
                         - ( ld_anzahl_save * ld_dmbe2 ).
          ls_post_collect_spl-dmbe3 = ls_postings_ov-dmbe3
                         - ( ld_anzahl_save * ld_dmbe3 ).
          APPEND ls_post_collect_spl TO lt_post_collect_spl.
        ENDIF.
      WHEN 2.
        ld_anzahl          = ld_dmbe2_abs DIV ld_max.
        ld_anzahl_save     = ld_anzahl.
        ld_dmbe2_rest      = ld_dmbe2_abs MOD ld_max.
        ld_dmbe2_rest_antl = ld_dmbe2_rest / ld_dmbe2_abs.
        ld_dmbtr_rest = ld_dmbe2_rest_antl * ld_dmbtr_abs.
        ld_dmbe3_rest = ld_dmbe2_rest_antl * ld_dmbe3_abs.
        IF ls_postings_ov-dmbtr < 0.
          ld_dmbtr_rest = 0 - ld_dmbtr_rest.
        ENDIF.
        IF ls_postings_ov-dmbe2 < 0.
          ld_dmbe2_rest = 0 - ld_dmbe2_rest.
        ENDIF.
        ld_dmbtr = ( ls_postings_ov-dmbtr -
                     ld_dmbtr_rest ) / ld_anzahl.
        ld_dmbe2 = ( ls_postings_ov-dmbe2 -
                     ld_dmbe2_rest ) / ld_anzahl.
        WHILE ld_anzahl GT 0.
          ls_post_collect_spl-dmbtr = ld_dmbtr.
          ls_post_collect_spl-wrbtr = ld_dmbtr.
          ls_post_collect_spl-dmbe3 = ld_dmbe3.
          IF ls_postings_ov-dmbe2 > 0.
            ls_post_collect_spl-dmbe2 = ld_max.
          ELSE.
            ls_post_collect_spl-dmbe2 = ld_max_neg.
          ENDIF.
          APPEND ls_post_collect_spl TO lt_post_collect_spl.
          ld_anzahl  = ld_anzahl - 1.
          CLEAR ls_post_collect_spl-xnew_doc.
        ENDWHILE.
        IF ld_dmbe2_rest NE 0.
          ls_post_collect_spl-dmbe2 = ld_dmbe2_rest.
*eventuell Rundungsdifferenzen abfangen
          ls_post_collect_spl-dmbtr = ls_postings_ov-dmbtr
                         - ( ld_anzahl_save * ld_dmbtr ).
          ls_post_collect_spl-wrbtr = ls_post_collect_spl-dmbtr.
          ls_post_collect_spl-dmbe3 = ls_postings_ov-dmbe3
                         - ( ld_anzahl_save * ld_dmbe3 ).
          APPEND ls_post_collect_spl TO lt_post_collect_spl.
        ENDIF.
      WHEN 3.
        ld_anzahl          = ld_dmbe3_abs DIV ld_max.
        ld_anzahl_save     = ld_anzahl.
        ld_dmbe3_rest      = ld_dmbe3_abs MOD ld_max.
        ld_dmbe3_rest_antl = ld_dmbe3_rest / ld_dmbe3_abs.
        ld_dmbtr_rest = ld_dmbe3_rest_antl * ld_dmbtr_abs.
        ld_dmbe2_rest = ld_dmbe3_rest_antl * ld_dmbe2_abs.
        IF ls_postings_ov-dmbtr < 0.
          ld_dmbtr_rest = 0 - ld_dmbtr_rest.
        ENDIF.
        IF ls_postings_ov-dmbe2 < 0.
          ld_dmbe2_rest = 0 - ld_dmbe2_rest.
        ENDIF.
        ld_dmbtr = ( ls_postings_ov-dmbtr -
                     ld_dmbtr_rest ) / ld_anzahl.
        ld_dmbe2 = ( ls_postings_ov-dmbe2 -
                     ld_dmbe2_rest ) / ld_anzahl.
        WHILE ld_anzahl GT 0.
          ls_post_collect_spl-dmbtr = ld_dmbtr.
          ls_post_collect_spl-wrbtr = ld_dmbtr.
          ls_post_collect_spl-dmbe2 = ld_dmbe2.
          IF ls_postings_ov-dmbe3 > 0.
            ls_post_collect_spl-dmbe3 = ld_max.
          ELSE.
            ls_post_collect_spl-dmbe3 = ld_max_neg.
          ENDIF.
          APPEND ls_post_collect_spl TO lt_post_collect_spl.
          ld_anzahl  = ld_anzahl - 1.
          CLEAR ls_post_collect_spl-xnew_doc.
        ENDWHILE.
        IF ld_dmbe3_rest NE 0.
          ls_post_collect_spl-dmbe3 = ld_dmbe3_rest.
*eventuell Rundungsdifferenzen abfangen
          ls_post_collect_spl-dmbtr = ls_postings_ov-dmbtr
                         - ( ld_anzahl_save * ld_dmbtr ).
          ls_post_collect_spl-wrbtr = ls_post_collect_spl-dmbtr.
          ls_post_collect_spl-dmbe2 = ls_postings_ov-dmbe2
                         - ( ld_anzahl_save * ld_dmbe2 ).
          APPEND ls_post_collect_spl TO lt_post_collect_spl.
        ENDIF.
    ENDCASE.
    CLEAR ls_post_collect_spl.

  ENDLOOP.

  APPEND LINES OF lt_post_collect_spl TO post_collect.
  REFRESH lt_post_collect_spl.

*note 1761582 end

*********************************************************
  "  data: post_collect_2 like post_collect occurs 0 with header line.
  "* splitting of overflow-values
  "  data: dmshb_abs   like post_collect-dmbtr,
  "        dmshb_max   like post_collect-dmbtr,
  "        dmshb_rest  like post_collect-dmbtr,
  "        dmshb_sgn(2)   type c,
  "        dmshb_times type i.
  "  Data: dmbe2 like post_collect-dmbe2, dmbe3 like dmbe2.

  "* initialization
  "dmshb_max = 999999999999.           "max.value for posting DMBTR+VAT
  "  clear post_collect_2.
  "* split up the overflow-values if necessary
  "  loop at post_collect.
  "    dmshb_abs = abs( post_collect-dmbtr ).
  "    dmshb_sgn = sign( post_collect-dmbtr ).
  "    if dmshb_abs > dmshb_max.
  "dmshb_times = dmshb_abs div dmshb_max.        " how many loops ?
  "dmshb_rest  = dmshb_abs mod dmshb_max.        " rest of division
  "*      DMBE2 = post_collect_2-DMBE2.
  "*      DMBE3 = post_collect_2-DMBE3.
  "      DMBE2 = post_collect-DMBE2.
  "      DMBE3 = post_collect-DMBE3.
  "      move-corresponding post_collect to post_collect_2.
  "      post_collect_2-xnew_doc = 'X'.
  "      post_collect_2-DMBE2 = 0.
  "      post_collect_2-DMBE3 = 0.
  "      delete post_collect.
  "      do dmshb_times times.
  "        post_collect_2-dmbtr = dmshb_sgn * dmshb_max.
  "        post_collect_2-wrbtr = post_collect_2-dmbtr.
  "        append post_collect_2 to post_collect.
  "      enddo.
  "      post_collect_2-dmbtr = dmshb_sgn * dmshb_rest.
  "      post_collect_2-wrbtr = post_collect_2-dmbtr.
  "      post_collect_2-dmbe2 = dmbe2.
  "      post_collect_2-dmbe3 = dmbe3.
  "      IF post_collect_2-dmbtr <> 0 OR
  "         post_collect_2-dmbe2 <> 0 OR
  "         post_collect_2-dmbe3 <> 0.
  "        append post_collect_2 to post_collect.
  "      ENDIF.
  "    endif.
  "  endloop.
ENDFORM.                    "posting_check_max



*---------------------------------------------------------------------*
*       FORM POSTING_REVERSAL                                         *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  IACTION                                                       *
*---------------------------------------------------------------------*
FORM posting_reversal USING iaction LIKE postings-action.
  DATA: xbsl LIKE t030b-bschs.
  DATA: xshk LIKE bseg-shkzg.
  LOOP AT postings WHERE rev_flag = space AND action = iaction.
    postings-rev_flag = 'X'.
    postings-budat = p_sbudat.
    postings-monat = p_sbupem.
    postings-blart = p_blart.
    postings-bldat = p_bldat.
    postings-ldgrp = p_ldgrp.
    xbsl = postings-bschl1.
    xshk = postings-shkzg1.
    postings-bschl1 = postings-bschl2.
    postings-shkzg1 = postings-shkzg2.
    postings-bschl2 = xbsl.
    postings-shkzg2 = xshk.
    postings-post   = postings-post + post_count.
    postings-bktxt = text-020.
    APPEND postings.

  ENDLOOP.
  post_count = postings-post.

ENDFORM.                    "POSTING_REVERSAL

*&---------------------------------------------------------------------*
*&      Form  POSTING_AQTAX
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IACTION    text
*----------------------------------------------------------------------*
FORM posting_aqtax USING iaction TYPE c.
*  PERFORM posting_reduce_flex_fields TABLES bu_waertab
*                                             fieldtab_glu1.
  DELETE aqtax_collect WHERE dmbtr = 0.

  CLEAR postings.
  ADD 1 TO post_count.

  SELECT SINGLE * FROM t030b WHERE ktosl = 'ESA'.
  IF sy-subrc NE 0.
    t030b-bschs = '40'.
    t030b-bschh = '50'.
  ENDIF.
  CLEAR postings.
  LOOP AT aqtax_collect.

    MOVE-CORRESPONDING aqtax_collect TO postings.
    AT NEW bukrs.
      SELECT SINGLE * FROM t001 WHERE bukrs = postings-bukrs.
    ENDAT.

* account determination
    postings-ktosl = 'GNB'.
    postings-waers = t001-waers.
    postings-hwaer = t001-waers.
    PERFORM read_t030u USING postings-ktosl postings-hkont.
    zwkonto = t030u-korrk.

    AT END OF mwskz.
      post_now = 'X'.
    ENDAT.

    IF post_line GE 300 AND post_now = space. post_now = 'X'. ENDIF.

*   create one posting
    CHECK postings-ktosl NE space.

    postings-action = iaction.
* account determination
*   PERFORM read_t030u USING postings-ktosl postings-hkont.
    postings-mwskz2 = aqtax_collect-mwskz.
    postings-mwskz1 = vor_null.
    postings-konto2 = zwkonto.
    postings-konto1 = zwkonto.
    IF postings-dmbtr > 0.
      postings-bschl1 = t030b-bschs. postings-shkzg1 = 'S'.
      postings-bschl2 = t030b-bschh. postings-shkzg2 = 'H'.
    ELSE.
      postings-bschl1 = t030b-bschh. postings-shkzg1 = 'H'.
      postings-bschl2 = t030b-bschs. postings-shkzg2 = 'S'.
    ENDIF.

    postings-sgtxt = postings-ktosl.
    postings-budat = p_bbudat.
    postings-monat = p_bbupem.
    postings-blart = p_blart.
    postings-bldat = p_bldat.
    postings-ldgrp = p_ldgrp.
    IF post_now = 'X'.
      post_now = space.
      ADD 1 TO post_count.
    ENDIF.
    postings-post = post_count.
    postings-bktxt = p_bktxt.
    IF postings-bktxt = space. postings-bktxt = text-019.  ENDIF.
    APPEND postings.
  ENDLOOP.

* reversal
  PERFORM posting_reversal USING iaction.
ENDFORM.                    "POSTING_AQTAX

*&---------------------------------------------------------------------*
*&      Form  POSTING_TAXLINE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IBSL       text
*      -->ILINE      text
*----------------------------------------------------------------------*
FORM posting_taxline USING
                 ibsl  LIKE postings-bschl1
                 CHANGING iline LIKE post_line.
  DATA: amount(8) TYPE p.


  DATA:
         text_dmbtr(16) TYPE c.
* do not post if value = 0.
* IF postings-dmbtr = 0. ok = 1. EXIT. ENDIF.
  SELECT SINGLE * FROM t030k WHERE ktopl = t001-ktopl
                              AND  ktosl = 'VST'
                              AND  mwskz = postings-mwskz1.
  IF sy-subrc NE 0.
    SELECT SINGLE * FROM t030k WHERE ktopl = t001-ktopl
                             AND  ktosl = 'VST'
                             AND  mwskz = space.
    IF sy-subrc NE 0.
      t030k-konts = '?'.
    ENDIF.
  ENDIF.

  IF iline = 0.
    PERFORM posting_document USING 'NEW'.
  ENDIF.

  ADD 1 TO iline.

  ftpost-stype = 'P'.
  ftpost-count = iline.
  PERFORM setzen USING 'BSEG-BSCHL' ibsl.    "postingsschl
  PERFORM setzen USING 'BSEG-HKONT' t030k-konts.
*
  amount = postings-dmbtr. "+ postings-mwsts.
  WRITE amount  CURRENCY t001-waers NO-SIGN
                               TO text_dmbtr.
  PERFORM setzen USING 'BSEG-FWBAS'  text_dmbtr.
  bseg-fwbas = abs( amount ).
  PERFORM setzen USING 'BSEG-HWBAS'  text_dmbtr.
  bseg-hwbas = abs( amount ).
  PERFORM setzen USING 'BSEG-MWSKZ' postings-mwskz1.
* 1st LC
  WRITE postings-mwsts CURRENCY postings-hwaer NO-SIGN
                          TO text_dmbtr.
  PERFORM setzen USING  'BSEG-DMBTR'  text_dmbtr.
  bseg-dmbtr = abs( postings-mwsts ).
  PERFORM setzen USING  'BSEG-WRBTR'  text_dmbtr.
  bseg-wrbtr = abs( postings-mwsts ).
* 2nd LC
  IF NOT postings-hwae2 IS INITIAL.
    WRITE postings-mwst2 CURRENCY postings-hwae2 NO-SIGN
                            TO text_dmbtr.
    PERFORM setzen USING  'BSEG-DMBE2'  text_dmbtr.
    bseg-dmbe2 = abs( postings-mwst2 ).
  ENDIF.
* 3rd LC
  IF NOT postings-hwae3 IS INITIAL.
    WRITE postings-mwst3 CURRENCY postings-hwae3 NO-SIGN
                            TO text_dmbtr.
    PERFORM setzen USING  'BSEG-DMBE3'  text_dmbtr.
    bseg-dmbe3 = abs( postings-mwst3 ).
  ENDIF.

ENDFORM.                    "POSTING_TAXLINE

*&---------------------------------------------------------------------*
*&      Form  POSTING_LINEX
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IBSL       text
*      -->IKTO       text
*      -->IAMOUNT    text
*      -->IAMOUNT2   text
*      -->IAMOUNT3   text
*      -->ILINE      text
*----------------------------------------------------------------------*
FORM posting_linex USING
                 ibsl  LIKE postings-bschl1
                 ikto  LIKE postings-konto1
                 iamount LIKE postings-dmbtr
                 iamount2 LIKE postings-dmbe2
                 iamount3 LIKE postings-dmbe3
                 CHANGING iline LIKE post_line.
  DATA:
    text_dmbtr(16) TYPE c.
  DATA: lt_ftpost LIKE ftpost OCCURS 0 WITH HEADER LINE.

* do not post if value = 0.
  IF iline = 0.
    PERFORM posting_document USING 'NEW'.
  ENDIF.
  CLEAR bseg.
  ADD 1 TO iline.

  ftpost-stype = 'P'..
  ftpost-count = iline.
  PERFORM setzen USING 'BSEG-BSCHL' ibsl.    "postingsschl
  PERFORM setzen USING 'BSEG-HKONT' ikto.
*
  WRITE iamount        CURRENCY postings-hwaer NO-SIGN
                          TO text_dmbtr.
  PERFORM setzen USING  'BSEG-DMBTR' text_dmbtr.
  bseg-dmbtr = abs( iamount ) .
  PERFORM setzen USING 'BSEG-WRBTR'  text_dmbtr.            "204430
  bseg-wrbtr = abs( iamount ).

* parallel currencies
  IF iamount2 NE 0.
    WRITE iamount2       CURRENCY postings-hwae2 NO-SIGN
                         TO text_dmbtr.
    PERFORM setzen USING  'BSEG-DMBE2' text_dmbtr.
    bseg-dmbe2 = abs( iamount2 ) .
  ENDIF.
  IF iamount3 NE 0.
    WRITE iamount3       CURRENCY postings-hwae3 NO-SIGN
                         TO text_dmbtr.
    PERFORM setzen USING  'BSEG-DMBE3' text_dmbtr.
    bseg-dmbe3 = abs( iamount3 ).
  ENDIF.

* PERFORM setzen USING 'BSEG-WRBTR'  text_dmbtr.
  PERFORM setzen USING 'BSEG-SGTXT'  postings-sgtxt.
  PERFORM setzen USING  'COBL-GSBER' postings-gsber.
  bseg-gsber = postings-gsber.
  IF t003-xgsub NE space AND t003-xmges NE space.
    PERFORM setzen USING 'BSEG-VBUND' postings-vbund.
  ENDIF.
* Zuonr wird bei Waehrungsbuchung eindeutig benoetigt.
  PERFORM setzen USING 'BSEG-ZUONR'  stichtag.
* test
* additional fields
* PERFORM posting_additional_fields USING ibsl ikto.
* fill additional fields from ledger
* PERFORM posting_flex_fields.
  IF sl_incl_ccode_active <> space.
    PERFORM posting_sl_fields.
  ENDIF.

* transfer split information into batch input
  IF NOT x_glflex_active IS INITIAL AND
     NOT postings-addaa  IS INITIAL.
    CALL FUNCTION 'FI_SPLIT_MOVE_TO_BATCH_INPUT'
      EXPORTING
        company_code       = postings-bukrs
        gl_account_number  = ikto
        id_budat           = postings-budat
        x_bs_account       = 'X'
        add_acct_ass       = postings-addaa
        id_ldgrp           = p_ldgrp
      TABLES
        batch_input_data   = lt_ftpost
      EXCEPTIONS
*       ASSIGNMENT_NOT_SET = 1
*       INTERNAL_ERROR     = 2
        OTHERS             = 3.
    IF sy-subrc = 0.
      LOOP AT lt_ftpost.
        PERFORM setzen USING lt_ftpost-fnam lt_ftpost-fval.
      ENDLOOP.
    ENDIF.
  ENDIF.
ENDFORM.                    "POSTING_LINEX

* wie sapf101
FORM posting_document USING i_mode TYPE c.
  STATICS: d00001_flag(1).
  DATA: mode.
  DATA: func,
         user LIKE apqi-userid.
  DATA:  text_datum(8).

  DATA:   BEGIN OF xblntab  OCCURS 2.
          INCLUDE STRUCTURE blntab.
  DATA:   END OF xblntab.
  DATA:   BEGIN OF xfttax   OCCURS 2.
          INCLUDE STRUCTURE fttax.
  DATA:   END OF xfttax.
  DATA:   post_index LIKE post_count.  "Identifikation fuer Posting

  IF d00001_flag NE '1' AND i_mode <> 'CLOSE'.
* open batch input session
    IF par_bi NE space.                "aqtax hier buchungen pruefen
      user = sy-uname.
      mode = 'N'.
* in Mappe ausgeben, falls eine Mappe angegeben wurde
      IF par_bnam NE space.
        func = 'B'.
      ELSE.
        func = 'C'.                    "this is direct input
      ENDIF.

      CALL FUNCTION 'POSTING_INTERFACE_START'
           EXPORTING
                i_function         = func
                i_group            = par_bnam
                i_keep             = 'X'
                i_mode             = mode
                i_user             = user
* create batch input when error occurs
*not            i_xbdcc            = 'X'
           EXCEPTIONS
                error_message   = 1
                OTHERS             = 6.
      IF sy-subrc NE 0.
        CLEAR fimsg.
        MOVE-CORRESPONDING syst TO fimsg.
        PERFORM log_fimsg USING '20'.
        EXIT.
      ENDIF.

      d00001_flag = '1'.
    ENDIF.
  ELSE.
*   already open
    IF i_mode = 'CLOSE'.
*     Mappe schliessen
      CALL FUNCTION 'POSTING_INTERFACE_END'.
      EXIT.
    ENDIF.
  ENDIF.

*-----------------------------called at first line ---------------------
* neuer Beleg erzeugen
  IF i_mode = 'NEW'.
    ADD 1 TO post_count.               "number of documents
    post_line = 0.
    REFRESH ftpost.
    REFRESH: t_bkpf, t_bseg. CLEAR bkpf.
* Belegkopf
    ftpost-stype = 'K'.
    ftpost-count = '1'.
*if ( bu_waertab-hwtyp = '2' and bk_methode-curs2 = '2' ) or
*   ( bu_waertab-hwtyp = '3' and bk_methode-curs2 = '2' ).
*  if haus-waers = bk_methode-hwae1.
*     perform setzen using  'BKPF-XBLNR' '<<CRCV>>'.
*  endif.
*endif.
    WRITE postings-budat TO text_datum.
    PERFORM setzen USING 'BKPF-BUDAT'  text_datum.       "Buchungsdatum
    bkpf-budat = postings-budat.
    WRITE p_bldat TO text_datum.
    PERFORM: setzen USING 'BKPF-BLDAT'  text_datum,       "Belegdatum
            setzen USING 'BKPF-BLART'  postings-blart, "Belart
            setzen USING 'BKPF-MONAT'  postings-monat.
    IF NOT x_glflex_active IS INITIAL.
      PERFORM setzen USING 'BKPF-LDGRP' postings-ldgrp. "Ledgergruppe
      bkpf-ldgrp = p_ldgrp.
    ENDIF.
    bkpf-bldat = p_bldat.
    bkpf-monat = postings-monat.
    PERFORM: setzen USING 'BKPF-WAERS' postings-waers,
            setzen USING 'BKPF-BUKRS'  postings-bukrs,
            setzen USING 'BKPF-BKTXT'  postings-bktxt.
    IF t001-waers NE postings-waers.
      WRITE stichtag  TO text_datum DD/MM/YY.
      PERFORM setzen USING 'BKPF-WWERT' text_datum.
      bkpf-wwert = p_bldat.
    ENDIF.
    IF postings-vbund NE space.
      IF t003-blart NE postings-blart.
        SELECT SINGLE * FROM t003 WHERE blart = postings-blart.
      ENDIF.
      IF t003-xmges NE space AND t003-xgsub = space.
        PERFORM setzen USING 'BKPF-VBUND'  postings-vbund.
      ENDIF.
    ENDIF.
    APPEND bkpf TO t_bkpf.

    EXIT.                              "create head
  ENDIF.



*----------------------------------------------------------------------

  IF i_mode = 'POST'.
    IF par_bi NE space.                "aqtax hier buchungen pruefen

      sy-subrc = 0. fimsg-msgv1 = space.
      CALL FUNCTION 'POSTING_INTERFACE_DOCUMENT'
        EXPORTING
          i_tcode       = 'FBB1'
        IMPORTING
*         e_subrc       = subrc
          e_msgid       = fimsg-msgid
          e_msgty       = fimsg-msgty
          e_msgno       = fimsg-msgno
          e_msgv1       = fimsg-msgv1
          e_msgv2       = fimsg-msgv2
          e_msgv3       = fimsg-msgv3
          e_msgv4       = fimsg-msgv4
        TABLES
          t_ftpost      = ftpost
          t_blntab      = xblntab
          t_fttax       = xfttax
        EXCEPTIONS
          error_message = 4
          OTHERS        = 4.

      IF  sy-subrc = 0.
        PERFORM log_fimsg USING '19'.
*       tabelle buchung mit belegnummer füllen
        post_index = postings-post.
        LOOP AT postings WHERE post = post_index.
          postings-belnr = fimsg-msgv1.
          MODIFY postings.
        ENDLOOP.
      ELSE.
        postings-belnr   = text-402.
        postings-belnr+7 = fimsg-msgno.
        PERFORM log_fimsg USING '20'.
      ENDIF.
    ENDIF.                             "Batch input wanted
  ENDIF.                               "mode POST
ENDFORM.                    "POSTING_DOCUMENT
*----------------------------------------------------------------------
* liste part

*---------------------------------------------------------------------*
*       FORM LISTE                                                    *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM liste.

  h_variant-handle = '0001'.
  h_repid = sy-repid.
* h_tabname_header = 'LIST_HEAD'.
  h_tabname_item = 'LIST_ITEM'.

  caller = 'LISTE'.
* only used for hierseq lists
* PERFORM fill_keyinfo  CHANGING h_keyinfo.
  DESCRIBE TABLE t_fieldcat LINES sy-tfill.
  IF sy-tfill = 0.

*   determine the fieldcat
    PERFORM list_fill_fieldcat TABLES   t_fieldcat
                               USING   h_tabname_item.
*                                       H_TABNAME_HEADER.
*   register the exit events for user_command
    PERFORM list_register_exit_events TABLES t_event_exit.
*   register the list events
    PERFORM list_register_events TABLES t_events.
    PERFORM list_sortinfo_make CHANGING t_slis_sort.
  ENDIF.
  PERFORM list_top_build  USING gt_list_top_of_page[].
  t_slis_layout_alv-group_change_edit ='X'.  "variable gruppenwechse
  " fuer top of page
  t_slis_layout_alv-get_selinfos ='X'. "get selopts
  SET PF-STATUS 'LISTE'.
* geht nicht, ich kann die statistik nicht abschalten
* t_slis_print_alv-print          = 'X'.
* t_slis_print_alv-no_print_selinfos = 'X'.
* t_slis_print_alv-no_print_listinfos = 'X'.
* t_slis_print_alv-no_coverpage = 'X'.
*** Display list ***
  PERFORM check_default_variant(saplfalv) CHANGING h_variant
                                          IF FOUND.
  CALL FUNCTION 'REUSE_ALV_LIST_DISPLAY'
    EXPORTING
      i_callback_program       = h_repid
      i_callback_pf_status_set = h_set_pf_status
      i_callback_user_command  = h_user_command
      i_default                = 'X'
      is_layout                = t_slis_layout_alv
      is_print                 = t_slis_print_alv
      it_events                = t_events[]
      it_fieldcat              = t_fieldcat[]
      i_save                   = 'A'
      is_variant               = h_variant
    TABLES
      t_outtab                 = list_item
    EXCEPTIONS
      program_error            = 1
      OTHERS                   = 2.
  IF sy-subrc NE 0.
    MOVE-CORRESPONDING syst TO fimsg.
    PERFORM log_fimsg USING '15'.
  ENDIF.
* call function 'REUSE_ALV_HIERSEQ_LIST_DISPLAY'
*      exporting
*           i_callback_program       = h_repid
*           i_callback_pf_status_set = h_set_pf_status
*           i_callback_user_command  = h_user_command
*           it_fieldcat              = t_fieldcat[]
*           i_default                = 'X'
*               i_save                   = 'A'
*               is_variant               = h_variant
*               it_events                = t_events[]
*               it_event_exit            = t_event_exit[]
*           i_tabname_header         = h_tabname_header
*           i_tabname_item           = h_tabname_item
*           is_keyinfo               = h_keyinfo
*      tables
*           t_outtab_header          = list_item
*           t_outtab_item            = list_headx "
*      exceptions
*           program_error            = 1
*           others                   = 2.

ENDFORM.                    "LISTE


*---------------------------------------------------------------------*
*       FORM FILL_KEYINFO                                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  E_KEYINFO                                                     *
*---------------------------------------------------------------------*
*---------------------------------------------------------------------*
*       FORM LIST_FILL_FIELDCAT                                       *
*---------------------------------------------------------------------*
*       Feldkatalog für die gewünschte Ausgabe fuellen                *
*---------------------------------------------------------------------*
*  -->  TI_FIELDCAT                                                   *
*  -->  I_ITEM                                                        *
*  -->  I_HEAD                                                        *
*---------------------------------------------------------------------*
FORM list_fill_fieldcat TABLES ti_fieldcat STRUCTURE t_fieldcat
                       USING i_item   TYPE slis_tabname.

* generate fieldcat
  PERFORM list_merge_fieldcat TABLES ti_fieldcat
                              USING i_item.

* currency local
  PERFORM:
   list_set_field TABLES ti_fieldcat USING i_item  'DMBTR' 'LC',
   list_set_field TABLES ti_fieldcat USING i_item  'MWSTS' 'LC'.
* transaction curreny
  PERFORM:
   list_set_field TABLES ti_fieldcat USING i_item  'WRBTR' 'TC'.
* hide the fields not to be shown
  PERFORM:
   list_set_field TABLES ti_fieldcat USING i_item  'SELKEY' 'T'.
*  head daten
*  list_set_field TABLES ti_fieldcat USING i_head  'SELKEY' 'H'.

*  set tech fields already in standard.
  PERFORM:
     list_set_field TABLES ti_fieldcat USING i_item 'RTCUR' 'T',
     list_set_field TABLES ti_fieldcat USING i_item 'RBUSA' 'T'.

*  set key fiels (from ddic) to non keyfielsd
  PERFORM:
     list_set_field TABLES ti_fieldcat USING i_item 'BUKRS' 'NK',
     list_set_field TABLES ti_fieldcat USING i_item 'GJAHR' 'NK',
     list_set_field TABLES ti_fieldcat USING i_item 'BELNR' 'NK',
     list_set_field TABLES ti_fieldcat USING i_item 'BUKRS' 'NK',
     list_set_field TABLES ti_fieldcat USING i_item 'BUZEI' 'NK',
     list_set_field TABLES ti_fieldcat USING i_item 'HWAER' 'NK',
     list_set_field TABLES ti_fieldcat USING i_item 'HWAE2' 'NK',
     list_set_field TABLES ti_fieldcat USING i_item 'HWAE3' 'NK',
*    key fields (would be KY)
     list_set_field TABLES ti_fieldcat USING i_item 'KTOSL' 'NK',
     list_set_field TABLES ti_fieldcat USING i_item 'HKONT' 'NK',
     list_set_field TABLES ti_fieldcat USING i_item 'LIFNR' 'NK',
     list_set_field TABLES ti_fieldcat USING i_item 'WAERS' 'NK'.
* set all fields to tech fields, which are not selected.
* but are defined in list_item the include rfsbew_inc
* LOOP AT fieldtab_glu1.
*   LOOP AT incl_fld WHERE low  = fieldtab_glu1-fieldname.
*   ENDLOOP.
*   IF sy-subrc <> 0.
*     PERFORM:
*       list_set_field TABLES ti_fieldcat USING i_item
*          fieldtab_glu1-fieldname 'T'.
*   ENDIF.
* ENDLOOP.


* setup the Text elements for the field not  dictionary
  PERFORM:
     list_set_text TABLES ti_fieldcat USING i_item 'DMBTR' text-114,
     list_set_text TABLES ti_fieldcat USING i_item 'WRBTR' text-115,
     list_set_text TABLES ti_fieldcat USING i_item 'HWAER' text-118,
     list_set_text TABLES ti_fieldcat USING i_item 'BUDAT1' text-788,
     list_set_text TABLES ti_fieldcat USING i_item 'MBLNR' text-789,
     list_set_text TABLES ti_fieldcat USING i_item 'MENGE' text-790,
     list_set_text TABLES ti_fieldcat USING i_item 'TXT50' text-791,
     list_set_text TABLES ti_fieldcat USING i_item 'NAME1' text-792,
     list_set_text TABLES ti_fieldcat USING i_item 'MATNR' text-793,
     list_set_text TABLES ti_fieldcat USING i_item 'TXT51' text-794.



* setup F1 Help
  PERFORM:
     list_set_attribute  TABLES ti_fieldcat
       USING  i_item 'WRBTR' 'ROLLNAME' 'WRBTR',   "FW Betrag
     list_set_attribute  TABLES ti_fieldcat
       USING  i_item 'DMBTR' 'ROLLNAME' 'DMBTR',   "HW Betrag
     list_set_attribute  TABLES ti_fieldcat
       USING  i_item 'DMBE2' 'ROLLNAME' 'DMBE2',
     list_set_attribute  TABLES ti_fieldcat
       USING  i_item 'MWSTS' 'ROLLNAME' 'MWSTS',   "TAx amount
     list_set_attribute  TABLES ti_fieldcat
       USING  i_item 'DMBE3' 'ROLLNAME' 'DMBE3',
     list_set_attribute  TABLES ti_fieldcat
       USING  i_item 'DMBE2' 'CFIELDNAME' 'HWAE2',
     list_set_attribute  TABLES ti_fieldcat
       USING  i_item 'DMBE3' 'CFIELDNAME' 'HWAE3'.

ENDFORM.                               " FILL_FIELDCAT_GEN


*---------------------------------------------------------------------*
*       FORM LIST_MERGE_FIELDCAT                                      *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  TI_FIELDCAT                                                   *
*  -->  I_TAB                                                         *
*---------------------------------------------------------------------*
FORM list_merge_fieldcat TABLES ti_fieldcat STRUCTURE t_fieldcat
                         USING i_tab    TYPE slis_tabname.
  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
    EXPORTING
      i_program_name         = h_repid
      i_internal_tabname     = i_tab
      i_inclname             = h_repid                "
      i_client_never_display = 'X'
      i_bypassing_buffer     = 'X'
    CHANGING
      ct_fieldcat            = ti_fieldcat[]
    EXCEPTIONS
      OTHERS                 = 3.
  IF sy-subrc NE 0.
    MOVE-CORRESPONDING syst TO fimsg.
    PERFORM log_fimsg USING '15'.
  ENDIF.
ENDFORM.                    "LIST_MERGE_FIELDCAT

*---------------------------------------------------------------------*
*       FORM LIST_SET_FIELD                                           *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  TI_FIELDCAT                                                   *
*  -->  I_TABNAME                                                     *
*  -->  I_FIELDNAME                                                   *
*  -->  ACTION                                                        *
*---------------------------------------------------------------------*
FORM list_set_field TABLES ti_fieldcat STRUCTURE t_fieldcat
                    USING  i_tabname   TYPE slis_tabname
                           i_fieldname TYPE slis_fieldname
                           action TYPE c.
  READ TABLE ti_fieldcat WITH KEY tabname   = i_tabname
                                  fieldname = i_fieldname.
  IF sy-subrc = 0.
    IF action = 'T'.                   "set tech field
      ti_fieldcat-tech = 'X'.
    ELSEIF action = 'NK'.              "no key field
      ti_fieldcat-key = space.
    ELSEIF action = 'KY'.              "is key field
      ti_fieldcat-key = 'X'.
    ELSEIF action = 'LC'.              "set currency
      ti_fieldcat-cfieldname = 'HWAER'.
      ti_fieldcat-outputlen  = 16.
    ELSEIF action = 'TC'.              "set currency
      ti_fieldcat-cfieldname = 'WAERS'.
      ti_fieldcat-outputlen  = 16.
    ELSEIF action = 'PC'.              "set currency
      ti_fieldcat-cfieldname = 'HWAER2'.
      ti_fieldcat-outputlen  = 16.
    ELSEIF action = 'S'.               "set field to display.
      ti_fieldcat-no_out = space.
    ELSEIF action = 'H'.               "set field to NOT display.
      t_fieldcat-no_out = 'X'.
      IF t_fieldcat-key = 'X'.
        t_fieldcat-key = ' '.
      ENDIF.
    ENDIF.

    MODIFY ti_fieldcat INDEX sy-tabix.
  ENDIF.

ENDFORM.                               " SET_TECH_FIELDS

*---------------------------------------------------------------------*
*       FORM LIST_SET_TEXT                                            *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  TI_FIELDCAT                                                   *
*  -->  I_TABNAME                                                     *
*  -->  I_FIELDNAME                                                   *
*  -->  ITEXT                                                         *
*---------------------------------------------------------------------*
FORM list_set_text  TABLES ti_fieldcat STRUCTURE t_fieldcat
                    USING  i_tabname   TYPE slis_tabname
                           i_fieldname TYPE slis_fieldname
                           itext       TYPE c.
  READ TABLE ti_fieldcat WITH KEY tabname   = i_tabname
                                  fieldname = i_fieldname.
  IF sy-subrc = 0.
    ti_fieldcat-reptext_ddic  = itext.
    ti_fieldcat-seltext_l = itext.
    ti_fieldcat-seltext_m = itext.
    ti_fieldcat-seltext_s = itext.

    MODIFY ti_fieldcat INDEX sy-tabix.
  ENDIF.

  READ TABLE ti_fieldcat WITH KEY tabname   = i_tabname
                                   fieldname = 'BUDAT1'.
  IF sy-subrc = 0.
    ti_fieldcat-reptext_ddic  = 'GRN Date'.
    ti_fieldcat-seltext_l = 'GRN Date'.
    ti_fieldcat-seltext_m = 'GRN Date'.
    ti_fieldcat-seltext_s = 'GRN Date'.

    MODIFY ti_fieldcat INDEX sy-tabix.
  ENDIF.

  READ TABLE ti_fieldcat WITH KEY tabname   = i_tabname
                                  fieldname = 'MENGE'.
  IF sy-subrc = 0.
    ti_fieldcat-reptext_ddic  = 'Qty.Recd.'.
    ti_fieldcat-seltext_l = 'Qty.Recd.'.
    ti_fieldcat-seltext_m = 'Qty.Recd.'.
    ti_fieldcat-seltext_s = 'Qty.Recd.'.

    MODIFY ti_fieldcat INDEX sy-tabix.
  ENDIF.

  READ TABLE ti_fieldcat WITH KEY tabname   = i_tabname
                                    fieldname = 'MATNR'.
  IF sy-subrc = 0.
    ti_fieldcat-reptext_ddic  = 'Material Code'.
    ti_fieldcat-seltext_l = 'Material Code'.
    ti_fieldcat-seltext_m = 'Material Code'.
    ti_fieldcat-seltext_s = 'Material Code'.

    MODIFY ti_fieldcat INDEX sy-tabix.
  ENDIF.

  READ TABLE ti_fieldcat WITH KEY tabname   = i_tabname
                                  fieldname = 'MBLNR'.
  IF sy-subrc = 0.
    ti_fieldcat-reptext_ddic  = 'GRN No'.
    ti_fieldcat-seltext_l = 'GRN No'.
    ti_fieldcat-seltext_m = 'GRN No'.
    ti_fieldcat-seltext_s = 'GRN No'.

    MODIFY ti_fieldcat INDEX sy-tabix.
  ENDIF.

  READ TABLE ti_fieldcat WITH KEY tabname   = i_tabname
                                    fieldname = 'TXT50'.
  IF sy-subrc = 0.
    ti_fieldcat-reptext_ddic  = 'Recon account name'.
    ti_fieldcat-seltext_l = 'Recon account name'.
    ti_fieldcat-seltext_m = 'Recon account name'.
    ti_fieldcat-seltext_s = 'Recon account name'.

    MODIFY ti_fieldcat INDEX sy-tabix.
  ENDIF.

  READ TABLE ti_fieldcat WITH KEY tabname   = i_tabname
                                    fieldname = 'TXT51'.
  IF sy-subrc = 0.
    ti_fieldcat-reptext_ddic  = 'GL Account description'.
    ti_fieldcat-seltext_l = 'GL Account description'.
    ti_fieldcat-seltext_m = 'GL Account description'.
    ti_fieldcat-seltext_s = 'GL Account description'.

    MODIFY ti_fieldcat INDEX sy-tabix.
  ENDIF.

  READ TABLE ti_fieldcat WITH KEY tabname   = i_tabname
                                    fieldname = 'NAME1'.
  IF sy-subrc = 0.
    ti_fieldcat-reptext_ddic  = 'Vendor Name'.
    ti_fieldcat-seltext_l = 'Vendor Name'.
    ti_fieldcat-seltext_m = 'Vendor Name'.
    ti_fieldcat-seltext_s = 'Vendor Name'.

    MODIFY ti_fieldcat INDEX sy-tabix.
  ENDIF.

ENDFORM.                               " SET_TECH_FIELDS

*---------------------------------------------------------------------*
* FORM list_set_attribute                                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  TI_FIELDCAT                                                   *
*  -->  I_TABNAME                                                     *
*  -->  I_FIELDNAME                                                   *
*  -->  I_TARGET                                                      *
*  -->  I_VALUE                                                       *
*---------------------------------------------------------------------*
FORM list_set_attribute  TABLES ti_fieldcat STRUCTURE t_fieldcat
                    USING  i_tabname   TYPE slis_tabname
                           i_fieldname TYPE slis_fieldname
                           i_target TYPE any
                           i_value TYPE any.
  FIELD-SYMBOLS: <s>.

  DATA: name(30) VALUE 'ti_fieldcat-&'.
*REPLACE '&' WITH i_target INTO name.
  READ TABLE ti_fieldcat WITH KEY tabname   = i_tabname
                                  fieldname = i_fieldname.
  IF sy-subrc = 0.
*    ASSIGN (name) TO <s>.
    ASSIGN COMPONENT i_target OF STRUCTURE ti_fieldcat TO <s>.
    <s> = i_value.
    MODIFY ti_fieldcat INDEX sy-tabix.
  ENDIF.

ENDFORM.                    "LIST_SET_ATTRIBUTE

*---------------------------------------------------------------------*
*       FORM REGISTER_EVENTS                                          *
*---------------------------------------------------------------------*
*       Definiton of Top-of-page                                      *
*                 end of list                                         *
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  T_EVENT                                                       *
*---------------------------------------------------------------------*
FORM list_register_events TABLES t_event TYPE slis_t_event.

* determine the events
  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
    EXPORTING
      i_list_type     = 1
    IMPORTING
      et_events       = t_event[]
    EXCEPTIONS
      list_type_wrong = 1
      OTHERS          = 2.
  IF sy-subrc NE 0.
    MOVE-CORRESPONDING syst TO fimsg.
    PERFORM log_fimsg USING '15'.
  ENDIF.

* form name for end of list
  READ TABLE t_event WITH KEY name = slis_ev_top_of_list.
  IF sy-subrc EQ 0.
    t_event-form = 'LIST_TOP_OF_LIST'. MODIFY t_event INDEX sy-tabix.
  ENDIF.
* set top of list form
  READ TABLE t_event WITH KEY name = slis_ev_top_of_page.
  IF sy-subrc = 0.
    t_event-form = 'LIST_TOP_OF_PAGE'. MODIFY t_event INDEX sy-tabix.
  ENDIF.

  READ TABLE t_event WITH KEY name = slis_ev_end_of_list.
  IF sy-subrc EQ 0.
    t_event-form = 'LIST_END_OF_LIST'. MODIFY t_event INDEX sy-tabix.
  ENDIF.
ENDFORM.                    "LIST_REGISTER_EVENTS
*---------------------------------------------------------------------*
*       FORM REGISTER_EXIT_EVENTS                                     *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  T_EVENT                                                       *
*---------------------------------------------------------------------*
FORM list_register_exit_events TABLES t_event TYPE slis_t_event_exit.
  h_set_pf_status   = 'LIST_SET_PF_STATUS'.
  h_user_command    = 'LIST_USER_COMMAND'.


  t_event-ucomm  = '&F03'. t_event-before = 'X'. APPEND t_event.
  t_event-ucomm  = '&F15'. t_event-before = 'X'. APPEND t_event.
  t_event-ucomm  = '&F12'. t_event-before = 'X'. APPEND t_event.
ENDFORM.                               " REGISTER_EXIT_EVENTS

*&---------------------------------------------------------------------*
*&      Form  LIST_SORTINFO_MAKE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IT_SLIS_SORT  text
*----------------------------------------------------------------------*
FORM list_sortinfo_make CHANGING it_slis_sort TYPE slis_t_sortinfo_alv.
  DATA: rs_sort TYPE slis_sortinfo_alv,
        spos LIKE rs_sort-spos.

  CLEAR it_slis_sort.

  ADD 1 TO spos. rs_sort-spos = spos.
  rs_sort-fieldname = 'BUKRS'.
  rs_sort-up        = 'X'.
  rs_sort-group     = '* '.            "<<<new page
  APPEND rs_sort TO it_slis_sort.
ENDFORM.                    "LIST_SORTINFO_MAKE
*---------------------------------------------------------------------*
*       FORM LIST_TOP_OF_PAGE                                         *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM list_top_of_page.                                      "#EC CALLED
  CONSTANTS:
      fagl_bhdgd_rldnr(16) TYPE c VALUE 'FAGL_BHDGD_RLDNR'.

  bhdgd-bukrs = list_item-bukrs.
  bhdgd-werte = list_item-bukrs.
  EXPORT ' ' TO MEMORY ID fagl_bhdgd_rldnr.

  PERFORM batch-heading(rsbtchh0).
  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = gt_list_top_of_page.
ENDFORM.                    "LIST_TOP_OF_PAGE


*&---------------------------------------------------------------------*
*&      Form  LIST_top_OF_LIST
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM list_top_of_list.                                      "#EC CALLED
*
  bhdgd-inifl = '0'.
* Setzen Werte fuer Batch-Heading-Routine
  bhdgd-lines =    sy-linsz.
  IF bhdgd-lines GT 254. bhdgd-lines = 254. ENDIF.
  bhdgd-uname =    sy-uname.
  bhdgd-repid =    sy-repid.
  bhdgd-line1 =    sy-title.
  bhdgd-line2 =       title.
  bhdgd-bukrs =       space.

* holen der sortinfo
  CALL FUNCTION 'REUSE_ALV_LIST_LAYOUT_INFO_GET'
    IMPORTING
      et_sort = t_slis_sort
    EXCEPTIONS
      OTHERS  = 0.


ENDFORM.                    "LIST_top_OF_LIST


*---------------------------------------------------------------------*
*       FORM E04_COMMENT_BUILD                                        *
*---------------------------------------------------------------------*
*       Top-of-page Aufbau                                            *
*---------------------------------------------------------------------*
*  -->  E04_LT_TOP_OF_PAGE                                            *
*---------------------------------------------------------------------*
FORM list_top_build USING e04_lt_top_of_page TYPE slis_t_listheader.
  DATA: ls_line TYPE slis_listheader.
*
  LOOP AT e04_lt_top_of_page INTO ls_line.
    IF ls_line-typ = 'A'. DELETE e04_lt_top_of_page. ENDIF.
  ENDLOOP.

* Listenüberschrift: Typ H
  CASE caller.
    WHEN space.

      REFRESH e04_lt_top_of_page.
      CLEAR ls_line.
*     ls_line-typ  = 'H'.
*     ls_line-info = sy-title.
*     APPEND ls_line TO e04_lt_top_of_page.
* Kopfinfo: Typ S
      CLEAR ls_line.
      ls_line-typ  = 'A'.
      ls_line-info = text-102.
      WRITE stichtag TO ls_line-info+50  DD/MM/YY.  CONDENSE
      ls_line-info.
      APPEND ls_line TO e04_lt_top_of_page.
    WHEN 'DRUCK_BUCHUNG'.
*
* text fue Buchungen
      LOOP AT e04_lt_top_of_page INTO ls_line.
        IF ls_line-typ = 'A'. DELETE e04_lt_top_of_page. ENDIF.
      ENDLOOP.

      CLEAR ls_line.
      ls_line-typ  = 'A'.
      ls_line-key  = '2'.
      IF par_bi  = space.
        ls_line-info = text-242.
      ELSE.
        IF par_bnam NE space.
          ls_line-info = text-243.
          WRITE par_bnam TO ls_line-info+40.
          CONDENSE ls_line-info.
          APPEND ls_line TO e04_lt_top_of_page.
          ADD 1 TO ls_line-key.
        ENDIF.

        ls_line-info = text-241.
      ENDIF.
      APPEND ls_line TO e04_lt_top_of_page.
    WHEN 'DRUCK_MELDUNG'.
      LOOP AT e04_lt_top_of_page INTO ls_line.
        IF ls_line-typ = 'A'. DELETE e04_lt_top_of_page. ENDIF.
      ENDLOOP.
      CLEAR ls_line.
      ls_line-typ  = 'A'.
      ls_line-key  = '2'.
      DESCRIBE TABLE disp_fimsg LINES sy-tfill.
      IF sy-tfill > 0.
        ls_line-info = text-044.
      ELSE.
        ls_line-info = text-045.
      ENDIF.

      APPEND ls_line TO e04_lt_top_of_page.

  ENDCASE.

ENDFORM.                    "LIST_TOP_BUILD


*---------------------------------------------------------------------*
*       FORM LIST_END_OF_LIST                                         *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM list_end_of_list.                                      "#EC CALLED
  STATICS: one.
*
  IF one = space.
    one = 'X'.
*   perform log_time using text-006.
  ENDIF.
  IF NOT sy-spono IS INITIAL
    AND sy-batch <> space AND caller = 'LISTE'.
    t_slis_layout_alv-list_append = 'X'.
*   IF caller = space.
    PERFORM druck_buchung.
* caller = 'DRUCK_MELDUNG'.
    PERFORM druck_meldung.
*   ENDIF.
  ENDIF.
ENDFORM.                    "LIST_END_OF_LIST

*---------------------------------------------------------------------*
*       FORM LIST_USER_COMMAND                                        *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  I_UCOMM                                                       *
*  -->  I_SELFIELD                                                    *
*---------------------------------------------------------------------*
FORM list_user_command USING i_ucomm     LIKE sy-ucomm
                             i_selfield TYPE slis_selfield. "#EC CALLED

* used for dialog call from rfEPOSc5
  CASE i_ucomm.

    WHEN 'POST'.
      PERFORM druck_buchung.
    WHEN 'LIST'.
      CLEAR i_ucomm.
      EXIT.
*     perform liste.

    WHEN 'ERRL'.
      PERFORM druck_meldung.
*         Back      Exit      Cancel
    WHEN '&F03' OR '&F15' OR '&F12'.
      CLEAR i_ucomm.
    WHEN 'ZEIL'.
      PERFORM user_command_zeil USING i_ucomm i_selfield.

    WHEN '&IC1'.
      PERFORM user_command_zeil USING i_ucomm i_selfield.

  ENDCASE.
ENDFORM.                               " USER_COMMAND

*---------------------------------------------------------------------*
*       FORM USER_COMMAND_ZEIL                                        *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  I_UCOMM                                                       *
*  -->  I_SELFIELD                                                    *
*---------------------------------------------------------------------*
FORM user_command_zeil
                  USING i_ucomm     LIKE sy-ucomm
                        i_selfield TYPE slis_selfield.      "#EC CALLED
  INCLUDE zrfeposc5.
*  include RFEPOSC5.
* end for dialog
  REFRESH buztab.

*determine the current line
  IF i_selfield-tabname = h_tabname_item.
    READ TABLE list_item  INDEX   i_selfield-tabindex.
    IF sy-subrc = 0.
      buztab-zeile = list_item-buzei.
      buztab-buzei = list_item-buzei.
      buztab-bukrs = list_item-bukrs.
      buztab-gjahr = list_item-gjahr.
      buztab-belnr = list_item-belnr.
      APPEND buztab.
      buztab-zeile   = list_item-buzei."anzuzeigende zeile

    ENDIF.
  ENDIF.

  IF buztab-zeile IS INITIAL.
    MESSAGE e315(f4).
  ENDIF.
  x_nochange = space.

  CALL DIALOG 'RF_ZEILEN_ANZEIGE'
    EXPORTING
      buztab
      buztab-zeile
      tcode        FROM 'FBL5'
      x_nochange
      x_commit

    IMPORTING
      buztab
      x_commit.
  IF x_commit = 'X'.
    COMMIT WORK.
  ENDIF.

ENDFORM.                    "USER_COMMAND_ZEIL

* wird aus ALV aufgruefen
FORM list_set_pf_status USING i_extab TYPE slis_t_extab.    "#EC CALLED
  REFRESH i_extab.
  SET PF-STATUS 'LISTE' EXCLUDING i_extab.
ENDFORM.                               " list_set_pf_status


*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
*  -->  ITABNAME                                                      *
*---------------------------------------------------------------------*
*FORM flex_felder_erl_aufbauen USING itabname LIKE dfies-tabname.
*  DATA: inttab LIKE fieldtab_glu1 OCCURS 10.

* Feldtabelle für Flex hauptbuch aufbauen
*  CALL FUNCTION 'GET_FIELDTAB'
*       EXPORTING
*           tabname  = itabname
*      TABLES
*           fieldtab = inttab
*      EXCEPTIONS
*           OTHERS   = 1.
* IF sy-subrc NE 0.
*   MOVE-CORRESPONDING syst TO fimsg.
*   PERFORM log_fimsg USING '10'.
* ENDIF.

* LOOP AT inttab INTO fieldtab_glu1.
* Texte scrtext_m
*   IF fieldtab_glu1-scrtext_m IS INITIAL.
*     IF NOT fieldtab_glu1-scrtext_s IS INITIAL.
*       fieldtab_glu1-scrtext_m = fieldtab_glu1-scrtext_s.
*     ELSEIF NOT fieldtab_glu1-scrtext_l IS INITIAL.
*       fieldtab_glu1-scrtext_m = fieldtab_glu1-scrtext_l.
*     ENDIF.
*   ENDIF.
*   APPEND fieldtab_glu1.
* ENDLOOP.
*eNDFORM.
FORM druck_buchung.

  DATA: hd_txt TYPE slis_listheader-info.
* table contains document header
  DATA: BEGIN OF header.
          INCLUDE STRUCTURE doc_hdr_alv.
  DATA:
        END OF header.

* table contains doc lines (subset of bseg)
  DATA: BEGIN OF item.
          INCLUDE STRUCTURE doc_line_alv.
  DATA: END OF item.
  DATA: t_header  LIKE header OCCURS 10 WITH HEADER LINE,
        t_item   LIKE item   OCCURS 10 WITH HEADER LINE.
  DATA: h_flag(1).

  LOOP AT postings.
    AT NEW post.
      h_flag = '1'.
    ENDAT.

    IF h_flag = '1'.
      MOVE-CORRESPONDING postings TO t_header.
      t_header-selkey = postings-post.
      APPEND t_header.
      h_flag = '0'.
    ENDIF.
    CLEAR t_item.
    postings-dmbtr = abs( postings-dmbtr ).
    postings-dmbe2 = abs( postings-dmbe2 ).
    postings-dmbe3 = abs( postings-dmbe3 ).
    postings-wrbtr = abs( postings-wrbtr ).
    MOVE-CORRESPONDING postings TO t_item.
    t_item-koart = 'S'.
    t_item-belnr = header-belnr.
    t_item-hkont = postings-konto1.
    t_item-bschl = postings-bschl1.
    IF postings-shkzg1 = 'H'.
*      t_item-dmbtr =  0 - T_ITEM-DMBTR.
*      t_item-dmbe2 =  0 - T_ITEM-DMBE2.
*      t_item-dmbe3 =  0 - T_ITEM-DMBE3.
    ENDIF.

    t_item-selkey = t_header-selkey.
    IF postings-action = 'EST'.
      t_item-mwskz = postings-mwskz1.
    ENDIF.
    APPEND t_item.
*
    MOVE-CORRESPONDING postings TO t_item.
    t_item-hkont = postings-konto2.
    t_item-bschl = postings-bschl2.
    t_item-selkey = t_header-selkey.
    t_item-mwskz = postings-mwskz2.
    IF postings-shkzg2 = 'H'.
*     t_item-dmbtr =  0 - T_ITEM-DMBTR.
*     t_item-dmbe2 =  0 - T_ITEM-DMBE2.
*     t_item-dmbe3 =  0 - T_ITEM-DMBE3.
    ENDIF.
    APPEND t_item.
    IF vorst NE space AND postings-mwsts NE 0.
      DATA: BEGIN OF tax_item,
              mandt LIKE sy-mandt,
              bukrs LIKE t001-bukrs,
              belnr LIKE bseg-belnr,
              gjahr LIKE bkpf-gjahr,
              buzei LIKE bseg-buzei,
              bschl LIKE bseg-bschl,
              koart LIKE bseg-koart,
              hkont LIKE bseg-hkont,
              sgtxt LIKE bseg-sgtxt,
              END OF tax_item.
      t_item-wrbtr =  abs( postings-wmwst ) + t_item-wrbtr.
      t_item-dmbtr =  abs( postings-mwsts ) + t_item-dmbtr.
      t_item-dmbe2 =  abs( postings-mwst2 ) + t_item-dmbe2.
      t_item-dmbe3 =  abs( postings-mwst3 ) + t_item-dmbe3.
      MODIFY t_item INDEX sy-tabix
        TRANSPORTING wrbtr dmbtr dmbe2 dmbe3.
      MOVE-CORRESPONDING t_item TO tax_item.
      CLEAR t_item.
      MOVE-CORRESPONDING tax_item TO t_item.
      SELECT SINGLE * FROM t001 WHERE bukrs = postings-bukrs.
      SELECT SINGLE * FROM t030k WHERE ktopl = t001-ktopl
                           AND  ktosl = 'VST'
                           AND  mwskz = postings-mwskz1.
      IF sy-subrc NE 0.
        SELECT SINGLE * FROM t030k WHERE ktopl = t001-ktopl
                                 AND  ktosl = 'VST'
                                 AND  mwskz = space.
        IF sy-subrc NE 0.
          t030k-konts = '?'.
        ENDIF.
      ENDIF.
      t_item-hkont = t030k-konts.
      t_item-bschl = postings-bschl1.
      t_item-selkey = t_header-selkey.
      t_item-mwskz = postings-mwskz1.
      t_item-dmbtr = abs( postings-mwsts ).
      t_item-wrbtr = t_item-dmbtr.
      t_item-dmbe2 = abs( postings-mwst2 ).
      t_item-dmbe3 = abs( postings-mwst3 ).

      APPEND t_item.
    ENDIF.

  ENDLOOP.
* setup header line
  IF par_bi NE space.
    IF par_bnam NE space.
      IF NOT p_ldgrp IS INITIAL.        "postings in BI session ...
        CONCATENATE text-244 p_ldgrp text-241
                    text-243                  INTO hd_txt
                                              SEPARATED BY space.
      ELSE.
        CONCATENATE text-241 text-243         INTO hd_txt
                                              SEPARATED BY space.
      ENDIF.
      REPLACE '&' IN hd_txt WITH par_bnam.
    ELSE.
      IF NOT p_ldgrp IS INITIAL.
        CONCATENATE text-244 p_ldgrp text-241 INTO hd_txt
                                              SEPARATED BY space.
      ELSE.
        hd_txt = text-241.              "posting genereated
      ENDIF.
    ENDIF.
  ELSE.
    IF NOT p_ldgrp IS INITIAL.
      CONCATENATE text-244 p_ldgrp text-242 INTO hd_txt
                                            SEPARATED BY space.
    ELSE.
      hd_txt = text-242.                "posting proposal
    ENDIF.
  ENDIF.

  CALL FUNCTION 'FI_POSTINGS_ALV'
    EXPORTING
      i_headline  = hd_txt
      is_variant  = h_variant
      is_layout   = t_slis_layout_alv
    TABLES
      t_doc_hdr   = t_header
      t_doc_lines = t_item.

ENDFORM.                    "DRUCK_BUCHUNG
*---------------------------------------------------------------------*
FORM druck_meldung.
* CATCH SYSTEM-EXCEPTIONS import_mismatch_errors = 8.

  CALL FUNCTION 'FI_MESSAGES_ALV'
    EXPORTING
      i_headline = text-044
      is_variant = h_variant
      is_layout  = t_slis_layout_alv
    EXCEPTIONS
      OTHERS     = 0.

  IF sy-subrc <> 0.
* MESSAGE ID fimsg-msGID TYPE fimsg-msGTY NUMBER fimsg-msGNO
*         WITH fimsg-msGV1 fimsg-msGV2 fimsg-msGV3 fimsg-msGV4.
  ENDIF.


ENDFORM.                    "DRUCK_MELDUNG
* end  liste part
*----------------------------------------------------------------------

FORM log_time USING itext TYPE c.
  STATICS: timeold LIKE sy-uzeit,
           timed   LIKE sy-uzeit,
           time  LIKE sy-uzeit.
  DATA: string(70), string10(10).
  string = itext.

  GET TIME FIELD time.

* Time message
  WRITE time TO string10.
  REPLACE '&' WITH string10 INTO string.
  timed = time - timeold.
  WRITE timed TO string10.
  REPLACE '&' WITH string10 INTO string.
*
  timeold = time.
*
  CLEAR fimsg.
  fimsg-msgid = 'FR'.
  fimsg-msgty = 'I'.
  fimsg-msgno = '600'.
  fimsg-msgv1 = string.

  PERFORM log_fimsg USING '00'.
ENDFORM.                    "log_time

*&---------------------------------------------------------------------*
*&      Form  schedman_start_stop
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->ICOMMAND   text
*----------------------------------------------------------------------*
FORM schedman_start_stop USING icommand TYPE c.
  STATICS: ls_key_static LIKE schedman_key.

  DATA: gs_key      LIKE schedman_key.
  DATA: gt_spono LIKE schedman_spool.

  DATA: ld_worklist_flag(1).
  DATA:  ls_detail   LIKE schedman_detail_user.
  DATA:  lt_selkrit  LIKE schedman_selkrit OCCURS 0 WITH HEADER LINE.
  DATA:  lt_param    LIKE schedman_selkrit OCCURS 0 WITH HEADER LINE.
  DATA:  ls_witem    LIKE scma_witem.
  DATA: ls_scma_event LIKE scma_event.
  DATA: ls_ext              LIKE schedman_ext.
  DATA: ls_message  LIKE schedman_message,
    ld_objects  LIKE smmain-nr_of_objects,
  ld_aplstat  LIKE smmain-aplstat.
* muss in scmatasks
  ls_detail-repid = sy-repid.
  ls_detail-variante = sy-slset.      "<<die variante
  ls_detail-application = 'FI-GL'.
* save some select-options
  CLEAR lt_selkrit.
  lt_selkrit-structure = 'BKPF'.
  lt_selkrit-field     = 'BUKRS'.
  LOOP AT sd_bukrs.
*   lt_selkrit-entry     =  .
    MOVE-CORRESPONDING sd_bukrs TO lt_selkrit.
    APPEND lt_selkrit.
  ENDLOOP.
*
  lt_param-entry     = 1.
  lt_param-optio = 'EQ'.
  lt_param-structure = 'RFPDO'.
  lt_param-field     = 'F100STAG'.
  lt_param-low    = stichtag.
  APPEND lt_param.
*
  IF title NE space.
    lt_param-structure = 'RFPDO'.
    lt_param-field     = 'ALLGLINE'.
    lt_param-low    = title.
    APPEND lt_param.
  ENDIF.
*
  IF par_bnam NE space.
    lt_param-structure = 'RFPDO'.
    lt_param-field     = 'ALLGBINA'.
    lt_param-low    = par_bnam.
    APPEND lt_param.
  ENDIF.

  IF icommand = 'START'.
    ls_witem-wf_witem = wf_witem.
    ls_witem-wf_wlist = wf_wlist.

    CALL FUNCTION 'KPEP_MONI_INIT_RECORD'
      EXPORTING
        ls_detail        = ls_detail
        ls_witem         = ls_witem
*       LS_APPL          =
*       LD_WORKLIST_FLAG = ' '
      IMPORTING
        ls_key           = ls_key_static
      TABLES
        lt_selkrit       = lt_selkrit
        lt_param         = lt_param.

  ELSEIF icommand = 'STOP'.
    ld_aplstat  = '0'.
    ls_scma_event-wf_event = 'FINISHED'.
    ls_scma_event-wf_witem = wf_witem.
    ls_scma_event-wf_okey  = wf_okey.
    CALL FUNCTION 'KPEP_MONI_CLOSE_RECORD'
      EXPORTING
           ls_key      = ls_key_static
*           LS_MESSAGE  =
*           LD_OBJECTS  =
*           LS_EXT      =
*           LS_RL       =
           ls_scma_event       = ls_scma_event
*      TABLES
*           LT_SPOOL    = GT_SPONO
      CHANGING
           ld_aplstat  = ld_aplstat
     EXCEPTIONS
*          NO_ID_GIVEN = 1
          OTHERS      = 0.

    IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
  ENDIF.
  COMMIT WORK.

ENDFORM.                    "schedman_start_stop

*&---------------------------------------------------------------------*
*&      Form  posting_sl_general
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->L_FTPOST   text
*      -->ISTRUCT    text
*----------------------------------------------------------------------*
FORM posting_sl_general TABLES l_ftpost STRUCTURE ftpost
  USING istruct LIKE sl_incl.
  DATA: BEGIN OF fieldtab_glu1. " OCCURS 200.
          INCLUDE STRUCTURE dfies.
  DATA: END OF fieldtab_glu1.
  DATA: l_dummy.
  TABLES: cobl.  "because of assign table field
  STATICS: inttab LIKE fieldtab_glu1 OCCURS 10.
  DATA: fn(60).
  DATA: fg(60).
  FIELD-SYMBOLS: <f1>, <f2>.

  DESCRIBE TABLE inttab LINES sy-tfill.
  IF sy-tfill = 0.
* create table with the extra field names
    CALL FUNCTION 'GET_FIELDTAB'
      EXPORTING
        tabname  = 'SAPF100_OUTIN'
      TABLES
        fieldtab = inttab
      EXCEPTIONS
        OTHERS   = 1.
  ENDIF.
* post the values in BI using COBL-xxx
  LOOP AT inttab INTO fieldtab_glu1.
    CHECK fieldtab_glu1-fieldname <> 'NIX'.
    CONCATENATE 'ISTRUCT' fieldtab_glu1-fieldname
                 INTO fn SEPARATED BY '-'.
    ASSIGN (fn) TO <f1>.
    IF fieldtab_glu1-fieldname CS 'PPRCT'.
      fieldtab_glu1-fieldname = 'PPRCTR'.
    ENDIF.
    CONCATENATE 'COBL-' fieldtab_glu1-fieldname INTO fg.
    ASSIGN TABLE FIELD (fg) TO <f2>.
    IF sy-subrc = 0.
      PERFORM setzen USING fg  <f1>.
    ELSE.
      MESSAGE w600  WITH text-s12 fn fg  INTO l_dummy.
      MOVE-CORRESPONDING syst TO fimsg.
      PERFORM log_fimsg USING '00'.
    ENDIF.
  ENDLOOP.
ENDFORM.                    "posting_sl_FIELDS

*&---------------------------------------------------------------------*
*&      Form  posting_sl_fields_active
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->IBUKRS     text
*      -->EFLAG      text
*----------------------------------------------------------------------*
FORM posting_sl_fields_active USING ibukrs LIKE t001-bukrs
                    CHANGING eflag TYPE c.
  CALL FUNCTION 'FUNCTION_EXISTS'
    EXPORTING
      funcname           = 'K_PCA_GET_BALANCE_FLAG'
    EXCEPTIONS
      function_not_exist = 1
      OTHERS             = 2.
  CHECK sy-subrc = 0.

  CALL FUNCTION 'K_PCA_GET_BALANCE_FLAG'
    EXPORTING
      i_bukrs = ibukrs
    IMPORTING
      e_biact = eflag
    EXCEPTIONS
      OTHERS  = 7.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
             WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    "posting_sl_fields_active

*&---------------------------------------------------------------------*
*&      Form  posting_sl_FIELDS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM posting_sl_fields.
  DATA: l_ftpost LIKE ftpost OCCURS 0.
  MOVE-CORRESPONDING postings TO sl_incl.
  PERFORM posting_sl_general TABLES l_ftpost  USING sl_incl.

ENDFORM.                    "posting_sl_FIELDS

*&---------------------------------------------------------------------*
*&      Form  check_glflex_active
*&---------------------------------------------------------------------*
*       Prüfung, ob GLFlex aktiv ist.
*----------------------------------------------------------------------*
FORM check_glflex_active  CHANGING cga_active TYPE c.
  DATA: ld_active    TYPE  boole_d.

* Check status of GLFlex -----------------------------------------------
  CALL FUNCTION 'FAGL_CHECK_GLFLEX_ACTIVE'
    IMPORTING
      e_glflex_active = ld_active.

* Set activity flag ----------------------------------------------------
  IF ld_active IS INITIAL.
    CLEAR cga_active.
  ELSE.
    cga_active = 'X'.
  ENDIF.
ENDFORM.                    " check_glflex_active

*&---------------------------------------------------------------------*
*&      Form  modif_screen
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM modif_screen USING ms_glflex_active TYPE c.
  IF ms_glflex_active IS INITIAL.
    LOOP AT SCREEN.
      IF screen-group1 = 'GLF'.
        screen-active = '0'.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ENDIF.
ENDFORM.                    " modif_screen
*&---------------------------------------------------------------------*
*&      Form  get_currency_info
*&---------------------------------------------------------------------*
FORM get_currency_info USING    i_bukrs LIKE t001-bukrs
                       CHANGING e_x001  STRUCTURE x001.

* Get currency information of company code
  CALL FUNCTION 'FI_CURRENCY_INFORMATION'
    EXPORTING
      i_bukrs                = i_bukrs
    IMPORTING
      e_x001                 = e_x001
    EXCEPTIONS
      currency_2_not_defined = 1
      currency_3_not_defined = 2
      OTHERS                 = 3.
  IF sy-subrc <> 0.
    MOVE-CORRESPONDING syst TO fimsg.
    PERFORM log_fimsg USING '08'.
  ENDIF.
ENDFORM.                    " get_currency_info

*&---------------------------------------------------------------------*
*&      Form  get_shkzg
*&---------------------------------------------------------------------*
FORM get_shkzg  USING    iamount TYPE dmbtr
                CHANGING eshkzg  LIKE bseg-shkzg.
  IF iamount <  0.
    eshkzg = 'H'.
  ELSE.
    eshkzg = 'S'.
  ENDIF.
ENDFORM.                    "GET_SHKZG
