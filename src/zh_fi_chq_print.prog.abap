*&---------------------------------------------------------------------*
*& Report  Z_FI_CHQ_PRINT
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  z_fi_chq_print
       LINE-SIZE 132
       MESSAGE-ID f0
       NO STANDARD PAGE HEADING .

TABLES:

 bseg,                                " Accounting Document Segment
 reguh,                               " Settlement data from payment
 regup,                               " Processed items from payment
 bsec,
 rseg,
 bsik,
 adrc,
 bsak,
 t059z,
 with_item ,
 skat.
" Witholding tax info per W/tax

RANGES:

 tab_zahlwege   FOR  t042z-zlsch.     " Payment method

DATA:

 BEGIN OF gl OCCURS 0,
  hkont         LIKE bseg-hkont,      " General ledger account
  dmbtr         LIKE regup-dmbtr,     " Amount in local currency
 END OF gl,

 BEGIN OF gl1 OCCURS 0,
  dmbtr         LIKE regup-dmbtr,     " Amount in local currency
  qbshh         LIKE with_item-wt_qbshh,      " General ledger account
 END OF gl1,


 BEGIN OF gpa,
  laufd         LIKE reguh-laufd,     " Date on which the program
  laufi         LIKE reguh-laufi,     " Additional identification
 END OF gpa,


 BEGIN OF cheque OCCURS 0,
** Added by prasanna 12.02.04
  sno           TYPE i,
**  End
  laufd         LIKE reguh-laufd,     " Date on which the program
  laufi         LIKE reguh-laufi,     " Additional identification
  refdocno(16),
  refdate       LIKE bkpf-bldat,
  vblnr         LIKE reguh-vblnr,     " Document Number
  zaldt         LIKE reguh-zaldt,     " posting date of pay doc
  blart         LIKE regup-blart,     " Document type
  shkzg         LIKE regup-shkzg,     " Debit/credit indicator
  belnr         LIKE regup-belnr,     " Accounting document number
  budat         LIKE regup-budat,     " Posting Date in the Document
  rebzg	        LIKE regup-rebzg,     "Number of the Invoice the Transaction Belongs to
  pono          LIKE regup-belnr,
  dmbtr         LIKE reguh-rbetr,     " Amount in local currency
  tdsdocno      LIKE reguh-vblnr,     " Document Number
  qbshh         LIKE regup-qbshh,     " Withholding Tax Amount
  tds           LIKE  regup-qbshh,
  wct           LIKE regup-qbshh,
  cashdisc      LIKE regup-sknto,     " Cash discount amount
  w_adv         LIKE regup-dmbtr,     " Amount in local currency
  v_tds         LIKE  regup-qbshh,
   v_wct        LIKE  regup-qbshh,
  v_servtax     LIKE bseg-dmbtr,
  v_netamt      LIKE bseg-dmbtr,
  netamt        LIKE bseg-dmbtr,
  v_tot_netamt  LIKE bseg-dmbtr,
    v_tot_netamt1  LIKE bseg-dmbtr,
  v_chqamt      LIKE payr-rwbtr,
 END OF cheque,


 BEGIN OF f110id,
  progr(4)      TYPE c VALUE 'F110',  " Programmname
  laufd         LIKE reguv-laufd,     " Laufdatum
  laufi         LIKE reguv-laufi,     " Laufidentifikation
  objkt(4)      TYPE c  VALUE 'PARM', " gespeichertes  Objekt
 END OF f110id,


 BEGIN OF fkttab OCCURS 10,
  bugrp(2)      TYPE n,               " Gruppe
  zwels(10)     TYPE c,               " Zahlwege
  nedat         TYPE d,               " naechster Lauf
  wdate         TYPE d,               " Wechsel-Ausstellung
  wfael         TYPE d,               " Wechsel-Faelligkeit
  bukls(50)     TYPE c,               " Buchungskreise
  xwanf(1)      TYPE c,               " Wechselanforderg.
  xswec(1)      TYPE c,               " Scheck-Wechsel
  xweca(1)      TYPE c,               " Wechsel-Ausgang
  xwece(1)      TYPE c,               " Wechsel-Eingang
  xwesa(1)      TYPE c,               " Wechsel-Ausgang sof.
  xwese(1)      TYPE c,               " Wechsel-Eingang sof.
  xwfai(1)      TYPE c,               " Wechsel-Fael.-int.
  xwfaf(1)      TYPE c,               " Wechsel bei Faellig
  xpruf(1)      TYPE c,               " Pruefkennzeichen
  xpruw(1)      TYPE c,               " Pruefkennzeichen
 END OF fkttab.

DATA :

 wtab(72)                  OCCURS 100 WITH HEADER LINE,
 reguhead       LIKE reguh OCCURS 0   WITH HEADER LINE,
 regupitem      LIKE regup OCCURS 0   WITH HEADER LINE.
DATA : it_bseg LIKE bseg OCCURS 0 WITH HEADER LINE.

DATA : it_lfa1  LIKE lfa1 OCCURS 0 WITH HEADER LINE.

DATA :  v_awkey       TYPE bkpf-awkey,
        totv(13)      TYPE p DECIMALS 2,
        rem(2)        TYPE n,
        remn(2)       TYPE n,
        cnt           TYPE i,
        tds           LIKE regup-qbshh,
        wct           LIKE regup-qbshh,
*        stax          LIKE regup-qbshh,
        stax          LIKE bseg-dmbtr,
        v_sgtxt       LIKE bseg-sgtxt,
        sgtxt         LIKE bseg-sgtxt,
        zterm         LIKE bseg-zterm,
        v_zterm       LIKE bseg-zterm,
        text1         LIKE t052u-text1,
        v_text1       LIKE t052u-text1,
        v_dmbtr       LIKE bseg-dmbtr,
        chk(4)        TYPE n,
        chks(4)       TYPE n,
        chkno(4)      TYPE n,
        tot_ded(13)   TYPE p DECIMALS 2,   " get avdamt+tdsamt
        w_count       TYPE i,           " for checking On acc pymt open
                                   "             /( clear if > 1 )
        v_count       TYPE i,
        checks(3)     TYPE n,
        checkno       TYPE n,
        num(4)        TYPE n,
        net           LIKE regup-dmbtr,
*       spll(150)     TYPE c,
        spll(255)     TYPE c,
        spll1(50)     TYPE c,
        tot           LIKE regup-dmbtr,
        wordlen(4)    TYPE n,
        wordcnt(4)    TYPE n,
        totlen(4)     TYPE n,
        no(2)         TYPE n,
        v_gjahr       LIKE bseg-gjahr,
        v_gld         LIKE skat-txt50,
        words(200),
        word1(200),

        word6(200),
        word2(80),
        word5(80),
        sgt(50),
        sno          TYPE i,
        word(250),
        word4(250),
        totc(16),
        v_billamt TYPE bseg-dmbtr,
        totxa(16),
        totxt(16),
        figure1(16)                      VALUE '****************',
        v_wskto     TYPE      bseg-wskto,
        flag        TYPE i ,
        v_checf     TYPE payr-checf,
        v_witht     TYPE t059z-witht,
        v_wct_qbshh TYPE with_item-wt_qbshh,
        v_tds       TYPE bseg-dmbtr,
        v_wct       TYPE bseg-dmbtr,
        v_qbshh_wct TYPE with_item-wt_qbshh,
        v_servtax   TYPE bseg-dmbtr,
        v_servtax1   TYPE bseg-dmbtr,
        v_40        TYPE bseg-dmbtr,
        v_50        TYPE bseg-dmbtr,
        v_netamt    TYPE bseg-dmbtr,
        v_tot_netamt TYPE bseg-dmbtr,
         v_tot_netamt1 TYPE bseg-dmbtr,
        v_chqamt    TYPE payr-rwbtr,
        v_tot1_t    TYPE bseg-dmbtr,
        v_tot_invadv TYPE  lips-netwr.


DATA : i_t059z       TYPE TABLE OF t059z,
       w_t059z       LIKE LINE  OF i_t059z.

RANGES : r_witht     FOR  t059z-witht,
         r_stax      FOR  t059z-witht,
         r_tds       FOR  t059z-witht.

DATA:   spllx(255),
        spllx1(50),
        wordx(250),
        wordx1(250),
        wordx2(80).
DATA : tot_tds TYPE p DECIMALS 2.
DATA : tot_adv TYPE p DECIMALS 2.
DATA tot_billamnt  TYPE p DECIMALS 2.
sno = 1.
*break pmg-bp.

INCLUDE zfchq_incl1.

INCLUDE zfchq_incl2.

START-OF-SELECTION.

  PERFORM authority.

  hlp_temse = '----------'.            "Keine TemSe-Verwendung

  PERFORM vorbereitung.

  REFRESH tab_check.

  hlp_filler    = par_fill.
  flg_schecknum = 1.
  flg_pruefung  = 1.                   "Scheckinfo i.a. pr.fen
  "check check info (in general)
  IF sy-calld EQ space.                "fremder Enqueue nur wenn
    par_nenq = space.                  "Programm gerufen wurde
  ENDIF.                               "foreign enqueue only if called

  IF zw_xvorl EQ space AND par_zdru NE space. "Scheckdruck f.r Echtlauf
    "check print for a productive run
    IF par_rchk NE space.              "Restartfall

      flg_restart = 1.                 "restart mode


      SELECT * FROM payr
       WHERE zbukr EQ zw_zbukr-low
         AND hbkid EQ sel_hbki-low
         AND hktid EQ sel_hkti-low
         AND rzawe IN sel_zawe
         AND chect GE par_rchk
         AND checf EQ par_rchk.

        MOVE payr-rwbtr TO v_chqamt.

      ENDSELECT.

