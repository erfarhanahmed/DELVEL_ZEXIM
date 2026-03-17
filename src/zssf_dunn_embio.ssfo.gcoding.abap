DATA: IT_MHND_AMT TYPE TABLE OF st_mhnd_amt,
      WA_AMT TYPE ST_MHND_AMT,
      WA_MHND2 TYPE MHND,
*      it_So TYPE TABLE OF st_po,
*      wa_So TYPE st_po,
      it_temp TYPE TABLE OF st_temp,
      wa_temp TYPE st_temp,
      wa_mhnd1 TYPE mhnd.

 DATA:
*       it_total2 TYPE TABLE OF st_mhnd_amt2,
       it_amount TYPE TABLE OF st_mhnd_amt2,
*        wa_T1 TYPE st_mhnd_amt2,
        wa_T2 TYPE st_mhnd_amt2.



FIELD-SYMBOLS: <fs_mhnd> like mhnd.

CALL FUNCTION 'GET_SF_DUNN_DATA'
  EXPORTING
    is_sfparam          = is_sfparam
  TABLES
    t_mhnd              = it_mhnd
  EXCEPTIONS
    no_parameters_found = 1
    OTHERS              = 2.

*BREAK-POINT.

IF sy-subrc <> 0.
  sy-msgid = 'FM'.
  sy-msgty = 'E'.
  sy-msgno = 461.
  RAISE others.

  ELSE.

IF it_mhnd IS NOT INITIAL.

SORT IT_MHND BY KUNNR SHKZG.
*
LOOP AT IT_MHND INTO WA_MHND2.
wa_amt-KUNNR = WA_MHND2-kunnr.
*wa_amt-SHKZG = WA_MHND-shkzg.
IF WA_MHND2-shkzg = 'H'.
  WA_AMT-DMSHB = wa_mhnd2-wrshb * -1.
  ELSE.
     WA_AMT-DMSHB = wa_mhnd2-wrshb.
  ENDIF.
 COLLECT WA_AMT INTO it_mHnd_amt .
  CLEAR: WA_AMT.
  ENDLOOP.

  READ TABLE IT_MHND_AMT INTO WA_AMT INDEX 1.
  IF SY-SUBRC = 0.
*  V_AMT = WA_AMT-DMSHB.

  SELECT SINGLE NAME1 FROM KNA1 INTO V_CUSTOMER
    WHERE KUNNR = WA_AMT-KUNNR.

    ENDIF.
    ENDIF.

if it_mhnd IS NOT INITIAL.
*if it_temp IS NOT INITIAL.
    select
      a~bukrs
      c~kunnr
      a~belnr
      c~bstnk
       INTO TABLE it_So
      FROM bkpf as a
      INNER JOIN vbrp as b
      on a~XBLNR = b~VBELN
      INNER JOIN vbak as c
      on c~vbeln = b~aubel
      FOR ALL ENTRIES IN it_mhnd
      WHERE a~bukrs = it_mhnd-bukrs
      and a~belnr = it_mhnd-belnr. " 2020220009

LOOP at it_mhnd ASSIGNING <fs_mhnd>.
  if <fs_mhnd>-verzn < 0.
    Delete TABLE it_mhnd  FROM <fs_mhnd>.
    ENDIF.
  ENDLOOP.
*
*SELECT
*   a~belnr
*   a~bukrs
*   a~kunnr
*   a~shkzg
*   a~dmbtr
*    from bsid as a
*    into table it_amount
*  FOR ALL ENTRIES IN it_mhnd
*    where a~bukrs = it_mhnd-bukrs
*    and a~kunnr = it_mhnd-kunnr.
*
    LOOP AT it_mhnd ASSIGNING <fs_mhnd> .
      wa_t1-kunnr = <fs_mhnd>-kunnr.
        wa_t1-dmbtr = <fs_mhnd>-wrshb.
      COLLECT wa_t1 INTO it_total2 .
      CLEAR: wa_t1.
    ENDLOOP.
**
**    READ TABLE it_mhnd_amt2 INTO wa_amt1 INDEX 1.
**    IF sy-subrc = 0.
**      v_amount = wa_amt1-dmbtr.
*    ENDIF.
    ENDIF.



**MH02
*  SELECT
*    a~bukrs
*    a~kunnr
*    a~belnr
*    c~bstnk
**    a~zuonr   " assignment
**    b~AUBEL   "Sales Document
*    INTO TABLE it_po
*    from bseg as a
*    INNER JOIN vbrp as b
*    on a~zuonr = b~vbeln
*    INNER JOIN vbak as c
*      on c~vbeln = b~aubel
*    where a~bukrs = wa_mhnd-bukrs
*    and a~belnr = wa_mhnd-belnr
*    AND a~kunnr = wa_mhnd-kunnr.














ENDIF.
