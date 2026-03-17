*BREAK-POINT.
select single HSN_SAC
   from bseg
   into (v_hsn)
*    where bukrs = WA_ITEM-bukrs
      WHERE BELNR = WA_ITEM-belnr
      AND buzei = wa_item-buzei
      and GJAHR = WA_ITEM-GJAHR
      and ( KOART = 'K' or KOART = 'S' or KOART = 'D' )
      and ktosl = ' '.

