*      IF v_chqamt IS INITIAL.  "code added on 08.09.2012
*        SELECT * FROM reguh
*         WHERE zbukr EQ zw_zbukr-low
*           AND hbkid EQ sel_hbki-low
*           AND hktid EQ sel_hkti-low
*           AND rzawe IN sel_zawe.
*
*          MOVE reguh-rwbtr TO v_chqamt.
*
*        ENDSELECT.
*      ENDIF.

      CASE payr-voidr.

        WHEN 0.

          hlp_checf_restart = par_rchk.

        WHEN 1.                       "vollständiger Restart
          flg_restart = 2.            "complete restart

          CALL FUNCTION 'COMPARE_CHECK_NUMBERS'
            EXPORTING
              i_check1   = payr-checf
              i_check2   = payr-chect
            IMPORTING
              e_distance = par_anzp.

          ADD 1 TO par_anzp.

        WHEN 2.
          hlp_checf_restart = payr-checv.

      ENDCASE.

      tab_check-sign   = 'I'.
      tab_check-option = 'BT'.



      CALL FUNCTION 'GET_CHECK_INTERVAL'
        EXPORTING
          i_zbukr = zw_zbukr-low
          i_hbkid = sel_hbki-low
          i_hktid = sel_hkti-low
          i_check = par_rchk
        IMPORTING
          e_pcec  = pcec
        EXCEPTIONS
          OTHERS  = 4.

      pcec-checf = par_rchk.

      IF sy-subrc NE 0.

        CLEAR pcec-fstap.

        IF '9' GT 'Z'.
          pcec-chect = '9999999999999'.
        ELSE.
          pcec-chect = 'ZZZZZZZZZZZZZ'.
        ENDIF.

      ENDIF.

      DO.

        tab_check-low  = pcec-checf.
        tab_check-high = pcec-chect.

        APPEND tab_check.

        IF pcec-fstap IS INITIAL.
          EXIT.
        ENDIF.

        SELECT SINGLE * FROM pcec
                       WHERE zbukr EQ pcec-zbukr
                         AND hbkid EQ pcec-hbkid
                         AND hktid EQ pcec-hktid
                         AND stapl EQ pcec-fstap.

        IF sy-subrc NE 0.
          EXIT.
        ENDIF.

      ENDDO.

    ELSE.                              "neue Schecks

      IF sy-batch NE space.

        CALL FUNCTION 'LOT_CHECK'      "new checks
             EXPORTING
                  i_zbukr = zw_zbukr-low
                  i_hbkid = sel_hbki-low
                  i_hktid = sel_hkti-low
                  i_stapl = par_stap
             IMPORTING
                  e_stapl = par_stap
             EXCEPTIONS
                  OTHERS  = 4.

        IF sy-subrc NE 0.
          MESSAGE ID sy-msgid TYPE 'S' NUMBER sy-msgno WITH sy-msgv1.
          STOP.
        ENDIF.

      ENDIF.

      SELECT SINGLE * FROM pcec
                     WHERE zbukr EQ zw_zbukr-low
                       AND hbkid EQ sel_hbki-low
                       AND hktid EQ sel_hkti-low
                       AND stapl EQ par_stap.

      IF v_chqamt IS INITIAL.  "code added on 08.09.2012

        SELECT * FROM reguh
         WHERE zbukr EQ zw_zbukr-low
           AND hbkid EQ sel_hbki-low
           AND hktid EQ sel_hkti-low
           AND rzawe IN sel_zawe
            AND laufd EQ zw_laufd AND
                laufi EQ zw_laufi.

*          MOVE reguh-rwbtr TO v_chqamt.    "Commented On 08.01.2012
*          IF v_chqamt < 0.
*            v_chqamt = v_chqamt * -1.
*          ELSE.
*            v_chqamt = v_chqamt.
*          ENDIF.
        ENDSELECT.
      ENDIF.

    ENDIF.

    IMPORT flg_local FROM MEMORY ID 'MFCHKFN0'.

    IF sy-subrc EQ 0.                  "bei Transaktion 'Scheck neu
      flg_pruefung = 0.                "drucken' Pruefung ausschalten
    ENDIF.                             "no check when 'reprint check'

    IF par_neud NE space.                "neu drucken durchs Druckprogramm

      flg_neud = 1.                    "print program reprints checks

      IF par_laud IS INITIAL.
        par_laud = zw_laufd.
      ENDIF.

      IF par_laui IS INITIAL.
        par_laui = zw_laufi.
      ENDIF.

      tab_check-option = 'EQ'.
      tab_check-sign   = 'I'.
      tab_check-high   = space.

      SELECT * FROM payr
       WHERE zbukr EQ zw_zbukr-low
         AND hbkid EQ sel_hbki-low
         AND hktid EQ sel_hkti-low
         AND rzawe IN sel_zawe
         AND checf LE par_chkt
         AND chect GE par_chkf
         AND laufd EQ par_laud
         AND laufi EQ par_laui
         AND voidr EQ 0
         AND xbanc EQ space.

        tab_check-low = payr-checf.
        v_chqamt = payr-rwbtr.

        APPEND tab_check.

      ENDSELECT.

      SELECT SINGLE * FROM tvoid
                     WHERE voidr EQ par_void.

      INSERT *payr INTO daten.

    ENDIF.

  ELSE.                                "Vorschlagslauf oder nur Avise
    "proposal run or only advices
    pcec-mandt = sy-mandt.             "Testdaten erhalten Dummy-Scheck-
    pcec-zbukr = zw_zbukr-low.         "nummern, die nicht in PAYR abge-
    pcec-hbkid = sel_hbki-low.         "speichert werden
    pcec-hktid = sel_hkti-low.         "test checks get dummy check
    pcec-stapl = 1.                    "numbers, not stored in PAYR
    pcec-checf = 'TEST000000001'.
    pcec-chect = 'TEST999999999'.
    pcec-fstap = 0.
    pcec-checl = space.

  ENDIF.

* Since Commit work gives a dump within select records are populated
* into an internal table and then processed in a loop
  DATA lno LIKE reguh-lifnr.
  DATA vno LIKE reguh-vblnr.


GET reguh.
  MOVE reguh-rwbtr TO v_chqamt.
  IF v_chqamt < 0.
    v_chqamt = v_chqamt * -1.
  ELSE.
    v_chqamt = v_chqamt.
  ENDIF.
  MOVE-CORRESPONDING reguh TO reguhead.
  APPEND reguhead.
  CLEAR  reguhead.

GET regup.

  MOVE-CORRESPONDING regup TO regupitem.
  APPEND regupitem.
  CLEAR  regupitem.
  cnt = 1.


END-OF-SELECTION.

  DELETE regupitem WHERE gjahr EQ '0000' AND bschl EQ '  '
                     AND wrbtr EQ 0
                     AND dmbtr EQ 0.


*  DELETE regupitem WHERE umskz EQ 'F'.
*BREAK-POINT.
  SORT   regupitem BY bschl.

  DESCRIBE TABLE reguhead LINES v_count.

* for on account paymnt

  IF v_count EQ 1.
    DESCRIBE TABLE regupitem LINES w_count.
  ENDIF.


  READ TABLE regupitem  INDEX 1.
  IF sy-subrc = 0.
    SELECT SINGLE txt50 FROM  skat INTO v_gld WHERE saknr EQ regupitem-hkont AND
                                                   spras  EQ 'EN'.
  ENDIF.



  itcpo-tdnewid     = 'X'.             "create new spool dataset
  TYPES:BEGIN OF ty_item,
        sgtxt  TYPE skat-txt50,
        bldat TYPE bldat,
        belnr TYPE vblnr,
        budat TYPE budat,
       budat1 TYPE budat,
        dmbtr TYPE dmbtr,
    END OF ty_item.
  DATA:it_item TYPE TABLE OF ty_item,
       wa_item TYPE ty_item.


  LOOP AT reguhead.

*reguh , regup ,
    CLEAR : lfa1,bsec,lno,vno,chk,sno,net,sgtxt,v_gjahr,v_sgtxt,text1.
    CLEAR : tds,wct.
    sno = 1.

***    CALL FUNCTION 'OPEN_FORM'
***      EXPORTING
***        form    = 'ZFCHK_FORM'
***        OPTIONS = itcpo.

    chk = 0.

* Inorder not to make changes where reguh values are used
    MOVE-CORRESPONDING reguhead TO reguh.

    MOVE reguh-lifnr TO lno.
    MOVE reguh-vblnr TO vno.

    CALL FUNCTION 'BAPI_COMPANYCODE_GET_PERIOD'
      EXPORTING
        companycodeid = reguh-zbukr
        posting_date  = reguh-zaldt   "posting date
      IMPORTING
        fiscal_year   = v_gjahr.

*BREAK-POINT.
    SELECT SINGLE * FROM lfa1 WHERE lifnr = lno.
    SELECT SINGLE * FROM adrc WHERE addrnumber = lfa1-adrnr.
    SELECT SINGLE * FROM bsec WHERE bukrs = reguh-zbukr
                                AND belnr = vno
                                AND gjahr = v_gjahr.

    SELECT SINGLE * FROM bkpf WHERE bukrs = reguh-zbukr
                                AND belnr = vno
                                AND gjahr = v_gjahr.

    SELECT SINGLE sgtxt FROM bseg
                        INTO v_sgtxt
                       WHERE bukrs EQ reguh-zbukr
                         AND belnr EQ reguh-vblnr "rebzg
                         AND gjahr EQ v_gjahr
                         AND buzei EQ '001'.
    IF sy-subrc IS INITIAL.
      sgtxt = v_sgtxt.
    ENDIF.
*BREAK pmg-bp.
*   DATA: V_LINES TYPE i.
*   data: v_lines1 type i,
*           v_lines2 type string.
**   v_lines1 = bkpf-xblnr.
*
*   v_lines = strlen(  bkpf-xblnr ).
*     v_lines1 =  16 - v_lines.
*
*     do v_lines1 times.
*     CONCATENATE v_lines2 '' into v_lines2.
*     enddo.

***************
    DATA : v_formname(30).
    DATA :         vs_lifnr      LIKE bseg-lifnr.
    SELECT SINGLE  lifnr FROM bseg
                          INTO vs_lifnr
                         WHERE bukrs EQ reguh-zbukr
                           AND belnr EQ reguh-vblnr "rebzg
                           AND gjahr EQ v_gjahr
                           AND koart EQ 'K'.


*break pmg-bp.
** Hadd Comment
    IF vs_lifnr IS INITIAL.
      IF reguh-hbkid CA 'AX'.
        v_formname  =  'ZFCHK_FORM_A'.
      ELSE.
        v_formname  =  'ZFCHK_FORM_M'.
      ENDIF.
    ELSE.
* HAdd NEw Script attached for HDFC Bank
      IF reguh-hbkid CA 'AX'.
        v_formname  =  'ZFCHK_FORM_E'.
      ELSE.
        v_formname  =  'ZFCHK_FORM_S'.
      ENDIF.
    ENDIF.

** Temperory comment
*sel_hbki
*break pmg-abap02.
*Hadd for HDFC Bank Check Printing

*    IF sel_hbki-low+0(3) = 'HDF'.
**    IF payr-hbkid+1(2) = 'HD'. old code
*      v_formname  =  'ZFCHK_FORM_H'. " For HDFC Bank Only.
*    ELSE.
*      v_formname  =  'ZFCHK_FORM'.
**      v_formname  =  'ZSBI_CHECK'.
**break pmg-abap02.
*    ENDIF.

    CONDENSE v_formname.

    CALL FUNCTION 'OPEN_FORM'
      EXPORTING
        form    = v_formname
        options = itcpo.


* Does some authorization check
    PERFORM pruefung.

* Checks for the existence of the cheque
    PERFORM scheckinfo_pruefen.
*BREAK-POINT.
* Payment Details
    REFRESH gl.
    DATA : v_wt_qsshh TYPE with_item-wt_qsshh,
           v_wt_qbshh TYPE with_item-wt_qbshh,
           v_qbshh    LIKE with_item-wt_qbshh,
           v_qbshh1   LIKE with_item-wt_qbshh, "added on 31.07.2012 for WCT TDS
           v_invadv   LIKE with_item-wt_qbshh, "added on 31.07.2012 for INV/ADV AMOUNT
