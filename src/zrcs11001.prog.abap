*&---------------------------------------------------------------------*
*& Report  ZRCS11001
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

*REPORT  ZRCS11001.

REPORT rcs11001 MESSAGE-ID 29 LINE-SIZE 132
                NO STANDARD PAGE HEADING.
TABLES:
   makt,
   t418,                                                    "YHG121750
   tcs03,
   tcspr.


DATA: BEGIN OF selpool.
        INCLUDE STRUCTURE cstmat.
DATA: END OF selpool.

DATA: BEGIN OF stb OCCURS 1000.
        INCLUDE STRUCTURE stpox.
DATA: END OF stb.

DATA: BEGIN OF matcat OCCURS 50.
        INCLUDE STRUCTURE cscmat.
DATA: END OF matcat.

DATA: BEGIN OF sav_stb.
        INCLUDE STRUCTURE stpox.
DATA: END OF sav_stb.

DATA: BEGIN OF txt OCCURS 25.
        INCLUDE STRUCTURE tline.
DATA: END OF txt.

DATA: BEGIN OF hd_tab OCCURS 0,
         stufe LIKE stpox-stufe,
         vwegx LIKE stpox-vwegx,
      END OF hd_tab.

DATA: BEGIN OF cl_clstab OCCURS 0,
         class LIKE klah-class,
         klart LIKE klah-klart,
         chked LIKE csdata-xfeld,
         noobj LIKE csdata-xfeld,
         dsply LIKE csdata-xfeld,
      END OF cl_clstab.

DATA: BEGIN OF cl_objtab OCCURS 0.
        INCLUDE STRUCTURE ckssk.
DATA: END OF cl_objtab.

DATA: BEGIN OF cl_objmemo OCCURS 0,
         class LIKE klah-class,
         klart LIKE klah-klart.
        INCLUDE STRUCTURE ckssk.
DATA: END OF cl_objmemo.

*     WAs fuer AnzBlockAusgabe (var. Liste)
DATA: BEGIN OF watab OCCURS 0.                              "YHG133681
        INCLUDE STRUCTURE cltable.                          "YHG133681
DATA: END OF watab.                                         "YHG133681

*     Sicherungstabelle der AnzBlockWAs
DATA: BEGIN OF sav_watab OCCURS 0.                          "YHG133681
        INCLUDE STRUCTURE cltable.                          "YHG133681
DATA: END OF sav_watab.                                     "YHG133681

*     Uebergabestruktur Typ STPOX (fuer STB)
DATA: BEGIN OF stb_orig.                                    "YHG133681
        INCLUDE STRUCTURE stpox.                            "YHG133681
DATA: END OF stb_orig.                                      "YHG133681

*     Uebergabestruktur Typ STPOL_ADD
DATA: BEGIN OF stb_add.                                     "YHG133681
        INCLUDE STRUCTURE stpol_add.                        "YHG133681
DATA: END OF stb_add.                                       "YHG133681

DATA: BEGIN OF vbap_wa OCCURS 0.                            "HGA064643
        INCLUDE STRUCTURE vbap.                             "HGA064643
DATA: END OF vbap_wa.                                       "HGA064643

DATA: BEGIN OF wa_kdstb OCCURS 0.                           "HGA033687
        INCLUDE STRUCTURE kdstb.                            "HGA033687
DATA: END OF wa_kdstb.                                      "HGA033687


*eject
*---------------------------------------------------------------------*
*        interne Felder                                               *
*---------------------------------------------------------------------*
DATA:
*  AnwendungsKlasse, die per CALL TRANSACTION ruft
   cal_aclas LIKE tappl-applclass,
*  (betroffene) Stuecklistenalternative f. Nachrichten
   hlp_stlal LIKE stko-stlal,
*  MatNummer des Klassenobjektes
   clo_matnr LIKE mara-matnr,
*  ermittelte Unterpositionsmenge
   anz_upmng LIKE stpu-upmng,
*  Langtext-Key
   txt_key   LIKE thead-tdname,
*  ermittelte Langtext-Keylaenge
   txt_kyln(3)    TYPE n,
*  Farbschalter f. alternierende PosAnzeige
   col_switch(1)  TYPE c,          "intensified on/off
*  Hilfsrechenfeld zur Ermittlung der tatsaechlich eingegebenen EinsMng
   tmp_hrechf     TYPE f,          "temp. HilfsRechenfeld
*  ermittelter Faktor zur Anpassung der UPosMengen
   ups_faktor     TYPE f,
*  Steuerungscode
   ret_code  LIKE sy-subrc.

DATA: anr_datuv LIKE aenr-datuv,                            "HGA084505
      anr_techs LIKE tecs-techs.                            "HGA084505

DATA: matpos_flg LIKE csdata-xfeld,                         "HGB084505
      mpos_page  LIKE sy-pagno,                             "HGB084505
      mpos_line  LIKE sy-linno.                             "HGB084505

* ---------------------------------
*     aktuell ausgegebene Anzahl Zeilen auf der aktuellen Seite
DATA: lins_out     LIKE sy-linno,
*     bisher ausgegebene Anzahl Zeilen
      lins_out_sav LIKE sy-linno,
*     Nr. der zuletzt beschriebenen Zeile der aktuellen Zeile
      lst_lin_on_p LIKE sy-linno,
*     Anzahl Zeilen von der zuletzt beschriebenen zum Seitenende
      lins_to_skip LIKE sy-linno,
*     Zeilen pro (Bildschirm-)Seite (ohne Kopf)
      lins_per_pag LIKE sy-pagno.


* ---------------------------------
*del DATA: UEBERL_FLG(1) TYPE C,                              "YHG133681
*del       EDTLIN(79) TYPE C,                                 "YHG133681
*del       SAV_EDTLIN(79) TYPE C.                             "YHG133681

*     Ueberlaufschalter (f. Zahlen)
DATA: ueberl_flg(1) TYPE c.                                 "YHG133681

DATA: mem_mngmt(1) TYPE c.                                  "HGB070841


* ---------------------------------
*     SeitenNr der MatKomponentenListe
DATA: page_mat LIKE sy-pagno,
*     SeitenNr der DokKomponentenListe
      page_dok LIKE sy-pagno,
*     SeitenNr der KlassenKomponentenListe
      page_kla LIKE sy-pagno,
*     SeitenNr der KomponentenListe, die keine konkreten Obj. auflistet
      page_noo LIKE sy-pagno,
*     SeitenNr der AusnahmehinweisListe
      page_exc LIKE sy-pagno.


* ---------------------------------
*     --> kann nach Bereinigung der anderen Reports geloescht werden
*d DATA: REAL_LINE LIKE SY-LINNO.                             "HGA046836
*d DATA: STB-MATNR LIKE MARA-MATNR.                 "YHG133681"HGA046836


* ---------------------------------
*     EndOfBlock-Kennzeichen
DATA: eoblc      LIKE csdata-xfeld,                         "YHG133681
*     Zeilenbreite aus dem aktuellen Profil
      itf_prfsz  LIKE klah-lbrei,                   "YHG133681"YHG032486
*del  SAV_PRFSZ  LIKE KLAH-LBREI,                   "YHG133681"YHG032486
      sav_prfsz  TYPE i,                                    "YHG032486
*     Zeilenbreite des akt. Profils plus Rand ( + 2 )
*del  SIZ_LINPF  LIKE KLAH-LBREI,  "Lnsz plus frame "YHG133681"YHG032486
      siz_linpf  TYPE i,                                    "YHG032486
*     Kennzeichen 'akt. Zeile ist leer'
      lnmpt_flg  LIKE csdata-xfeld,                         "YHG133681
*     das aktuell gueltige Profil
      act_profil LIKE klah-class,                           "YHG133681
*     BlockzeilenZaehler
      blclns_cnt LIKE sy-linno,                             "YHG133681
*     Anzahl Zeilen Listenkopf
      nbr_hdrlns LIKE sy-linno.                             "YHG133681

DATA: dstst_flg LIKE csdata-xfeld.                          "YHG132854

DATA: mnr_lng     TYPE i.                                   "HGA080825


*eject
*---------------------------------------------------------------------*
*        Konstanten                                                   *
*---------------------------------------------------------------------*
DATA:
*  Textobjekt 'Stuecklisten'
   bom_txobj   LIKE thead-tdobject VALUE 'BOM',
*  TextId 'Stuecklistenposition'
*d bom_txid    like thead-tdid value 'MPO',                   "HGA029649
   bom_txid    LIKE thead-tdid,                             "HGA029649
   mbm_txid    LIKE thead-tdid VALUE 'MPO',                 "HGA029649
   kbm_txid    LIKE thead-tdid VALUE 'KPO',                 "HGA029649
*  maximal anzeigbare Menge
   max_num(7)  TYPE p DECIMALS 3 VALUE '9999999999.999',
*  Mindestmenge
   min_num(7)  TYPE p DECIMALS 3 VALUE '9999999999.999-',
*  Character-Null
   cnull(18)   TYPE c          VALUE '000000000000000000',
*  Mindestdatum
   min_grg     LIKE sy-datum   VALUE '19000101',
*  Maximaldatum
   max_grg     LIKE sy-datum   VALUE '99991231'.


* ---------------------------------
*     UeberlaufKennzeichen
DATA: ueberl_kz(1) TYPE c VALUE '*'.
*     Kennzeichen 'hat Stueckliste'
DATA: b_flag(1) TYPE c VALUE 'X'.


* ---------------------------------
DATA:
*  Objekttyp 'Material'
   otyp_mat(1) TYPE c VALUE '1',
   ootyp_mat(1) TYPE c VALUE 'M',                           "HGB099459
*  Objekttyp 'kein Objekt'
   otyp_noo(1) TYPE c VALUE '2',                            "YHG133681
*  Objekttyp 'Dokument'
   otyp_doc(1) TYPE c VALUE '3',
*  Objekttyp 'Klasse'
   otyp_kla(1) TYPE c VALUE '4',
*  Objekttyp 'Intramaterial'
   otyp_ntm(1) TYPE c VALUE '5'.                            "YHG133681


* ---------------------------------
*     Materialstatus (max.)
DATA: all_pstat(9) TYPE c VALUE 'KVEDLAPSB'.


* ---------------------------------
*     langes leeres Feld
DATA: ecfld(250) TYPE c.                                    "YHG133681

*d data: inob_src like inob-objek.                  "HGA086783"HGA064643

*d data: vbn_lng type i,                            "HGA086783"HGA064643
*d       vbp_lng type i.                            "HGA086783"HGA064643


*eject
*---------------------------------------------------------------------*
*        spezielle Export- Importbereiche                             *
*---------------------------------------------------------------------*
*     Stuecklisten Zentralkopf
DATA: BEGIN OF stzub OCCURS 0.
        INCLUDE STRUCTURE stzub.
DATA: END OF stzub.

*     Unterpositionen
DATA: BEGIN OF stpub OCCURS 0.
        INCLUDE STRUCTURE stpub.
DATA: END OF stpub.

*     MemorySchnittstelle
DATA: BEGIN OF csbomex.
        INCLUDE STRUCTURE csbomex.
DATA: END OF csbomex.


*eject
*---------------------------------------------------------------------*
*        Selektionsparameter                                          *
*---------------------------------------------------------------------*
PARAMETERS:
*  Material
*d pm_mtnrv like mara-matnr memory id mat obligator           "HGC059252
   pm_mtnrv LIKE mara-matnr MEMORY ID mat,                  "HGC059252
*  Werk
   pm_werks LIKE marc-werks MEMORY ID wrk,
*  Stuecklistenalternative
   pm_stlal LIKE stko-stlal,
*  Stuecklistenverwendung
   pm_stlan LIKE stzu-stlan,
*  Stuecklistenanwendung
   pm_capid LIKE tc04-capid,
*  Datum gueltig ab
   pm_datuv LIKE stko-datuv DEFAULT sy-datum OBLIGATORY,
*  Parameterbelegung P-Effektivity
   pm_techs LIKE tecs-techs,                                "HGA084505
*  Aenderungsnummer
   pm_aennr LIKE aenr-aennr,                                "HGA084505
*  Einsatzmenge
   pm_emeng LIKE rc29l-emeng,
*  zugehoeriges SUBMIT-Hilfsfeld der Einsatzmenge
   pm_hemng(13)  TYPE n NO-DISPLAY,
   pm_alvsa      LIKE rc29l-valst,                          "HGA246532
*  Profil zur Bildschirmanzeige
*d pm_dsprf      like klah-class default 'SAPCSLBLM "YHG133681"HGA025100
   pm_dsprf      LIKE klah-class,                           "HGA025100
*  Profil beim Druck
*d pm_prprf      like klah-class default 'SAPCSLBLM "YHG133681"HGA025100
   pm_prprf      LIKE klah-class,                           "HGA025100
*  Ausschuss beruecksichtigen
   pm_ausch(1)   TYPE c,
*  PosLangtext anzeigen
   pm_ltext(1)   TYPE c,
*  (Dok.)Revisionsstand ermitteln
   pm_drldt(1)   TYPE c,                                    "note 438371
*  Objekte von Klassen sofort anzeigen
   pm_dspco(1)   TYPE c,
*  Stoppstufe
   pm_stpst      LIKE rc29l-maxst,                          "HGD246532
*  Alternativenvorrang
   pm_altvo(1)   TYPE c,
*  Unterpositionen anzeigen
   pm_upsaz(1)   TYPE c,
*  Gueltigkeitsbereich anzeigen - nach Incl.Bereinigung loeschen
*d   PM_GBRAZ(1)   TYPE C,                                    "HGA046836
*  mehrstufige Aufloesung
   pm_mehrs(1)   TYPE c DEFAULT 'X',                        "YHG134257
*  gebremste Aufloesung
   pm_brems(1)   TYPE c,
*  Anzeige vollstaendig
*d   PM_VOLLS(1)   TYPE C,                                    "HGA046836
*  Ersatzteilkennzeichen
   pm_erskz(1)   TYPE c,
*  Ersatzteilselektionskennzeichen
   pm_erssl(1)   TYPE c,
*  BeistellteilKz
   pm_beikz(1)   TYPE c,
*  BeistellteilSelektionsKz
   pm_bessl(1)   TYPE c,
*  BaugruppenEinschraenkung
   pm_bagrp LIKE mara-matnr,
*  Positionstyp
   pm_postp(1)   TYPE c,
*  EinsatzwahrscheinlichkeitsHandling
   pm_ehndl(1)       TYPE c DEFAULT '1',                    "HGA108310
*  konstruktionsrelevant
   pm_sanko LIKE stpo-sanko,
*  fertigungsrelevant
   pm_sanfe LIKE stpo-sanfe,
*  kalkulationsrelevant
   pm_sanka LIKE stpo-sanka,
*  instandhaltungsrelevant
   pm_sanin LIKE stpo-sanin,
*  versandrelevant
   pm_sanvs LIKE stpo-sanvs,
*  vertriebrelevent
   pm_rvrel LIKE stpo-rvrel,
*  SchuettgutKz
   pm_schgt LIKE stpo-schgt,
*  instandhaltungsspez. Kz
   pm_stkkz LIKE stpo-stkkz,
*  ProjektNr.
   pm_pspnr LIKE prst-pspnr,                                "HGA046836
*  KundenautragNr.
*d pm_vbeln like kdst-vbeln no-display,             "HGA086783"HGA064643
   pm_vbeln LIKE kdst-vbeln,                                "HGA064643
*  PosNr. im Kundenauftrag
*d pm_vbpos like kdst-vbpos no-display.             "HGA086783"HGA064643
   pm_vbpos LIKE kdst-vbpos.                                "HGA064643

*  reporteigene Konstanten
DATA:
   list_id    LIKE klah-class VALUE 'SAPCSLBLM         ',   "YHG137424
*  Profil zur Bildschirmanzeige
   dflt_dsprf LIKE klah-class VALUE 'SAPCSLBLMP01      ',   "YHG137424
*  Profil beim Druck
   dflt_prprf LIKE klah-class VALUE 'SAPCSLBLMP01      '.   "YHG137424

