*break CTPLSD.

read table t_item into w_item index 1.
if sy-subrc = 0.
  vtype = w_item-fkart.
endif.
clear w_item.
CLEAR:v_landx.
READ TABLE t_header INTO w_header INDEX 1.
EXPORT w_header-vbeln = w_header-vbeln TO MEMORY ID 'ZEXC_INV_PRNT'.


IF sy-ucomm = 'PRNT'.
  DATA: wa_prnt TYPE zex_inv_prnt.

  SELECT SINGLE *
           FROM zex_inv_prnt
           INTO wa_prnt
           WHERE vbeln = w_header-vbeln.

  IF wa_prnt-flag = 'X'.
    DATA: wa_auth TYPE zex_inv_auth.
    SELECT SINGLE *
            FROM zex_inv_auth
            INTO wa_auth
            WHERE auth_per = sy-uname.
    IF sy-uname NE wa_auth-auth_per.
      MESSAGE e005(zsdmc) WITH w_header-vbeln.
    ENDIF.
  ELSE.
    wa_prnt-mandt = sy-mandt.
    wa_prnt-vbeln = w_header-vbeln.
    wa_prnt-puser = sy-uname.
    wa_prnt-pdate = sy-datum.
    wa_prnt-flag  = 'X'.
    MODIFY zex_inv_prnt FROM wa_prnt.

  ENDIF.
ENDIF.

SELECT SINGLE  landx FROM t005t INTO v_landx WHERE
                      land1 EQ w_header-zrcountry
                      AND spras EQ 'E'.

*CALL FUNCTION 'SPELL_AMOUNT'
* EXPORTING
*   AMOUNT          = v8
**   CURRENCY        = w_header-waerk
*     CURRENCY        = 'INR'
**   FILLER          = ' '
*   LANGUAGE        = SY-LANGU
* IMPORTING
*   IN_WORDS        = spell
* EXCEPTIONS
*   NOT_FOUND       = 1
*   TOO_LARGE       = 2
*   OTHERS          = 3
*          .

*break pmg-bp.
DATA :v_amt_words1(130) TYPE  c.
CALL FUNCTION 'HR_IN_CHG_INR_WRDS'
  EXPORTING
    amt_in_num               = v8
 IMPORTING
   amt_in_words             =  v_amt_words1
* EXCEPTIONS
*   DATA_TYPE_MISMATCH       = 1
*   OTHERS                   = 2
          .
IF sy-subrc <> 0.
* Implement suitable error handling here
ENDIF.


*IF w_header-waerk = 'USD'."DOLLAR
*  CONCATENATE SPELL-WORD 'DOLLARS AND' SPELL-DECWORD
*  'CENTS ONLY.' into v_amt_words SEPARATED BY ' '.

*ELSEIF w_header-waerk = 'INR'."RUPEES
**  CONCATENATE SPELL-WORD 'RUPEES AND' SPELL-DECWORD
**  'PAISE ONLY.' into v_amt_words SEPARATED BY ' '.

CONCATENATE v_amt_words1 'Only'
 INTO v_amt_words1 SEPARATED BY ' '.

v_amt_words = v_amt_words1.

*ELSEIF w_header-waerk = 'EUR'."EURO
*  CONCATENATE SPELL-WORD 'EUROS AND' SPELL-DECWORD
*  'CENTS ONLY.' into v_amt_words SEPARATED BY ' '.

*ELSEIF w_header-waerk = 'GBP'."POUNDS
*  CONCATENATE SPELL-WORD 'POUNDS AND' SPELL-DECWORD
*  'PENNYS ONLY.' into v_amt_words SEPARATED BY ' '.
*
*ENDIF.

