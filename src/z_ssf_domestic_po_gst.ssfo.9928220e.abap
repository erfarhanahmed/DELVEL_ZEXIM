DATA : v_words TYPE string,
       v_wort  TYPE string,
       v_cur   TYPE char10,
       v_pas   TYPE char10.

v_tot_amt = V_SUBTOTAL + v_totsgst + v_totigst
+ v_totcgst + v_totfrt + v_totpf + v_totcess .
*+ v_totcom.
if v_tot_amt is not INITIAL.

CALL FUNCTION 'HR_IN_ROUND_AMT'
  EXPORTING
    amount        = v_tot_amt
    rndoff        = 100
   RNDLMT        = 'N'
 IMPORTING
   RETAMT        = v_tot_amt
*   DLTAMT        =
          .

endif.



CASE wa_head-waers.
  WHEN 'INR'.
    v_cur = 'RUPEES'.
    v_pas = 'PAISE'.
  WHEN 'USD' OR 'USDN'.
    v_cur = 'DOLLAR'.
    v_pas = 'CENTS'.
  WHEN 'EUR'.
    v_cur = 'EUROS'.
  WHEN 'JPY'.
    v_cur = 'YENS'.
ENDCASE.

break pmg-abap02.

DATA : w_curx  TYPE tcurx.

CLEAR : w_curx.
SELECT SINGLE *
         FROM tcurx
         INTO w_curx
        WHERE currkey EQ wa_head-waers.

IF sy-subrc IS INITIAL.
  IF w_curx-currdec NE '2'.
    CASE w_curx-currdec.
      WHEN '5'.
        v_tot_amt = v_tot_amt / 1000.
      WHEN '4'.
        v_tot_amt = v_tot_amt / 100.
      WHEN '3'.
        v_tot_amt = v_tot_amt / 10.
      WHEN '1'.
        v_tot_amt = v_tot_amt * 10.
      WHEN '0'.
        v_tot_amt = v_tot_amt * 100.
    ENDCASE.
  ENDIF.
ENDIF.

CALL FUNCTION 'ZSPELL_AMOUNT'
  EXPORTING
    amount    = v_tot_amt
  IMPORTING
    words     = v_words
    wort      = v_wort
  EXCEPTIONS
    not_found = 1
    too_large = 2
    OTHERS    = 3.
IF sy-subrc = 0.
  IF v_wort NE space.
    CONCATENATE
    v_cur v_words 'AND' v_wort v_pas 'ONLY' INTO v_amt SEPARATED BY space..
  ELSE.
    CONCATENATE v_cur v_words 'ONLY' INTO v_amt SEPARATED BY space.
  ENDIF.
ENDIF.