DATA:                                                       "HGA046836
*  obsolete
   pm_gbraz TYPE c.                                         "HGA046836

TYPES:                                                      "HGA095729
  BEGIN OF y_menu_fc_type,                                  "HGA095729
    fcode LIKE rsmpe-func,                                  "HGA095729
  END OF y_menu_fc_type.                                    "HGA095729

TYPES:                                                      "HGA095729
  y_menu_fc_tb_type                                         "HGA095729
    TYPE STANDARD TABLE OF y_menu_fc_type                   "HGA095729
         WITH NON-UNIQUE DEFAULT KEY INITIAL SIZE 10.       "HGA095729

DATA:                                                       "HGA095729
  menu_fc_tb TYPE y_menu_fc_tb_type,                        "HGA095729

  wa_menu_fc_tb TYPE y_menu_fc_type.                        "HGA095729


*---------------------------------------------------------------------*
*.. ALV_S  beg .............................................. "HGA246532

TYPE-POOLS: slis.
*..................................
DATA:
   report_name      LIKE sy-repid,
   alvlo_stb        TYPE slis_layout_alv,
   alvvr            LIKE disvariant,
   alvvr_sav        TYPE c,
   exit_by_caller   TYPE c,
   exit_by_user     TYPE slis_exit_by_user.

DATA:
   wa_stb_fields_tb TYPE slis_fieldcat_alv.

DATA:
*  ALV Events complete
   alv_evnt_tb_cmpl TYPE slis_t_event,
*  ALV Events pf exit only
   alv_evnt_tb_pfxt TYPE slis_t_event,
*  ALV Top of page table
   alv_top_tb    TYPE slis_t_listheader,
*  field display properties  stb tab
   stb_fields_tb TYPE slis_t_fieldcat_alv.

DATA:
   alvvr_sav_all    TYPE c VALUE 'A',
   alvvr_sav_no_usr TYPE c VALUE 'X'.

DATA: BEGIN OF alv_stb OCCURS 0.
        INCLUDE STRUCTURE stpox_alv.
DATA:   info(3)   TYPE c,
      END OF alv_stb.

DATA: BEGIN OF ftab OCCURS 200.
        INCLUDE STRUCTURE dfies.
DATA: END   OF ftab.

DATA:
*  ALV-Variante
   pm_alvvr LIKE ltdx-variant,
*  alv variant user specific
   pm_alvvu TYPE c.

*.. ALV_S  end .......................................................*
*---------------------------------------------------------------------*

*eject
***********************************************************************
*        M A I N  -  Routinen                                         *
***********************************************************************
INITIALIZATION.
*  Ueberschrift
  SET TITLEBAR 'E01' WITH text-001 text-002.

*  MemorySchnittstelle holen
  IMPORT csbomex FROM MEMORY ID 'CSNN_BOMEX'.

*  Anwendungsklasse (falls Transaktionscall) sichern
  cal_aclas = csbomex-aclas.

*  CATT-Info besorgen
  PERFORM import_catt_flag.                                 "HGC072824

*  globale ModifParameter und Vorschlagswerte (Stl) einlesen
  PERFORM tcs03_lesen.
*  userbezogene Vorschlagswerte und Einstellungen einlesen
  PERFORM tcspr_lesen.

*  TCSPR-Auswertung
  PERFORM set_schalter.

*  ?Report per Submit gestartet
*  nein
  IF NOT csbomex-submf = 'x'.
*     TCS03-Auswertung (Datum)
    PERFORM sel_grenzen_01.

*     StlVerwendung und/oder StlAnwendung aus Parameterarea
*del  IF SY-SUBRC = 0.                                        "YHG133681
    PERFORM sel_grenzen_02.
*del  ENDIF.                                                  "YHG133681

    IF NOT pm_alvsa IS INITIAL.                             "HGA246532
      PERFORM get_profs.                                    "HGA025100
    ENDIF.                                                  "HGA246532
  ENDIF.


*eject
* ---------------------------------
AT SELECTION-SCREEN.
*  ?Report per SUBMIT gestartet
*  nein, ... per SE38 oder sonstwie
  IF csbomex-submf IS INITIAL.
    PERFORM chk_plant_auth.                                 "HGA072824

    IF sy-subrc <> 0.                                       "HGA072824
      IF sy-batch IS INITIAL.                               "HGA072824
        MESSAGE e523 WITH '' pm_werks.                      "HGA072824
      ELSE.                                                 "HGA072824
        LEAVE.                                              "HGA072824
      ENDIF.                                                "HGA072824
    ENDIF.                                                  "HGA072824

*     ?weder Stuecklistenverwendung noch StlAnwendung angegeben
*     ja, weder - noch
    IF     pm_stlan IS INITIAL
       AND pm_capid IS INITIAL.

*        ?Batchverarbeitung aktiv
*        nein
      IF     sy-batch IS INITIAL.
*           Msg.: wenigstens eine Verwendg od. eine Anwendg angeben
        MESSAGE e560 WITH ''.
*        ja, Report laeuft im Moment im Batch
      ELSE.
*           Report abbrechen - Selektion macht keinen Sinn
        LEAVE.
      ENDIF.
    ENDIF.

*     ?weder Einsatzmenge noch Alternative angegeben
*     ja, weder - noch
    IF     pm_emeng IS INITIAL
       AND pm_stlal IS INITIAL.

*        ?Batchverarbeitung aktiv
*        nein
      IF     sy-batch IS INITIAL.
*           Msg.: wenigstens eine Verwendg od. eine Anwendg angeben
*        MESSAGE w561 WITH ''.
      ENDIF.
    ENDIF.

*     ?weder Material noch KndDaten
*     ja, weder - noch
    IF     pm_mtnrv IS INITIAL                              "HGC059252
       AND (    pm_pspnr IS INITIAL )                       "HGA046836
       AND (    pm_vbeln IS INITIAL                         "HGC059252
             OR pm_vbpos IS INITIAL ).                      "HGC059252
*        ?Batchverarbeitung aktiv
*        nein
      IF     sy-batch IS INITIAL.                           "HGC059252
*           Msg.: wenigstens ein Mat, Prj od. KNDDaten angeben
        MESSAGE e562 WITH ''.                               "HGC059252
*        ja, Report laeuft im Moment im Batch
      ELSE.                                                 "HGC059252
*           Report abbrechen - Selektion macht keinen Sinn
        LEAVE.                                              "HGC059252
      ENDIF.                                                "HGC059252
    ENDIF.                                                  "HGC059252

    CLEAR:                                                  "HGA084505
       anr_techs,                                           "HGA084505
       anr_datuv.                                           "HGA084505

    IF NOT pm_aennr IS INITIAL.                             "HGA084505
      CALL FUNCTION 'CC_CHANGE_NUMBER_READ'                 "HGA084505
           EXPORTING                                        "HGA084505
                eaennr = pm_aennr                           "HGA084505
           IMPORTING                                        "HGA084505
*d                 atechs = anr_techs               "HGA084505"HGA154419
*d                 adatuv = anr_datuv.              "HGA084505"ci 042902
                adatuv = anr_datuv               "HGA084505"ci 042902
           EXCEPTIONS                                       "ci 042902
                no_record_found = 4.                        "ci 042902

      IF sy-subrc = 0.                                      "HGA084505
        IF NOT anr_datuv IS INITIAL.                        "HGA084505
          IF pm_datuv NE anr_datuv.                         "HGA084505
            pm_datuv = anr_datuv.                           "HGA084505
            MESSAGE w042 WITH pm_datuv.                     "HGA084505
          ENDIF.                                            "HGA084505
        ENDIF.                                              "HGA084505
        IF NOT anr_techs IS INITIAL.                        "HGA084505
          IF pm_techs NE anr_techs.                         "HGA084505
            pm_techs = anr_techs.                           "HGA084505
          ENDIF.                                            "HGA084505
        ENDIF.                                              "HGA084505
      ELSE.                                                 "HGA084505
        MESSAGE w521 WITH 'E:' pm_aennr.                    "HGA084505
      ENDIF.                                                "HGA084505
    ENDIF.                                                  "HGA084505
  ENDIF.


*eject
* ---------------------------------
START-OF-SELECTION.
*  ?Report per SUBMIT gestartet
*  nein, ... per SE38 oder sonstwie
  IF csbomex-submf IS INITIAL.
*     eingegebene StlVerwendung und ...
    SET PARAMETER ID 'CSV' FIELD pm_stlan.
*     ... Anwendung in Parameterarea sichern
    SET PARAMETER ID 'CSA' FIELD pm_capid.
  ENDIF.

  IF pm_alvsa IS INITIAL.                                   "HGA246532
    report_name = sy-repid.                                 "HGA246532

    alvlo_stb-detail_popup = 'X'.                           "HGA246532
    alvlo_stb-zebra        = 'X'.                           "HGA246532

    PERFORM alv_evnt_tb_prep                                "HGA246532
      USING                                                 "HGA246532
        'A'                                                 "HGA246532
        alv_evnt_tb_cmpl.                                   "HGA246532

    alvvr-report = report_name.                             "HGA246532
    IF NOT pm_alvvr IS INITIAL.                             "HGA246532
      alvvr-variant = pm_alvvr.                             "HGA246532

      IF NOT pm_alvvu IS INITIAL.                           "HGA246532
        alvvr-username = sy-uname.                          "HGA246532
      ENDIF.                                                "HGA246532
    ENDIF.                                                  "HGA246532

    alvvr_sav = alvvr_sav_all.                              "HGA246532
  ELSE.                                                     "HGA246532
    IF    pm_dsprf IS INITIAL                               "HGA246532
       OR pm_prprf IS INITIAL.                              "HGA246532

      PERFORM get_profs.                                    "HGA246532
    ENDIF.                                                  "HGA246532

    CLASS: cl_gui_frontend_services DEFINITION LOAD.        "HGA095729

    IF NOT cl_gui_frontend_services=>www_active IS INITIAL. "HGA095729
      wa_menu_fc_tb-fcode = 'CSGR'.                         "HGA095729
      APPEND wa_menu_fc_tb TO menu_fc_tb.                   "HGA095729

      SET PF-STATUS 'S111' EXCLUDING menu_fc_tb.            "HGA095729
    ELSE.                                                   "HGA095729
*       PF-Tasten und ...
*del    SET PF-STATUS 'SA11'.                                 "YHG137470
      SET PF-STATUS 'S111'.                                 "YHG137470
    ENDIF.                                                  "HGA095729

*     ... Titelbar setzen
    SET TITLEBAR 'A01'.
  ENDIF.                                                    "HGA246532

*  ?Report per SUBMIT gestartet
*  ja
*d IF CSBOMEX-SUBMF = 'x'.                                    "YHG046403
*     tatsaechliche Einsatzmenge aus HilfsUebergabeFeld berechnen
*d    TMP_HRECHF = PM_HEMNG.                                  "YHG046403
*d    TMP_HRECHF = TMP_HRECHF / 1000.                         "YHG046403
*d    PM_EMENG   = TMP_HRECHF.                                "YHG046403
*d ENDIF.                                                     "YHG046403

*  Alternative konvertieren
  PERFORM field_convert USING pm_stlal.
*  Datumsanpassung (min.)
  PERFORM sel_grenzen_03.

  IF cal_aclas EQ 'CA  '.                                   "HGB070841
    mem_mngmt = '0'.                                        "HGB070841
  ELSE.                                                     "HGB070841
    mem_mngmt = '1'.                                        "HGB070841
  ENDIF.                                                    "HGB070841

*d DESCRIBE FIELD makt-matnr LENGTH mnr_lng.               "HGA080825"uc
  DESCRIBE FIELD makt-matnr                                         "uc
    LENGTH mnr_lng                                                  "uc
    IN CHARACTER MODE.                                              "uc

*  die eigentliche Aufloesung
*d IF     PM_VBELN IS INITIAL                       "YHG148619"HGA046836
*d    OR  PM_VBPOS IS INITIAL.                      "YHG148619"HGA046836
  IF     ( pm_vbeln IS INITIAL                              "HGA046836
           OR  pm_vbpos IS INITIAL )                        "HGA046836
     AND ( pm_pspnr IS INITIAL ).                           "HGA046836

    PERFORM ecm_proc_init                                   "HGA084505
*d    using pm_techs.                               "HGA084505"HGA059252
       USING pm_mtnrv                                       "HGA059252
             pm_techs.                                      "HGA059252

    CALL FUNCTION 'CS_BOM_EXPL_MAT_V2'
      EXPORTING
        altvo                 = pm_altvo
        aufsw                 = ' '
        auskz                 = pm_ausch
        bagrp                 = pm_bagrp
        beikz                 = pm_beikz
        bessl                 = pm_bessl
        brems                 = pm_brems
        capid                 = pm_capid
        datuv                 = pm_datuv
        drldt                 = pm_drldt
                "note 438371
        ehndl                 = pm_ehndl                    "HGA108310
        emeng                 = pm_emeng
        erskz                 = pm_erskz
        erssl                 = pm_erssl
        mbwls                 = ' '
        mtnrv                 = pm_mtnrv
*                                                           "YHG134257
        mehrs                 = pm_mehrs                    "YHG134257
*                                "YHG020009"HGB070841
        mmory                 = mem_mngmt                   "HGB070841
        postp                 = pm_postp
        sanko                 = pm_sanko
        sanfr                 = pm_sanfe
        sanka                 = pm_sanka
        sanin                 = pm_sanin
        sanvs                 = pm_sanvs
        rndkz                 = tcspr-amekz                 "YHG100738
        rvrel                 = pm_rvrel
        schgt                 = pm_schgt
        stkkz                 = pm_stkkz
        stlal                 = pm_stlal
        stlan                 = pm_stlan
        stpst                 = pm_stpst                    "HGD246532
        werks                 = pm_werks
        aumgb                 = 'X'
                "NOTE_887365
      IMPORTING
        topmat                = selpool
        dstst                 = dstst_flg                   "YHG132854
      TABLES
        stb                   = stb
        matcat                = matcat
      EXCEPTIONS
        material_not_found    = 4
        no_plant_data         = 8
        no_bom_found          = 12
        no_suitable_bom_found = 16
        alt_not_found         = 24
*                                                           "HGD059252
        missing_authorization = 28                          "HGD059252
        conversion_error      = 36.                         "HGD059252
*d ELSE.                                            "YHG148619"HGA046836
  ELSEIF pm_pspnr IS INITIAL.                               "HGA046836
*d    describe field pm_vbeln length vbn_lng.       "HGA086783"HGA064643
*d    describe field pm_vbpos length vbp_lng.       "HGA086783"HGA064643

*d    inob_src = pm_vbeln.                          "HGA086783"HGA064643
*d    inob_src+vbn_lng = pm_vbpos(vbp_lng).         "HGA086783"HGA064643

*d    select * from inob                            "HGA086783"HGA064643
*d       where objek eq inob_src.                   "HGA086783"HGA064643
*d    endselect.                                    "HGA086783"HGA064643

    CALL FUNCTION 'SD_VBAP_SELECT'                          "HGA064643
       EXPORTING                                            "HGA064643
          i_document_number = pm_vbeln                      "HGA064643
          i_item_number     = pm_vbpos                      "HGA064643
       IMPORTING                                            "HGA064643
          e_vbap            = vbap_wa                       "HGA064643
       EXCEPTIONS                                           "HGA064643
          item_not_found    = 1                             "HGA064643
          OTHERS            = 2.                            "HGA064643

*d    wa_kdstb-matnr = vbap_wa-matnr.               "HGA033687"HGC059252
*d    wa_kdstb-werks = vbap_wa-werks.               "HGA033687"HGC059252
*d    wa_kdstb-vbeln = pm_vbeln.                    "HGA033687"HGC059252
*d    wa_kdstb-vbpos = pm_vbpos.                    "HGA033687"HGC059252

