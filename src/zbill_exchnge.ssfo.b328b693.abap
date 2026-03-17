break obtdev1.

DATA: BEGIN OF it_wort1 OCCURS 0,
wort(100) TYPE c,
END OF it_wort1.

DATA: v_words1 LIKE spell.
DATA: it_wort_length TYPE i,
total_length type i,
v_words2_length type i.

tables : vbrk,zadvmuth.
DATA : BEGIN OF i_vbrk OCCURS 0,
vbeln LIKE vbrk-vbeln,
waerk LIKE vbrk-waerk,
netwr LIKE vbrk-netwr,
END OF i_vbrk.


SELECT vbeln
waerk
netwr
FROM vbrk
INTO TABLE i_vbrk
FOR ALL ENTRIES IN i_bill
WHERE vbeln = i_bill-vbeln.

SELECT SINGLE bukrs
FROM zadvmuth
INTO v_bukrs1
WHERE vbeln = v_vbeln.

SELECT SINGLE werks
INTO v_werks
FROM zplant
WHERE bukrs = v_bukrs1.

SELECT SINGLE adrnr
INTO v1_adrnr
FROM t001w
WHERE werks = v_werks.

SELECT SINGLE  name1
name2
city1
post_code1
street
tel_number
fax_number
country
region
INTO (v1_name1, v1_name2, v1_city1,
v1_post_code1, v1_street,
v1_tel_number, v1_fax_number,
v1_country, v1_region)
FROM  adrc
WHERE addrnumber = v1_adrnr.

*****lcno
SELECT SINGLE lcno
FROM zadvmuth1
INTO v_lcno
WHERE vbeln = v_vbeln.


*sort i_bill by vbeln.
LOOP AT i_bill INTO wa_bill.
IF wa_bill-vbeln = v_vbeln.
***COUNTRY
SELECT SINGLE landx
INTO v_landx
FROM t005t
WHERE land1 EQ wa_bill-zcland1
AND spras EQ 'EN'.

SELECT SINGLE landx
INTO v1_landx
FROM t005t
WHERE land1 EQ v1_country
AND spras EQ 'EN'.

SELECT SINGLE landx
INTO v4_landx
FROM t005t
WHERE land1 EQ wa_bill-zbland1
AND spras EQ 'EN'.


SELECT SINGLE landx
INTO v4_landx1
FROM t005t
WHERE land1 EQ wa_bill-zsland1
AND spras EQ 'EN'.

****REGION
SELECT SINGLE bezei
INTO v_regio
FROM t005u
WHERE bland EQ wa_bill-zcregio
AND land1 EQ wa_bill-zcland1
AND spras EQ 'EN'.

SELECT SINGLE bezei
INTO v1_regio
FROM t005u
WHERE bland EQ v1_region
AND land1 EQ v1_country
AND spras EQ 'EN'.

SELECT SINGLE bezei
INTO v4_regio
FROM t005u
WHERE bland EQ wa_bill-zbregio
AND land1 EQ wa_bill-zbland1
AND spras EQ 'EN'.

SELECT SINGLE bezei
INTO v4_regio1
FROM t005u
WHERE bland EQ wa_bill-zsregio
AND land1 EQ wa_bill-zsland1
AND spras EQ 'EN'.

MOVE wa_bill-boedat TO v_date1.

CONCATENATE v_date1+6(2) '.' v_date1+4(2) '.' v_date1+0(4) INTO v_date.

IF wa_bill-zbname IS NOT INITIAL.
MOVE wa_bill-zbname  TO v3_zcname.
MOVE wa_bill-zbstras TO v3_zcstras.

MOVE wa_bill-zbstreet3   TO v3_zcstreet3.
MOVE wa_bill-zbhnst      TO v3_zchnst.

MOVE wa_bill-zbort   TO v3_zcort.
MOVE wa_bill-zbpstl  TO v3_zcpstl.
MOVE v4_regio TO v3_regio.
MOVE v4_landx TO v3_landx.
ELSE.
MOVE wa_bill-zsname  TO v3_zcname.
MOVE wa_bill-zstras TO v3_zcstras.