*           v_SERVTAX  LIKE with_item-wt_qbshh, "added on 31.07.2012 for SERVICE TAX
           v_totc     TYPE bseg-dmbtr.

    SELECT *
      FROM t059z
      INTO TABLE i_t059z
     WHERE land1  EQ 'IN'.

    REFRESH : r_witht[],
              r_tds[],
              r_stax[].

    LOOP AT i_t059z INTO w_t059z.
      IF w_t059z-qscod  EQ 'WCT'.
        r_witht-sign = 'I'.
        r_witht-option = 'EQ'.
        r_witht-low = w_t059z-witht.

        APPEND r_witht.
        CLEAR r_witht.

      ELSEIF w_t059z-qscod  EQ '500'.
        r_stax-sign = 'I'.
        r_stax-option = 'EQ'.
        r_stax-low = w_t059z-witht.

        APPEND r_stax.
        CLEAR r_stax.
      ELSE.
        r_tds-sign = 'I'.
        r_tds-option = 'EQ'.
        r_tds-low = w_t059z-witht.

        APPEND r_tds.
        CLEAR r_tds.
      ENDIF.
    ENDLOOP.
    break itbasis.

    LOOP AT regupitem WHERE vblnr EQ reguh-vblnr.
      SELECT SINGLE txt50 FROM  skat INTO v_gld WHERE saknr EQ regupitem-hkont AND
                                               spras  EQ 'EN'.
* added on 21.11.2014
      wa_item-sgtxt  = v_gld.
      wa_item-bldat = regupitem-bldat.
      wa_item-belnr = regupitem-vblnr.
      wa_item-budat = regupitem-budat.
      wa_item-dmbtr = regupitem-dmbtr.
      if REGUPITEM-SHKZG = 'S'.
        v_netamt = regupitem-dmbtr.
        v_netamt = v_netamt * -1.
        else.
      v_netamt = regupitem-dmbtr..
      endif.
      APPEND wa_item TO it_item.
      CLEAR wa_item.
*End of 21.11.2014
      IF    regupitem-gjahr IS INITIAL
        AND regupitem-bschl IS INITIAL
        AND regupitem-umskz IS INITIAL
        AND regupitem-dmbtr IS INITIAL.

        SELECT * FROM bsik
                WHERE lifnr = regupitem-lifnr
                 AND  umskz = 'A'
                 AND  belnr = regupitem-belnr.

          IF sy-subrc IS INITIAL.

            MOVE: bsik-belnr TO cheque-belnr,
                  bsik-xblnr TO cheque-refdocno,
                  bsik-bldat TO cheque-refdate,
                  bsik-budat TO cheque-budat.

            v_qbshh = bsik-qbshb * -1.

            IF regup-shkzg = 'S'.
              cheque-dmbtr =  bsik-dmbtr * -1 .
            ELSE.
              cheque-dmbtr =  bsik-dmbtr.
            ENDIF.
          ENDIF.
        ENDSELECT.

      ELSE.

        MOVE-CORRESPONDING regupitem TO regup.

        MOVE :regup-belnr TO cheque-belnr,
              regup-xblnr TO cheque-refdocno,
              regup-rebzg TO cheque-rebzg.

*        IF cheque-rebzg IS INITIAL.
*          cheque-rebzg = regup-belnr.
*        ENDIF.

        MOVE: regup-bldat TO cheque-refdate,
              regup-budat TO cheque-budat.

        SELECT * FROM with_item
                        WHERE bukrs  EQ regup-zbukr
                        AND belnr    EQ regup-belnr
                        AND gjahr    EQ regup-gjahr
                        AND buzei    EQ regup-buzei
                        AND wt_qsshh NE 0
                        AND witht    NOT LIKE 'P%' AND witht    NOT LIKE 'S%'.

*****          IF sy-subrc IS INITIAL.

*          IF TDS IS AVAILABLE FOR INVOICE NO OR ACCOUNTING DOCUMENT NO

*            IF with_item-wt_basman NE 'X'.
*            v_qbshh = v_qbshh + with_item-wt_qbshh . "COMMENTED ON 31 .7.2012
* Added and commented on 30.07.2012
******            IF with_item-witht EQ 'I1' .
******              MOVE with_item-wt_qbshh TO v_qbshh. "for TDS value  "added on 31 .7.2012
******
******              IF v_qbshh LT 0.
******                v_qbshh = v_qbshh * -1.
******                else. v_qbshh = v_qbshh.
******              ENDIF.
******
******            ENDIF.
******
******            IF with_item-witht EQ 'W1' .
******              MOVE  with_item-wt_qbshh TO v_qbshh1 . "for WCT TDS value  "added on 31 .7.2012
******
******              IF v_qbshh1 LT 0.
******                v_qbshh1 = v_qbshh1 * -1.
******                else. v_qbshh1 = v_qbshh1.
******              ENDIF.
******
******            ENDIF.
******
*******            ENDIF.
******          ENDIF.
* End of Added and commented on 30.07.2012
        ENDSELECT.

* Code added and commented on 1.8.2012

        SELECT  * FROM bseg

                        WHERE bukrs  EQ regup-zbukr
                        AND belnr    EQ regup-belnr
                        AND gjahr    EQ regup-gjahr.

          IF sy-subrc IS INITIAL.
*
*            IF bseg-ktosl EQ 'EGK'.  "FOR NET AMount   "commented on 07.09.2012
*              MOVE bseg-dmbtr TO v_netamt.
*              IF v_netamt LT 0.
*                v_netamt = v_netamt * -1.
*              ELSE.
*                v_netamt = v_netamt.
*              ENDIF.
*            ENDIF.

*          ENDIF.
*        ENDSELECT.

*****LOGIC TO GET NET AMOUNT IF THE TRANSACTION EGK IS NOT AVAILABLE
            IF v_netamt IS INITIAL.
*              SELECT single dmbtr FROM bseg
*                INTO v_netamt
              "commented on 28.07.2014
*              select single qsshb from bseg into v_netamt
*                WHERE bukrs  EQ regup-zbukr
*                  AND lifnr  EQ regup-lifnr
*                  AND belnr  EQ regup-belnr
*                  AND gjahr  EQ regup-gjahr
*                  and buzei  eq regup-buzei                  " added on 11.2.2013
*                  AND ( koart EQ  'K' OR koart EQ 'D' ) .
              "ended on28.07.2014
              "added on 28.07.2014
*              SELECT SINGLE dmbtr FROM bseg INTO v_tot1_t
*             WHERE bukrs  EQ regup-zbukr
*               AND lifnr  EQ regup-lifnr
*               AND belnr  EQ regup-belnr
*               AND gjahr  EQ regup-gjahr
*               AND buzei  EQ regup-buzei                  " added on 11.2.2013
*               AND ( koart EQ  'K' OR koart EQ 'D' ).
**                   and shkzg eq 'S'.   "added on 13.10.2014
*              DATA : netamt TYPE bseg-dmbtr.
*              netamt = v_tot1_t.
*              EXPORT netamt TO MEMORY ID 'AAA'.

*              ENDSELECT. " commented on 11.02.2013
*              IF v_netamt IS INITIAL.
**        SELECT single dmbtr FROM bseg
**                INTO v_netamt
**
*                SELECT SINGLE dmbtr FROM bseg INTO v_netamt
*                  WHERE bukrs  EQ regup-zbukr
*                    AND lifnr  EQ regup-lifnr
*                    AND belnr  EQ regup-belnr
*                    AND gjahr  EQ regup-gjahr
*                    AND buzei  EQ regup-buzei                  " added on 11.2.2013
*                    AND ( koart EQ  'K' OR koart EQ 'D' ).

*              ENDIF.
              IF regup-shkzg = 'S'.
                v_netamt = v_netamt * -1.
              ELSE.
                v_netamt = v_netamt.
              ENDIF.
            ENDIF.

*        IF bseg-ktosl EQ ' '.  "FOR INVOICE VALUE   "commented on 07.09.2012
*          MOVE bseg-dmbtr TO v_invadv.
*          IF v_invadv LT 0.
*            v_invadv = v_invadv * -1.
*          ELSE.
*            v_invadv = v_invadv.
*          ENDIF.
*        ENDIF.

            IF bseg-buzid EQ 'T'. "added on 15.10.2014
              IF bseg-bschl EQ 40.
*               commented on 15.10.2014
*            IF bseg-ktosl EQ 'VS7' OR bseg-ktosl EQ 'VS8' OR bseg-ktosl EQ 'VSE'
*              OR bseg-ktosl EQ 'JP5'. "FOR SERVICE TAX
**               commented end.
*              LOOP .
*                v_servtax = v_servtax + bseg-dmbtr. "for WCT TDS value  "added on 31 .7.2012
                v_40 = v_40 + bseg-dmbtr.
              ELSEIF bseg-bschl EQ 50.
*                v_servtax = v_servtax - bseg-dmbtr.
                v_50 = v_50 + bseg-dmbtr.
              ENDIF.
*              ENDLOOP.
*              IF v_servtax LT 0.
*                v_servtax = v_servtax * -1.
*              ELSE .
*                v_servtax = v_servtax.
*              ENDIF.
            ENDIF.

            IF bseg-ktosl EQ 'WIT'   AND
               bseg-qsskz IN r_witht.
              IF bseg-shkzg EQ 'S'.
                v_qbshh_wct = v_qbshh_wct - bseg-dmbtr.
              ELSE.
                v_qbshh_wct = v_qbshh_wct + bseg-dmbtr.
              ENDIF.
            ENDIF.

*            IF bseg-ktosl EQ 'WIT'   AND
*               bseg-qsskz IN r_stax.
*               v_servtax = v_servtax + bseg-dmbtr.
*            ENDIF.

            IF bseg-ktosl EQ 'WIT'   AND
               bseg-qsskz IN r_tds.
              IF bseg-shkzg EQ 'S'.
                v_tds = v_tds - bseg-dmbtr.
              ELSE.
                v_tds = v_tds + bseg-dmbtr.
              ENDIF.
            ENDIF.


**** LOGIC TO GET WCT VALUE
***            SELECT SINGLE witht FROM t059z
***                        INTO  v_witht
***                        WHERE land1  EQ 'IN'
***                        AND   qscod  EQ 'WCT'.
***
***            IF sy-subrc IS INITIAL.
***              SELECT SINGLE wt_qbshh FROM with_item
***                          INTO v_wct_qbshh
***                          WHERE bukrs  EQ regup-zbukr
***                          AND belnr    EQ regup-belnr
***                          AND gjahr    EQ regup-gjahr
***                          AND witht    EQ v_witht.
***
***              MOVE v_wct_qbshh TO v_qbshh_wct.
***              IF v_qbshh_wct LT 0.
***                v_qbshh_wct = v_qbshh_wct * -1.
***              ELSE.
***                v_qbshh_wct = v_qbshh_wct.
***              ENDIF.
***
**** LOGIC TO GET TDS VALUE
***              SELECT SINGLE dmbtr FROM bseg
***                            INTO v_tds
***                            WHERE bukrs  EQ regup-zbukr
***                            AND belnr    EQ regup-belnr
***                            AND gjahr    EQ regup-gjahr
***                            AND ktosl    EQ 'WIT'
***                            AND qsskz    NE v_witht.
****                            AND dmbtr    NE v_qbshh_wct.       "code commented on 08.09.2012
***
***              IF sy-subrc IS INITIAL.
****                  MOVE bseg-dmbtr TO v_tds.        "code commented on 08.09.2012
***                IF regup-shkzg = 'S'.
***                  v_tds = v_tds * -1.
***                ELSE.
***                  v_tds = v_tds.
***                ENDIF.
***              ENDIF.
***            ENDIF.
***
*****            IF bseg-ktosl EQ 'WIT' .        "for WCT TDS value
*****              MOVE  bseg-dmbtr TO v_qbshh1.
*****              IF v_qbshh1 LT 0.
*****                v_qbshh1 = v_qbshh1 * -1.
*****                else. v_qbshh1 = v_qbshh1.
*****              ENDIF.
*****            ENDIF.
* END OF Code added and commented on 1.8.2012
          ENDIF.
        ENDSELECT.
        v_servtax1 = v_servtax + v_40.
        v_servtax = v_servtax1 - v_50.