*d    call function 'GET_KDST'                      "HGA033687"HGC059252
*d         exporting                                "HGA033687"HGC059252
*d              all             = 'X'               "HGA033687"HGC059252
*d              no_buffer       = ' '               "HGA033687"HGC059252
*d              set             = 'X'               "HGA033687"HGC059252
*d         tables                                   "HGA033687"HGC059252
*d              wa              = wa_kdstb          "HGA033687"HGC059252
*d         exceptions                               "HGA033687"HGC059252
*d*             CALL_INVALID    = 1                           "HGC059252
*d*             END_OF_TABLE    = 2                           "HGC059252
*d*             GET_WITHOUT_SET = 3                           "HGC059252
*d*             KEY_INCOMPLETE  = 4                           "HGC059252
*d*             KEY_INVALID     = 5                           "HGC059252
*d              no_record_found = 32                "HGA033687"HGC059252
*d*             OTHERS          = 7                           "HGC059252
*d              .                                   "HGA033687"HGC059252

    IF sy-subrc = 0.                                        "HGA033687
*     -->
      IF vbap_wa-matnr NE pm_mtnrv.                         "HGB084505
        matpos_flg = 'x'.                                   "HGB084505
      ENDIF.                                                "HGB084505

      IF NOT vbap_wa-techs IS INITIAL.                      "HGA084505
        PERFORM ecm_proc_init                               "HGA084505
*d          using vbap_wa-techs.                    "HGA084505"HGA059252
           USING vbap_wa-matnr                              "HGA059252
                 vbap_wa-techs.                             "HGA059252
      ELSE.                                                 "HGA084505
*....... I: pm_techs kann auch init sein
        PERFORM ecm_proc_init                               "HGA084505
*d          using pm_techs.                         "HGA084505"HGA059252
           USING vbap_wa-matnr                              "HGA059252
                 pm_techs.                                  "HGA059252
      ENDIF.                                                "HGA084505

*     perform werks_best                             "note 353640 384597
*       using                                        "note 353640 384597
*         vbap_wa-matnr                              "note 353640 384597
*       changing                                     "note 353640 384597
*         vbap_wa-werks.                             "note 353640 384597

      IF  matpos_flg IS INITIAL  OR                         "note 847517
          pm_mtnrv IS INITIAL.                              "note 847517

        PERFORM compute_plant(saplcuko)
        "note 384597
                USING    vbap_wa-matnr
                "note 384597
                         vbap_wa-werks
                         "note 384597
                CHANGING vbap_wa-werks.
        "note 384597

        CALL FUNCTION 'CS_BOM_EXPL_KND_V1'                  "YHG148619
           EXPORTING                                        "YHG148619
              altvo = pm_altvo                              "YHG148619
              aufsw = ' '                                   "YHG148619
              auskz = pm_ausch                              "YHG148619
              bagrp = pm_bagrp                              "YHG148619
              beikz = pm_beikz                              "YHG148619
              bessl = pm_bessl                              "YHG148619
              brems = pm_brems                              "YHG148619
              capid = pm_capid                              "YHG148619
*d          cuobj = inob-cuobj                      "HGA086783"HGA064643
              cuobj = vbap_wa-cuobj                         "HGA064643
              datuv = pm_datuv                              "YHG148619
              drldt = pm_drldt
              "note 438371
              ehndl = pm_ehndl                              "HGA108310
              emeng = pm_emeng                              "YHG148619
              erskz = pm_erskz                              "YHG148619
              erssl = pm_erssl                              "HGA084505
              mbwls = ' '                                   "YHG148619
*           mtnrv = pm_mtnrv                                  "HGA084505
              mehrs = pm_mehrs                              "YHG148619
*del        MMORY = '1'                             "YHG020009"HGB070841
              mmory = mem_mngmt                             "HGB070841
              mtnrv = vbap_wa-matnr                         "HGA084505
              postp = pm_postp                              "YHG148619
              rndkz = tcspr-amekz                           "YHG148619
              rvrel = pm_rvrel                              "YHG148619
              sanko = pm_sanko                              "YHG148619
              sanfr = pm_sanfe                              "YHG148619
              sanin = pm_sanin                              "YHG148619
              sanka = pm_sanka                              "YHG148619
              sanvs = pm_sanvs                              "YHG148619
              schgt = pm_schgt                              "YHG148619
              stkkz = pm_stkkz                              "YHG148619
              stlal = pm_stlal                              "YHG148619
              stlan = pm_stlan                              "YHG148619
              stpst = pm_stpst                              "HGD246532
*d          werks = pm_werks                        "YHG148619"HGB084505
              werks = vbap_wa-werks                         "HGB084505
              vbeln = pm_vbeln                              "YHG148619
              vbpos = pm_vbpos                              "YHG148619
           IMPORTING                                        "YHG148619
              topmat = selpool                              "YHG148619
              dstst  = dstst_flg                            "YHG148619
           TABLES                                           "YHG148619
              stb = stb                                     "YHG148619
              matcat = matcat                               "YHG148619
           EXCEPTIONS                                       "YHG148619
              material_not_found    = 4                     "YHG148619
              no_plant_data         = 8                     "YHG148619
*d          no_bom_found          = 12              "YHG148619"HGC059252
              no_bom_found          = 32                    "HGD059252
              no_suitable_bom_found = 16                    "YHG148619
              alt_not_found         = 24                    "YHG148619
*d          missing_authorization = 28.             "YHG148619"HGD059252
              missing_authorization = 28                    "HGD059252
              conversion_error      = 36.                   "HGD059252
*     <--
* START OF NOTE 847517
      ELSE.

        CALL FUNCTION 'CS_BOM_EXPL_KND_V1'
          EXPORTING
            altvo                 = pm_altvo
            aufsw                 = ' '
            auskz                 = pm_ausch
            bagrp                 = pm_bagrp
            beikz                 = pm_beikz
            bessl                 = pm_bessl
            brems                 = pm_brems
            capid                 = pm_capid
            cuobj                 = vbap_wa-cuobj
            datuv                 = pm_datuv
            drldt                 = pm_drldt
            ehndl                 = pm_ehndl
            emeng                 = pm_emeng
            erskz                 = pm_erskz
            erssl                 = pm_erssl
            mbwls                 = ' '
            mtnrv                 = pm_mtnrv
            mehrs                 = pm_mehrs
            mmory                 = mem_mngmt
            postp                 = pm_postp
            rndkz                 = tcspr-amekz
            rvrel                 = pm_rvrel
            sanko                 = pm_sanko
            sanfr                 = pm_sanfe
            sanin                 = pm_sanin
            sanka                 = pm_sanka
            sanvs                 = pm_sanvs
            schgt                 = pm_schgt
            stkkz                 = pm_stkkz
            stlal                 = pm_stlal
            stlan                 = pm_stlan
            stpst                 = pm_stpst
            werks                 = vbap_wa-werks
            vbeln                 = pm_vbeln
            vbpos                 = pm_vbpos
          IMPORTING
            topmat                = selpool
            dstst                 = dstst_flg
          TABLES
            stb                   = stb
            matcat                = matcat
          EXCEPTIONS
            material_not_found    = 4
            no_plant_data         = 8
            no_bom_found          = 32
            no_suitable_bom_found = 16
            alt_not_found         = 24
            missing_authorization = 28
            conversion_error      = 36.

      ENDIF.

*END OF NOTE 847517
    ELSE.                                                   "HGC059252
      sy-subrc = 32.                                        "HGC059252
    ENDIF.                                                  "HGA033687
  ELSEIF (     pm_vbeln IS INITIAL                          "HGA046836
           AND pm_vbpos IS INITIAL ) .                      "HGA046836

    PERFORM ecm_proc_init                                 "note 485260
       USING pm_mtnrv                                     "note 485260
             pm_techs.                                    "note 485260

    CALL FUNCTION 'CS_BOM_EXPL_PSP_V1'                      "HGA046836
       EXPORTING                                            "HGA046836
          altvo = pm_altvo                                  "HGA046836
          aufsw = ' '                                       "HGA046836
          auskz = pm_ausch                                  "HGA046836
          bagrp = pm_bagrp                                  "HGA046836
          beikz = pm_beikz                                  "HGA046836
          bessl = pm_bessl                                  "HGA046836
          brems = pm_brems                                  "HGA046836
          capid = pm_capid                                  "HGA046836
          datuv = pm_datuv                                  "HGA046836
          drldt = pm_drldt                                "note 438371
          ehndl = pm_ehndl                                  "HGA046836
          emeng = pm_emeng                                  "HGA046836
          erskz = pm_erskz                                  "HGA046836
          erssl = pm_erssl                                  "HGA046836
          mbwls = ' '                                       "HGA046836
          mehrs = pm_mehrs                                  "HGA046836
          mmory = mem_mngmt                                 "HGA046836
          mtnrv = pm_mtnrv                                  "HGA046836
          postp = pm_postp                                  "HGA046836
          pspnr = pm_pspnr                                  "HGA046836
          rndkz = tcspr-amekz                               "HGA046836
          rvrel = pm_rvrel                                  "HGA046836
          sanko = pm_sanko                                  "HGA046836
          sanfr = pm_sanfe                                  "HGA046836
          sanin = pm_sanin                                  "HGA046836
          sanka = pm_sanka                                  "HGA046836
          sanvs = pm_sanvs                                  "HGA046836
          schgt = pm_schgt                                  "HGA046836
          stkkz = pm_stkkz                                  "HGA046836
          stlal = pm_stlal                                  "HGA046836
          stlan = pm_stlan                                  "HGA046836
          stpst = pm_stpst                                  "HGD246532
          werks = pm_werks                                  "HGA046836
       IMPORTING                                            "HGA046836
          topmat                = selpool                   "HGA046836
          dstst                 = dstst_flg                 "HGA046836
       TABLES                                               "HGA046836
          stb                   = stb                       "HGA046836
          matcat                = matcat                    "HGA046836
       EXCEPTIONS                                           "HGA046836
          material_not_found    = 4                         "HGA046836
          no_plant_data         = 8                         "HGA046836
          no_suitable_bom_found = 16                        "HGA046836
          alt_not_found         = 24                        "HGA046836
          missing_authorization = 28                        "HGA046836
          conversion_error      = 36                        "HGA046836
          no_bom_found          = 40                        "HGA046836
          .                                                 "HGA046836

    IF sy-subrc <> 0.                                       "HGA046836
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.                                                  "HGA046836
  ENDIF.                                                    "YHG148619

*  ggf Grafikbutton ausschalten
  IF NOT dstst_flg IS INITIAL.                              "YHG132854
    SET PF-STATUS sy-pfkey EXCLUDING 'CSGR'.                "YHG132854
  ENDIF.                                                    "YHG132854

*  SubRc auswerten
  PERFORM subrc_explr.


*eject
* ---------------------------------
TOP-OF-PAGE.
*  ListenkopfAusgabe
  PERFORM top_01_79.


*eject
* ---------------------------------
TOP-OF-PAGE DURING LINE-SELECTION.
*  ListenkopfAusgabe
  PERFORM top_01_79.


*eject
* ---------------------------------
END-OF-SELECTION.

  PERFORM cs11_vorbereiten.


  IF cal_aclas EQ 'CA  '.
    EXPORT selpool TO MEMORY ID 'CSNN_CSTMAT'.
    EXPORT stb     TO MEMORY ID 'CSNN_STB'.
    EXPORT matcat  TO MEMORY ID 'CSNN_MATCAT'.
    CLEAR: cal_aclas.
    LEAVE.
  ENDIF.


*-> if sy-tcode ne cs11 exit the program.

  IF sy-tcode = 'CS11'.

    IF NOT pm_alvsa IS INITIAL.                             "HGA246532
*     Aufloesungsdaten ausgeben
      PERFORM cs11.
*     HIDE-Bereich initialisieren
      PERFORM clr_hide_area.

      IF NOT mpos_line IS INITIAL.                          "HGB084505
        SCROLL LIST TO PAGE mpos_page LINE mpos_line.       "HGB084505
      ENDIF.                                                "HGB084505
    ELSE.                                                   "HGA246532
      PERFORM alv_top_tb_prep USING alv_top_tb.             "HGA246532
      PERFORM cs11_alv.                                     "HGA246532
    ENDIF.                                                  "HGA246532


  ENDIF.


  IF sy-tcode = 'ZBCS' OR sy-tcode = 'ZBCS1' OR sy-tcode = 'ZFBCS' .
    FREE MEMORY ID 'ZMCRB_STB'.
    EXPORT stb TO MEMORY ID 'ZMCRB_STB'.
    EXIT.
  ENDIF.

  IF sy-tcode = 'ZPMCRR'.
    FREE MEMORY ID 'ZMCRB_STB1'.
    EXPORT stb TO MEMORY ID 'ZMCRB_STB1'.
    EXIT.
  ENDIF.



  INCLUDE rcsnn001.


*eject
***********************************************************************
*        F O R M  -  Routinen                                         *
***********************************************************************
*eject
*---------------------------------------------------------------------*
*        ANZEIGE_01_79                                                *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM anzeige_01_79.
*  ?anzuzeigende Menge (in KomponentenMEh) ist uebergelaufen
*  ja
  IF stb-mngko >= max_num.
*     Ueberlaufschalter anmachen
    ueberl_flg = ueberl_kz.
*  nein, die anzuzeigende Menge ist kleiner dem Maximum
  ELSE.
*     ?ist die Menge sogar kleiner als das vorgesehene Minimum
*     ja
    IF stb-mngko <= min_num.
*        Ueberlaufschalter anmachen
      ueberl_flg = ueberl_kz.
*     nein, die errechnete Menge liegt zw. Max und Min
    ELSE.
*        Ueberlaufschalter ausmachen
      CLEAR: ueberl_flg.
    ENDIF.
  ENDIF.

*  IF SY-UCOMM NE 'CSPR'.                                     "YHG133681
  PERFORM anzeige_01_79_liste.
*  ELSE.                                                      "YHG133681
*     PERFORM ANZEIGE_01_79_DRUCK.                            "YHG133681
*  ENDIF.                                                     "YHG133681

*  ?Klassenposition
*   und Zuordnungen komplett od. teilweise anzeigen bzw. drucken
*  ja
  IF     stb-objty EQ otyp_kla
     AND (     NOT pm_dspco IS INITIAL
*d          OR  sy-ucomm EQ 'CSCA'                          "note 351902
*d          OR  sy-ucomm EQ 'CSPR' ).                       "note 351902
           OR  sv_ucomm EQ 'CSCA'                          "note 351902
           OR  sv_ucomm EQ 'CSPR' ).                       "note 351902

*     Teilkey der Klassenstatustabelle fuellen
    cl_clstab-class = stb-class.
    cl_clstab-klart = stb-klart.

*     Bearbeitungsstand zur aktuellen Klasse versorgen
    READ TABLE cl_clstab
       WITH KEY cl_clstab(21)
       BINARY SEARCH.

*     ?Zuordnungen anzeigen
*     ja
    IF NOT cl_clstab-dsply IS INITIAL.
*        ?Klasse bereits bearbeitet
*        nein
      IF cl_clstab-chked IS INITIAL.
*           Klasse bearbeiten
        PERFORM chk_cl_clstab_entry.
      ENDIF.

*        ?gibt es ueberhaupt Zuordnungen zum Anzeigen
*        ja
      IF cl_clstab-noobj IS INITIAL.
*           na also, dann los
        PERFORM anzeige_04_79.
      ENDIF.
    ENDIF.
  ENDIF.
ENDFORM.                    "anzeige_01_79


*eject
*---------------------------------------------------------------------*
*        ANZEIGE_01_79_DRUCK                                          *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM anzeige_01_79_druck.
*  entfaellt
ENDFORM.                    "anzeige_01_79_druck


*eject
*---------------------------------------------------------------------*
*        ANZEIGE_01_79_LISTE                                          *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
*  komplett ueberarbeitet                                     "YHG133681
FORM anzeige_01_79_liste.
  DATA: lkl_blockname LIKE klah-class.
* ---------------------------------

*  Stufe - ohne Vorzeichen - in Uebergabestruktur uebernehmen
  WRITE stb_orig-stufe TO stb_add-dstuf NO-SIGN.

