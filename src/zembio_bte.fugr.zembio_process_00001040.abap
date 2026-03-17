FUNCTION zembio_process_00001040.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_KNA1) LIKE  KNA1 STRUCTURE  KNA1
*"     VALUE(I_KNB1) LIKE  KNB1 STRUCTURE  KNB1
*"     VALUE(I_LFA1) LIKE  LFA1 STRUCTURE  LFA1
*"     VALUE(I_LFB1) LIKE  LFB1 STRUCTURE  LFB1
*"     VALUE(I_MHNK) LIKE  MHNK STRUCTURE  MHNK
*"     VALUE(I_F150D2) LIKE  F150D2 STRUCTURE  F150D2
*"     VALUE(I_T047E) LIKE  T047E STRUCTURE  T047E
*"     VALUE(I_UPDATE) LIKE  BOOLE-BOOLE
*"  TABLES
*"      T_FIMSG STRUCTURE  FIMSG
*"  CHANGING
*"     VALUE(C_FINAA) LIKE  FINAA STRUCTURE  FINAA
*"     VALUE(C_ITCPO) LIKE  ITCPO STRUCTURE  ITCPO
*"     VALUE(C_ARCHIVE_INDEX) LIKE  TOA_DARA STRUCTURE  TOA_DARA
*"       DEFAULT SPACE
*"     VALUE(C_ARCHIVE_PARAMS) LIKE  ARC_PARAMS STRUCTURE  ARC_PARAMS
*"       DEFAULT SPACE
*"  EXCEPTIONS
*"      NO_RECIPENT
*"----------------------------------------------------------------------
  TYPES:BEGIN OF ty_mail,
         mail TYPE ad_smtpadr,
        END OF ty_mail.

  DATA: v_customer TYPE name1_gp.
  DATA: v_amount TYPE name1_gp.

  TYPES:BEGIN OF st_mhnd_amt,
    bukrs TYPE bukrs,
    kunnr TYPE kunnr,
    shkzg TYPE shkzg,
    dmbtr  TYPE dmbtr,
    zfbdt TYPE bsid-zfbdt,
    zbd1t TYPE bsid-zbd1t,
END OF st_mhnd_amt.

  DATA: it_mhnd_amt TYPE TABLE OF st_mhnd_amt,
       it_amount1 TYPE TABLE OF st_mhnd_amt,
       it_amount TYPE TABLE OF st_mhnd_amt,
        wa_amt1 TYPE st_mhnd_amt,
        wa_amt TYPE st_mhnd_amt,
        wa_amt2 TYPE st_mhnd_amt,
        wa_mhnd2 TYPE mhnd.

  DATA:it_mail    TYPE STANDARD TABLE OF ty_mail,
       wa_mail    TYPE ty_mail,
       lv_pers    TYPE ad_persnum,
       lv_addr    TYPE ad_addrnum,
       lv_mail_cc TYPE ad_smtpadr,
       it_mhnd   TYPE TABLE OF mhnd,
       wa_mhnd   TYPE mhnd.

  SELECT smtp_addr
         FROM adr6
         INTO TABLE it_mail
         WHERE addrnumber = i_kna1-adrnr.
  LOOP AT it_mail INTO wa_mail.
    IF c_finaa-intad IS INITIAL.
      c_finaa-intad = wa_mail-mail.
    ELSE.
      CONCATENATE c_finaa-intad wa_mail-mail INTO c_finaa-intad SEPARATED BY space.
    ENDIF.
  ENDLOOP.

*Get user details and then make CC
  CLEAR:lv_pers , lv_addr ,lv_mail_cc.
  SELECT SINGLE persnumber addrnumber
         FROM usr21
         INTO (lv_pers , lv_addr)
         WHERE bname = sy-uname.
  IF sy-subrc = 0.
    SELECT SINGLE smtp_addr
           FROM adr6
           INTO lv_mail_cc
           WHERE persnumber = lv_pers
           AND   addrnumber = lv_addr.
    IF sy-subrc = 0.
      c_finaa-intad_cc = lv_mail_cc.
    ENDIF.
  ENDIF.

*Get cover letter details.
**

*Internal table to store standard texts
  DATA: it_texts LIKE tline OCCURS 0 WITH HEADER LINE.

  CALL FUNCTION 'READ_TEXT'
    EXPORTING
*      client                  = sy-mandt
      id                      = 'FIKO'
      language                = sy-langu
      name                    = 'EMB_DUNN_MAIL'
      object                  = 'TEXT'
*     ARCHIVE_HANDLE          = 0
*     LOCAL_CAT               = ' '
*    IMPORTING
*      header                  = i_mhnk
*     OLD_LINE_COUNTER        =
    TABLES
      lines                   = it_texts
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
* Implement suitable error handling here
  ENDIF.
  DATA:
    lv_endline TYPE sytabix,
    ls_tline TYPE tline,
    lt_tline TYPE tlinetab.
*    v_customer TYPE kna1-name1.

  SELECT SINGLE name1 FROM kna1 INTO v_customer
         WHERE kunnr = i_mhnk-kunnr.

  CALL FUNCTION 'INIT_TEXTSYMBOL'
* EXPORTING
*   PROGRAM       = ' '
*   TEST          = ' '
*   TYPE          = 'ALL'
            .
  CALL FUNCTION 'SET_TEXTSYMBOL'
    EXPORTING
