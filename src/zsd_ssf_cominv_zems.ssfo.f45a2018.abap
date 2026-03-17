
TABLES:
zepcgat,
zlicmast.


brgew1 = t_zadvmuth-brgew.
ntgew1 = t_zadvmuth-ntgew.

SELECT SINGLE zalno INTO v_zalno FROM zepcgat
WHERE vbeln  = t_vbrk-vbeln.


CALL FUNCTION 'ZSPELL_AMOUNT'
EXPORTING
amount = v_tot
IMPORTING
words  = words
wort   = wort
EXCEPTIONS
exceed = 1
OTHERS = 2.

CONDENSE wort.

IF wort EQ 'ZERO'.
CONCATENATE  words  'ONLY'  INTO wort1.
ELSEIF t_vbrk-waerk EQ 'USD'OR t_vbrk-waerk EQ 'EUR'.
CONCATENATE  words  'AND'  wort  'CENTS ONLY'  INTO wort1  SEPARATED BY space.
ELSEIF t_vbrk-waerk EQ 'INR'.
CONCATENATE  words  'AND'  wort  'PAISE ONLY'  INTO wort1  SEPARATED BY space.
ELSEIF t_vbrk-waerk EQ 'GBP'.
CONCATENATE  words  'AND'  wort  'PENCE ONLY'  INTO wort1    SEPARATED BY space.
ENDIF.

v_mlno = wa_final-mlno.

*---LICENCE DESCRIPTION
SELECT SINGLE zldesc
INTO v_lic
FROM zlicmast
WHERE zlicty = t_zadvmuth-zlity.

vv_zalno = t_zadvmuti-zalno.
vv_zflno = t_zadvmuti-zflno.

*---getting EPCG Lic Date
SELECT SINGLE zlsdt INTO v_eplsdt FROM zepcgh WHERE zalno = v_zalno.

IF t_zadvmuti-zalno IS NOT INITIAL.
CONCATENATE 'No :' vv_zalno INTO vv1_zalno SEPARATED BY space.
SELECT SINGLE zlsdt FROM zadvmrh INTO v_lsdt WHERE zalno = vv_zalno.
ELSEIF t_zadvmuti-zflno IS NOT INITIAL.
CONCATENATE 'File No :'  vv_zflno INTO vv1_zalno SEPARATED BY space.
*---using the same variable for filedate
SELECT SINGLE zfldt FROM zadvmrh INTO v_lsdt WHERE zflno = vv_zflno.
ELSE.
vv1_zalno = ''.
ENDIF.