*  Feld fuer ObjAnzeige in Uebergabestruktur initialisieren
  CLEAR: stb_add-dobjt.
  CLEAR: lkl_blockname.

*  ?die Komponente ist ...
  CASE stb_orig-objty.
*     ... ein Material
    WHEN otyp_mat.
*        Blockname festlegen
      lkl_blockname = 'ITEM_M            '.

*     ... ein Material (ein altes)
    WHEN 'M'.
*        Blockname festlegen
      lkl_blockname = 'ITEM_M            '.

*     ... objektlos; z.B. eine Textposition
    WHEN otyp_noo.
*        Blockname festlegen
      lkl_blockname = 'ITEM_NOO          '.

*     ... ein Dokument
    WHEN otyp_doc.
*        Blockname festlegen
      lkl_blockname = 'ITEM_D            '.

*     ... eine Klasse
    WHEN otyp_kla.
*        Blockname festlegen
      lkl_blockname = 'ITEM_C            '.

*     ... ein Intramaterial
    WHEN otyp_ntm.
*        Blockname festlegen
      lkl_blockname = 'ITEM_NTM          '.

*     ... ein UFO
    WHEN OTHERS.
*        Blockname festlegen
      CLEAR: lkl_blockname.
  ENDCASE.

*  Ueberlaufschalter in Uebergabestruktur uebernehmen
  stb_add-ovfls = ueberl_flg.

*  ?Komponente ist selber Stueckliste
*  ja
  IF NOT stb_orig-xtlnr IS INITIAL.
*     Kennzeichen in Uebergabestruktur setzen
    stb_add-bomfl = b_flag.
  ENDIF.

*  ?Komponente ist Wissensbaustein zugeordnet
*  ja
*d IF NOT STB_ORIG-KNOBJ IS INITIAL.                "YHG139320"YHG127645
  IF     NOT stb_orig-knobj IS INITIAL                      "YHG127645
     OR  NOT stb_orig-class IS INITIAL                      "YHG127645
     OR  NOT stb_orig-kzclb IS INITIAL.                     "YHG127645

*     Kennzeichen in Uebergabestruktur setzen
    stb_add-knofl = 'X'.                                    "YHG139320
  ENDIF.                                                    "YHG139320

*  ?es gibt einen Positionstext
*  ja
  IF NOT stb_orig-potx1 IS INITIAL.
*     ?der Positionstext stimmt mit dem Kurztext ueberein
*     ja
    IF     stb_orig-potx1 EQ stb_orig-ojtxp.
*        dann kann man den Positionstext loeschen
      CLEAR: stb_orig-potx1.
    ENDIF.
  ENDIF.

*d IF NOT pm_ltext IS INITIAL.                    "HGA132240"note 306308
*d    IF NOT stb-ltxsp IS INITIAL.                "HGA132240"note 306308
  IF     NOT pm_ltext IS INITIAL                           "note 306308
     AND NOT stb-ltxsp IS INITIAL.                         "note 306308

    PERFORM ltext_holen.                                    "HGA132240

    IF sy-subrc = 0.                                        "HGA132240
      READ TABLE txt INDEX 1.                               "HGA132240
      IF stb-potx1 = txt-tdline.                            "HGA132240
        IF stb_orig-potx1 IS INITIAL.                "note 375902
          IF stb_orig-ojtxp = txt-tdline.           "note 375902
            CLEAR: stb_orig-ojtxp.                 "note 375902
          ENDIF.                                    "note 375902
        ENDIF.                                       "note 375902

        CLEAR: stb_orig-potx1.                              "HGA132240

        READ TABLE txt INDEX 2.                             "HGA132240
        IF stb-potx2 = txt-tdline.                          "HGA132240
          CLEAR: stb_orig-potx2.                            "HGA132240
        ENDIF.                                              "HGA132240
      ENDIF.                                                "HGA132240

      PERFORM txt_conv_chk                            "note 306308
        TABLES                                        "note 306308
          txt                                         "note 306308
        USING                                         "note 306308
          ' '                                         "note 306308
          ' '.                                        "note 306308

      CALL FUNCTION 'FORMAT_TEXTLINES'                      "HGA132240
         EXPORTING                                          "HGA132240
*d                   FORMATWIDTH = 41                         "HGA132240
               formatwidth = 40                       "note 667950
               linewidth   = 40                       "note 875961
         TABLES                                             "HGA132240
               lines       = txt.                           "HGA132240

      IF     stb_orig-potx1 IS INITIAL                      "HGA132240
         AND stb_orig-potx2 IS INITIAL.                     "HGA132240

        READ TABLE txt INDEX 1.                             "HGA132240
        stb_orig-potx1 = txt-tdline.                        "HGA132240
        stb-potx1      = txt-tdline.                        "HGA132240

        READ TABLE txt INDEX 2.                             "HGA132240
        stb_orig-potx2 = txt-tdline.                        "HGA132240
        stb-potx2      = txt-tdline.                        "HGA132240
      ENDIF.                                                "HGA132240
    ELSE.                                                   "HGA029649
      txt-tdline = text-097.                                "HGA029649
      APPEND txt.                                           "HGA029649
    ENDIF.                                                  "HGA132240
*d    ENDIF.                                      "HGA132240"note 306308
  ELSE.                                                    "note 306308
    PERFORM txt_conv_chk                                  "note 306308
      TABLES                                              "note 306308
        txt                                               "note 306308
      USING                                               "note 306308
        stb_orig-potx1                                    "note 306308
        stb_orig-potx2.                                   "note 306308
  ENDIF.                                                    "HGA132240

*  Positionszeile
*  je nach Farbschalter
  IF col_switch IS INITIAL.
*     hellen Hintergrund an-
    FORMAT COLOR COL_NORMAL INTENSIFIED ON.
    col_switch = 'x'.
  ELSE.
*     ... oder ausschalten
    FORMAT COLOR COL_NORMAL INTENSIFIED OFF.
    CLEAR: col_switch.
  ENDIF.

*  WATAB initialisieren und komplett leeren
  CLEAR: watab. REFRESH: watab.
*  Uebergabestruktur (Typ STPOX) ...
*d watab-tname = 'STPOX'. watab-table = stb_orig .                   "uc
  watab-tname = 'STPOX'.                                            "uc
  ASSIGN watab-table TO <x_watab-table>  CASTING.                   "uc
  ASSIGN stb_orig    TO <x_stpox_wa>     CASTING.                   "uc
  <x_watab-table> = <x_stpox_wa> .                                  "uc
*  ... sichern
  APPEND watab.

*  WATAB initialisieren
  CLEAR: watab.
*  Uebergabestruktur (Typ CSCMAT) ...
*d watab-tname = 'CSCMAT'. watab-table = matcat.                     "uc
  watab-tname = 'CSCMAT'.                                           "uc
  ASSIGN watab-table TO <x_watab-table>  CASTING.                   "uc
  ASSIGN matcat      TO <x_cscmat_wa>    CASTING.                   "uc
  <x_watab-table> = <x_cscmat_wa> .                                 "uc
*  ... sichern
  APPEND watab.

*  WATAB initialisieren
  CLEAR watab.
*  Uebergabestruktur (Typ STPOL_ADD) ...
*d watab-tname = 'STPOL_ADD'. watab-table = stb_add .                "uc
  watab-tname = 'STPOL_ADD'.                                        "uc
  ASSIGN watab-table TO <x_watab-table>  CASTING.                   "uc
  ASSIGN stb_add     TO <x_stpol_add_wa> CASTING.                   "uc
  <x_watab-table> = <x_stpol_add_wa> .                              "uc
*  ... sichern
  APPEND watab.

*  WATAB initialisieren
  CLEAR watab.

*  Daten zur Position ausgeben
  PERFORM write_block
     USING  lkl_blockname
*            ausgegebene Zeilen nicht zaehlen
            ' '
*            Hide ausfuehren
            'x'.                                            "YHG123656

*  ?soll Langtext ausgegeben werdem
*  ja
  IF NOT pm_ltext IS INITIAL.
*     ?gibt es Langtext
*     ja
    IF NOT stb-ltxsp IS INITIAL.
*        Langtext einlesen
*d       perform ltext_holen.                                 "HGA132240
      READ TABLE txt INDEX 1.                               "HGA132240

*        ?Langtext konnte eingelesen werden
*        ja
      IF sy-subrc = 0.
*           pro Textzeile ...
        LOOP AT txt.
*              ?wenn Zeile 1 ...
          IF sy-tabix = 1.
*                 gleich der ersten PosTextzeile ist, - nicht ausgeben
            CHECK stb-potx1 <> txt-tdline.
          ENDIF.

*              ?wenn Zeile 1 ...
          IF sy-tabix = 2.
*                 gleich der zweiten PosTextzeile ist, - nicht ausgeben
            CHECK stb-potx2 <> txt-tdline.
          ENDIF.

*              Uebergabestruktur initialisieren
          CLEAR: stb_add.
*              Textzeile in Uebergabestruktur uebernehmen
          stb_add-tline = txt-tdline.

*              WATAB initialisieren und komplett leeren
          CLEAR watab. REFRESH watab.
*              Uebergabestruktur (Typ STPOL_ADD) ...
*d             watab-tname = 'STPOL_ADD'. watab-table = stb_add .    "uc
          watab-tname = 'STPOL_ADD'.                            "uc
          ASSIGN watab-table TO <x_watab-table>  CASTING.       "uc
          ASSIGN stb_add     TO <x_stpol_add_wa> CASTING.       "uc
          <x_watab-table> = <x_stpol_add_wa> .                  "uc
*              ... sichern
          APPEND watab.

*              WATAB initialisieren und komplett leeren
          CLEAR watab.
*              Langtextzeile ausgeben
          PERFORM write_block
             USING 'LTEXT_LIN         '
*                       ausgegebene Zeilen nicht zaehlen
                   ' '
*                       Hide ausfuehren
                   'x'.                                     "YHG123656
        ENDLOOP.
      ENDIF.
    ENDIF.
  ENDIF.
ENDFORM.                    "anzeige_01_79_liste


*eject
*---------------------------------------------------------------------*
*        ANZEIGE_02_79                                                *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM anzeige_02_79.
*  fuer die erste Stufe keine Baugruppenhinweiszeile ausgeben
  CHECK stb-stufe > 1.

  FORMAT INTENSIFIED OFF.
*del STB-STUFE = STB-STUFE - 1 .                              "YHG133681
  stb_orig-stufe = stb_orig-stufe - 1 .                     "YHG133681

*  IF SY-UCOMM NE 'CSPR'.                                     "YHG133681
  PERFORM anzeige_02_79_liste.
*  ELSE.                                                      "YHG133681
*     ULINE (81).                                             "YHG133681
*     PERFORM ANZEIGE_02_79_DRUCK.                            "YHG133681
*  ENDIF.                                                     "YHG133681

  stb-stufe = stb-stufe + 1 .
ENDFORM.                    "anzeige_02_79


*eject
*---------------------------------------------------------------------*
*        ANZEIGE_02_79_DRUCK                                          *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM anzeige_02_79_druck.
* entfaellt
ENDFORM.                    "anzeige_02_79_druck


*eject
*---------------------------------------------------------------------*
*        ANZEIGE_02_79_LISTE                                          *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
*  komplett ueberarbeitet                                     "YHG133681
FORM anzeige_02_79_liste.
*  Farbschalter initialisieren
  CLEAR: col_switch.

*  Stufe (ohne Vorzeichen) in Uebergabestruktur uebernehmen
  WRITE stb_orig-stufe TO stb_add-dstuf NO-SIGN.
*  PositionsNr auf CharNull setzen
  WRITE cnull TO stb_orig-posnr.

*  ?Mehrfachstueckliste
*  ja
  IF     NOT stb_orig-altst IS INITIAL.
*     fuehrende Nullen in AlternativenNr entfernen
    IF stb_orig-stlal(1) EQ '0'.
      stb_orig-stlal(1) = ' '.
    ENDIF.
*  nein, keine Mehrfachstueckliste
  ELSE.
*     AlternativenNr loeschen
    CLEAR: stb_orig-stlal.
  ENDIF.

*  Farbattribute setzen
  FORMAT COLOR COL_GROUP INTENSIFIED OFF.

*  WATAB initialisieren und komplett leeren
  CLEAR: watab. REFRESH: watab.
*  Uebergabestruktur (Typ STPOX) ...
*d watab-tname = 'STPOX'. watab-table = stb_orig .                   "uc
  watab-tname = 'STPOX'.                                            "uc
  ASSIGN watab-table TO <x_watab-table>  CASTING.                   "uc
  ASSIGN stb_orig    TO <x_stpox_wa>     CASTING.                   "uc
  <x_watab-table> = <x_stpox_wa> .                                  "uc
*  ... sichern
  APPEND watab.

*  WATAB initialisieren und komplett leeren
  CLEAR: watab.
*  Uebergabestruktur (Typ CSCMAT) ...
*d watab-tname = 'CSCMAT'. watab-table = matcat.                     "uc
  watab-tname = 'CSCMAT'.                                           "uc
  ASSIGN watab-table TO <x_watab-table>  CASTING.                   "uc
  ASSIGN matcat     TO <x_cscmat_wa>     CASTING.                   "uc
  <x_watab-table> = <x_cscmat_wa> .                                 "uc
*  ... sichern
  APPEND watab.

*  WATAB initialisieren
  CLEAR watab.
*  Uebergabestruktur (Typ STPOL_ADD) ...
*d watab-tname = 'STPOL_ADD'. watab-table = stb_add .                "uc
  watab-tname = 'STPOL_ADD'.                                        "uc
  ASSIGN watab-table TO <x_watab-table>  CASTING.                   "uc
  ASSIGN stb_add     TO <x_stpol_add_wa> CASTING.                   "uc
  <x_watab-table> = <x_stpol_add_wa> .                              "uc
*  ... sichern
  APPEND watab.

*  WATAB initialisieren
  CLEAR watab.
*  Kopfdaten zum SemiFinishedProduct ausgeben
  PERFORM write_block
     USING 'SFP_INFO          '
*           ausgegebene Zeilen nicht zaehlen
           ' '
*           Hide nicht ausfuehren
           ' '.                                             "YHG123656
ENDFORM.                    "anzeige_02_79_liste


*eject
*---------------------------------------------------------------------*
*        ANZEIGE_03_79                                                *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM anzeige_03_79.
*  IF SY-UCOMM NE 'CSPR'.                                     "YHG133681
  PERFORM anzeige_03_79_liste.
*  ELSE.                                                      "YHG133681
*     PERFORM ANZEIGE_03_79_DRUCK.                            "YHG133681
*  ENDIF.                                                     "YHG133681
ENDFORM.                    "anzeige_03_79


*eject
*---------------------------------------------------------------------*
*        ANZEIGE_03_79_DRUCK                                          *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM anzeige_03_79_druck.
* entfaellt
ENDFORM.                    "anzeige_03_79_druck


*eject
*---------------------------------------------------------------------*
*        ANZEIGE_03_79_LISTE                                          *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
*  komplett ueberarbeitet                                     "YHG133681
FORM anzeige_03_79_liste.
*  Uebergabestruktur (Typ STPOL_ADD) initialisieren
  CLEAR: stb_add.
*  Kennzeichen 'Unterpositionen existieren od. auch nicht' uebernehmen
  stb_add-dupmg = anz_upmng.

*  WATAB initialisieren und komplett leeren
  CLEAR: watab. REFRESH: watab.
*  Uebergabestruktur (Typ STPUB) ...
*d watab-tname = 'STPUB'. watab-table = stpub .                      "uc
  watab-tname = 'STPUB'.                                            "uc
  ASSIGN watab-table TO <x_watab-table>  CASTING.                   "uc
  ASSIGN stpub       TO <x_stpub_wa>     CASTING.                   "uc
  <x_watab-table> = <x_stpub_wa> .                                  "uc
*  ... sichern
  APPEND watab.

*  WATAB initialisieren
  CLEAR watab.
