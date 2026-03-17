*v_lasttot = v_totigstamt + v_totalamount.

IF FLAG EQ 'X'.
*    v_lasttot = v_tottaxable +
*            v_totsgstamt + v_totcgstamt."+ v_totigstamt
    v_lasttot = v_grosstotal +
            v_totsgstamt + v_totcgstamt."+ v_totigstamt

ELSE.
*v_lasttot = v_tottaxable + v_totigstamt +
*            v_totsgstamt + v_totcgstamt.

v_lasttot = v_grosstotal + v_totigstamt +
            v_totsgstamt + v_totcgstamt.
ENDIF.


















