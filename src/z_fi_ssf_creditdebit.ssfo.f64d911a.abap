

data :  v_word(100) type  c,
        v_wort  type wort.

call function 'ZSPELL_AMOUNT'
 exporting
   amount          = v_tot_amt1
 importing
   words           = v_word
   wort            = v_wort.
if sy-subrc <> 0.
* Implement suitable error handling here
endif.

concatenate v_word 'AND'  v_wort 'PAISE' into v_tot_word separated by space.











