*  Uebergabestruktur (Typ STPOX) ...
*d watab-tname = 'STPOX'. watab-table = stb_orig .                   "uc
  watab-tname = 'STPOX'.                                            "uc
  ASSIGN watab-table TO <x_watab-table>  CASTING.                   "uc
  ASSIGN stb_orig    TO <x_stpox_wa>     CASTING.                   "uc
  <x_watab-table> = <x_stpox_wa> .                                  "uc
*  ... sichern
  APPEND watab.

*  WATAB initialisieren
  CLEAR: watab.
*  Uebergabestruktur (Typ CSCMAT) ...
*d watab-tname = 'CSCMAT'. watab-table = matcat.                     "uc
  watab-tname = 'CSCMAT'.                                           "uc
  ASSIGN watab-table TO <x_watab-table>  CASTING.                   "uc
  ASSIGN matcat      TO <x_cscmat_wa>    CASTING.                   "uc
  <x_watab-table> = <x_cscmat_wa> .                                 "uc
*  ... sichern
  APPEND watab.

*  WATAB initialisieren
  CLEAR watab.
*  Uebergabestruktur (Typ STPOL_ADD) ...
*d watab-tname = 'STPOL_ADD'. watab-table = stb_add .                "uc
  watab-tname = 'STPOL_ADD'.                                        "uc
  ASSIGN watab-table TO <x_watab-table>  CASTING.                   "uc
  ASSIGN stb_add     TO <x_stpol_add_wa> CASTING.                   "uc
  <x_watab-table> = <x_stpol_add_wa> .                              "uc
*  ... sichern
  APPEND watab.

*  WATAB initialisieren
  CLEAR watab.
*  Daten zur Unterposition ausgeben
  PERFORM write_block
     USING 'SUB_ITEM          '
*           ausgegebene Zeilen nicht zaehlen
           ' '
*           Hide ausfuehren
           'x'.                                             "YHG123656
ENDFORM.                    "anzeige_03_79_liste


*eject
*---------------------------------------------------------------------*
*        ANZEIGE_04_79                                                *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM anzeige_04_79.
*  IF SY-UCOMM NE 'CSPR'.
  PERFORM anzeige_04_79_liste.
*  ELSE.
*     PERFORM ANZEIGE_04_79_DRUCK.
*  ENDIF.
ENDFORM.                    "anzeige_04_79


*eject
*---------------------------------------------------------------------*
*        ANZEIGE_04_79_DRUCK                                          *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM anzeige_04_79_druck.
* entfaellt
ENDFORM.                    "anzeige_04_79_druck


*eject
*---------------------------------------------------------------------*
*        ANZEIGE_04_79_LISTE                                          *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM anzeige_04_79_liste.
* ---------------------------------
  DATA: sav_cl_objmemo LIKE cl_objmemo.
* ---------------------------------
*  Teilkey der KlassenObjekteMemotabelle fuellen
  sav_cl_objmemo(18)   = stb-class.
  sav_cl_objmemo+18(3) = stb-klart.

*  Merktabelle lesen
  READ TABLE cl_objmemo
     WITH KEY sav_cl_objmemo(21)
     BINARY SEARCH.

*  ?passende Eintraege (Zuordnungen) gefunden
*  ja
  IF sy-subrc = 0.
    CLEAR: stb_add.                                         "YHG133681
*     Alle passenden Zuordnungen ...
    LOOP AT cl_objmemo FROM sy-tabix.
*        ?Eintrag passt noch
*        nein
*del     IF CL_OBJMEMO(21) NE SAV_CL_OBJMEMO.                 "YHG100916
      IF cl_objmemo(21) NE sav_cl_objmemo(21).              "YHG100916
*           Ausgabe beenden
        EXIT.
      ENDIF.

*        MatNr fuer HIDE-Bereich festlegen
*d       CLO_MATNR = CL_OBJMEMO-OBJECT(18).                   "HGA080825
      clo_matnr = cl_objmemo-object(mnr_lng).               "HGA080825

*        gib Zuordnung aus
*-- ab hier neu -------------------------------------------------------*
*        Klassenobjekt (Mat) in Uebergabestruktur uebernehmen
*d    WRITE CL_OBJMEMO-OBJECT(18) TO STB_ADD-CLOBJ. "YHG133681"HGA080825
      WRITE cl_objmemo-object TO stb_add-clobj(mnr_lng).    "HGA080825
*        Kurztext zum Objekt in Uebergabestruktur uebernehmen
      WRITE cl_objmemo-text(40) TO stb_add-clotx.           "YHG133681

*        WATAB initialisieren und komplett leeren
      CLEAR: watab. REFRESH: watab.                         "YHG133681
*        Uebergabestruktur (Typ STPOL_ADD) ...
*d       watab-tname = 'STPOL_ADD'. watab-table = stb_add ."YHG133681"uc
      watab-tname = 'STPOL_ADD'.                                  "uc
      ASSIGN watab-table TO <x_watab-table>  CASTING.             "uc
      ASSIGN stb_add     TO <x_stpol_add_wa> CASTING.             "uc
      <x_watab-table> = <x_stpol_add_wa> .                        "uc
*        ... sichern
      APPEND watab.                                         "YHG133681

*        WATAB initialisieren
      CLEAR watab.                                          "YHG133681
*        Daten zum Objekt der Klasse ausgeben
      PERFORM write_block                                   "YHG133681
         USING 'CLASS_OBJ         '                         "YHG133681
*                 ausgegebene Zeilen nicht zaehlen
               ' '                                          "YHG133681
*                 Hide nicht ausfuehren
               ' '.                                         "YHG123656
    ENDLOOP.
  ENDIF.
ENDFORM.                    "anzeige_04_79_liste


*eject
*---------------------------------------------------------------------*
*        CS11                                                         *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM cs11.
*  ?Report laeuft im Batch
*  ja
*d IF NOT SY-BATCH IS INITIAL.                                "HGC072824
  IF     NOT sy-batch IS INITIAL                            "HGC072824
     AND cattaktiv IS INITIAL.                              "HGC072824

*     Druckmodus einschalten
    PERFORM print_mode_batch.
  ENDIF.

*  ?Druck eingeschaltet
*  ja
*d IF sy-ucomm EQ 'CSPR'.                         "YHG133681"note 351902
  IF sv_ucomm EQ 'CSPR'.                                   "note 351902
*     Druckprofil aktivieren
    act_profil = pm_prprf.                                  "YHG133681

    PERFORM prof_get_cmpl                                   "HGB020150
       USING itf_prfsz.                                     "HGB020150

    PERFORM prrsv_tb_cre.                                   "HGB020150
*  nein, Bildschirmausgabe
  ELSE.                                                     "YHG133681
*     Bildschirmausgabeprofil aktivieren
    act_profil = pm_dsprf.                                  "YHG133681
*d ENDIF.                                           "YHG133681"HGB020150

*     im Profil definierte Zeilenbreite besorgen
    CALL FUNCTION 'CLFC_PROFILE_SIZE'                       "YHG133681
         EXPORTING                                          "YHG133681
*del            LISTID           = 'SAPCSLBLM      '"YHG133681"YHG137424
              listid                = list_id               "YHG137424
              profile               = act_profil            "YHG133681
         IMPORTING                                          "YHG133681
*del            SIZE                  = SAV_PRFSZ   "YHG133681"YHG032486
              size                  = itf_prfsz             "YHG032486
         EXCEPTIONS                                         "YHG133681
              listid_not_found      = 01                    "YHG133681
              no_valid_listid       = 02                    "YHG133681
              no_valid_profile      = 03                    "YHG133681
              profile_not_found     = 04                    "YHG133681
              profile_not_in_listid = 05.                   "YHG133681
  ENDIF.                                                    "HGB020150

  sav_prfsz = itf_prfsz.                                    "YHG032486

  IF sy-subrc <> 0.                                         "YHG137424
*     ?Druck eingeschaltet
*     ja
*d    IF sy-ucomm EQ 'CSPR'.                      "YHG137424"note 351902
    IF sv_ucomm EQ 'CSPR'.                                "note 351902
*        Druckprofil aktivieren
      act_profil = dflt_prprf.                              "YHG137424
*     nein, Bildschirmausgabe
    ELSE.                                                   "YHG137424
*        Bildschirmausgabeprofil aktivieren
      act_profil = dflt_dsprf.                              "YHG137424
    ENDIF.                                                  "YHG137424

    CALL FUNCTION 'CLFC_PROFILE_SIZE'                       "YHG137424
         EXPORTING                                          "YHG137424
              listid  = list_id                             "YHG137424
              profile = act_profil                          "YHG137424
         IMPORTING                                          "YHG137424
*del            SIZE    = SAV_PRFSZ.                "YHG137424"YHG032486
              size    = itf_prfsz.                          "YHG032486

    sav_prfsz = itf_prfsz.                                  "YHG032486
  ENDIF.                                                    "YHG137424

*  Zeilenbreiten wg. Rahmen um 2 erhoehen
  siz_linpf = sav_prfsz + 2.                                "YHG133681

*d IF sy-ucomm EQ 'CSPR'.                         "YHG139715"note 351902
  IF sv_ucomm EQ 'CSPR'.                                   "note 351902
    PERFORM prep_druck.                                     "YHG139715
  ENDIF.                                                    "YHG139715

  PERFORM create_dsp_sel.                                   "YHG139715

*d IF sy-ucomm EQ 'CSPR'.                         "YHG139715"note 351902
  IF sv_ucomm EQ 'CSPR'.                                   "note 351902
    PERFORM selkrit_druck.                                  "YHG139715
  ENDIF.                                                    "YHG139715

*  pro STB-Eintrag ...
  LOOP AT stb.
*     Uebergabestrukturen initialisieren
    CLEAR: stb_orig,                                        "YHG133681
           stb_add.                                         "YHG133681

    IF stb-ttidx <> matcat-index.
      READ TABLE matcat INDEX stb-ttidx.
    ENDIF.

*     STB-Eintrag in Uebergabestruktur uebernehmen
    stb_orig = stb.                                         "YHG133681

*     ?Kopfdaten zur Zwischenbaugruppe
*     nein
    IF stb-hdnfo IS INITIAL.
*        Positionsdaten anzeigen
      PERFORM anzeige_01_79.

*        ?Unterpositionen auch anzeigen
*        ja
      IF NOT pm_upsaz IS INITIAL.
*           Unterpositionen bearbeiten
        PERFORM upos_bearbeitung.
      ENDIF.
*     ja, Kopfdaten zur Zwischenbaugruppe
    ELSE.
*        ok, dann ausgeben
      PERFORM anzeige_02_79.
    ENDIF.
  ENDLOOP.

*  ?gab es ueberhaupt einen STB-Eintrag
*  nein
  IF sy-subrc <> 0.
*     traurige Nachricht ausgeben
    MESSAGE s513 WITH 'E: '.
*  ja, Positionen gefunden und ausgegeben
  ELSE.
*     ?wird gerade gedruckt
*     nein
*d    IF sy-ucomm NE 'CSPR'.                                "note 351902
    IF sv_ucomm NE 'CSPR'.                                "note 351902
*        Liste mit Strichlinie abschliessen
*del     ULINE (81).                                          "YHG133681
*del     ULINE AT 1(SIZ_LINPF).                     "YHG133681"YHG119260
      ULINE AT /1(siz_linpf).                               "YHG119260
*del     PERFORM END_PAGE.                                    "YHG133681
    ELSE.                                                   "YHG139336
      SKIP.                                                 "YHG139336
*        Ende der Liste
      FORMAT COLOR COL_BACKGROUND.                          "YHG139336
      WRITE: /       text-098 INTENSIFIED.                  "YHG139336
    ENDIF.                                                  "YHG139336
  ENDIF.
ENDFORM.                                                    "cs11


*eject
*---------------------------------------------------------------------*
*        CS11_VORBEREITEN                                             *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM cs11_vorbereiten.
  DATA: lkl_lstst   LIKE stpox-stufe,
        lkl_lstmn   LIKE matcat-matnr.

* ----------------------------------
*  Entry 'Kopfdaten zu Zwischenbaugruppen' initialisieren
  CLEAR: hd_tab,
*         Entry der KlassenstatusTab. initialisieren
         cl_clstab,
*         Entry 'Objekte von Klassen' initialisieren
         cl_objmemo.

*           Tab. der Kopfdaten zu Zwischenbaugruppen initialisieren
  REFRESH: hd_tab,
*           KlassenstatusTab. initialisieren
           cl_clstab,
*           Tab. der Objekte von Klassen initialisieren
           cl_objmemo.

  SORT matcat BY index ASCENDING.


*  pro STB-Eintrag
  LOOP AT stb.
*     Achtung: LOOP AT ... WHERE bzgl. HDNFO funktioniert hier nicht,
*              da die HDNFO-Saetze erst waehrend des LOOPs entstehen

*     SFP-Infosaetze (am Schluss) nicht mehr bearbeiten
*     CHECK STB-HDNFO IS INITIAL.                             "HGC154389
    IF NOT stb-hdnfo IS INITIAL.                            "HGC154389
      EXIT.                                                 "HGC154389
    ENDIF.                                                  "HGC154389

    PERFORM obj_ident.                                      "YHG121750

*     falls STB-Eintrag eine Klasse betrifft, Klassenkey in Statustab.
    PERFORM cl_clstab_maint.

*del  IF    STB-STUFE <> LKL_LSTST                            "YHG133681
*del     OR STB-MATNR <> LKL_LSTMN.                           "YHG133681

*     Key der SFP-Infosatzverweistab. zusammenstellen
*d    HD_TAB-STUFE = STB-STUFE.                               "HGH054648
*d    HD_TAB-VWEGX = STB-VWEGX.                               "HGH054648

*     SFP-Infosatzverweistab. lesen
*d    READ TABLE HD_TAB WITH KEY HD_TAB.                      "HGH054648
    READ TABLE hd_tab
      WITH KEY stufe = stb-stufe
               vwegx = stb-vwegx
      BINARY SEARCH
      TRANSPORTING NO FIELDS.

*     ?gibt es diesen Satz schon
*     nein
    IF sy-subrc <> 0.
*        dann in SFP-Infosatzverweistab. aufnehmen
*d       APPEND HD_TAB.                                       "HGH054648

      hd_tab-stufe = stb-stufe.                             "HGH054648
      hd_tab-vwegx = stb-vwegx.                             "HGH054648
      INSERT hd_tab                                         "HGH054648
        INTO hd_tab                                         "HGH054648
        INDEX sy-tabix.                                     "HGH054648

*        PosNr initialisieren
      CLEAR: stb-posnr.
*        SFP-InfosatzKz setzen
      stb-hdnfo = 'X'.
      stb-objty = otyp_mat.                                 "HGE246532
*        als SFP-Infosatz in die STB aufnehmen
      APPEND stb.
    ENDIF.
*del  ENDIF.                                                  "YHG133681
  ENDLOOP.

*  STB sortieren (Baukasten)
  SORT stb ASCENDING BY stufe
           index ASCENDING
*del        POSNR ASCENDING.                                  "HGC062735
           posnr ASCENDING                                  "HGC062735
           hdnfo DESCENDING.                                "HGC062735

*  ?Fuer Klassenpositionen alle Zuordnungen ausgeben
*  ja
  IF NOT pm_dspco IS INITIAL.
*     alle Zuordnungen aller Klassenpositionen besorgen
    PERFORM get_cla_allocs_all.
  ENDIF.
ENDFORM.                    "cs11_vorbereiten


*eject
*---------------------------------------------------------------------*
*        LISTE_DRUCKEN                                                *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM liste_drucken.
  PERFORM cs11.
ENDFORM.                    "liste_drucken


*eject
*---------------------------------------------------------------------*
*        LTEXT_HOLEN                                                  *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM ltext_holen.
  DATA: BEGIN OF txhdr.                                     "HGB057558
          INCLUDE STRUCTURE thead.                          "HGB057558
  DATA: END OF txhdr.                                       "HGB057558
*----------------------------------

*  TextKey-Feld initialisieren
  CLEAR: txt_key.
