*&---------------------------------------------------------------------*
*&  Include           ZFCHQ_INCL1
*&---------------------------------------------------------------------*

INCLUDE RFFORI0M.

DATA : TEXTINFO1 LIKE PCEC-STAPI.

INITIALIZATION.

*----------------------------------------------------------------------*
*  parameters and select-options                                       *
*----------------------------------------------------------------------*
  BLOCK 1.

SELECT-OPTIONS:

    SEL_ZAWE FOR  REGUH-RZAWE,              "payment method
    SEL_UZAW FOR  REGUH-UZAWE,              "payment method supplement
    SEL_GSBR FOR  REGUH-SRTGB,              "business area
    SEL_HBKI FOR  REGUH-HBKID NO-EXTENSION NO INTERVALS, "house bank id
    SEL_HKTI FOR  REGUH-HKTID NO-EXTENSION NO INTERVALS. "account id

SELECTION-SCREEN:

 BEGIN OF LINE,
    COMMENT 01(30) TEXT-106 FOR FIELD PAR_STAP,
    POSITION POS_LOW.

  PARAMETERS:
    PAR_STAP LIKE RFPDO-FORDSTAP.           "check lot number

  SELECTION-SCREEN:
    COMMENT 40(15) TEXTINFO FOR FIELD PAR_STAP,
 END OF LINE.

  PARAMETERS:

    PAR_RCHK LIKE RFPDO-FORDRCHK.           "Restart from

  SELECT-OPTIONS:

    SEL_WAER FOR  REGUH-WAERS,              "currency
    SEL_VBLN FOR  REGUH-VBLNR.              "payment document number

  SELECTION-SCREEN END OF BLOCK 1.

  BLOCK 2.

  AUSWAHL: ZDRU Z, AVIS A, BEGL B.

 SELECTION-SCREEN END OF BLOCK 2.

  BLOCK 3.

  PARAMETERS:

    PAR_ZFOR LIKE RFPDO1-FORDZFOR,          "different form
    PAR_FILL LIKE RFPDO2-FORDFILL,          "filler for spell_amount
    PAR_ANZP LIKE RFPDO-FORDANZP,           "number of test prints
    PAR_MAXP LIKE RFPDO-FORDMAXP,           "no of items in summary list
    PAR_BELP LIKE RFPDO-FORDBELP,           "payment doc. validation
    PAR_ESPR LIKE RFPDO-FORDESPR,           "texts in reciepient's lang.
    PAR_ISOC LIKE RFPDO-FORDISOC,           "currency in ISO code
    PAR_NOSU LIKE RFPDO2-FORDNOSU.          "no summary page

 SELECTION-SCREEN END OF BLOCK 3.

  SELECTION-SCREEN:

  BEGIN OF BLOCK 4 WITH FRAME TITLE TEXT-100,

 BEGIN OF LINE.
  PARAMETERS:
    PAR_NEUD AS CHECKBOX.
  SELECTION-SCREEN:
    COMMENT 03(70) TEXT-101 FOR FIELD PAR_NEUD,
 END OF LINE,

 BEGIN OF LINE,
    COMMENT 01(31) TEXTCHKF FOR FIELD PAR_CHKF,
    POSITION POS_LOW.
  PARAMETERS:
    PAR_CHKF LIKE PAYR-CHECF.
  SELECTION-SCREEN:
    COMMENT 52(05) TEXTCHKT FOR FIELD PAR_CHKT,
    POSITION POS_HIGH.
  PARAMETERS:
    PAR_CHKT LIKE PAYR-CHECT.
  SELECTION-SCREEN:
 END OF LINE,

 BEGIN OF LINE,
    COMMENT 01(30) TEXT-107 FOR FIELD PAR_VOID,
    POSITION POS_LOW.
  PARAMETERS:
    PAR_VOID LIKE PAYR-VOIDR.
  SELECTION-SCREEN:
    COMMENT 38(30) TEXTVOID FOR FIELD PAR_VOID,
 END OF LINE,

