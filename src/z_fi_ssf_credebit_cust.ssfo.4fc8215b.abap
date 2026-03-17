*BREAK-POINT.

DATA :  v_word(100) TYPE  c,
*        v_wor(100) TYPE  c,
        v_wort  TYPE wort.
*        v_wort1  TYPE wort.
**BREAK-POINT.
data: l_word(100) TYPE c,
      l_wort TYPE wort.

CALL FUNCTION 'ZSPELL_AMOUNT'
  EXPORTING
    amount = v_tot_amt1
  IMPORTING
    words  = v_word
    wort   = v_wort.
IF sy-subrc <> 0.
* Implement suitable error handling here
ENDIF.

CONCATENATE v_word 'AND'  v_wort 'PAISE' INTO v_tot_word
SEPARATED BY space.
*BREAK-POINT.

CALL FUNCTION 'ZSPELL_AMOUNT'
 EXPORTING
   AMOUNT          = v_tot_amt1
 IMPORTING
   WORDS           = l_word
   WORT            = l_wort.
IF sy-subrc <> 0.
* Implement suitable error handling here
ENDIF.

IF LW_BSEG-PSWSL = 'USD'.

CONCATENATE l_word 'DOLLAR' 'AND' l_wort 'CENTS'
INTO v_tot_word1 SEPARATED BY space.

ELSEIF LW_BSEG-PSWSL = 'GBP'.
CONCATENATE l_word 'POUNDS' 'AND' l_wort 'PENCE'
into v_tot_word1 SEPARATED BY space.
ELSEIF LW_BSEG-PSWSL = 'EUR'.
CONCATENATE l_word 'EUROS' 'AND' l_wort 'CENTS'
into v_tot_word1 SEPARATED BY space.
ENDIF.

*CONCATENATE l_word 'AND' l_wort into v_tot_word1
*SEPARATED BY space.

*data: lv_word type waers.
*wa_item-pswsl = lv_word.
*
*CALL FUNCTION 'SPELL_AMOUNT'
* EXPORTING
*   AMOUNT          = v_tot_amt1
*   CURRENCY        = lv_word
*   FILLER          = ' '
*   LANGUAGE        = SY-LANGU
* IMPORTING
*   IN_WORDS        = lv_word1
* EXCEPTIONS
*   NOT_FOUND       = 1
*   TOO_LARGE       = 2
*   OTHERS          = 3
*          .
*IF sy-subrc <> 0.
** Implement suitable error handling here
*ENDIF.
*
*
*
*BREAK-POINT.

