*  TextKey zusammenbauen
  WRITE sy-mandt  TO txt_key USING NO EDIT MASK.
  txt_kyln = STRLEN( txt_key ).
  WRITE stb-stlty TO txt_key+txt_kyln.
  txt_kyln = STRLEN( txt_key ).
  WRITE stb-stlnr TO txt_key+txt_kyln USING NO EDIT MASK.
  txt_kyln = STRLEN( txt_key ).
  WRITE stb-stlkn TO txt_key+txt_kyln.
  txt_kyln = STRLEN( txt_key ).
  WRITE stb-stpoz TO txt_key+txt_kyln.

*d bom_txid = mbm_txid.                           "HGA029649"note 411978
*d IF stb-stlty EQ typ_knd.                       "HGA029649"note 411978
*d   bom_txid = kbm_txid.                         "HGA029649"note 411978
*d ENDIF.                                         "HGA029649"note 411978

  bom_txid(1) = stb-stlty.                                 "note 411978
  bom_txid+1  = 'PO'.                                      "note 411978

*  Langtext einlesen
  CALL FUNCTION 'READ_TEXT'
    EXPORTING
      id        = bom_txid
      language  = stb-ltxsp
      name      = txt_key
      object    = bom_txobj
    IMPORTING                                               "HGB057558
      header    = txhdr                                     "HGB057558
    TABLES
*                                                           "HGA029649
      lines     = txt                                       "HGA029649
    EXCEPTIONS                                              "HGA029649
      not_found = 1.                                        "HGA029649

  IF sy-subrc = 0.                                          "HGA029649
    PERFORM create_txincl_cmd.                              "HGB057558

    CALL FUNCTION 'TEXT_INCLUDE_REPLACE'                    "HGB057558
       EXPORTING                                            "HGB057558
             header = txhdr                                 "HGB057558
       TABLES                                               "HGB057558
             lines =  txt.                                  "HGB057558
  ENDIF.                                                    "HGA029649
ENDFORM.                    "ltext_holen


*eject
*---------------------------------------------------------------------*
*        MENGN_01                                                     *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM mengn_01.
*  ?wurde die auszugebende Menge bereits angepasst
*  ja
  IF stb-menge <> stb-mngko.
*     Faktor der Anpassung ermitteln
    ups_faktor = stb-mngko / stb-menge .
*  nein, die anzuzeigende Menge ist gleich der Komponentenmenge
  ELSE.
*     dann ist der UnterposAnpassungsFaktor = 1
    ups_faktor = 1 .
  ENDIF.

*  ?Rohteil liegt vor
*  ja
  IF stb-roanz <> 0.
*     Faktor bzgl. ROANZ berechnen
    ups_faktor = ups_faktor * ( stb-menge / stb-roanz ) .
  ENDIF.
ENDFORM.                                                    "mengn_01


*eject
*---------------------------------------------------------------------*
*        MENGN_02                                                     *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM mengn_02.
*  ?muss ein UPosFaktor beruecksichtigt werden
*  ja
  IF ups_faktor <> 1 .
*     anzuzeigende UPosMenge anpassen
    anz_upmng = stpub-upmng * ups_faktor.
*  nein, Faktor ist 1
  ELSE.
*     anzuzeigende UposMenge aus UPos direkt ueberrnehmen
    anz_upmng = stpub-upmng.
  ENDIF.
ENDFORM.                                                    "mengn_02


*eject
*---------------------------------------------------------------------*
*        NEU_ANZEIGE                                                  *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM neu_anzeige.
*  Liste anzeigen
  PERFORM cs11.
*  Hidebereich loeschen
  PERFORM clr_hide_area.
ENDFORM.                    "neu_anzeige


*eject
*---------------------------------------------------------------------*
*        OBJ_IDENT                                                    *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM obj_ident.                                             "YHG121750
*  weder Mat noch Doc
  CHECK: stb-objty NE otyp_mat,
         stb-objty NE ootyp_mat,                            "HGB099459
         stb-objty NE otyp_doc,
         stb-objty NE otyp_ntm.

*  ?T418-WA schon ok
*  nein
  IF stb-postp NE t418-postp.
*     T418 einlesen
    PERFORM t418_lesen USING stb-postp.
  ENDIF.

*  ?MatNr-Eingabe bei diesem PosTyp moeglich
*   und keine Textposition
*  trifft zu
  IF     t418-matin NE '-'
     AND t418-txpos IS INITIAL.

*     aktuelles Objekt ist Material NLAG
    stb-objty = '1'.
*     PosKurztext in ObjKurztext uebernehmen.
    stb-ojtxp = stb-potx1.
    MODIFY stb.
  ELSE.
    IF stb-objty IS INITIAL.
      stb-objty = '2'.
      MODIFY stb.
    ENDIF.
  ENDIF.
ENDFORM.                    "obj_ident


*eject
*---------------------------------------------------------------------*
*        SEL_GRENZEN_01                                               *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM sel_grenzen_01.
*  ?TCS03 steht nicht auf LOWDatum
*  nein
  IF tcs03-lowdt IS INITIAL.
*     Tagesdatum als Vorschlagwert uebernehmen
    pm_datuv = syst-datum.
*  doch, LOWDatum gewuenscht
  ELSE.
*     ok, dann auch LOWDatum (01.01.1900) vorschlagen
    pm_datuv = min_grg.
  ENDIF.
ENDFORM.                    "sel_grenzen_01


*eject
*---------------------------------------------------------------------*
*        SEL_GRENZEN_02                                               *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM sel_grenzen_02.
*  ?Report wurde von woanders per Submit gestartet
*  nein
*del IF CSBOMEX-SUBMF IS INITIAL.                             "YHG133681
*  Stuecklistenverwendung aus der ParameterArea vorschlagen
  GET PARAMETER ID 'CSV' FIELD pm_stlan.
*  Stuecklistenanwendung aus der ParameterArea vorschlagen
  GET PARAMETER ID 'CSA' FIELD pm_capid.
*del ENDIF.                                                   "YHG133681
ENDFORM.                    "sel_grenzen_02


*eject
*---------------------------------------------------------------------*
*        SET_MARGIN                                                   *
*---------------------------------------------------------------------*
*        in Include RCSNN001 verlagert
*---------------------------------------------------------------------*


*eject
*---------------------------------------------------------------------*
*        SET_SCHALTER                                                 *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM set_schalter.
  CHECK csbomex-submf IS INITIAL.                           "HGA246532

*  ?USER-Parametervorbelegung sieht UnterPosAnz vor
*  ja
  IF NOT tcspr-upsaz IS INITIAL.
*     Kennzeichen 'UnterPos anzeigen' vorschlagen
    pm_upsaz = 'X'.
  ENDIF.

  IF NOT tcspr-ltext IS INITIAL.                            "HGA127128
    pm_ltext = 'X'.                                         "HGA127128
  ENDIF.                                                    "HGA127128

  IF NOT tcspr-dspco IS INITIAL.                            "HGA246532
    pm_dspco = 'X'.                                         "HGA246532
  ENDIF.                                                    "HGA246532

  IF NOT tcspr-valst IS INITIAL.                            "HGA246532
    pm_alvsa = 'X'.                                         "HGA246532
  ENDIF.                                                    "HGA246532
ENDFORM.                    "set_schalter


*eject
*---------------------------------------------------------------------*
*        STPU_LESEN                                                   *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM stpu_lesen.
*  Unterpositionen einlesen
  CALL FUNCTION 'GET_STPU'
    EXPORTING
      set             = 'X'
      all             = 'X'
    TABLES
      wa              = stpub
    EXCEPTIONS
      no_record_found = 4
      key_incomplete  = 16
      call_invalid    = 24.
ENDFORM.                    "stpu_lesen


*eject
*---------------------------------------------------------------------*
*        T418_LESEN                                                   *
*---------------------------------------------------------------------*
*        -->                                                          *
*                                                                     *
*        <-- T418-WA                                                  *
*                                                                     *
*---------------------------------------------------------------------*
FORM t418_lesen USING                                       "YHG121750
   lkl_postp LIKE stpo-postp.                               "YHG141209
*  T418-WA initialisieren
  CLEAR:
     t418.

*  Key angeben
  t418-postp = lkl_postp.
*  PosTypDefinition lesen
  READ TABLE t418.
ENDFORM.                                                    "t418_lesen


*eject
*---------------------------------------------------------------------*
*        TCS03_LESEN                                                  *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM tcs03_lesen.
*  globale StlSteuerungsdaten einlesen
  tcs03-agb29 = '29'.
  READ TABLE tcs03.
ENDFORM.                    "tcs03_lesen


*eject
*---------------------------------------------------------------------*
*        TCSPR_LESEN                                                  *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM tcspr_lesen.
*  globale USER-spez. StlSteuerungsdaten einlesen
  tcspr-csusr = sy-uname.
  READ TABLE tcspr.

  IF sy-subrc <> 0.                                         "HGG099459
    tcspr-csusr = 'DUMMY'.                                  "HGG099459
    READ TABLE tcspr.                                       "HGG099459
  ENDIF.                                                    "HGG099459
ENDFORM.                    "tcspr_lesen


*eject
*---------------------------------------------------------------------*
*        TOP_01_79                                                    *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM top_01_79.
*d CHECK sy-ucomm NE 'CSSL'.                      "YHG139715"note 351902
  CHECK sv_ucomm NE 'CSSL'.                                "note 351902
*  IF SY-UCOMM NE 'CSPR'.                                     "YHG133681
  PERFORM top_01_79_liste.
*  ELSE.                                                      "YHG133681
*     PERFORM TOP_01_79_DRUCK.                                "YHG133681
*  ENDIF.                                                     "YHG133681
ENDFORM.                                                    "top_01_79


*eject
*---------------------------------------------------------------------*
*        TOP_01_79_DRUCK                                              *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM top_01_79_druck.
* entfaellt
ENDFORM.                    "top_01_79_druck


*eject
*---------------------------------------------------------------------*
*        TOP_01_79_LISTE                                              *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
*  komplett ueberarbeitet                                     "YHG133681
FORM top_01_79_liste.
*  Zeilenzaehler initialisieren
  CLEAR: blclns_cnt.
*  SAV-WATAB-Entry initialisieren
  CLEAR: sav_watab.
*  SAV-WATAB leeren
  REFRESH: sav_watab.

*  die aktuellen WATab-Eintraege (var. Liste)
*del LOOP AT WATAB.                                           "YHG020009
*     ... nach SAV_WATAB ...
*del  SAV_WATAB = WATAB.                                      "YHG020009
*     ... sichern
*del  APPEND SAV_WATAB.                                       "YHG020009
*del ENDLOOP.                                                 "YHG020009
  sav_watab[] = watab[].                                    "YHG020009

*  ?EinstiegsStl ist MehrfachStl
*  ja
  IF NOT selpool-altst IS INITIAL.
*     fuehrende Nullen der AlternativenNr entfernen
    IF selpool-stlal(1) = '0'.
      selpool-stlal(1) = ' '.
    ENDIF.
*  nein, keine MehrfachStl
  ELSE.
*     AlternativenNr loeschen
    CLEAR: selpool-stlal.
  ENDIF.

*  Ausgabeformat festlegen
  FORMAT COLOR COL_BACKGROUND INTENSIFIED OFF.

*  ?Druck
*  ja
*d IF sy-ucomm EQ 'CSPR'.                                   "note 351902
  IF sv_ucomm EQ 'CSPR'.                                   "note 351902
*     Strich auf Zeile 2 mit Strichlinie aus AnzBlock ueberschreiben
*del  SKIP TO LINE 2.                                         "YHG139336
*del  SKIP TO LINE 1.                               "YHG139336"YHG137563
    SKIP TO LINE 2.                                         "YHG137563
  ENDIF.

*  WATAB initialisieren und komplett leeren
  CLEAR: watab. REFRESH: watab.
*  Uebergabestruktur (Typ CSTMAT) ...
*d watab-tname = 'CSTMAT'. watab-table = selpool .                   "uc
  watab-tname = 'CSTMAT'.                                           "uc
  ASSIGN watab-table TO <x_watab-table>  CASTING.                   "uc
  ASSIGN selpool    TO <x_cstmat_wa>     CASTING.                   "uc
  <x_watab-table> = <x_cstmat_wa> .                                 "uc
*  ... sichern
  APPEND watab.

*  WATAB initialisieren
  CLEAR: watab,                                             "YHG127645
         stb_add.                                           "YHG127645

  stb_add-sldtv = pm_datuv.                                 "YHG127645
  stb_add-pspnr = pm_pspnr.                                 "HGA046836
  stb_add-vbeln = pm_vbeln.                                 "HGC072185
  stb_add-vbpos = pm_vbpos.                                 "HGC072185
*  Uebergabestruktur (Typ STPOL_ADD). - wg TOKNZ
*d watab-tname = 'STPOL_ADD'. watab-table = stb_add .      "YHG127645"uc
  watab-tname = 'STPOL_ADD'.                                        "uc
  ASSIGN watab-table TO <x_watab-table>  CASTING.                   "uc
  ASSIGN stb_add     TO <x_stpol_add_wa> CASTING.                   "uc
  <x_watab-table> = <x_stpol_add_wa> .                              "uc
*  ... sichern
  APPEND watab.                                             "YHG127645

*  WATAB initialisieren
  CLEAR watab.

*  Listenkopf ausgeben
  PERFORM write_block
     USING 'LISTHDR           '
*           ausgegebene Zeilen zaehlen
           'x'
*           Hide nicht ausfuehren
           ' '.                                             "YHG123656

*  WATAB initialisieren und komplett leeren
  CLEAR: watab. REFRESH: watab.
*  Uebergabestruktur (Typ STPOX) ...
  watab-tname = 'STPOX'.
*  ... sichern
  APPEND watab.

*  WATAB initialisieren und komplett leeren
  CLEAR: watab.
*  Uebergabestruktur (Typ CSCMAT) ...
*d watab-tname = 'CSCMAT'. watab-table = matcat.                     "uc
  watab-tname = 'CSCMAT'.                                           "uc
  ASSIGN watab-table TO <x_watab-table>  CASTING.                   "uc
  ASSIGN matcat     TO <x_cscmat_wa>     CASTING.                   "uc
  <x_watab-table> = <x_cscmat_wa> .                                 "uc
*  ... sichern
  APPEND watab.

*  WATAB initialisieren
  CLEAR watab.
*  Uebergabestruktur (Typ STPOL_ADD) ...
  watab-tname = 'STPOL_ADD'.
*  ... sichern
  APPEND watab.

*  WATAB initialisieren
  CLEAR watab.

*  Ausgabe festlegen
  FORMAT COLOR COL_HEADING INTENSIFIED ON.
*  Listenueberschrift ausgeben
  PERFORM write_block
     USING 'LISTHDNG          '
*           ausgegebene Zeilen zaehlen
           'x'
*           Hide nicht ausfuehren
           ' '.                                             "YHG123656

*  WATab-Entry (var. Liste) initialisieren
  CLEAR: watab.
*  WATab (var. Liste) leeren
  REFRESH: watab.

*  gesicherte Saetze aus SAV_WATAB
*del LOOP AT SAV_WATAB.                                       "YHG020009
*     wieder nach WATAB ...
*del  WATAB = SAV_WATAB.                                      "YHG020009
*     ... uebernehmen
*del  APPEND WATAB.                                           "YHG020009
*del ENDLOOP.                                                 "YHG020009
  watab[] = sav_watab[].                                    "YHG020009

*  Anzahl Zeilen Listenkopf sichern
  nbr_hdrlns = blclns_cnt.
*  Reset Zeilenzaehler
  CLEAR: blclns_cnt.
ENDFORM.                    "top_01_79_liste


*eject
*---------------------------------------------------------------------*
*        UPOS_BEARBEITUNG                                             *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM upos_bearbeitung.
*  nur, wenn es ueberhaupt Unterpositionen gibt
  CHECK NOT stb-upskz IS INITIAL.