END OF BLOCK 4.

  PARAMETERS:

    PAR_LAUD LIKE REGUH-LAUFD     NO-DISPLAY,
    PAR_LAUI LIKE REGUH-LAUFI     NO-DISPLAY,
    PAR_XDTA LIKE RFPDO-FORDXDTA  NO-DISPLAY,
    PAR_PRIW LIKE RFPDO-FORDPRIW  NO-DISPLAY,
    PAR_SOFW LIKE RFPDO1-FORDSOFW NO-DISPLAY,
    PAR_DTYP LIKE RFPDO-FORDDTYP  NO-DISPLAY,
    PAR_UNIX LIKE RFPDO2-FORDNAMD NO-DISPLAY,
    PAR_NENQ(1)  TYPE C           NO-DISPLAY,
    PAR_VARI(12) TYPE C           NO-DISPLAY,
    PAR_SOFO(1)  TYPE C           NO-DISPLAY.


*----------------------------------------------------------------------*
*  Default values for parameters and select-options                    *
*----------------------------------------------------------------------*
  PERFORM INIT.

  PERFORM TEXT(SAPDBPYF) USING 102 TEXTZDRU.

  PERFORM TEXT(RFCHKL00) USING: TEXTCHKF 200, TEXTCHKT 201.

  SEL_ZAWE-LOW    = 'C'.
  SEL_ZAWE-OPTION = 'EQ'.
  SEL_ZAWE-SIGN   = 'I'.
  APPEND SEL_ZAWE.

  PAR_BELP = SPACE.
  PAR_ZDRU = 'X'.
  PAR_XDTA = SPACE.
  PAR_DTYP = SPACE.
  PAR_AVIS = SPACE.
  PAR_BEGL = 'X'.
  PAR_FILL = SPACE.
  PAR_ANZP = 2.
  PAR_ESPR = SPACE.
  PAR_ISOC = SPACE.
  PAR_MAXP = 9999.



*----------------------------------------------------------------------*
*  tables / fields / field-groups / at selection-screen                *
*----------------------------------------------------------------------*
INCLUDE RFFORI00.
*INCLUDE DBPYFSEL.
DESCRIBE TABLE ZW_ZBUKR LINES HLP_ZEILEN.

IF HLP_ZEILEN NE 1.                    "genau ein Buchungskreis

  SET CURSOR FIELD 'ZW_ZBUKR-LOW'.     "exactly one company code
  MESSAGE E543(FS).
ELSE.

  READ TABLE ZW_ZBUKR INDEX 1.

  IF ZW_ZBUKR-OPTION NE 'EQ' OR
     ZW_ZBUKR-SIGN   NE 'I'.

    SET CURSOR FIELD 'ZW_ZBUKR-LOW'.
    MESSAGE E543(FS).
  ENDIF.

ENDIF.
                                       "genau eine Hausbank
READ TABLE SEL_HBKI INDEX 1.           "exactly one house bank

IF SY-SUBRC        NE 0    OR
   SEL_HBKI-OPTION NE 'EQ' OR
   SEL_HBKI-SIGN   NE 'I'.

  SET CURSOR FIELD 'SEL_HBKI-LOW'.
  MESSAGE E544(FS).

ENDIF.
                                       "genau eine Kontenverbindung
READ TABLE SEL_HKTI INDEX 1.           "exactly one bank account

IF SY-SUBRC        NE 0    OR
   SEL_HKTI-OPTION NE 'EQ' OR
   SEL_HKTI-SIGN   NE 'I'.

  SET CURSOR FIELD 'SEL_HKTI-LOW'.
  MESSAGE E545(FS).

ENDIF.

TEXTVOID = SPACE.