MOVE wa_bill-zstreet3   TO v3_zcstreet3.
MOVE wa_bill-zchnst      TO v3_zchnst.

MOVE wa_bill-zsort   TO v3_zcort.
MOVE wa_bill-zspstl  TO v3_zcpstl.
MOVE v4_regio1 TO v3_regio.
MOVE v4_landx1 TO v3_landx.
ENDIF.



MOVE wa_bill-zcname  TO v2_zcname.

MOVE wa_bill-zcstreet2 TO v2_zcstreet2.
MOVE wa_bill-zcstreet3 TO v2_zcstreet3.

MOVE wa_bill-zcstras TO v2_zcstras.
MOVE wa_bill-zcort   TO v2_zcort.
MOVE wa_bill-zcpstl  TO v2_zcpstl.
MOVE v_regio   TO v2_regio.
MOVE v_landx   TO v2_landx.
*  ENDIF.

ENDIF.
*FOR TOTAL AMOUNT
READ TABLE i_vbrk WITH KEY vbeln = wa_bill-vbeln.
v_netwr = v_netwr + i_vbrk-netwr.
v_waerk = i_vbrk-waerk.


*FOA ALL INVOICE NO AND DATE.
IF sy-tabix GE 2.
v1_vbeln = wa_bill-vbeln.
v_fkdat = wa_bill-fkdat.
*write : v_fkdat to v_str6.

CLEAR v_str6.
IF NOT v_fkdat IS INITIAL.
WRITE v_fkdat TO v_str6.
ELSE.
v_str6 = ''.
ENDIF.

CLEAR v_str4.


CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
EXPORTING
input  = v1_vbeln
IMPORTING
output = v1_vbeln.

IF ( v1_vbeln IS NOT INITIAL ) AND ( v_str6 IS NOT INITIAL ).
CONCATENATE v1_vbeln 'DATED' v_str6 INTO v_str4 SEPARATED BY space.
ELSEIF ( v1_vbeln IS NOT INITIAL ) AND ( v_str6 IS INITIAL ).
MOVE v1_vbeln TO v_str4.   " SEPARATED BY SPACE.
ELSEIF ( v1_vbeln IS  INITIAL ) AND ( v_str6 IS NOT INITIAL ).
MOVE v_str6 TO v_str4.
ENDIF.

*    CONCATENATE v_str5 v_str4 INTO v_str5 SEPARATED BY space.

IF v_str5 IS INITIAL AND v_str4 IS NOT INITIAL.
CONCATENATE ',' v_str5 v_str4 INTO v_str5 SEPARATED BY space.
ELSEIF v_str IS NOT INITIAL.
CONCATENATE v_str5 ',' v_str4 INTO v_str5 SEPARATED BY space.
ENDIF.

ENDIF.


*FOR BLNO AND BLDAT
v_zblno1 = wa_bill-zblno.
v_zbldat1 = wa_bill-zbldat.
*write : v_zbldat1 to v_str7.

CLEAR v_str7.
IF NOT v_zbldat1 IS INITIAL.
WRITE v_zbldat1 TO v_str7.
ELSE.
v_str7 = ''.
ENDIF.

CLEAR v_str.


IF ( v_zblno1 IS NOT INITIAL ) AND ( v_str7 IS NOT INITIAL ).
CONCATENATE v_zblno1 'DATED' v_str7 INTO v_str SEPARATED BY space.
ELSEIF ( v_zblno1 IS NOT INITIAL ) AND ( v_str7 IS INITIAL ).
MOVE v_zblno1 TO v_str.   " SEPARATED BY SPACE.
ELSEIF ( v_zblno1 IS  INITIAL ) AND ( v_str7 IS NOT INITIAL ).
MOVE v_str7 TO v_str.
ENDIF.

