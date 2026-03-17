
v_sno = v_sno + 1.

V_TOT_AMT = V_TOT_AMT + WA_ITEM-NETWR.

data : v_knumv type konv-knumv.
*       v_kawrt type konv-kawrt,
*       v_kbetr type konv-kbetr.

select single knumv
         from ekko
         into v_knumv
        where ebeln = wa_item-ebeln.

*select single kawrt
*              kbetr
*         from konv
*         into (v_kawrt,
*               v_kbetr)
*        where knumv = v_knumv
*          and kposn = wa_item-ebelp.

CONCATENATE wa_item-ebeln wa_item-ebelp INTO v_textid.












