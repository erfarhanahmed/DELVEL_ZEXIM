select single * from zadvmuth1
                into wa_zadvmuth1
                where vbeln = p_vbeln.
BREAK pmg-ps02.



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






data : lv_ktext type tcurt-ktext.
v_tot = v_netwr.

call function 'ZSPELL_AMOUNT'
exporting
amount = v_tot
importing
words  = words
wort   = wort
exceptions
exceed = 1
others = 2.
condense wort.


call function 'WB2_READ_CURRENCY_TEXT'
 exporting
   currency                   = wa_vbrk-waerk
   i_bypassing_buffer         = 'X'
   i_refresh_buffer           = 'X'
 changing
   currency_text_short        = lv_ktext
*   CURRENCY_TEXT_LONG         =
 exceptions
   short_text_not_found       = 1
   long_text_not_found        = 2
   others                     = 3
          .
if sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
endif.


*break pmg-abap02.
if wort eq 'ZERO'.
concatenate  lv_ktext words  'ONLY'  into wort1 separated by space.
elseif wa_vbrk-waerk eq 'USD'or wa_vbrk-waerk eq 'EUR'.
concatenate  lv_ktext words  'AND'  wort  'CENTS ONLY'
                             into wort1  separated by space.
elseif wa_vbrk-waerk eq 'INR'.
concatenate  lv_ktext words  'AND'  wort  'PAISE ONLY'
                             into wort1  separated by space.
elseif wa_vbrk-waerk eq 'GBP'.
concatenate  lv_ktext words  'AND'  wort  'PENCE ONLY'
                             into wort1    separated by space.
endif.

clear v_fkdat.
if wa_zadvmuth-vbeln is not initial.
select single fkdat from vbrk
         into v_fkdat
         where vbeln = wa_zadvmuth-vbeln.

endif.