*  WA Unterposition initialisieren
  CLEAR: stpub.
*  Key der Unterposition(en) zusammenstellen
  stpub-stlty = stb-stlty.
  stpub-stlnr = stb-stlnr.
  stpub-stlkn = stb-stlkn.
  stpub-stpoz = stb-stpoz.

*  Unterposition(en) lesen
  PERFORM stpu_lesen.

*  ?Unterposition(en) gefunden
*  ja
  IF sy-subrc = 0 .
*     Faktor berechnen
    PERFORM mengn_01.

*     pro Unterposition
    LOOP AT stpub.
*        UPosMenge mit Faktor anpassen
      PERFORM mengn_02.

*        Unterposition anzeigen
      PERFORM anzeige_03_79.
    ENDLOOP.
  ENDIF.
ENDFORM.                    "upos_bearbeitung


*eject
*---------------------------------------------------------------------*
*        WRITE_BLOCK                                                  *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM write_block USING                                      "YHG133681
   lcl_blcnm TYPE c                                         "YHG141209
   lcl_lncnt TYPE c                                         "YHG141209
   lcl_hidef TYPE c.                                "YHG123656"YHG141209

  DATA: first_swt(1) TYPE c.
* ---------------------------------

*d IF sy-ucomm EQ 'CSPR'.                         "HGB020150"note 351902
  IF sv_ucomm EQ 'CSPR'.                                   "note 351902
    READ TABLE prrsv_tb                                     "HGB020150
      WITH KEY lcl_blcnm.                                   "HGB020150

    RESERVE prrsv_tb-maxln LINES.                           "HGB020150
  ENDIF.                                                    "HGB020150

*  Kennzeichen 'erste Zeile ausgeben' setzen
  first_swt = 'x'.

*  bis zum St. Nimmerleinstag
  DO.
*     Zeile ausgeben
    PERFORM write_line
*del     USING 'SAPCSLBLM         '                           "YHG137424
       USING list_id                                        "YHG137424
             act_profil
             lcl_blcnm
             first_swt
             ' '.

*     ?Ist die auszugebende Zeile leer (und sitzt BLANK-LINES OFF!!)
*     nein
    IF lnmpt_flg IS INITIAL.
*        ?sollen die ausgegebenen Zeilen (weiter-) gezaehlt werden
*        ja
      IF NOT lcl_lncnt IS INITIAL.
*           Zeilenzaehler um eins erhoehen
        blclns_cnt = blclns_cnt + 1 .
      ENDIF.

*        ?wird gerade gedruckt
*        nein
*d       IF sy-ucomm NE 'CSPR'.
      IF sv_ucomm NE 'CSPR'.                             "note 351902
*           gib die Rahmenstriche aus
        WRITE 1 sy-vline.
        WRITE AT siz_linpf sy-vline.

*           ... und - wenn gewuenscht -
        IF NOT lcl_hidef IS INITIAL.                        "YHG123656
*              ... versorge den HIDE-Bereich
          PERFORM hide_routine_01.
        ENDIF.                                              "YHG123656

        IF     lcl_blcnm EQ 'SFP_INFO          '            "HGB084505
           AND     mpos_line  IS INITIAL                    "HGB084505
           AND NOT first_swt  IS INITIAL                    "HGB084505
           AND NOT matpos_flg IS INITIAL                    "HGB084505
           AND matcat-matnr   EQ pm_mtnrv.                  "HGB084505

          mpos_page = syst-pagno.                           "HGB084505
          mpos_line = syst-linno - nbr_hdrlns + 1.          "HGB084505

          IF mpos_line < 1.                                 "HGB084505
            mpos_line = 1.                                  "HGB084505
          ENDIF.                                            "HGB084505
        ENDIF.                                              "HGB084505
      ELSE.                                                 "YHG140031
        IF sy-colno = 1.                                    "YHG140031
          SKIP.                                             "YHG140031
        ENDIF.                                              "YHG140031
      ENDIF.
    ENDIF.

*     ?sitzt EndOfBlock-Kennzeichen
*     ja
    IF NOT eoblc IS INITIAL.
*        ... dann Schleife beenden
      EXIT.
    ENDIF.

*     Kennzeichen 'erste Zeile ausgeben' zuruecknehmen
    CLEAR: first_swt.
  ENDDO.
ENDFORM.                    "write_block


*eject
*---------------------------------------------------------------------*
*        WRITE_LINE                                                   *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
FORM write_line USING                                       "YHG133681
   lcl_lstid LIKE klah-class                                "YHG141209
   lcl_profl LIKE klah-class                                "YHG141209
   lcl_blcnm TYPE c                                         "YHG141209
   lcl_first TYPE c                                         "YHG141209
   lcl_nline TYPE c.                                        "YHG141209

  DATA: val_shift LIKE sy-cucol.


* ---------------------------------
*  ?wenn nicht gedruckt wird, ...
*d IF sy-ucomm NE 'CSPR'.                                   "note 351902
  IF sv_ucomm NE 'CSPR'.                                   "note 351902
*     ... Blockausgabe um eine Stelle nach rechts verschieben
    val_shift = 1 .
*  sonst ...
  ELSE.
*     ... nicht
    CLEAR: val_shift.
  ENDIF.

*  neue Zeile
  NEW-LINE.

*  ?wird gerade gedruckt
*  nein
*d IF sy-ucomm NE 'CSPR'.                                   "note 351902
  IF sv_ucomm NE 'CSPR'.                                   "note 351902
*     Leerzeile in Profillaenge + 2 ausgeben
    WRITE AT 2(sav_prfsz) ecfld.
**  ja, es wird gedruckt
*   ELSE.
**     Hintergrundfarben etc. ausschalten
*      FORMAT RESET.
  ENDIF.

*  Zeile endgueltig ausgeben
  CALL FUNCTION 'CS_VLIST_BLOCK_PROCESSING'
    EXPORTING
      blcnm        = lcl_blcnm
      lstid        = lcl_lstid
      profl        = lcl_profl
      first        = lcl_first
      rshift       = val_shift
      newline      = lcl_nline
    IMPORTING
      eoblc        = eoblc
      lnmpt        = lnmpt_flg
    TABLES
      watab        = watab
    EXCEPTIONS
      call_invalid = 4.
ENDFORM.                    "write_line


*. Here begins ALV section ............................       "HGA246532
FORM alv_dsp_sel_dsp.
*...................................

  DATA:
    sel_fields_tb    TYPE slis_t_fieldcat_alv,
    wa_sel_fields_tb TYPE slis_fieldcat_alv.

  DATA:
    alvlo_sel TYPE slis_layout_alv.
*....................................

  PERFORM alv_dsp_sel_prep.

  PERFORM alv_evnt_tb_prep
    USING
      'B'
      alv_evnt_tb_pfxt.

  wa_sel_fields_tb-fieldname = 'TEXT'.
  wa_sel_fields_tb-outputlen = 30.
  wa_sel_fields_tb-col_pos   = 1.
  APPEND wa_sel_fields_tb TO sel_fields_tb.

  wa_sel_fields_tb-fieldname = 'WERT'.
  wa_sel_fields_tb-outputlen = 32.
  wa_sel_fields_tb-col_pos   = 2.
  APPEND wa_sel_fields_tb TO sel_fields_tb.

  WRITE text-050 TO alvlo_sel-window_titlebar.

  alvvr-handle = '2'.
  "note 877609
  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      i_callback_program      = report_name
      is_layout               = alvlo_sel
      i_save                  = ' '
      is_variant              = alvvr
          "note 877609
      it_fieldcat             = sel_fields_tb
      it_events               = alv_evnt_tb_pfxt
      i_screen_start_column   = 7
      i_screen_start_line     = 8
      i_screen_end_column     = 71
      i_screen_end_line       = 16
    IMPORTING
      e_exit_caused_by_caller = exit_by_caller
      es_exit_caused_by_user  = exit_by_user
    TABLES
      t_outtab                = dsp_sel
    EXCEPTIONS
      program_error           = 1
      OTHERS                  = 2.

  IF sy-subrc = 0.
    IF exit_by_caller = 'X'.
*     Forced Exit by calling program
*     <do_something>.
    ELSE.
*     User left list via F3, F12 or F15
      IF exit_by_user-back = 'X'.       "F3
*       <do_something>.
      ELSE.
        IF exit_by_user-exit = 'X'.     "F15
*         <do_something>.
        ELSE.
          IF exit_by_user-cancel = 'X'. "F12
*           <do_something>.
          ELSE.
*           should not occur!
*           <do_Abnormal_End>.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.
  ELSE.
*   Fatal error callin ALV
*   MESSAGE AXXX(XY) WITH ...
  ENDIF.
ENDFORM. "alv_dsp_sel_dsp


*&---------------------------------------------------------------------*
*&      Form  alv_dsp_sel_prep
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM alv_dsp_sel_prep.
*...................................

  CHECK dsp_sel[] IS INITIAL.

  READ TEXTPOOL sy-repid INTO txt_sel.

  CALL FUNCTION 'RS_REFRESH_FROM_SELECTOPTIONS'
    EXPORTING
      curr_report     = report_name
    TABLES
      selection_table = inp_sel
    EXCEPTIONS
      not_found       = 01
      no_report       = 02.

  LOOP AT inp_sel
    WHERE selname NE 'PM_HEMNG'
      AND selname NE 'PM_DSPCO'
      AND selname NE 'PM_DSPRF'
      AND selname NE 'PM_LTEXT'
      AND selname NE 'PM_PRPRF'
      AND selname NE 'PM_UPSAZ'.

    LOOP AT txt_sel
*d    WHERE id+1 EQ inp_sel-selname.                                 "uc
      WHERE key EQ inp_sel-selname.                                  "uc

*d    ASSIGN (txt_sel-id+1) TO <pm_name>.                            "uc
      ASSIGN (txt_sel-key) TO <pm_name>.                             "uc
      IF NOT <pm_name> IS INITIAL.
*d      dsp_sel-text = txt_sel-text+8.                               "uc
        dsp_sel-text = txt_sel-entry.                                "uc

        dsp_sel-wert = inp_sel-low.

        IF inp_sel-selname EQ 'PM_DATUV'.
          CLEAR:
            dsp_sel-wert.
          WRITE pm_datuv TO dsp_sel-wert.
        ENDIF.

        IF    inp_sel-selname EQ 'PM_EMENG'
          AND NOT pm_emeng IS INITIAL.

          CLEAR:
            dsp_sel-wert.
          WRITE pm_emeng TO dsp_sel-wert DECIMALS 3.

          WHILE dsp_sel-wert(1) EQ space.
            SHIFT dsp_sel-wert LEFT.
          ENDWHILE.
        ENDIF.

        APPEND dsp_sel.
      ENDIF.
    ENDLOOP.
  ENDLOOP.

  SORT dsp_sel BY text.

  CHECK NOT ecm_sl[] IS INITIAL.

  REFRESH:
    dsp_sel2.

  CLEAR:
    dsp_sel.
  dsp_sel-text = '_'.
  APPEND dsp_sel.

  dsp_sel-text = text-020.
  APPEND dsp_sel.

  LOOP AT ecm_sl INTO wa_ecm_sl.
    CHECK NOT wa_ecm_sl-value IS INITIAL.
    CHECK NOT wa_ecm_sl-fieldname EQ 'DATE_LO'.

    dsp_sel2-text = wa_ecm_sl-text.

    dsp_sel2-wert = wa_ecm_sl-value.
    APPEND dsp_sel2.
  ENDLOOP.

  APPEND LINES OF dsp_sel2 TO dsp_sel.
ENDFORM. "alv_dsp_sel_prep


*&---------------------------------------------------------------------*
*&      Form  alv_evnt_tb_prep
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->EVENT_SPEC text
*      -->EVENT_TB   text
*----------------------------------------------------------------------*
FORM alv_evnt_tb_prep
  USING
    event_spec TYPE c
    event_tb TYPE slis_t_event.
*..................................

  DATA:
    wa_event_tb TYPE slis_alv_event.
*..................................

  CHECK event_tb[] IS INITIAL.

  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
    EXPORTING
      i_list_type = 0
    IMPORTING
      et_events   = event_tb.

  CASE event_spec.
*   complete
    WHEN 'A'.
      READ TABLE event_tb
        WITH KEY name = slis_ev_top_of_page
        INTO wa_event_tb.

      IF sy-subrc = 0.
        wa_event_tb-form = 'ALV_TOP_OF_PAGE'.
        APPEND wa_event_tb TO event_tb.
      ENDIF.


      READ TABLE event_tb
        WITH KEY name = slis_ev_user_command
        INTO wa_event_tb.

      IF sy-subrc = 0.
        wa_event_tb-form = 'ALV_USER_COMMAND'.
        APPEND wa_event_tb TO event_tb.
      ENDIF.


      READ TABLE event_tb
        WITH KEY name = slis_ev_pf_status_set
        INTO wa_event_tb.

      IF sy-subrc = 0.
        wa_event_tb-form = 'ALV_PF_STATUS_SET_MAIN'.
        APPEND wa_event_tb TO event_tb.
      ENDIF.

*   PF EXIT only
    WHEN 'B'.
      READ TABLE event_tb
        WITH KEY name = slis_ev_pf_status_set
        INTO wa_event_tb.

      IF sy-subrc = 0.
        wa_event_tb-form = 'ALV_PF_STATUS_SET_EXIT'.
        APPEND wa_event_tb TO event_tb.
      ENDIF.
  ENDCASE.
ENDFORM. "alv_evnt_tb_prep


*&---------------------------------------------------------------------*
*&      Form  alv_pf_status_set_exit
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->RT_EXTAB   text
*----------------------------------------------------------------------*
FORM alv_pf_status_set_exit
  USING
    rt_extab TYPE slis_t_extab.

  SET PF-STATUS 'SNN1'
    EXCLUDING rt_extab.
ENDFORM. "alv_pf_status_set_exit


*&---------------------------------------------------------------------*
*&      Form  alv_pf_status_set_main
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->RT_EXTAB   text
*----------------------------------------------------------------------*
FORM alv_pf_status_set_main
  USING
    rt_extab TYPE slis_t_extab.
*.........................................

  DATA:
    wa_rt_extab LIKE rsmpe-func.
*.........................................
* ex sort
  wa_rt_extab = '&OUP'.
  APPEND wa_rt_extab TO rt_extab.
  wa_rt_extab = '&ODN'.
  APPEND wa_rt_extab TO rt_extab.

  SET PF-STATUS 'S111_ALV'
    EXCLUDING rt_extab.
ENDFORM. "alv_pf_status_set_main


*&---------------------------------------------------------------------*
*&      Form  alv_stb_prep
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM alv_stb_prep.
*..................................
  CLEAR:
    alv_stb,
    stb_orig,
    stb_add.

  IF stb-hdnfo IS INITIAL.
    stb_orig = stb.

    IF stb-mngko >= max_num.
      stb_add-ovfls = ueberl_kz.
    ELSE.
      IF stb-mngko <= min_num.
        stb_add-ovfls = ueberl_kz.
      ELSE.
        CLEAR: stb_add-ovfls.
      ENDIF.
    ENDIF.

    IF NOT stb-xtlnr IS INITIAL.
      stb_add-bomfl = b_flag.
    ENDIF.

    IF    NOT stb-knobj IS INITIAL
       OR NOT stb-class IS INITIAL
       OR NOT stb-kzclb IS INITIAL.

      stb_add-knofl = 'X'.
    ENDIF.
  ELSE.
    CHECK stb-stufe > 1.

    alv_stb-info = 'C30'.
    IF stb-ttidx <> matcat-index.
      READ TABLE matcat INDEX stb-ttidx.
    ENDIF.

    stb_orig-hdnfo = stb-hdnfo.
    stb_orig-stufe = stb-stufe - 1 .
    stb_orig-ojtxp = stb-ojtxb.

    IF NOT stb-altst IS INITIAL.
      stb_orig-stlal = stb-stlal.

      IF stb_orig-stlal(1) EQ '0'.
        stb_orig-stlal(1) = ' '.
      ENDIF.
    ENDIF.

    stb_orig-idnrk = matcat-matnr.
  ENDIF.

  CLEAR:
    stb_add-dobjt,
    stb_add-objic.

  CASE stb-objty.
    WHEN otyp_mat.
      WRITE: stb_orig-idnrk TO ecfld.
      stb_add-objic = '@A6@'.

    WHEN 'M'.
      WRITE: stb_orig-idnrk TO ecfld.
      stb_add-objic = '@A6@'.

    WHEN otyp_noo.
      WRITE: stb_orig-potx1 TO ecfld.
      stb_add-objic = '@0Q@'.

    WHEN otyp_doc.
      WRITE stb_orig-doknr TO ecfld.                        "note 489354

      IF ecfld CP '*# '. ENDIF.                             "note 489354
      sy-fdpos = sy-fdpos + 1.                              "note 489354

      CONCATENATE