IF PAR_NEUD EQ 'X'.

  IF PAR_CHKF NE SPACE AND PAR_CHKF NE '?'.

    IF PAR_CHKT EQ SPACE.
      PAR_CHKT = PAR_CHKF.
    ENDIF.

    IF PAR_CHKT LT PAR_CHKF.
      SET CURSOR FIELD 'PAR_CHKF'.
      MESSAGE E650(DB).
    ENDIF.

  ELSE.
    PAR_CHKF = '?'.
    SET CURSOR FIELD 'PAR_CHKF'.
    MESSAGE E055(00).
  ENDIF.

  IF PAR_LAUD IS INITIAL.              "im HR kÃ¶nnen beim Neudruck
    PAR_LAUD = ZW_LAUFD.               "Laufdatum und Laufidentifikation
  ENDIF.                               "des alten Schecks

  IF PAR_LAUI IS INITIAL.              "vom aktuellen Lauf abweichen
    PAR_LAUI = ZW_LAUFI.
  ENDIF.

  SELECT * FROM PAYR UP TO 1 ROWS      "angegebenes Intervall muÃŸ zum
   WHERE ZBUKR EQ ZW_ZBUKR-LOW         "diesem Zahllauf gehÃ¶ren
     AND HBKID EQ SEL_HBKI-LOW         "check interval has to belong to
     AND HKTID EQ SEL_HKTI-LOW         "this payment run
     AND RZAWE IN SEL_ZAWE
     AND CHECF LE PAR_CHKT
     AND CHECT GE PAR_CHKF
     AND LAUFD EQ PAR_LAUD
     AND LAUFI EQ PAR_LAUI
     AND VOIDR EQ 0
     AND XBANC EQ SPACE.

  ENDSELECT.

  IF SY-SUBRC NE 0.
*    SET CURSOR FIELD 'PAR_CHKF'.
*    MESSAGE E563(FS).
  ENDIF.

  SELECT SINGLE * FROM TVOID
                  WHERE VOIDR EQ PAR_VOID.

  IF SY-SUBRC NE 0 OR TVOID-XMANE EQ SPACE.
    SET CURSOR FIELD 'PAR_VOID'.
    MESSAGE E539(FS).
  ELSE.

    SELECT SINGLE * FROM TVOIT
                   WHERE LANGU EQ SY-LANGU
                     AND VOIDR EQ PAR_VOID.
    TEXTVOID = TVOIT-VOIDT.

  ENDIF.

ELSE.

  CLEAR:
        PAR_CHKF,
        PAR_CHKT,
        PAR_VOID,
        PAR_LAUD,
        PAR_LAUI.

ENDIF.

IF ZW_XVORL EQ SPACE.                  "Echtlauf
                                       "production run
  IF PAR_RCHK NE SPACE.                "Restartfall

    IF PAR_NEUD NE SPACE.              "restart mode
      SET CURSOR FIELD 'PAR_RCHK'.
      MESSAGE E561(FS).                "kein Neu drucken bei Restart
    ENDIF.                             "no reprint in restart mode

    PAR_STAP = 0.
    TEXTINFO = SPACE.

    SELECT * FROM PAYR                 "Restartnummer muÃŸ vorhanden sein
     WHERE ZBUKR EQ ZW_ZBUKR-LOW      "und zum angegebenen Zahllauf
       AND HBKID EQ SEL_HBKI-LOW      "gehÃ¶ren
       AND HKTID EQ SEL_HKTI-LOW      "restart number has to exist in
*       AND RZAWE IN SEL_ZAWE          "PAYR and has to belong to this
       AND CHECT GE PAR_RCHK          "payment run
       AND CHECF EQ PAR_RCHK.

    ENDSELECT.

    IF SY-SUBRC NE 0.
*      SET CURSOR FIELD 'PAR_RCHK'.
*      MESSAGE E562(FS).
    ENDIF.

    IF ( ZW_LAUFD NE PAYR-LAUFD OR ZW_LAUFI NE PAYR-LAUFI )
      AND ZW_LAUFI+5(1) NE '*'.
      SET CURSOR FIELD 'PAR_RCHK'.
      MESSAGE E563(FS).
    ENDIF.

    IF PAYR-CHECV NE SPACE.            "gab es beim Restartscheck einen

      SELECT SINGLE * FROM PAYR        "Seiten.berlauf?
       WHERE ZBUKR EQ PAYR-ZBUKR       "was there an overflow with the
         AND HBKID EQ PAYR-HBKID       "first restart check?
         AND HKTID EQ PAYR-HKTID
         AND RZAWE EQ PAYR-RZAWE
         AND CHECT EQ PAYR-CHECV.

      IF PAYR-VOIDR EQ 2.
        PAR_RCHK = PAYR-CHECF.         "Parameter korrigieren
      ENDIF.                           "correct parameter

    ENDIF.

    IF PAYR-VOIDR EQ 3.                "FormularabschluÃŸ, also nichts
      SET CURSOR FIELD 'PAR_RCHK'.     "summary => nothing to be printed
      MESSAGE E571(FS).
    ENDIF.

  ELSE.                                "neue Schecks

    IF PAR_ZDRU NE SPACE.              "new checks

      IF PAR_STAP IS INITIAL.

        TEXTINFO = SPACE.
        SET CURSOR FIELD 'PAR_STAP'.

        IF ZW_LAUFI+5(1) EQ '*'.

          MESSAGE A577(FS) WITH '546'.
        ELSE.
          MESSAGE E546(FS).
        ENDIF.                         "Stapelnummer muÃŸ angegeben

      ELSE.                            "werden, vorhanden sein und eine

        CALL FUNCTION 'LOT_CHECK'      "g.ltige letzte vergebene Nummer
          EXPORTING                    "haben (ggf. in Folgestapel)
            I_ZBUKR = ZW_ZBUKR-LOW     "lot number has to be filled, has
            I_HBKID = SEL_HBKI-LOW     "to exist and must have a valid
            I_HKTID = SEL_HKTI-LOW     "last number, perhaps in next lot
            I_STAPL = PAR_STAP
          IMPORTING
            E_STAPL = PAR_STAP
            E_STAPI = TEXTINFO1      " CHANGE BY VANDANA M



          EXCEPTIONS
            OTHERS  = 4.
           TEXTINFO = TEXTINFO1.      " CHANGE BY VANDANA M