*        if v_servtax1 lt v_50.
*          v_servtax = v_servtax * -1.
*        endif.


        IF sy-subrc NE 0.
          IF regup-umskz <> 'A' OR  regup-belnr =  regup-vblnr.
            SELECT * FROM with_item
                            WHERE bukrs  EQ regup-zbukr
                            AND belnr    EQ regup-belnr
                            AND gjahr    EQ regup-gjahr
                            AND buzei    EQ regup-buzei
                            AND wt_qsshh NE 0
                            AND witht    LIKE 'P%'.

              IF sy-subrc IS INITIAL.

*---IF TDS IS AVAILABLE FOR INVOICE NO OR ACCOUNTING DOCUMENT NO
                IF regup-bschl <> 26.
*              IF with_item-wt_basman NE 'X'.
                  v_qbshh = v_qbshh + with_item-wt_qbshh.
                ENDIF.
              ENDIF.
            ENDSELECT.
          ENDIF.
        ENDIF.
        IF sy-subrc EQ 0.

*---IN CASH DISCOUNT FOR DISCOUNT ADDITION
          SELECT SINGLE wskto
                   FROM bseg
                   INTO v_wskto
                   WHERE bukrs = regup-bukrs
                   AND   belnr = regup-belnr
                   AND   gjahr = regup-gjahr
                   AND   augbl = regup-vblnr.
*---FOR  PARTIAL PAYMENT

          IF with_item-wt_withcd+0(1) = 'X' AND with_item-wt_qsshh > '0'.
            with_item-wt_qsshh  =  with_item-wt_qsshh * -1.
          ENDIF.
        ENDIF.

**--- For Residual Payments

        IF regup-shkzg = 'S'.
          cheque-dmbtr =  regup-dmbtr * -1 .
        ELSE.
          cheque-dmbtr =  regup-dmbtr.
        ENDIF.
      ENDIF.

      IF regup-dmbtr IS NOT INITIAL AND regup-umskz NE 'A'.
        cheque-dmbtr = cheque-dmbtr -  v_qbshh.
      ELSE.
        cheque-dmbtr = cheque-dmbtr.
      ENDIF.
      IF  regup-wskto IS NOT INITIAL.
        v_qbshh  =  v_qbshh - regup-wskto.
      ENDIF.

*break pmg-abap02.

*      IF v_servtax LT 0.
*        v_servtax = v_servtax * -1.
*      ELSE.
*        v_servtax = v_servtax.
*      ENDIF.

*    IF v_tds LT 0.
*      v_tds = v_tds * -1.
*    ELSE.
*      v_tds = v_tds.
*    ENDIF.
*
*    IF v_qbshh_wct LT 0.
*      v_qbshh_wct = v_qbshh_wct * -1.
*    ELSE.
*      v_qbshh_wct = v_qbshh_wct.
*    ENDIF.
*      cheque-qbshh = v_qbshh.

      cheque-v_chqamt = v_chqamt.    "added on 10.8.2012 for cheque amount
      cheque-v_netamt = v_netamt.    "added on 6.8.2012 for net amount
      cheque-wct      = v_qbshh_wct. "added on 31.7.2012
      cheque-tds      = v_tds.        "added on 1.8.2012 for inv/adv
*      cheque-dmbtr    = v_invadv.     "commented on 07.09.2012
      cheque-v_servtax = v_servtax.   "added on 1.8.2012 for SERVICE TAX
      gl-hkont        = bseg-hkont.
      gl-dmbtr        = cheque-dmbtr.

*    ADDED ON 08.08.2014
      DATA : wct1 TYPE bseg-dmbtr.
      DATA : lwct TYPE bseg-dmbtr.
      IMPORT wct1 TO wct1 FROM MEMORY ID 'WCT'.
      wct1 =   wct1 +  cheque-wct.
      EXPORT wct1 TO MEMORY ID 'WCT'.

*    ENDED ON 08.08.2014.
      COLLECT gl.
*      **added on 24032015
*16.04.2015
*      IF regupitem-blart = 'KZ'.
**        v_netamt =  v_tot1_t - ( v_tds + v_qbshh_wct ) .
*        v_tot_invadv = v_tot_invadv + v_netamt.
*      ELSE.
*              v_tot_invadv = v_tot_invadv + v_netamt.
*      ENDIF.
      "ADDED ON 14.8.2012

      IF regupitem-blart = 'KZ'.
        v_tot1_t = v_netamt - ( v_tds + v_qbshh_wct ) .
        IF regupitem-bschl = '50'.
          v_tot_invadv =  v_tot_invadv - v_netamt.
        ELSE.
          v_tot_invadv = v_tot_invadv + v_tot1_t.
        ENDIF.
*        added on 30.04.2015
      ELSEIF regupitem-blart = 'AB'.
        v_tot1_t = v_netamt - ( v_tds + v_qbshh_wct ) .
         v_tot_invadv = v_tot_invadv + v_netamt.
        IF regupitem-bschl = '27'.
          v_tot_invadv =  v_tot_invadv - v_netamt.
       endif.
*ended of 30.04.2015

      ELSE.
*   IF regupitem-bschl = '50'.
* V_TOT1_T = v_netamt - ( v_tds + v_qbshh_wct ) .
* v_tot_invadv = v_tot_invadv - v_NETAMT.
* else.
        v_tot1_t = v_netamt - ( v_tds + v_qbshh_wct ) .
        v_tot_invadv = v_tot_invadv + v_netamt.
        IF regupitem-bschl = '50'.
          v_tot_invadv = v_tot_invadv - v_netamt.
        ENDIF.
      ENDIF.
      v_tot_netamt1 = v_tot_netamt1 + v_netamt.
*      v_TDS_t = v_TDS_t + v_tds.
*       t_wct +

      APPEND cheque.
      CLEAR cheque.
      CLEAR : v_wt_qsshh,
              v_wt_qbshh,
              v_wskto, v_invadv, v_servtax,v_tds,v_qbshh_wct,v_tot1_t.

      CLEAR : v_qbshh, v_qbshh1, v_netamt.

      chk = chk + 1.

    ENDLOOP.
*       if  v_tot_invadv is not initial.
*CALL FUNCTION 'HR_IN_ROUND_AMT'
*  EXPORTING
*    amount        = V_TOT_INVADV
*    rndoff        = 100
*   RNDLMT        = 'N'
* IMPORTING
*   RETAMT        = v_tot_invadv
**   DLTAMT        =
*          .
**endif.

    DELETE cheque WHERE dmbtr IS INITIAL.

*--- Logic for incrementing checkno.
    SORT cheque BY belnr.
    checks = 1.

    IF chk > 18.

      chks   = chk - 18.
      num    = chks DIV 17.
      remn   = chks MOD 17.
      checks = checks + num.

      IF remn > 0.
        checks = checks + 1.
      ENDIF.

    ENDIF.

    IF par_zdru = 'X'.
      IF tab_t042z-xschk = 'X'.
        PERFORM updations.
      ENDIF.
    ENDIF.

*---while taking Reprint old Chq number is printed as PAYR table
*---gets updated with same vblnr, SO PCEC-CHECL INCLUED IN SELECT

    SELECT SINGLE * FROM payr
                   WHERE zbukr = reguh-zbukr
                     AND hbkid = reguh-hbkid
                     AND hktid = reguh-hktid
                     AND chect = pcec-checl
                     AND vblnr = reguh-vblnr
                     AND gjahr = sy-datum+0(4)
                     AND voidr = 0.
    IF flag NE 1.
      v_checf = payr-checf.
    ENDIF.

    CALL FUNCTION 'ZSPELL_AMOUNT'
      EXPORTING
        amount = reguh-rwbtr  "CHANGED FROM REGUH-RBETR
*amount = v_tot1_t
      IMPORTING
        words  = spll
        wort   = spll1
      EXCEPTIONS
        exceed = 1
        OTHERS = 2.

    word  = ' '.
    word2 = ' '.
    word  = spll.
    word2 = spll1.

    CONDENSE    word.
    CONDENSE    word2.

    CONCATENATE word ' AND PAISE ' word2 ' ONLY'
           INTO word1 SEPARATED
             BY space.

    CONDENSE word1.
    reguh-rbetr = -1 * reguh-rbetr.


    PERFORM set_text_value USING 'amount1' word1.
    PERFORM set_text_value USING 'amount2' word2.

    totv = reguh-rbetr.

    MOVE totv TO totc.

    SHIFT totc RIGHT DELETING TRAILING space.

*---FIGURE contains final amount

    OVERLAY totc WITH figure1 ONLY space.

    PERFORM set_text_value USING 'figure' totc.
    PERFORM set_text_value USING 'figure2' totv.
*********Added By siva********************************************

    CALL FUNCTION 'ZSPELL_AMOUNT'
      EXPORTING
        amount = totv  "CHANGED FROM REGUH-RBETR
*amount = v_tot1_t
      IMPORTING
        words  = spll
        wort   = spll1
      EXCEPTIONS
        exceed = 1
        OTHERS = 2.

    word4  = ' '.
    word5 = ' '.
    word4  = spll.
    word5 = spll1.

    CONDENSE    word4.
    CONDENSE    word5.

    CONCATENATE  'RUPEES' word4 ' AND PAISE ' word5 ' ONLY'
           INTO word6 SEPARATED
             BY space.


*******************************************************************
    LOOP AT cheque.

      CLEAR: totv,
             totc,
             regupitem,
             tot_ded.

      READ TABLE regupitem WITH KEY belnr = cheque-belnr.

*---Keeping track of no. of lines of invoice items
      no = no + 1.
      chkno = chkno + 1.
      IF regupitem-umskz = 'A'.

        IF w_count > 1 AND ( regupitem-bschl = '25' OR
                             regupitem-bschl = '29' ).
          tot = tot + cheque-dmbtr + cheque-qbshh .
        ELSE.
          tot = cheque-dmbtr - cheque-qbshh + cheque-cashdisc + cheque-w_adv.
        ENDIF.

* This is commented in Advance case
****** cheque-w_adv = cheque-dmbtr.

        cheque-w_adv = tot.
