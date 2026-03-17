
tables:bseg.
READ TABLE I_ITEM INTO  WA_ITEM INDEX 1.
*BREAK-POINT.
 select single BUKRS BELNR GJAHR BUZEI BSCHL SHKZG
   from bseg
   into (v_BUKRS,v_BELNR,v_GJAHR,v_BUZEI,v_bschl,v_SHKZG)
*    where bukrs = WA_ITEM-bukrs
      WHERE BELNR = WA_ITEM-belnr
      and GJAHR = WA_ITEM-GJAHR
      and ( KOART = 'K' or KOART = 'D' ).
*
*   BREAK-POINT.
*select single HSN_SAC
*   from bseg
*   into (v_hsn)
**    where bukrs = WA_ITEM-bukrs
*      WHERE BELNR = WA_ITEM-belnr
*      and GJAHR = WA_ITEM-GJAHR
*      and ( KOART = 'K' or KOART = 'S'  )
*      and ktosl = ' '.
*
**

*      and BUZEI = WA_ITEM-BUZEI.

*  if v_bschl <> 0.
*     if v_bschl = '21'.
*        v_title = 'DEBIT NOTE'.
*         V_title1 = 'Debit Note No' .
*         V_title2 = 'Debit Note Date'.
*     ENDIF.
*     if v_bschl = '31'.
*        v_title = 'CREDIT NOTE'.
*         V_title1 = 'Credit Note No' .
*         V_title2 = 'Credit Note Date'.
*     ENDIF.
    if v_bschl <> 0.
      if v_SHKZG = 'H'.
         v_title = 'CREDIT NOTE'.
         V_title1 = 'Credit Note No' .
         v_VCN    = 'VCN'.
         V_title2 = 'Credit Note Date'.
      ENDIF.
       if v_SHKZG = 'S'.
         v_title = 'DEBIT NOTE'.
         V_title1 = 'Debit Note No' .
         v_VCN    = 'VDN'.
         V_title2 = 'Debit Note Date'.
endif.
  ENDIF.
*select HSN_SAC
*   from bseg
*   into it_bs
*  FOR ALL ENTRIES IN i_item
**    where bukrs = WA_ITEM-bukrs
*      WHERE BELNR = i_ITEM-belnr
*      and GJAHR = i_ITEM-GJAHR
*      and ( KOART = 'K' or KOART = 'S'  )
*      and ktosl = ' '.