*     HEADER       = ' '
      name         = '&V_customer&'
      value        = v_customer
      value_length = 0
      replace      = 'X'.

  CALL FUNCTION 'SET_TEXTSYMBOL'
    EXPORTING
*     HEADER       = ' '
      name         = '&I_MHNK-WAERS&'
      value        = i_mhnk-waers
      value_length = 0
      replace      = 'X'.

**Logic for total amount.
  SELECT
     bukrs
     kunnr
     shkzg
     dmbtr
     zfbdt
     zbd1t
    FROM bsid AS a
    INTO TABLE it_amount
    WHERE a~bukrs = i_mhnk-bukrs
    AND a~kunnr = i_mhnk-kunnr
    AND a~budat <= i_mhnk-grdat.

  DATA: v_cal_date TYPE sy-datum.
  DATA: v_day TYPE i.
  DATA: v_date TYPE sy-datum.

  LOOP AT it_amount INTO wa_amt.
v_day = wa_amt-zbd1t.
v_date = wa_amt-zfbdt.

    CALL FUNCTION 'BKK_ADD_WORKINGDAY'
      EXPORTING
        i_date      = v_date
        i_days      = v_day
*       I_CALENDAR1 =
*       I_CALENDAR2 =
      IMPORTING
        e_date      = v_cal_date
*       E_RETURN    =
      .

    IF v_cal_date <= i_mhnk-grdat. "No not include if date excede limit grdat.
      wa_amt1-bukrs = wa_amt-bukrs.
      wa_amt1-kunnr = wa_amt-kunnr.
      wa_amt1-shkzg = wa_amt-shkzg.
      wa_amt1-dmbtr = wa_amt-dmbtr.
      APPEND wa_amt1 TO it_amount1.
    ENDIF.
    CLEAR: wa_amt,wa_amt1,v_date,v_day.
  ENDLOOP.

  LOOP AT it_amount1 INTO wa_amt2.
    wa_amt-kunnr = wa_amt2-kunnr.
    IF wa_amt2-shkzg = 'H'.
      wa_amt-dmbtr = wa_amt2-dmbtr * -1.
    ELSE.
      wa_amt-dmbtr = wa_amt2-dmbtr.
    ENDIF.
    COLLECT wa_amt INTO it_mhnd_amt .
    CLEAR: wa_amt.
  ENDLOOP.

  CLEAR: v_amount, wa_amt.
  READ TABLE it_mhnd_amt INTO wa_amt WITH KEY kunnr = i_mhnk-kunnr.
  IF sy-subrc = 0.

    v_amount = wa_amt-dmbtr.

  ENDIF.

*v_amount = I_MHNK-SALHW.

  CALL FUNCTION 'SET_TEXTSYMBOL'
    EXPORTING
*     HEADER       = ' '
      name         = '&v_amount&'
      value        = v_amount  "I_MHNK-SALHW
      value_length = 0
      replace      = 'X'.


  CALL FUNCTION 'REPLACE_TEXTSYMBOL'
    EXPORTING
      endline                = 99999999
**   FORMATWIDTH            = 72
*     language               = sy-langu
*   LINEWIDTH              = 132
*   OPTION_DIALOG          = ' '
*   REPLACE_PROGRAM        = 'X'
*   REPLACE_STANDARD       = 'X'
*   REPLACE_SYSTEM         = 'X'
*   REPLACE_TEXT           = 'X'
      startline              = 1
* IMPORTING
*   CHANGED                =
    TABLES
      lines                  =  lt_tline
            .

**  CALL FUNCTION 'GET_SF_DUNN_DATA'
**    EXPORTING
**      is_sfparam          = is_sfparam
**    TABLES
**      t_mhnd              = it_mhnd
**    EXCEPTIONS
**      no_parameters_found = 1
**      OTHERS              = 2.
**
**BREAK-POINT.
**
**  IF sy-subrc <> 0.
**    sy-msgid = 'FM'.
**    sy-msgty = 'E'.
**    sy-msgno = 461.
**    RAISE others.
**
**  ELSE.
**
**    IF it_mhnd IS NOT INITIAL.
**
**      SORT it_mhnd BY kunnr shkzg.
**
**      LOOP AT it_mhnd INTO wa_mhnd2.
**        wa_amt-kunnr = wa_mhnd2-kunnr.
**        wa_amt-waers = wa_mhnd-waers.
**        IF wa_mhnd2-shkzg = 'H'.
**          wa_amt-dmshb = wa_mhnd2-wrshb * -1.
**        ELSE.
**          wa_amt-dmshb = wa_mhnd2-wrshb.
**        ENDIF.
**        COLLECT wa_amt INTO it_mhnd_amt .
**        CLEAR: wa_amt.
**      ENDLOOP.
**
**Get Customer name.
**      IF it_mhnd_amt IS NOT INITIAL.
**
**        READ TABLE it_mhnd_amt INTO wa_amt INDEX 1.
**        IF sy-subrc = 0.
**  V_AMT = WA_AMT-DMSHB.
**
**          SELECT SINGLE name1 FROM kna1 INTO v_customer
**            WHERE kunnr = wa_amt-kunnr.
**
**        ENDIF.
**
**      ENDIF.
**
**    ENDIF.
**  ENDIF.

  c_finaa-nacha = 'I'.
  c_finaa-mail_body_text = 'EMB_DUNN_MAIL'.
  c_itcpo-tdcovtitle = 'DUNNING Payment Reminder'.
ENDFUNCTION.