*       End
        cheque-dmbtr = 0.
        tot_adv = tot_adv + cheque-w_adv.
      ELSE.
        IF w_count > 1 AND ( regupitem-bschl = '25' OR
                             regupitem-bschl = '29' ).

          tot = tot + cheque-dmbtr + cheque-qbshh .
        ELSE.
          tot = cheque-dmbtr + cheque-qbshh + cheque-cashdisc + cheque-w_adv.
        ENDIF.
      ENDIF.

      DATA: v_date(2)  TYPE c,
            v_month(2) TYPE c,
            v_year(2)  TYPE c,
            v_final(8) TYPE c.

      v_date  = cheque-refdate+6(2).
      v_month = cheque-refdate+4(2).
      v_year  = cheque-refdate+2(2).

      CLEAR v_final.

      CONCATENATE v_date '.' v_month '.' v_year INTO v_final.

      PERFORM set_text_value USING 'TOT_ADV'      tot_adv.

      PERFORM set_text_value     USING 'ADV'       cheque-w_adv.
      PERFORM set_text_value     USING 'sapdocno'  cheque-belnr.
      PERFORM set_text_value     USING 'refdocno'  cheque-refdocno.
      PERFORM set_text_value     USING 'refdate'   v_final.
      PERFORM write_form_element USING 'CHEQUE'    'CHQSPELL'.

      totv = cheque-dmbtr.

      IF w_count > 1 AND ( regupitem-bschl = '25' OR
                           regupitem-bschl = '29' ).
        IF totv LT 0 .                         "Code commented by balakrishna
          totv = totv * -1.
        ENDIF.
        totc = totv.

        IF regupitem-blart = 'KZ' OR
           regupitem-blart = 'KG' .

          IF reguh-vblnr NE cheque-belnr.
            v_totc  =  -1   * totc.
            totc    =  v_totc.
            CLEAR v_totc.
          ENDIF.                              "Code comment ended by balakrishna

        ENDIF.
*---COMMENTED AND ADDED BY JSR ON 03.02.2009 SUGGESTED BY BULLIBABU
*---FOR SHOWING ADVICE IN CASE OF ADVANCE DOC

*        PERFORM set_text_value USING 'billamnt' totc.
        IF  regupitem-umskz = 'A'.
*       InAdvance case replaced tot with cheque-dmbtr
          PERFORM set_text_value USING 'billamnt' cheque-dmbtr.  "tot.
        ELSE.
          PERFORM set_text_value USING 'billamnt' totc.
        ENDIF.
*---END ADDED


        tot_ded = tot_ded + totv.    " Total Deductions

      ELSEIF w_count > 1 AND ( regupitem-bschl = '22' OR
                               regupitem-bschl = '23' OR
                               regupitem-bschl = '24' OR
*                               regupitem-bschl = '26' OR
                               regupitem-bschl = '27' OR
                               regupitem-bschl = '28').." or
*                               regupitem-bschl = '29')." add on 10-10-2013

        totc = totv.
        PERFORM set_text_value USING 'billamnt' totc.
      ELSEIF w_count > 1 AND  regupitem-bschl = '26' .
*break-point.
        totc = tot.
        PERFORM set_text_value USING 'billamnt' totc.

      ELSE.
        IF cheque-dmbtr < 0.

          IF regupitem-bschl EQ ''.
            totc = totv.
          ELSE.
            totv = totv * -1.
            totc = totv.
          ENDIF.
        ELSE.
          totc = totv."totv
        ENDIF.

* for partial pymt
* partial pymt cannot be given with auto pymt run prog f110
* so checking with count variables and posting key

        IF v_count EQ 1 AND regup-blart EQ 'KZ'.

*          SELECT SINGLE dmbtr FROM bseg
*                              INTO v_dmbtr
*                             WHERE bukrs EQ reguh-zbukr
*                               AND belnr EQ regup-rebzg
*                               AND gjahr EQ regup-rebzj
*                               AND buzei EQ regup-rebzz.
*
*          IF sy-subrc IS INITIAL.
*            totc = v_dmbtr.
*          ENDIF.


        ENDIF.
        IF regupitem-blart = 'KZ' OR
          regupitem-blart = 'KG' .

          IF reguh-vblnr NE cheque-belnr.

            v_totc  =  -1   * totc.
            totc    =  v_totc.
            CLEAR v_totc.
            MOVE totc TO totxa.
          ENDIF.
        ENDIF.

***--- to Get Value
*         IF regupitem-SHKZG EQ 'S'.
*           cheque-dmbtr = cheque-dmbtr * -1 .
*         ENDIF.

***--In Case Of RE Documents.

*        clear v_billamt.
        IF regupitem-blart = 'RE' OR regupitem-blart = 'KZ' OR regupitem-blart = 'KR'.
*          commented on 13.10.2014
          IF regupitem-skfbt IS NOT INITIAL AND regupitem-mwskz <> 'S1'.
            MOVE: regupitem-skfbt TO  cheque-dmbtr.
**          commented end
*          added on 13.10.2014
*          IF regupitem-wrbtr IS NOT INITIAL AND regupitem-mwskz <> 'S1'.
*            MOVE: regupitem-wrbtr TO  cheque-dmbtr.
*             ended on 13.10.2014
          ENDIF.
*          added on 14.10.2014
*          SELECT SINGLE wrbtr
*                        FROM bseg
*                        INTO v_billamt
*                        WHERE bukrs  EQ regup-zbukr
**                         AND lifnr  EQ regup-lifnr
*                        AND belnr  EQ cheque-belnr
*                        AND gjahr  EQ regup-gjahr
*                        AND ( ktosl EQ ' ' OR ktosl EQ 'WRX' ).
*            ended 14.10.2014
        ENDIF.

*commented 14.10.2014
*        PERFORM set_text_value USING 'billamnt' totc.

*        PERFORM set_text_value USING 'billamnt' cheque-dmbtr.
*commented end.
*                  added on 14.10.2014
*        PERFORM set_text_value USING 'billamnt' v_billamt.
*     *        ended on 14.10.2014
      ENDIF.

      tot_billamnt = tot_billamnt + totc.

      PERFORM set_text_value USING 'TOT_BILLAMNT' tot_billamnt.

      PERFORM set_text_value USING 'tdsdocno' cheque-tdsdocno.

      totv = cheque-qbshh.
      totc = totv.

      IF cheque-qbshh < 0.
      ENDIF.

      IF regupitem-blart = 'KZ' OR
         regupitem-blart = 'KG' .
        IF reguh-vblnr NE cheque-belnr.
          MOVE totc TO totxt.
        ENDIF.
      ENDIF.

      tot_ded = totv.
      tds     = cheque-tds.
*        tds = cheque-qbshh. "commented on 1.8.2012
      wct = cheque-wct.
      stax = cheque-v_servtax.      "added on 1.8.2012 for SERVICE TAX
      v_netamt = cheque-v_netamt.     "added on 6.8.2012 for Net amount
      v_chqamt = cheque-v_chqamt.     "added on 10.8.2012 for CHEQUE amount
*added on 10.11.2014
      IF regupitem-blart = 'KZ'.
        v_billamt = v_netamt.
      ELSE.
        v_billamt = tds + wct + v_netamt.
      ENDIF.
      PERFORM set_text_value USING 'billamnt' v_billamt.
*      ended on 10.11.2014
      PERFORM set_text_value USING 'tdsamnt' totc.
      tot_tds = tot_tds + tds.
      PERFORM set_text_value USING 'TOT_TDS' tot_tds.

      totv = cheque-cashdisc.
      totc = totv.

      IF cheque-cashdisc < 0.
      ENDIF.

      PERFORM set_text_value USING 'cashdisc' totc.

      totv = tot.

* Multiplied with minus if < 0
* If Payment on acct is selected in F-58 displaying - symbol
* is displaed at billamount,total
* if already on acct paid should not diaplay under net payable

      IF w_count > 1 AND ( regupitem-bschl = '21' OR
                           regupitem-bschl = '22' OR
                           regupitem-bschl = '23' OR
                           regupitem-bschl = '24' OR
                           regupitem-bschl = '25' OR
                           regupitem-bschl = '26' OR
                           regupitem-bschl = '27' OR
                           regupitem-bschl = '28' OR
                           regupitem-bschl = '29' ).

        IF regupitem-bschl = '25' .
          tot = tot.
          totv = totv .
        ENDIF.

        IF regupitem-bschl = '21'.
          tot = tot .
        ENDIF.


*---For special G/L postings
        IF regupitem-bschl   EQ '29'.
          IF     regupitem-umskz NE '9'
             AND regupitem-umskz NE '8'
             AND regupitem-umskz NE '7'.

            totv = totv.
          ENDIF.
        ENDIF.
        totc = totv.
        IF totc < 0.
        ENDIF.
      ELSE.

        IF totv < 0.
          IF regupitem-bschl EQ ' '.
            totc = totv.
          ELSE.
            totc = totv.
          ENDIF.
        ELSE.
          totc = totv.
        ENDIF.
      ENDIF.


*---IF TDS VALUE IS LESS THAN ZERO ...MULTIPLY WITH (-1) IN ORDER TO
*---PRINT THE TDS VALUE WITH OUT MINUS SIGN
*---IF tds < '0'.
*---tds  =  tds * -1.
*---ENDIF.

      PERFORM set_text_value USING 'TDS' tds.
      PERFORM set_text_value USING 'WCT' wct.


***** ADDED ON 4.8.2012.

      PERFORM set_text_value USING 'STAX' stax.
      PERFORM set_text_value USING 'V_NETAMT' v_netamt.
*                V_TOT_NETAMT = V_TOT_NETAMT + V_NETAMT.

      PERFORM set_text_value USING 'V_CHQAMT' v_chqamt.
      break itbasis.

*       v_tot1_t = v_netamt - ( tds + wct ) .    "commented on  ON 13.09.2013
*      v_tot1_t = ( v_netamt + wct ) - tds  . .    "ADDED ON 13.09.2013 "Commented on 28.07.2014

*      import v_tot1_t to v_tot1_t FROM MEMORY id 'ZCHECK'.
**added on 24032015
*      IF regupitem-blart = 'KZ'.
*        v_netamt =  v_tot1_t - ( tds + wct ) .
*        v_tot_invadv = v_tot_invadv + v_netamt.
*      ELSE.
*        v_tot_invadv = v_tot_invadv + v_netamt.
*      ENDIF.
*      "ADDED ON 14.8.2012


      PERFORM set_text_value USING 'V_TOT_INVADV' v_tot_invadv. "ADDED ON 14.8.2012

      DATA:  words1(255)         TYPE  c,
             wort(100)           TYPE c,
             wort1(100)          TYPE c,
*       wordx1(250)         TYPE c,
             v_chqamt_words(200) TYPE c,
             v_chqamt_words1(200) TYPE c.


      PERFORM set_text_value USING 'v_tot1_t' v_tot1_t.      "ADDED ON 14.8.2012

* ADDED ON 10 08 2012 TO PRINT THE AMOUNT IN CHEQUE
*         wordx2(200)    TYPE c.
*BREAK-POINT.
******--- Amount In Words FOR CHEQUE AMOUNT
      CALL FUNCTION 'ZSPELL_AMOUNT'
        EXPORTING
          amount = v_tot_invadv"v_chqamt