IF v_str1 IS INITIAL AND v_str IS NOT INITIAL.
CONCATENATE v_str1 v_str INTO v_str1 SEPARATED BY space.
ELSEIF v_str IS NOT INITIAL.
*    CONCATENATE v_str1 ',' v_str INTO v_str1 SEPARATED BY space.
CONCATENATE v_str1 ',' INTO v_str1.
CONCATENATE v_str1  v_str INTO v_str1 SEPARATED BY space.
ENDIF.


*FOR AIRNO AND ARDAT
v_zairno = wa_bill-zairno.
v_zairdat = wa_bill-zairdat.
*write  v_zairdat to v_str8.

CLEAR v_str8.
IF NOT v_zairdat IS INITIAL.
WRITE v_zairdat TO v_str8.
ELSE.
v_str8 = ''.
ENDIF.
CLEAR v_str2.


IF ( v_zairno IS NOT INITIAL ) AND ( v_str8 IS NOT INITIAL ).
CONCATENATE v_zairno 'DATED' v_str8 INTO v_str2 SEPARATED BY space.
ELSEIF ( v_zairno IS NOT INITIAL ) AND ( v_str8 IS INITIAL ).
*    MOVE  v_zairno TO v_str.
MOVE  v_zairno TO v_str2.
ELSEIF ( v_zairno IS  INITIAL ) AND ( v_str8 IS NOT INITIAL ).
*    MOVE v_str8 TO v_str.
MOVE v_str8 TO v_str2.
ENDIF.

*  CONCATENATE v_str2 v_str3 INTO v_str3 SEPARATED BY space.

IF v_str3 IS INITIAL AND v_str2 IS NOT INITIAL.
CONCATENATE v_str3 v_str2 INTO v_str3 SEPARATED BY space.
ELSEIF v_str IS NOT INITIAL.
*    CONCATENATE v_str3 ',' v_str2 INTO v_str3 SEPARATED BY space.
CONCATENATE v_str3 ',' INTO v_str3 .

CONCATENATE v_str3  v_str2 INTO v_str3 SEPARATED BY space.

ENDIF.

ENDLOOP.


SELECT SINGLE
fkdat
zblno
zbldat
bankl
INTO (v_fkdat, v_zblno, v_zbldat, v_bankl)
FROM zadvmuth
WHERE vbeln = v_vbeln.
SELECT SINGLE vtext FROM zadvmuth1 INTO v_vtext
WHERE vbeln = v_vbeln.
IF v_ptrm IS NOT INITIAL.
v_vtext = v_ptrm.
ENDIF.

*FOR BANK ADDRESS
SELECT  SINGLE banka
provz
stras
ort01
brnch
INTO (v_banka, v_provz, v_stras, v_ort01,v_brnch)
FROM bnka
WHERE bankl = v_bankl.

**** TOTAL AMOUNT IN WORDS
IF v_val IS NOT INITIAL.
IF v_waerk NE 'INR'.
CALL FUNCTION 'SPELL_AMOUNT'
EXPORTING
amount          = v_val
currency        = v_waerk
*   FILLER          = ' '
*   LANGUAGE        = SY-LANGU
IMPORTING
in_words        = v_words1
EXCEPTIONS
not_found       = 1
too_large       = 2
OTHERS          = 3
.
IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.
IF v_words1-decimal NE 0.
CONCATENATE v_words1-word 'And' v_words1-decword 'Cents Only'INTO v_words2 SEPARATED BY space.
ELSE.
CONCATENATE v_words1-word 'Only' INTO v_words2 SEPARATED BY space.
ENDIF.

ELSEIF v_waerk EQ 'INR'.
CALL FUNCTION 'ZSPELL_AMOUNT'
EXPORTING
amount = v_val
IMPORTING
words  = v_amt
wort   = v_words
EXCEPTIONS
exceed = 1
OTHERS = 2.
IF sy-subrc <> 0.
*      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*      WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
ENDIF.
IF v_words EQ 'ZERO'.
CONCATENATE  v_amt  'Only'  INTO v_words2 SEPARATED BY space.
ELSE.
CONCATENATE v_amt 'And' v_words 'Paise Only' INTO v_words2 SEPARATED BY space.
ENDIF.
ENDIF.

