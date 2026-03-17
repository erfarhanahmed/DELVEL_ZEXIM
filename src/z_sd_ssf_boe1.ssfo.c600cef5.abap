select single * from zadvmuth1
                into wa_zadvmuth1
                where vbeln = p_vbeln.




data:lc_adrnr type t001-adrnr.

clear lc_adrnr.

select single * from zadvmuth
         into wa_zadvmuth
        where vbeln = p_vbeln.

select single adrnr from t001 into lc_adrnr
             where bukrs = wa_zadvmuth-bukrs.

select single * from adrc
         into wa_adrc
        where addrnumber = lc_adrnr.






DATA : LV_KTEXT TYPE TCURT-KTEXT.
v_tot = v_netwr.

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


CALL FUNCTION 'WB2_READ_CURRENCY_TEXT'
 EXPORTING
   CURRENCY                   = WA_vbrk-waerk
   I_BYPASSING_BUFFER         = 'X'
   I_REFRESH_BUFFER           = 'X'
 CHANGING
   CURRENCY_TEXT_SHORT        = LV_KTEXT
*   CURRENCY_TEXT_LONG         =
 EXCEPTIONS
   SHORT_TEXT_NOT_FOUND       = 1
   LONG_TEXT_NOT_FOUND        = 2
   OTHERS                     = 3
          .
IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.


BREAK PMG-ABAP02.
IF wort EQ 'ZERO'.
CONCATENATE  LV_KTEXT words  'ONLY'  INTO wort1 SEPARATED BY SPACE.
ELSEIF WA_VBRK-waerk EQ 'USD'OR WA_VBRK-waerk EQ 'EUR'.
CONCATENATE  LV_KTEXT words  'AND'  wort  'CENTS ONLY'
                             INTO wort1  SEPARATED BY space.
ELSEIF WA_VBRK-waerk EQ 'INR'.
CONCATENATE  LV_KTEXT words  'AND'  wort  'PAISE ONLY'
                             INTO wort1  SEPARATED BY space.
ELSEIF WA_VBRK-waerk EQ 'GBP'.
CONCATENATE  LV_KTEXT words  'AND'  wort  'PENCE ONLY'
                             INTO wort1    SEPARATED BY space.
ENDIF.

clear v_fkdat.
if wa_zadvmuth-vbeln is NOT INITIAL.
select single fkdat from vbrk
         into v_fkdat
         where vbeln = wa_zadvmuth-vbeln.

ENDIF.





