**********added by vasudha on 13.09.04
*        select single * from pcec
*           where zbukr = zw_zbukr-low
*           and   hbkid = sel_hbki-low
*           and   hktid = sel_hkti-low
*           and   stapl = par_stap.
************end***********************


        IF SY-SUBRC NE 0.
          TEXTINFO = SPACE.
          SET CURSOR FIELD 'PAR_STAP'.

          IF ZW_LAUFI+5(1) EQ '*'.
            FIMSG-MSGNO = SY-MSGNO.
            FIMSG-MSGV1 = SY-MSGV1.
            MESSAGE A577(FS) WITH FIMSG-MSGNO FIMSG-MSGV1.
          ELSE.
            MESSAGE ID SY-MSGID TYPE 'E' NUMBER SY-MSGNO WITH SY-MSGV1.
          ENDIF.
        ENDIF.

      ENDIF.

    ELSE.
      PAR_STAP = 0.
      TEXTINFO = SPACE.
    ENDIF.

  ENDIF.

ELSE.                                  "Vorschlagslauf
                                       "proposal run
  IF PAR_RCHK NE SPACE OR PAR_NEUD NE SPACE.
    SET CURSOR FIELD 'ZW_XVORL'.
*    MESSAGE E561(FS).                  "kein Restart bei Vorschlagslauf
  ENDIF.                               "no restart mode if proposal run

  PAR_STAP = 0.
  TEXTINFO = SPACE.

ENDIF.


AT SELECTION-SCREEN OUTPUT.

  LOOP AT SCREEN.

    IF SCREEN-GROUP1 EQ 1.
       SCREEN-INPUT = 0.

      MODIFY SCREEN.
    ENDIF.

    IF SCREEN-NAME EQ 'ZW_ZBUKR-HIGH' OR
       SCREEN-NAME EQ '%_ZW_ZBUKR_%_APP_%-VALU_PUSH'.
      SCREEN-ACTIVE = 0.
      MODIFY SCREEN.
    ENDIF.

  ENDLOOP.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR PAR_STAP.

  CALL FUNCTION 'F4_CHECK_LOT'
       EXPORTING
            I_XDYNP      = 'X'
            I_DYNP_PROGN = 'RFFOUS_C'
            I_DYNP_DYNNR = '1000'
            I_DYNP_ZBUKR = 'ZW_ZBUKR-LOW'
            I_DYNP_HBKID = 'SEL_HBKI-LOW'
            I_DYNP_HKTID = 'SEL_HKTI-LOW'
       IMPORTING
            E_STAPL      = PAR_STAP
       EXCEPTIONS
            OTHERS       = 0.

AT SELECTION-SCREEN ON PAR_ZFOR.

  IF PAR_ZFOR NE SPACE.

    SET CURSOR FIELD 'PAR_ZFOR'.
    CALL FUNCTION 'FORM_CHECK' EXPORTING I_PZFOR = PAR_ZFOR.

  ENDIF.