*         amount = v_tot1_t
        IMPORTING
          words  = words1
          wort   = wort1
        EXCEPTIONS
          exceed = 1
          OTHERS = 2.

      CONDENSE words1.
      CONDENSE wort1.

      CONCATENATE words1 ' RUPEES AND ' wort1 ' PAISE ONLY '
                    INTO v_chqamt_words SEPARATED   BY space.

***      CALL FUNCTION 'ZSPELL_AMOUNT'
***        EXPORTING
***          amount = v_tot1_t
***        IMPORTING
***          words  = words1
***          wort   = wort1
***        EXCEPTIONS
***          exceed = 1
***          OTHERS = 2.
***
***      CONDENSE words1.
***      CONDENSE wort1.
***
***      CONCATENATE words1 ' RUPEES AND ' wort1 ' PAISE ONLY '
***                    INTO v_chqamt_words SEPARATED   BY space.





*      CONDENSE v_chqamt_words.
*
*      PERFORM set_text_value USING 'V_CHQAMT_WORDS' v_chqamt_words.

      PERFORM set_text_value USING 'WORDS1' words1.
      PERFORM set_text_value USING 'WORT1' wort1.

****
****  IF wort1  NE 'ZERO'.
****
****    CONCATENATE words1 ' AND PAISE ' wort1 ' ONLY '
****              INTO wordx2 SEPARATED
****                BY space.
****  ELSE.
****
****    CONCATENATE words1  ' ONLY '
****             INTO wordx2 SEPARATED
****               BY space.
****
****  ENDIF.
****
****  CONDENSE wordx2.
****
*** CONDENSE words1.
***  CONDENSE wort1.
* END OF ADDED ON 10 08 2012 TO PRINT THE AMOUNT IN CHEQUE
*break pmg-abap02.

****END OF ADDITION ON 4.8.2012

      IF regupitem-blart = 'KZ' OR
         regupitem-blart = 'KG' .

      ENDIF.
      IF w_count > 1 AND ( regupitem-bschl = '22' OR
                           regupitem-bschl = '23' OR
                           regupitem-bschl = '24' OR
                           regupitem-bschl = '26' OR
                           regupitem-bschl = '27' OR
                           regupitem-bschl = '28' ).

        totc = totv .
      ENDIF.

      IF w_count > 1 AND (  regupitem-blart NE 'RE' AND regupitem-bschl = '21' ).
        totv = totxa + totxt .
        totc = totv.
        CLEAR: totxa,
               totxt.
      ENDIF.

      IF w_count > 1 AND (  regupitem-blart EQ 'RE' AND regupitem-bschl = '21' ).
        totv = totxa + totxt .
        totv = totc.
*---commented and added on 03.02.2009
*        totv = -1 * totv .
*---End added
        totc = totv.
        CLEAR: totxa,
               totxt.
      ENDIF.

*      PERFORM set_text_value USING 'tot1' totc.
*---COMMENTED AND ADDED BY JSR ON 03.02.2009 SUGGESTED BY BULLIBABU
*---FOR SHOWING ADVICE IN CASE OF ADVANCE DOC

*         PERFORM set_text_value USING 'tot1' totc.
      IF  regupitem-umskz = 'A'." and regupitem-bschl <> '29'.
        PERFORM set_text_value USING 'tot1' cheque-w_adv.
      ELSE.
        PERFORM set_text_value USING 'tot1' totc.
      ENDIF.
*---END ADDED

      PERFORM set_text_value USING 'cbudat' cheque-budat.
      PERFORM write_form_element USING 'DETAILS' 'MAIN'.

      net = net + totc.
      tot = 0.
* Only 18 invoices per page

      IF no = 21.

        totv = net.
        totc = totv.

        IF chkno <> chk.

          IF net < 0.
            SHIFT totc RIGHT CIRCULAR.
          ENDIF.

          PERFORM set_text_value     USING 'bal'     totc.
          PERFORM write_form_element USING 'BALANCE' 'MAIN'.
          PERFORM write_form_element USING 'PAGE'    'MAIN'.
*** Void the next check series ***
          PERFORM void.
          PERFORM write_form_element USING 'BALANCE' 'MAIN'.
          no = 1.
          checks = checks + 1.

        ENDIF.

      ENDIF.

    ENDLOOP.      " loop at cheque



**--->CHEQUE

    chkno = 0.
* added on 21.11.2014
    DATA:dmbtr TYPE bseg-dmbtr.

    LOOP AT it_item INTO wa_item.
*      read table bkpf ." into bkpf with TABLE KEY belnr = wa_item-belnr.

      v_gld       = wa_item-sgtxt.
      reguh-zaldt = bkpf-budat."wa_item-budat.
      bkpf-bldat  = wa_item-bldat.
      reguh-vblnr = wa_item-belnr.
      dmbtr = wa_item-dmbtr.
      PERFORM write_form_element USING 'HEADERX' 'MAIN'.
*      PERFORM write_form_element USING 'HEADERX1' 'MAIN'.

    ENDLOOP.
*ended of

    DO.

      IF no = 21.
        EXIT.
      ENDIF.

      no = no + 1.

      PERFORM write_form_element USING 'LINE' 'MAIN'.

    ENDDO.

    totv = net.

* Multiplied with minus if < 0
* If Payment on acct is selected in F-58 displaying - symbol
* is displayed at billamount,total

    IF net < 0.
      totv = totv * -1.
      totc = totv.
    ELSE.
      totc = totv.
    ENDIF.
*BREAK-POINT.
*********gkb
    CALL FUNCTION 'ZSPELL_AMOUNT'
      EXPORTING
*       amount = totc
        amount = v_tot1_t
      IMPORTING
        words  = spllx
        wort   = spllx1
      EXCEPTIONS
        exceed = 1
        OTHERS = 2.

    wordx  = ' '.
    wordx2 = ' '.
    wordx  = spllx.
    wordx2 = spllx1.

    CONDENSE    wordx.
    CONDENSE    wordx2.

    CONCATENATE wordx ' AND PAISE ' wordx2 ' ONLY'
           INTO wordx1 SEPARATED
             BY space.

    CONDENSE wordx1.

    PERFORM set_text_value USING 'wordx1' wordx1.
*********
    PERFORM set_text_value USING 'net' totc.

    PERFORM write_form_element USING 'TOTAL' 'TOTAL'.
    PERFORM write_form_element USING 'CHEQUE' 'CHQSPELL'.
*break pmg-abap02.

    PERFORM set_text_value USING 'sgtxt' sgtxt.
    PERFORM set_text_value USING 'text1' text1.

    PERFORM write_form_element USING 'WINDOW1' 'WINDOW1'.

    REFRESH cheque.

*    net = 0.
    no  = 0.

    IF tab_t042z-xschk = 'X' AND par_zdru = 'X'.

      IF reguh-hbkid = 'CITI'.

        PERFORM write_form_element USING 'CHEQUEC' 'MAIN'.
        PERFORM write_form_element USING 'COL_HEADC' 'MAIN'.
        PERFORM write_form_element USING 'CHEQUE' 'CHQSPELL'.
      ELSEIF reguh-hbkid = 'SBIAU'.
        PERFORM write_form_element USING 'CHEQUES' 'MAIN'.
        PERFORM write_form_element USING 'COL_HEAD' 'MAIN'.
      ELSE.
        f110id-laufd = reguv-laufd.
        f110id-laufi = reguv-laufi.

        IMPORT fkttab FROM DATABASE rfdt(fb) ID f110id.

        LOOP AT fkttab.

          IF NOT fkttab-nedat IS INITIAL.

            CALL FUNCTION 'TEXT_SYMBOL_SETVALUE'
              EXPORTING
                name   = 'nxt_post_dt'
                value  = fkttab-nedat
              EXCEPTIONS
                OTHERS = 1.
          ENDIF.

        ENDLOOP.

*        PERFORM write_form_element USING 'CHEQUE' 'CHQSPELL'.
        PERFORM write_form_element USING 'COL_HEAD' 'MAIN'.

      ENDIF.

    ELSE.

      PERFORM write_form_element USING 'ADVICE' 'MAIN'.
      PERFORM write_form_element USING 'COL_HEAD' 'MAIN'.

    ENDIF.

    no = 0.

    checks = 1.

    IF reguh-hbkid <> 'CITI'.
      PERFORM write_form_element USING 'LINE' 'MAIN'.
    ENDIF.

    IF tab_t042z-xschk <> 'X' OR par_zdru <> 'X'.
      PERFORM write_form_element USING 'LINE' 'MAIN'.
    ENDIF.

    LOOP AT gl.

      no = no + 1.
      rem = no MOD 2.

      IF rem = 0.

        PERFORM set_text_value USING 'actcode2' gl-hkont.
        totv = gl-dmbtr.
        totc = totv.

        PERFORM set_text_value USING 'actamnt2' totc.
        PERFORM write_form_element USING 'FOOT' 'MAIN'.

      ENDIF.

      PERFORM set_text_value USING 'actcode1' gl-hkont.
      totv = gl-dmbtr.
      totc = totv.
      PERFORM set_text_value USING 'actamnt1' totc.

    ENDLOOP.

    rem = no MOD 2.

    IF rem = 1.
      PERFORM set_text_value USING 'actamnt2' ''.
      PERFORM set_text_value USING 'actcode2' ''.
      PERFORM write_form_element USING 'FOOT' 'MAIN'.
    ENDIF.

    REFRESH gl.

*  Do updations for the cheque just printed in tables PAYR,PCEC
*  PERFORM UPDATIONS.

    checks = 0.

    CALL FUNCTION 'CLOSE_FORM'.

    CLEAR: itcpo-tdnewid.

  ENDLOOP.


*---------------------------------------------------------------------*
*       FORM AUTHORITY                                                *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*

FORM authority.

  AUTHORITY-CHECK OBJECT 'F_REGU_BUK'
          ID 'BUKRS' FIELD zw_zbukr-low
          ID 'FBTCH' FIELD '25'.

  IF sy-subrc NE 0.
    MESSAGE e060 WITH zw_zbukr-low.
  ENDIF.

  AUTHORITY-CHECK OBJECT 'F_REGU_KOA'
          ID 'KOART' FIELD 'K'
          ID 'FBTCH' FIELD '25'.

  IF sy-subrc NE 0.
    MESSAGE e062.
  ENDIF.

ENDFORM.                    "authority

*---------------------------------------------------------------------*
*       FORM INIT                                                     *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*

FORM init.

  LOOP AT tab_selfields.

    ASSIGN (tab_selfields-field) TO <selfield>.
    PERFORM text(sapdbpyf) USING tab_selfields-text <selfield>.

  ENDLOOP.

ENDFORM.                               "INIT

*---------------------------------------------------------------------*
*       FORM VOID                                                     *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*

FORM void.

  PERFORM write_form_element USING 'VOID' 'MAIN'.
  PERFORM write_form_element USING 'COL_HEAD' 'MAIN'.

ENDFORM.                    "void

* Check if cheque already printed

FORM scheckinfo_pruefen.

  CHECK:

    par_zdru NE space,                 "nur bei Scheckdruck
                                       "only if checks are to be printed
    zw_xvorl EQ space,                 "nur bei Echtlauf
                                       "only after production run
    flg_pruefung EQ 1.                 "nicht beim 'Schecks neu drucken'
  "not in transaction reprint check