ELSE.
IF v_waerk NE 'INR'.
CALL FUNCTION 'SPELL_AMOUNT'
EXPORTING
amount          = v_netwr
currency        = v_waerk
*     FILLER          = ' '
*     LANGUAGE        = SY-LANGU
IMPORTING
in_words        = v_words1
EXCEPTIONS
not_found       = 1
too_large       = 2
OTHERS          = 3
.
IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.
IF v_words1-decimal NE 0.
CONCATENATE v_words1-word 'And' v_words1-decword 'Cents Only'INTO v_words2 SEPARATED BY space.
ELSE.
CONCATENATE v_words1-word 'Only' INTO v_words2 SEPARATED BY space.
ENDIF.

ELSEIF v_waerk EQ 'INR'.
CALL FUNCTION 'ZSPELL_AMOUNT'
EXPORTING
amount = v_netwr
IMPORTING
words  = v_amt
wort   = v_words
EXCEPTIONS
exceed = 1
OTHERS = 2.
IF sy-subrc <> 0.
*      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*      WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
ENDIF.
IF v_words EQ 'ZERO'.
CONCATENATE  v_amt  'Only'  INTO v_words2 SEPARATED BY space.
ELSE.
CONCATENATE v_amt 'And' v_words 'Paise Only' INTO v_words SEPARATED BY space.
ENDIF.
ENDIF.
ENDIF.

***CONDENSE v_words.
***IF v_words EQ 'ZERO'.
***  CONCATENATE  v_amt  'ONLY'  INTO wort1.
***
***ELSEIF
***v_waerk EQ 'USD'OR v_waerk EQ 'EUR'.
***
***
***
***  CONCATENATE  v_amt  'POINT'  v_words  'ONLY'  INTO wort1
***  SEPARATED BY space.
***
***ELSEIF
***v_waerk EQ 'INR'.
***  CONCATENATE  v_amt  'POINT'  v_words  'ONLY'  INTO wort1
***  SEPARATED BY space.
***
***ELSEIF
***v_waerk EQ 'GBP'.
***  CONCATENATE  v_amt  'POINT'  v_words  'ONLY'  INTO wort1
***  SEPARATED BY space.
***
***ENDIF.

break obtdev1.
SPLIT v_words2 AT space INTO TABLE it_wort1.
CLEAR v_words2.
LOOP AT it_wort1.
IF it_wort1-wort IS NOT INITIAL.
it_wort_length = STRLEN( it_wort1-wort ).
IF v_word3 IS INITIAL.
v_words2_length = STRLEN( v_words2 ).
IF v_words2_length LE 36.
total_length = it_wort_length + v_words2_length.
IF total_length LE 36.
IF v_words2 IS INITIAL.
CONCATENATE v_words2 it_wort1-wort INTO v_words2.
ELSE.
CONCATENATE v_words2 it_wort1-wort INTO v_words2 SEPARATED BY '_'.
ENDIF.
ELSE.
IF v_word3 IS INITIAL.
CONCATENATE v_word3 it_wort1-wort INTO v_word3.
ELSE.
CONCATENATE v_word3 it_wort1-wort INTO v_word3 SEPARATED BY '_'.
ENDIF.
ENDIF.
else.
IF v_word3 IS INITIAL.
CONCATENATE v_word3 it_wort1-wort INTO v_word3.
ELSE.
CONCATENATE v_word3 it_wort1-wort INTO v_word3 SEPARATED BY '_'.
ENDIF.

ENDIF.
ELSE.
IF v_word3 IS INITIAL.
CONCATENATE v_word3 it_wort1-wort INTO v_word3.
ELSE.
CONCATENATE v_word3 it_wort1-wort INTO v_word3 SEPARATED BY '_'.
ENDIF.
ENDIF.
ENDIF.
ENDLOOP.







