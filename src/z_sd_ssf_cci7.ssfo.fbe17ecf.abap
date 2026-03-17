
*select single bstkd from vbkd into wa_bstkd where vbeln = v_vbeln.

*---- Other refernce
*data : initial type c.
*
*loop at it_matdesc1 into wa_matdesc1.
*
*
*if initial eq '' .
*move : wa_matdesc1-stlno to v_or.
*initial = 'X'.
*else.
*concatenate v_or ','wa_matdesc1-stlno into  v_or separated by space.
*endif.
*endloop.
*





