* Check for existence of unvoided checks for the pmnt doc

  IF hlp_laufk NE 'P'.                 "FI-Beleg vorhanden?

    SELECT * FROM payr
     WHERE zbukr EQ reguh-zbukr
       AND vblnr EQ reguh-vblnr
       AND gjahr EQ regud-gjahr
       AND voidr EQ 0.

    ENDSELECT.

    sy-msgv1 = reguh-zbukr.
    sy-msgv2 = regud-gjahr.
    sy-msgv3 = reguh-vblnr.

  ELSE.                                "HR-Abrechnung vorhanden?

    SELECT * FROM payr
     WHERE pernr EQ reguh-pernr
       AND seqnr EQ reguh-seqnr
       AND btznr EQ reguh-btznr
       AND voidr EQ 0.

    ENDSELECT.

    sy-msgv1 = reguh-pernr.
    sy-msgv2 = reguh-seqnr.
    sy-msgv3 = reguh-btznr.

  ENDIF.

  IF flg_restart NE 0.

    IF NOT payr-chect IN tab_check.
      REJECT.
    ENDIF.

    IF sy-subrc NE 0.                  "Scheck nicht vorhanden

      IF sy-batch EQ space.            "check does not exist
        MESSAGE a564(fs) WITH sy-msgv1 sy-msgv2 sy-msgv3.
      ELSE.
        MESSAGE s564(fs) WITH sy-msgv1 sy-msgv2 sy-msgv3.
        MESSAGE s549(fs).
        flg_selektiert = 0.
        STOP.
      ENDIF.

    ENDIF.

  ELSEIF flg_neud EQ 1.                "soll Scheck neu gedruckt werden?

    IF NOT payr-chect IN tab_check.    "is this check to be reprinted?
      REJECT.
    ELSE.
       *payr = payr.
    ENDIF.

  ELSE.

    IF sy-subrc EQ 0.                  "Scheck bereits vorhanden

      IF sy-batch EQ space.            "check does exist
        MESSAGE a551(fs) WITH sy-msgv1 sy-msgv2 sy-msgv3.
      ELSE.
        MESSAGE s551(fs) WITH sy-msgv1 sy-msgv2 sy-msgv3.
        MESSAGE s549(fs).
        flg_selektiert = 0.
        STOP.
      ENDIF.

    ENDIF.

  ENDIF.

ENDFORM.                               "Scheckinfo pr.fen

*---------------------------------------------------------------------*
*       FORM PRUEFUNG                                                 *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
FORM pruefung.

* Nachlesen der Buchungskreisdaten / des Geschäftsjahres
* read company code data / business year

  ON CHANGE OF reguh-zbukr.

    SELECT SINGLE * FROM t001
                   WHERE bukrs EQ reguh-zbukr.

  ENDON.

  ON CHANGE OF reguh-zaldt OR t001-periv.

    CALL FUNCTION 'DATE_TO_PERIOD_CONVERT'
      EXPORTING
        i_date  = reguh-zaldt
        i_periv = t001-periv
      IMPORTING
        e_gjahr = regud-gjahr.

    xxx_reguh-zaldt = reguh-zaldt.

  ENDON.

* Berechtigungspr.fungen -----------------------------------------------
* authorization checks -------------------------------------------------

  IF hlp_laufk NA 'P*'.                   "Pr.fung f.r FI-Bestände

    AUTHORITY-CHECK OBJECT 'F_REGU_BUK'   "checks for FI-data
            ID 'BUKRS' FIELD reguh-zbukr
            ID 'FBTCH' FIELD hlp_fbtch.

    IF sy-subrc NE 0.

      err_auth-autob = 'F_REGU_BUK'.
      err_auth-field = 'BUKRS'.
      err_auth-value = reguh-zbukr.
      err_auth-actvt = hlp_fbtch.

      COLLECT err_auth.
      REJECT.

    ENDIF.

    IF reguh-lifnr    NE space AND
       flg_koart_auth EQ 1.

      err_auth-autob = 'F_REGU_KOA'.
      err_auth-field = 'KOART'.
      err_auth-value = 'K'.
      err_auth-actvt = hlp_fbtch.

      COLLECT err_auth.
      REJECT.

    ENDIF.

    IF reguh-kunnr    NE space AND
       flg_koart_auth EQ 2.

      err_auth-autob = 'F_REGU_KOA'.
      err_auth-field = 'KOART'.
      err_auth-value = 'D'.
      err_auth-actvt = hlp_fbtch.

      COLLECT err_auth.
      REJECT.

    ENDIF.

  ENDIF.

* Pr.fung, ob Report f.r diesen Zahlweg zugelassen ist -----------------
* check that report is valid for this payment method -------------------

  IF flg_avis EQ 0.                  "all reports except RFFOAVIS

    CLEAR tab_t042z.

    READ TABLE tab_t042z WITH KEY land1 = t001-land1
                                  zlsch = reguh-rzawe.
    IF sy-subrc NE 0.

      SELECT SINGLE * FROM t042z
                     WHERE land1 EQ t001-land1
                       AND zlsch EQ reguh-rzawe.

      IF sy-subrc NE 0.

        IF sy-batch EQ space.
          MESSAGE a350 WITH reguh-rzawe t001-land1.
        ELSE.
          MESSAGE s350 WITH reguh-rzawe t001-land1.
          MESSAGE s094.
          STOP.
        ENDIF.

      ENDIF.

      tab_t042z = t042z.

      IF tab_t042z-progn EQ sy-repid OR
         par_begl        EQ 'D'.    "no check for RFFODTA0 / RFFOEDI0
        tab_t042z-xsele = 'X'.
      ELSE.
        tab_t042z-xsele = space.
        err_t042z-land1 = tab_t042z-land1.
        err_t042z-zlsch = tab_t042z-zlsch.
        APPEND err_t042z.
      ENDIF.

      APPEND tab_t042z.
      SORT tab_t042z.

    ENDIF.

    IF tab_t042z-xsele EQ space.
      REJECT.
    ENDIF.

    t042z       = tab_t042z.
    regud-xeinz = tab_t042z-xeinz.
    hlp_xeuro   = tab_t042z-xeuro.
  ELSE.                                "RFFOAVIS only

    IF reguh-rzawe NE space OR
       reguh-avisg EQ 'V'.
      REJECT.
    ENDIF.

  ENDIF.

* Pr.fung, ob Beleg bereits gebucht ist --------------------------------
* check that payment document is updated -------------------------------


  IF par_belp          EQ 'X'  AND
     reguh-paygr+18(2) NE '$J' AND      "$J - restart of Japanese DME
     hlp_laufk         NE 'P'.          "not HR

    SELECT SINGLE * FROM bkpf
                   WHERE bukrs EQ reguh-zbukr
                     AND belnr EQ reguh-vblnr
                     AND gjahr EQ regud-gjahr.

    IF sy-subrc NE 0.
      MOVE-CORRESPONDING reguh TO err_nicht_verbucht.
      COLLECT err_nicht_verbucht.
      REJECT.
    ENDIF.

  ELSE.

    IF reguh-vblnr EQ space.
      REJECT.
    ENDIF.

  ENDIF.

* Pr.fung, ob Beleg mit EDI versendet werden soll
* check whether document should be handled via EDI

  IF zw_edisl EQ space AND reguh-edibn EQ 'X'.

    MOVE-CORRESPONDING reguh TO err_edi.
    APPEND err_edi.
    REJECT.

  ENDIF.

* Abweichender Zahlungsempfänger ---------------------------------------
* alternative payee ----------------------------------------------------

  regud-xabwz   = space.

  IF reguh-empfg(1)    EQ '>' AND      "abweichender Zahlungsempfänger
     reguh-empfg+11(2) NE '>F'.        "im Stamm, aber nicht Filiale
    regud-xabwz = 'X'.
  ENDIF.

  IF reguh-empfg(1)    NE '>' AND      "abweichender Zahlungsempfänger
     reguh-empfg       NE space.       "im Beleg, nicht CPD-Konto

    IF reguh-lifnr NE space.

      SELECT SINGLE * FROM lfa1
                     WHERE lifnr EQ reguh-lifnr.

      IF lfa1-xcpdk EQ space.
        regud-xabwz = 'X'.
      ENDIF.

    ELSE.

      SELECT SINGLE * FROM kna1
                     WHERE kunnr EQ reguh-kunnr.

      IF kna1-xcpdk EQ space.
        regud-xabwz = 'X'.
      ENDIF.

    ENDIF.

  ENDIF.

ENDFORM.                               "PRUEFUNG

*---------------------------------------------------------------------*
*       FORM VORBEREITUNG                                             *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*

FORM vorbereitung.

  hlp_laufk = zw_laufi+5(1).

* Probedruck vorbereiten
* prepare test print

  FIELD-SYMBOLS: <tabfeld>.

  DATA:
      up_tab        LIKE dfies-tabname,
      up_dfies      LIKE dfies OCCURS 0 WITH HEADER LINE,
      up_feld(20)   TYPE c,
      up_kreuz(132) TYPE c.

  IF par_anzp GT 0.

    CLEAR up_kreuz WITH 'X'.

    DO 5 TIMES.

      CASE sy-index.
        WHEN 1.
          up_tab  = 'FSABE'.
          up_feld = 'XXX_FSABE-'.
        WHEN 2.
          up_tab  = 'REGUD'.
          up_feld = 'XXX_REGUD-'.
        WHEN 3.
          up_tab  = 'REGUH'.
          up_feld = 'XXX_REGUH-'.
        WHEN 4.
          up_tab  = 'REGUP'.
          up_feld = 'XXX_REGUP-'.
        WHEN 5.
          up_tab  = 'SPELL'.
          up_feld = 'XXX_SPELL-'.
      ENDCASE.

      CALL FUNCTION 'DDIF_NAMETAB_GET'
        EXPORTING
          tabname   = up_tab
        TABLES
          dfies_tab = up_dfies
        EXCEPTIONS
          OTHERS    = 4.

      IF sy-subrc NE 0.
        REFRESH up_dfies.
      ENDIF.

      LOOP AT up_dfies.

        up_feld+10 = up_dfies-fieldname.

        ASSIGN (up_feld) TO <tabfeld>.

        CASE up_dfies-inttype.
          WHEN 'C'.
            <tabfeld> = up_kreuz.
          WHEN 'D'.
            <tabfeld> = '19000101'.
          WHEN OTHERS.
            CLEAR <tabfeld>.
        ENDCASE.

      ENDLOOP.

    ENDDO.

    CLEAR xxx_fsabe-salut.

  ENDIF.

