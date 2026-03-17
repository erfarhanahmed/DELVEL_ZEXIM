    v_totalamount =  w_item-tax_val + w_item-sgst_value +
                         w_item-igst_value + w_item-cgst_value.
*IF FLAG EQ 'X'.
*  v_totalamount =  w_item-sgst_value +
*                         w_item-cgst_value.
*
*ELSE.
*v_totalamount =  w_item-sgst_value +
*                         w_item-igst_value + w_item-cgst_value.
*ENDIF.
*BREAK-POINT.
v_grosstotal = w_item-kwert + v_grosstotal.
v_cgst_rate = w_item-cgst_rate.
v_sgst_rate = w_item-sgst_rate.
v_igst_rate = w_item-igst_rate.


v_tottaxable = v_tottaxable + w_item-tax_val."TOTAL TAXABLE
V_TOTCGSTAMT = V_TOTCGSTAMT + w_item-cgst_value."TOTAL CGST
V_TOTSGSTAMT = V_TOTSGSTAMT + w_item-Sgst_value."TOTAL SGST
V_TOTIGSTAMT = V_TOTIGSTAMT + w_item-Igst_value."TOTAL IGST

v_lasttot = v_grosstotal + v_totigstamt +
            v_totsgstamt + v_totcgstamt.