**CLEAR :SPELL.
**CALL FUNCTION 'SPELL_AMOUNT'
** EXPORTING
**   AMOUNT          = v_JEXP1
***   CURRENCY        = w_header-waerk
**       CURRENCY        = 'INR'
***   FILLER          = ' '
**   LANGUAGE        = SY-LANGU
** IMPORTING
**   IN_WORDS        = spell
** EXCEPTIONS
**   NOT_FOUND       = 1
**   TOO_LARGE       = 2
**   OTHERS          = 3
**          .
DATA:v_amt_words_jexp1(130) TYPE  c.
CALL FUNCTION 'HR_IN_CHG_INR_WRDS'
  EXPORTING
    amt_in_num               = v_jexp1
 IMPORTING
   amt_in_words             =  v_amt_words_jexp1
* EXCEPTIONS
*   DATA_TYPE_MISMATCH       = 1
*   OTHERS                   = 2
          .
IF sy-subrc <> 0.
* Implement suitable error handling here
ENDIF.


*IF w_header-waerk = 'USD'."DOLLAR
*  CONCATENATE SPELL-WORD 'DOLLARS AND' SPELL-DECWORD
*  'CENTS ONLY.' into v_amt_words_JEXP SEPARATED BY ' '.
*
*ELSEIF w_header-waerk = 'INR'."RUPEES
**  CONCATENATE SPELL-WORD 'RUPEES AND' SPELL-DECWORD
**  'PAISE ONLY.' into v_amt_words_JEXP  SEPARATED BY ' '.

CONCATENATE  v_amt_words_jexp1  'Only'
INTO v_amt_words_jexp1  SEPARATED BY ' '.

v_amt_words_jexp  = v_amt_words_jexp1.

*ELSEIF w_header-waerk = 'EUR'."EURO
*  CONCATENATE SPELL-WORD 'EUROS AND' SPELL-DECWORD
*  'CENTS ONLY.' into v_amt_words_JEXP  SEPARATED BY ' '.

*ELSEIF w_header-waerk = 'GBP'."POUNDS
*  CONCATENATE SPELL-WORD 'POUNDS AND' SPELL-DECWORD
*  'PENNYS ONLY.' into v_amt_words_JEXP  SEPARATED BY ' '.
*
*ENDIF.

**CLEAR :SPELL.
**CALL FUNCTION 'SPELL_AMOUNT'
** EXPORTING
**   AMOUNT          = v_JECS
***   CURRENCY        = w_header-waerk
**        CURRENCY        = 'INR'
***   FILLER          = ' '
**   LANGUAGE        = SY-LANGU
** IMPORTING
**   IN_WORDS        = spell
** EXCEPTIONS
**   NOT_FOUND       = 1
**   TOO_LARGE       = 2
**   OTHERS          = 3
**          .

DATA:v_amt_words_jecs1(130) TYPE  c.
CALL FUNCTION 'HR_IN_CHG_INR_WRDS'
  EXPORTING
    amt_in_num               =    v_jecs
 IMPORTING
   amt_in_words             =  v_amt_words_jecs1
* EXCEPTIONS
*   DATA_TYPE_MISMATCH       = 1
*   OTHERS                   = 2
          .
IF sy-subrc <> 0.
* Implement suitable error handling here
ENDIF.


*IF w_header-waerk = 'USD'."DOLLAR
*  CONCATENATE SPELL-WORD 'DOLLARS AND' SPELL-DECWORD
*  'CENTS ONLY.' into v_amt_words_JECS SEPARATED BY ' '.

*ELSEIF w_header-waerk = 'INR'."RUPEES
**  CONCATENATE SPELL-WORD 'RUPEES AND' SPELL-DECWORD
**  'PAISE ONLY.' into v_amt_words_JECS SEPARATED BY ' '.

CONCATENATE v_amt_words_jecs1 'Only'
 INTO v_amt_words_jecs1 SEPARATED BY ' '.

v_amt_words_jecs = v_amt_words_jecs1.

*ELSEIF w_header-waerk = 'EUR'."EURO
*  CONCATENATE SPELL-WORD 'EUROS AND' SPELL-DECWORD
*  'CENTS ONLY.' into v_amt_words_JECS  SEPARATED BY ' '.