* Vorbereitung f.r die Berechtigungspr.fung ----------------------------
* prepare authorization checks -----------------------------------------

  IF hlp_laufk NE '*'.

    IF hlp_laufk NE 'P'.               "Pr.fung f.r FI-Bestände

      IF zw_xvorl EQ space.            "checks for FI-data
        hlp_fbtch = 25.
      ELSE.
        hlp_fbtch = 15.
      ENDIF.

      AUTHORITY-CHECK OBJECT 'F_REGU_KOA'
        ID 'KOART' FIELD 'K'
        ID 'FBTCH' FIELD hlp_fbtch.

      IF sy-subrc NE 0.
        flg_koart_auth = 1.
      ENDIF.

      AUTHORITY-CHECK OBJECT 'F_REGU_KOA'
        ID 'KOART' FIELD 'D'
        ID 'FBTCH' FIELD hlp_fbtch.

      IF sy-subrc NE 0.
        ADD 2 TO flg_koart_auth.
      ENDIF.

      IF flg_koart_auth EQ 3.          "Keine Kontoarten-Berechtigung

        IF sy-batch EQ space.          "user has not account type
          MESSAGE a066 WITH hlp_fbtch. "authorization
        ELSE.
          MESSAGE s066 WITH hlp_fbtch.
          MESSAGE s094.
          STOP.
        ENDIF.

      ENDIF.
    ELSE.                              "Pr.fung f.r HR-Bestände

      AUTHORITY-CHECK OBJECT 'P_ABAP'  "checks for HR-data
        ID 'REPID' FIELD sy-repid
        ID 'COARS' FIELD '2'.

      IF sy-subrc NE 0.
        IF sy-batch EQ space.
          MESSAGE a189.
        ELSE.
          MESSAGE s189.
          MESSAGE s094.
          STOP.
        ENDIF.

      ENDIF.
    ENDIF.

  ENDIF.

* Variantennamen merken ------------------------------------------------
* store name of report variant -----------------------------------------

  IF par_vari EQ space.
    par_vari = sy-slset.
  ENDIF.

* Sofortdruckparameter setzen ------------------------------------------
* activate parameters for immediate printing ---------------------------

  IF par_sofo NE space.
    par_sofw = 'X'.
    par_sofz = 'X'.
    par_sofa = 'X'.
    par_sofb = 'X'.
  ENDIF.

* Vorbelegen von Feldern -----------------------------------------------
* fields with fix values -----------------------------------------------

  hlp_maxbetrag = 10000000000000.
  hlp_zeilen    = 0.

  CLEAR txt_uline1 WITH '_'.
  CLEAR txt_uline2 WITH '='.

* Länder mit separatem Bankcode ----------------------------------------
* Countries with separate bank-code ------------------------------------

  REFRESH tab_bankcode.

  tab_bankcode-high   = space.
  tab_bankcode-sign   = 'I'.
  tab_bankcode-option = 'EQ'.
  tab_bankcode-low    = 'A'.   APPEND tab_bankcode.  "Österreich
  tab_bankcode-low    = 'CH'.  APPEND tab_bankcode.  "Schweiz
  tab_bankcode-low    = 'CDN'. APPEND tab_bankcode.  "Kanada
  tab_bankcode-low    = 'D'.   APPEND tab_bankcode.  "Deutschland
  tab_bankcode-low    = 'GB'.  APPEND tab_bankcode.  "Großbritannien
  tab_bankcode-low    = 'FL'.  APPEND tab_bankcode.  "Liechtenstein
  tab_bankcode-low    = 'I'.   APPEND tab_bankcode.  "Italien
  tab_bankcode-low    = 'IRL'. APPEND tab_bankcode.  "Irland
  tab_bankcode-low    = 'IS'.  APPEND tab_bankcode.  "Island
  tab_bankcode-low    = 'USA'. APPEND tab_bankcode.         "USA

* Lesen allgemeiner Texte aus dem Textpool SAPDBPYF --------------------
* Read texts from textpool SAPDBPYF ------------------------------------
* Pr.fung, ob Lauf erfolgreich abgeschlossen ---------------------------
* check that payment run was completed successfully --------------------

  IF hlp_laufk NE '*'.                 "keine Pr.fung bei Online-Druck

    SELECT SINGLE * FROM reguv         "online print => no check
                   WHERE laufd EQ zw_laufd
                     AND laufi EQ zw_laufi.

    IF zw_xvorl EQ space.

      IF reguv-xecht NE 'X'.

        IF sy-batch EQ space.
          MESSAGE a098 WITH zw_laufd zw_laufi.
        ELSE.
          MESSAGE s098 WITH zw_laufd zw_laufi.
          MESSAGE s094.
          STOP.
        ENDIF.

      ENDIF.

    ELSE.

      IF reguv-xvore NE 'X'.

        IF sy-batch EQ space.
          MESSAGE a099 WITH zw_laufd zw_laufi.
        ELSE.
          MESSAGE s099 WITH zw_laufd zw_laufi.
          MESSAGE s094.
          STOP.
        ENDIF.
      ENDIF.
    ENDIF.

  ENDIF.

ENDFORM.                               "VORBEREITUNG

*** Scheckinfo_speichern in zficheck modified ***

FORM updations. "SCHECKINFO_SPEICHERN USING TYP.

  CHECK flg_restart EQ 0.              "nicht im Restartfall
  "not in restart mode

  DATA:
    up_checf LIKE payr-checf,          "Nummern der bedruckten Schecks
    up_chect LIKE payr-chect,          "numbers of printed checks
    up_checv LIKE payr-checv.

  SELECT SINGLE * FROM pcec
                 WHERE zbukr = zw_zbukr-low
                   AND hbkid = sel_hbki-low
                   AND hktid = sel_hkti-low
                   AND stapl = par_stap.

*** Check Range -HIGH should not be equal to the latest check no ***

  IF pcec-checl = pcec-chect.
    STOP.
  ENDIF.

* Nummern der bedruckten Schecks berechnen
* compute numbers of printed checks

  IF pcec-checl IS INITIAL.            "Start mit neuem Stapel
    pcec-checl = pcec-checf.          "start with a new lot
  ELSE.

    CALL FUNCTION 'ADD_N_TO_CHECK_NUMBER'
      EXPORTING
        i_pcec = pcec
        i_n    = 1
      IMPORTING
        e_pcec = pcec.
  ENDIF.

  IF zw_xvorl EQ space.                "Echtlauf (PAYR und PCEC updaten)
    "production run

*   Beim ersten Durchlauf Zahlwege ermitteln, die Schecks erzeugen
*   first time: find out payment methods, which produce checks

    IF tab_zahlwege IS INITIAL.

      CALL FUNCTION 'GET_CHECK_PAYMENT_METHODS'
        EXPORTING
          i_land1 = t001-land1
        TABLES
          t_rzawe = tab_zahlwege.

    ENDIF.

*   Pr.fen, ob Eintrag bereits in PAYR vorhanden ist
*   test that entry does not already exist in PAYR

    SELECT * FROM payr
            WHERE zbukr EQ pcec-zbukr
              AND hbkid EQ pcec-hbkid
              AND hktid EQ pcec-hktid
              AND rzawe IN tab_zahlwege
              AND chect EQ up_chect.

    ENDSELECT.

    IF sy-subrc EQ 0.                  "Schecknummer bereits vorhanden

      IF sy-batch EQ space.            "check number already exists
        MESSAGE a552(fs)
          WITH pcec-zbukr pcec-hbkid pcec-hktid up_chect.
      ELSE.
        MESSAGE s552(fs)
          WITH pcec-zbukr pcec-hbkid pcec-hktid up_chect.
        MESSAGE s549(fs).
        STOP.
      ENDIF.

    ENDIF.

*   PAYR f.llen und Scheckinfo abspeichern
*   fill PAYR and store check information

    CLEAR payr.

    payr-mandt = sy-mandt.
    payr-zbukr = pcec-zbukr.
    payr-hbkid = pcec-hbkid.
    payr-hktid = pcec-hktid.
    payr-rzawe = reguh-rzawe.
    payr-laufd = zw_laufd.
    payr-laufi = zw_laufi.
    payr-pridt = sy-datlo.
    payr-priti = sy-timlo.
    payr-prius = sy-uname.

    MOVE-CORRESPONDING reguh TO payr.

    IF hlp_laufk EQ 'P'.
      payr-vblnr = space.
      payr-kunnr = space.
      payr-lifnr = space.
    ENDIF.

    payr-strgb = reguh-srtgb.
    payr-gjahr = regud-gjahr.
    payr-rwbtr = - payr-rwbtr.
    payr-rwskt = - payr-rwskt.
    payr-checf = pcec-checl.
    payr-chect = pcec-checl.
    payr-pridt = sy-datlo.
    payr-priti = sy-timlo.
    payr-prius = sy-uname.
    tab_uebergreifend-zbukr = reguh-zbukr.
    tab_uebergreifend-vblnr = reguh-vblnr.

    READ TABLE tab_uebergreifend.

    IF sy-subrc EQ 0.
      payr-xbukr = 'X'.
    ELSE.
      payr-xbukr = space.
    ENDIF.

    IF flg_neud EQ 1.

      IF payr-checv NE space OR *payr-checv NE space.
        payr-checv = '*'.
      ENDIF.

    ENDIF.

*** Inserting Check in PAYR and updating PCEC ***

    INSERT payr.
    SHIFT pcec-checl LEFT DELETING LEADING space.
    UPDATE pcec.

* If no. of invoices run into pages the rest of the check series
* are voided with reason '2' in PAYR

    IF checks > 1.

      checkno = 0.

      DO.
        checkno = checkno + 1.

        IF checkno = checks.
          EXIT.
        ENDIF.

        SELECT SINGLE * FROM pcec
                       WHERE zbukr = zw_zbukr-low
                         AND hbkid = sel_hbki-low
                         AND hktid = sel_hkti-low
                         AND stapl = par_stap.

* If check-lot range-HIGH reached roll back all the checks

        IF pcec-checl = pcec-chect.
          ROLLBACK WORK.
          EXIT.
        ENDIF.

        CALL FUNCTION 'ADD_N_TO_CHECK_NUMBER'
          EXPORTING
            i_pcec = pcec
            i_n    = 1
          IMPORTING
            e_pcec = pcec.
        PERFORM ins_payr.

        SHIFT pcec-checl LEFT DELETING LEADING space.
        UPDATE pcec.
      ENDDO.

    ENDIF.

* When all checks for a given pmnt doc are posted Commit

    COMMIT WORK.

  ENDIF.

ENDFORM.                               "Scheckinfo speichern

* Insert void checks

FORM ins_payr.

  CLEAR payr.

  payr-mandt = sy-mandt.
  payr-zbukr = pcec-zbukr.
  payr-hbkid = pcec-hbkid.
  payr-hktid = pcec-hktid.
  payr-laufd = zw_laufd.
  payr-laufi = zw_laufi.
  payr-rzawe = reguh-rzawe.
  payr-pridt = sy-datlo.
  payr-priti = sy-timlo.
  payr-prius = sy-uname.
  payr-checf = pcec-checl.
  payr-chect = pcec-checl.
  payr-voidr = 2.

  INSERT payr.

  IF flag EQ 0.
    DATA: n1 TYPE i,
          n TYPE i.
    n = strlen( pcec-checl ).

    v_checf = pcec-checl - 1.
    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
      EXPORTING
        input  = v_checf
      IMPORTING
        output = v_checf.
    n1 = 13 - n.
    v_checf = v_checf+n1(n).
    flag = 1.
  ENDIF.


ENDFORM.                    "ins_payr
