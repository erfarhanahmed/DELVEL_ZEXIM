


TABLES:bseg.
READ TABLE i_item INTO  wa_item INDEX 1.
SELECT SINGLE bschl FROM bseg INTO v_bschl
*    where bukrs = WA_ITEM-bukrs
     WHERE belnr = wa_item-belnr
     AND gjahr = wa_item-gjahr.
*      and BUZEI = WA_ITEM-BUZEI.

IF v_bschl <> 0.
  IF v_bschl = '01'.
    v_title = 'DEBIT NOTE'.
    v_title1 = 'Debit Note No' .
    CONCATENATE 'CDN' wa_item-belnr INTO v_textc.
    v_title2 = 'Debit Note Date'.
  ENDIF.
  IF v_bschl = '11'.
    v_title = 'CREDIT NOTE'.
    v_title1 = 'Credit Note No' .
    CONCATENATE 'CCN' wa_item-belnr INTO v_textc.
    v_title2 = 'Credit Note Date'.
  ENDIF.
ENDIF.


*CLEAR:V_BLART.
SELECT SINGLE blart FROM bkpf INTO v_blart
  WHERE  "bukrs = WA_ITEM-bukrs
         belnr = wa_item-belnr
     AND gjahr = wa_item-gjahr.

  IF v_blart = 'DR'.
    v_title = 'INVOICE'.
    v_title1 = 'Invoice No'.
    v_textc = wa_item-belnr.
    v_title2 = 'Invoice Date'.
  ENDIF.

DATA:WA_bseg TYPE BSEG.

SELECT SINGLE * FROM bseg INTO WA_bseg
*    where bukrs = WA_ITEM-bukrs
     WHERE belnr = wa_item-belnr
     AND gjahr = wa_item-gjahr
     AND koart = 'D'.

IF WA_BSEG IS NOT INITIAL.
CONCATENATE WA_BSEG-BUKRS WA_BSEG-BELNR WA_BSEG-GJAHR
 WA_BSEG-BUZEI
INTO V_NAME.
ENDIF.


IF i_item[] IS NOT INITIAL.
  SELECT * FROM bseg INTO TABLE lt_bseg FOR ALL ENTRIES IN
    i_item WHERE "bukrs = i_item-bukrs and
              belnr = i_item-belnr
           AND   gjahr = i_item-gjahr.
ENDIF.
*         and   BUZEI = i_item-BUZEI.

" Added by MD on 29.12.2020
*SELECT SINGLE edoc_guid FROM edocument
*    INTO lv_edoc_guid
*    WHERE source_key = w_header-vbeln AND
**    WHERE source_key = trade_inv_header-billdoc AND
*          edoc_type = 'IN_EINV' AND
*        ( proc_status = 'COMPLETED' OR
*          proc_status = 'GEN_EINV' ).

*IF sy-subrc = 0.

SELECT SINGLE * FROM j_1ig_invrefnum
    INTO wa_edoineinv
*     WHERE DOCNO = lv_edoc_guid.
*     WHERE DOCNO = w_header-vbeln.
*   WHERE  bukrs = wa_item-bukrs
 where    docno = wa_item-belnr.
*   and    DOC_YEAR = wa_item-gjahr.
*       AND canc_reason_code = ''.
IF sy-subrc = 0.
  lv_irn_no  = wa_edoineinv-irn.
  lv_qr_code = wa_edoineinv-signed_qrcode.

  REPLACE ALL OCCURRENCES OF '\' IN lv_qr_code WITH ' '.

  CLEAR: str1, str2, str3.
  SPLIT lv_qr_code AT '.' INTO : str1 str2 str3.
  CONCATENATE str1 '.' INTO str1.
  CONCATENATE str2 '.' INTO str2.

  CALL FUNCTION 'SWA_STRING_SPLIT'
    EXPORTING
      input_string         = str2
      max_component_length = 255
    TABLES
      string_components    = it_swastrtab.

*    CALL FUNCTION 'ZSWA_STRING_SPLIT'
*      EXPORTING
*        input_string                 = str2
*        max_component_length         = 255
**       TERMINATING_SEPARATORS       =
**       OPENING_SEPARATORS           =
*      TABLES
*        string_components            = it_swastrtab
*      EXCEPTIONS
*        max_component_length_invalid = 1
*        OTHERS                       = 2.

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

*    CALL FUNCTION 'ZSWA_STRING_SPLIT'
*      EXPORTING
*        input_string                 = str3
*        max_component_length         = 255
**       TERMINATING_SEPARATORS       =
**       OPENING_SEPARATORS           =
*      TABLES
*        string_components            = it_swastrtab
*      EXCEPTIONS
*        max_component_length_invalid = 1
*        OTHERS                       = 2.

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

*  ENDIF.
ENDIF.
* EOC by MD on 29.12.2020