*ELSEIF w_header-waerk = 'GBP'."POUNDS
*  CONCATENATE SPELL-WORD 'POUNDS AND' SPELL-DECWORD
*  'PENNYS ONLY.' into v_amt_words_JECS  SEPARATED BY ' '.
*ENDIF.

**CLEAR :SPELL.
**CALL FUNCTION 'SPELL_AMOUNT'
** EXPORTING
**   AMOUNT          = v_JA1X
***   CURRENCY        = w_header-waerk
**    CURRENCY        = 'INR'
***   FILLER          = ' '
**   LANGUAGE        = SY-LANGU
** IMPORTING
**   IN_WORDS        = spell
** EXCEPTIONS
**   NOT_FOUND       = 1
**   TOO_LARGE       = 2
**   OTHERS          = 3
**          .

DATA:v_amt_words_ja1x1(130) TYPE  c.
CALL FUNCTION 'HR_IN_CHG_INR_WRDS'
  EXPORTING
    amt_in_num               = v_ja1x
 IMPORTING
   amt_in_words             =  v_amt_words_ja1x1
* EXCEPTIONS
*   DATA_TYPE_MISMATCH       = 1
*   OTHERS                   = 2
          .
IF sy-subrc <> 0.
* Implement suitable error handling here
ENDIF.

*IF w_header-waerk = 'USD'."DOLLAR
*  CONCATENATE SPELL-WORD 'DOLLARS AND' SPELL-DECWORD
*  'CENTS ONLY.' into v_amt_words_JA1X SEPARATED BY ' '.

*ELSEIF w_header-waerk = 'INR'."RUPEES
**  CONCATENATE SPELL-WORD 'RUPEES AND' SPELL-DECWORD
**  'PAISE ONLY.' into v_amt_words_JA1X  SEPARATED BY ' '.

CONCATENATE v_amt_words_ja1x1  'Only'
 INTO v_amt_words_ja1x1  SEPARATED BY ' '.

v_amt_words_ja1x = v_amt_words_ja1x1.

*ELSEIF w_header-waerk = 'EUR'."EURO
*  CONCATENATE SPELL-WORD 'EUROS AND' SPELL-DECWORD
*  'CENTS ONLY.' into v_amt_words_JA1X   SEPARATED BY ' '.

*ELSEIF w_header-waerk = 'GBP'."POUNDS
*  CONCATENATE SPELL-WORD 'POUNDS AND' SPELL-DECWORD
*  'PENNYS ONLY.' into v_amt_words_JA1X   SEPARATED BY ' '.
*ENDIF.
CLEAR:v_ship.
IF w_header-vsart IS NOT INITIAL.
  SELECT SINGLE bezei FROM t173t INTO v_ship WHERE
                            vsart EQ w_header-vsart AND
                            spras EQ 'E'.
ENDIF.
CLEAR:v_region.
IF w_header-region IS NOT INITIAL.
  SELECT SINGLE bezei FROM t005u INTO v_region WHERE
                            bland EQ w_header-region AND
                            land1 EQ w_header-country  AND
                            spras EQ 'E'.

ENDIF.

IF  w_header-country IS NOT INITIAL.
  SELECT SINGLE landx FROM t005t INTO v_cntry WHERE
                                 land1 EQ w_header-country
                                 AND spras EQ 'E'.
ENDIF.

CLEAR:v_bregion.
IF w_header-zbregion IS NOT INITIAL.
  SELECT SINGLE bezei FROM t005u INTO v_bregion WHERE
                            bland EQ w_header-zbregion AND
                            land1 EQ w_header-zbcountry AND
                            spras EQ 'E'.
ENDIF.
IF  w_header-zbcountry IS NOT INITIAL.
  SELECT SINGLE landx FROM t005t INTO v_cntry1 WHERE
                                 land1 EQ w_header-zbcountry
                                 AND spras EQ 'E'.
ENDIF.