*d      stb_orig-doknr                                      "note 489354
        stb_orig-dokar
        stb_orig-doktl
        stb_orig-dokvr
*d      INTO ecfld                                          "note 489354
        INTO ecfld+sy-fdpos                                 "note 489354
        SEPARATED BY space.

      stb_add-objic = '@AR@'.

    WHEN otyp_kla.
      CONCATENATE
        stb_orig-class
        stb_orig-klart
        INTO ecfld
        SEPARATED BY space.

      stb_add-objic = '@7C@'.

    WHEN otyp_ntm.
      WRITE: stb_orig-intrm TO ecfld.

    WHEN OTHERS.
  ENDCASE.

*d CONDENSE ecfld.                                          "note 515408
  stb_add-dobjt = ecfld(40).
  CLEAR: ecfld.

  WRITE stb_orig-stufe TO stb_add-dstuf NO-SIGN.

*d  MOVE-CORRESPONDING stb_orig TO alv_stb.                 "note 331962
  MOVE-CORRESPONDING stb_add TO alv_stb.
  MOVE-CORRESPONDING stb_orig TO alv_stb.                   "note 331962

  APPEND alv_stb.
ENDFORM. "alv_stb_prep


*&---------------------------------------------------------------------*
*&      Form  alv_top_of_page
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM alv_top_of_page.
*.....................................

  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = alv_top_tb.
ENDFORM. "alv_top_of_page


*&---------------------------------------------------------------------*
*&      Form  alv_top_tb_prep
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->TOP_TB     text
*----------------------------------------------------------------------*
FORM alv_top_tb_prep
  USING
    top_tb TYPE slis_t_listheader.
*......................................

  DATA:
    wa_top_tb TYPE slis_listheader.

  DATA:
    lkl_matnr LIKE mara-matnr.
  "note 363714
*......................................

* CLEAR wa_top_tb.
* wa_top_tb-typ  = 'H'.
* CONCATENATE
*   text-001
*   text-002
*   INTO wa_top_tb-info
*   SEPARATED BY space(1).
* APPEND wa_top_tb TO top_tb.

  CLEAR wa_top_tb.

  IF    NOT pm_vbeln IS INITIAL
    AND pm_pspnr IS INITIAL.

    wa_top_tb-typ  = 'S'.
    ecfld    = text-025.
    ecfld+13 = '/'.
    ecfld+14 = text-026.
    wa_top_tb-key  = ecfld(19).
    CONDENSE wa_top_tb-key.
    CLEAR: ecfld.

    CONCATENATE
      pm_vbeln
      pm_vbpos
      INTO wa_top_tb-info
      SEPARATED BY ' / '.

    APPEND wa_top_tb TO top_tb.
  ENDIF.

  IF    NOT pm_pspnr IS INITIAL
    AND pm_vbeln IS INITIAL.

    wa_top_tb-typ  = 'S'.
    ecfld = text-028.
    ecfld+13 = '/'.
    ecfld+14 = text-029.
    wa_top_tb-key  = ecfld(19).
    CONDENSE wa_top_tb-key NO-GAPS.
    CLEAR: ecfld.

    WRITE pm_pspnr TO wa_top_tb-info.
    wa_top_tb-info+25 = '/'.
    wa_top_tb-info+27 = pm_mtnrv.
    CONDENSE wa_top_tb-info.
    APPEND wa_top_tb TO top_tb.
  ENDIF.

  IF wa_top_tb IS INITIAL.
    wa_top_tb-typ  = 'S'.
    ecfld = text-010.
    wa_top_tb-key  = ecfld(11).
    CLEAR: ecfld.
*ENHANCEMENT-SECTION     RCS11001_L1 SPOTS ES_RCS11001.
    WRITE pm_mtnrv TO lkl_matnr.                            "note 363714
*d  wa_top_tb-info = pm_mtnrv.                              "note 363714
    wa_top_tb-info = lkl_matnr.                             "note 363714
*END-ENHANCEMENT-SECTION.
    APPEND wa_top_tb TO top_tb.
  ENDIF.

  CLEAR wa_top_tb.
  wa_top_tb-typ  = 'S'.
  ecfld    = text-005.
  ecfld+5  = '/'.
  ecfld+6  = text-006.
  ecfld+11 = '/'.
  ecfld+12 = text-014.
  wa_top_tb-key  = ecfld(17).
  CONDENSE wa_top_tb-key NO-GAPS.
  CLEAR: ecfld.

  CONCATENATE
    selpool-werks
    selpool-stlan
    selpool-stlal
    INTO wa_top_tb-info
    SEPARATED BY ' / '.
  APPEND wa_top_tb TO top_tb.

  CLEAR wa_top_tb.
  wa_top_tb-typ  = 'S'.
  wa_top_tb-key = text-017.
  CONDENSE wa_top_tb-key.
  wa_top_tb-info = selpool-maktx.
  APPEND wa_top_tb TO top_tb.

  CLEAR wa_top_tb.
  wa_top_tb-typ  = 'S'.
  ecfld = text-013.
  ecfld+13 = ' ('.
* ecfld+15 = selpool-bmein.                                 "NOTE_975832
  WRITE selpool-bmein TO ecfld+15(3).                       "NOTE_975832
  ecfld+18 = ')'.
  wa_top_tb-key  = ecfld(19).
  CLEAR: ecfld.

*d wa_top_tb-info = selpool-bmeng.                          "note 317957
*d write selpool-bmeng to wa_top_tb-info .        "note 317957"ci 042902
  WRITE selpool-bmeng TO wa_top_tb-info UNIT selpool-bmein. "ci 042902
  CONDENSE wa_top_tb-info.
  APPEND wa_top_tb TO top_tb.

* ^_NOTE_811372

  CLEAR wa_top_tb.
  wa_top_tb-typ = 'S'.
  ecfld = text-009.
  ecfld+11 = ' ('.
*ecfld+13 = selpool-emgme.                                  "NOTE_975832
  WRITE selpool-emgme TO ecfld+13(3).
  "NOTE_975832
  ecfld+16 = ')'.
  wa_top_tb-key  = ecfld(17).
  CLEAR: ecfld.
  WRITE selpool-emeng TO wa_top_tb-info UNIT selpool-bmein.
  CONDENSE wa_top_tb-info.
  APPEND wa_top_tb TO top_tb.

*v_NOTE_811372

  CLEAR wa_top_tb.
  wa_top_tb-typ  = 'S'.
* so it looks better
  APPEND wa_top_tb TO top_tb.
ENDFORM. "alv_top_tb_prep


*&---------------------------------------------------------------------*
*&      Form  alv_user_command
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->I_UCOMM    text
*      -->I_SELFIELD text
*----------------------------------------------------------------------*
FORM alv_user_command
  USING i_ucomm LIKE sy-ucomm
    i_selfield TYPE slis_selfield.
*.......................................

  CASE i_ucomm.
    WHEN 'ANMS'.                                            "HGA020150
      LEAVE TO TRANSACTION sy-tcode.                        "HGA020150

    WHEN 'CSAP' OR '&IC1'.
      SORT stb BY index.

      READ TABLE alv_stb INDEX i_selfield-tabindex.
      IF NOT alv_stb-index IS INITIAL.
        READ TABLE stb INDEX alv_stb-index.
        READ TABLE matcat INDEX stb-ttidx.
      ELSE.
        CLEAR:
           stb,
           matcat.
      ENDIF.

      PERFORM position_anzeigen.

    WHEN 'CSAO'.
      SORT stb BY index.

      READ TABLE alv_stb INDEX i_selfield-tabindex.
      IF NOT alv_stb-index IS INITIAL.
        READ TABLE stb INDEX alv_stb-index.
      ELSE.
        CLEAR:
           stb.
      ENDIF.

      PERFORM objekt_anzeigen.

    WHEN 'CSWU'.
      SORT stb BY index.

      READ TABLE alv_stb INDEX i_selfield-tabindex.
      IF NOT alv_stb-index IS INITIAL.
        READ TABLE stb INDEX alv_stb-index.
      ELSE.
        CLEAR:
           stb.
      ENDIF.

      PERFORM verwendung_anzeigen.

    WHEN 'CSSL'.
      PERFORM alv_dsp_sel_dsp.

  ENDCASE.
ENDFORM. "alv_user_command


*&---------------------------------------------------------------------*
*&      Form  cs11_alv
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM cs11_alv.
*...................................

  LOOP AT stb.
    stb-index = sy-tabix.
    MODIFY stb.

    PERFORM alv_stb_prep.
  ENDLOOP.

  PERFORM stb_fields_tb_prep.

  alvlo_stb-info_fieldname = 'INFO'.

  alvvr-handle = '1'.
  "note 877609
  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      i_callback_program      = report_name
      i_structure_name        = 'STPOX_ALV'
      is_layout               = alvlo_stb
      i_save                  = alvvr_sav_all
      is_variant              = alvvr
      it_events               = alv_evnt_tb_cmpl
      it_fieldcat             = stb_fields_tb
    IMPORTING
      e_exit_caused_by_caller = exit_by_caller
      es_exit_caused_by_user  = exit_by_user
    TABLES
      t_outtab                = alv_stb
    EXCEPTIONS
      program_error           = 1
      OTHERS                  = 2.

  IF sy-subrc = 0.
    IF exit_by_caller = 'X'.
*     Forced Exit by calling program
*     <do_something>.
    ELSE.
*     User left list via F3, F12 or F15
      IF exit_by_user-back = 'X'.       "F3
*       <do_something>.
      ELSE.
        IF exit_by_user-exit = 'X'.     "F15
*         <do_something>.
        ELSE.
          IF exit_by_user-cancel = 'X'. "F12
*           <do_something>.
          ELSE.
*           should not occur!
*           <do_Abnormal_End>.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.
  ELSE.
*   Fatal error callin ALV
*   MESSAGE AXXX(XY) WITH ...
  ENDIF.

  IF sy-subrc <> 0.
    MESSAGE s513 WITH 'E: '.
    EXIT.
  ENDIF.
ENDFORM.                                                    "cs13_alv


*&---------------------------------------------------------------------*
*&      Form  stb_fields_tb_prep
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM stb_fields_tb_prep.
*.....................................

*dCALL FUNCTION 'GET_FIELDTAB'                                "uc 070302
*d  EXPORTING                                                 "uc 070302
*d    langu    = sy-langu                                     "uc 070302
*d    tabname  = 'STPOX_ALV'                                  "uc 070302
*d    withtext = ' '                                          "uc 070302
*d    only     = 'T'                                          "uc 070302
*d  TABLES                                                    "uc 070302
*d    fieldtab = ftab                                         "uc 070302
*d  EXCEPTIONS                                                "uc 070302
*d    OTHERS   = 1.                                           "uc 070302

  CALL FUNCTION 'DDIF_FIELDINFO_GET'                        "uc 070302
    EXPORTING                                               "uc 070302
      langu                = sy-langu                       "uc 070302
      tabname              = 'STPOX_ALV'                    "uc 070302
*     UCLEN                = '01'                             "uc 070302
    TABLES                                                  "uc 070302
      dfies_tab            = ftab                           "uc 070302
    EXCEPTIONS                                              "uc 070302
      OTHERS               = 1.                             "uc 070302

  LOOP AT ftab.
    CLEAR: wa_stb_fields_tb.

    CASE ftab-fieldname.
      WHEN 'DSTUF'.
        wa_stb_fields_tb-fieldname = 'DSTUF'.
        wa_stb_fields_tb-col_pos   =  1.
        wa_stb_fields_tb-outputlen = 2 .
        wa_stb_fields_tb-just      = 'R' .
        wa_stb_fields_tb-fix_column = 'X' .
        APPEND wa_stb_fields_tb TO stb_fields_tb.

      WHEN 'POSNR'.
        wa_stb_fields_tb-fieldname = 'POSNR'.
        wa_stb_fields_tb-col_pos   =  2.
        wa_stb_fields_tb-fix_column =  'X' .
        wa_stb_fields_tb-outputlen = 4 .
        APPEND wa_stb_fields_tb TO stb_fields_tb.

      WHEN 'OBJIC'.
        wa_stb_fields_tb-fieldname = 'OBJIC'.
        wa_stb_fields_tb-col_pos   =  3.
        wa_stb_fields_tb-fix_column =  'X' .
        wa_stb_fields_tb-outputlen = 3 .
        wa_stb_fields_tb-icon       =  'X' .
        APPEND wa_stb_fields_tb TO stb_fields_tb.

      WHEN 'DOBJT'.
        wa_stb_fields_tb-fieldname = 'DOBJT'.
        wa_stb_fields_tb-col_pos   =  4.
        wa_stb_fields_tb-fix_column =  'X' .
        wa_stb_fields_tb-outputlen = 23 .
        APPEND wa_stb_fields_tb TO stb_fields_tb.

      WHEN 'OJTXP'.
        wa_stb_fields_tb-fieldname = 'OJTXP'.
        wa_stb_fields_tb-col_pos   =  5.
        wa_stb_fields_tb-outputlen = 24.
        APPEND wa_stb_fields_tb TO stb_fields_tb.

      WHEN 'OVFLS'.
        wa_stb_fields_tb-fieldname = 'OVFLS'.
        wa_stb_fields_tb-col_pos   = 6.
        wa_stb_fields_tb-outputlen = 3 .
        wa_stb_fields_tb-just      = 'R' .
        APPEND wa_stb_fields_tb TO stb_fields_tb.

      WHEN 'MNGKO'.
        wa_stb_fields_tb-fieldname = 'MNGKO'.
        wa_stb_fields_tb-col_pos   = 7.
        wa_stb_fields_tb-outputlen = 18.
        wa_stb_fields_tb-no_sum    = 'X'.
        wa_stb_fields_tb-no_zero   = 'X'.
        APPEND wa_stb_fields_tb TO stb_fields_tb.

      WHEN 'MEINS'.
        wa_stb_fields_tb-fieldname = 'MEINS'.
        wa_stb_fields_tb-col_pos   = 8.
        wa_stb_fields_tb-outputlen = 3 .
        APPEND wa_stb_fields_tb TO stb_fields_tb.

      WHEN 'BOMFL'.
        wa_stb_fields_tb-fieldname = 'BOMFL'.
        wa_stb_fields_tb-col_pos   = 9.
        wa_stb_fields_tb-just      = 'C' .
        wa_stb_fields_tb-checkbox  = 'X' .
        wa_stb_fields_tb-outputlen = 3 .
        APPEND wa_stb_fields_tb TO stb_fields_tb.

      WHEN OTHERS.
        wa_stb_fields_tb-fieldname = ftab-fieldname.
        wa_stb_fields_tb-no_out    = 'X'.
        wa_stb_fields_tb-no_sum    = 'X'.
        APPEND wa_stb_fields_tb TO stb_fields_tb.

    ENDCASE.
  ENDLOOP.
ENDFORM. "stb_fields_tb_prep
*. Here ends ALV section ..............................       "HGA246532



*eject
*---------------------------------------------------------------------*
*                                                                     *
*---------------------------------------------------------------------*
*        Input :                                                      *
*                                                                     *
*        Output:                                                      *
*                                                                     *
*---------------------------------------------------------------------*
