

CLEAR:
t_qty,
v_tot,
v_total.

DATA : NETWR TYPE P DECIMALS 3.
SELECT SINGLE waerk FROM vbrk
INTO   v_waerk
WHERE vbeln = wa_vbrp-vbeln.
*BREAK PMG-BP.

LOOP AT i_vbrp INTO wa_vbrp.
  t_qty = t_qty + wa_vbrp-fkimg.
  v_tot = v_tot + wa_vbrp-netwr.
  WRITE v_tot TO v_total CURRENCY v_waerk.
ENDLOOP.


IF wasteind = 'X'.
  CLEAR t_qty.
  LOOP AT i_vbrp INTO wa_vbrp.
    t_qty = t_qty + wa_vbrp-fklmg.
  ENDLOOP.

ENDIF.



