*code added on 19012017
*BREAK-POINT.
******Added by Sreenivasulu 05.04.2023
SELECT single vbeln vbelv from vbfa into lv_vbelv
                                     where vbeln = w_header-vbeln
                                     and vbtyp_v = 'C'.
  IF sy-subrc = 0.
sale_note = lv_vbelv-vbelv.
  ENDIF.
  SELECT single vbeln vbelv from vbfa into lv_vbelv1
                             where vbeln = w_header-vbeln
                                     and vbtyp_v = 'J'.
  IF sy-subrc = 0.
obd_no = lv_vbelv1-vbelv.
  ENDIF.


*  ******Ended by Sreenivasulu 05.04.2023
CLEAR:v_serno,v_dat.
v_dat = w_header-exdat.
SELECT SINGLE sertaxserno FROM j_1iexcdtl INTO v_serno
                             WHERE trntyp = 'DLFC'
                              AND exnum = w_header-exnum.
IF v_serno IS INITIAL.
  REPLACE ALL OCCURRENCES OF '0' IN v_serno WITH ' '.
  CLEAR:v_dat.
  REPLACE ALL OCCURRENCES OF '0' IN v_dat WITH ' '.
ENDIF.
*code ended on 19012017

*BREAK-POINT.
" Added by MD on 29.12.2020
*SELECT SINGLE edoc_guid FROM edocument
*    INTO lv_edoc_guid
*    WHERE source_key = w_header-vbeln AND
**    WHERE source_key = trade_inv_header-billdoc AND
*          edoc_type = 'IN_EINV' AND
*        ( proc_status = 'COMPLETED' OR
*          proc_status = 'GEN_EINV' ).

*IF sy-subrc = 0.
*BREAK-POINT.
  SELECT SINGLE * FROM J_1IG_INVREFNUM
      INTO wa_edoineinv
*     WHERE DOCNO = lv_edoc_guid.
     WHERE DOCNO = w_header-vbeln.
*       AND canc_reason_code = ''.

  IF sy-subrc = 0.
    lv_irn_no  = wa_edoineinv-irn.
    lv_qr_code = wa_edoineinv-SIGNED_QRCODE.

    REPLACE ALL OCCURRENCES OF '\' IN lv_qr_code WITH ' '.
           CLEAR: str1, str2, str3.
    SPLIT lv_qr_code AT '.' INTO : str1 str2 str3.
    CONCATENATE str1 '.' into str1.
    CONCATENATE str2 '.' into str2.


CALL FUNCTION 'SWA_STRING_SPLIT'
  EXPORTING
    input_string         = str2
    max_component_length = 255
  TABLES
    string_components    = it_swastrtab.


IF it_swastrtab IS NOT INITIAL.
  CLEAR wa_swastrtab-str.

  LOOP AT it_swastrtab INTO wa_swastrtab.

    CASE sy-tabix.
      WHEN '1'.
        str4 = wa_swastrtab-str.
      WHEN '2'.
        str5 = wa_swastrtab-str.
      WHEN '3'.
        str6 = wa_swastrtab-str.
      WHEN '4'.
        str7 = wa_swastrtab-str.
    ENDCASE.

    CLEAR wa_swastrtab-str.
  ENDLOOP.
ENDIF.

REFRESH it_swastrtab.
CALL FUNCTION 'SWA_STRING_SPLIT'
  EXPORTING
    input_string         = str3
    max_component_length = 255
  TABLES
    string_components    = it_swastrtab.

IF it_swastrtab IS NOT INITIAL.
  CLEAR wa_swastrtab-str.

  LOOP AT it_swastrtab INTO wa_swastrtab.
    CASE sy-tabix.
      WHEN '1'.
        str8 = wa_swastrtab-str.
      WHEN '2'.
        str9 = wa_swastrtab-str.
    ENDCASE.

    CLEAR wa_swastrtab-str.
  ENDLOOP.
ENDIF.

        ENDIF.
*    ENDIF.


" EOC by MD on 29.12.2020
