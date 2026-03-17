

DATA : lv_qty1 TYPE j_2iintgr,
       lv_qty2 TYPE j_2iintgr.
BREAK pmg-bp.
*BREAK PMG-PM02.
LOOP AT it_final INTO wa_final.

 if lv_qty1 is INITIAL.
   if SY-TABIX ne 1.
   wa_final-qty_beg = lv_qty2.
   endif.
 wa_final-qty_cls = wa_final-qty_beg + wa_final-mfrqty.
    wa_final-ztotprd = wa_final-qty_cls.
*   wa_final-ZTOT_SAL = WA_FINAL-SENDQTY + wa_final-zcaptve.

   wa_final-qty_cls = wa_final-ztotprd - wa_final-ZTOT_SAL.
 move : wa_final-qty_cls to lv_qty1.

MODIFY it_final INDEX sy-tabix FROM wa_final
                            TRANSPORTING
                            qty_cls
                            qty_beg
                            ztot_sal
                            ztotprd.
clear : lv_qty2.

 else.

   move : lv_qty1 to wa_final-qty_beg.

   wa_final-qty_cls = wa_final-qty_beg + wa_final-mfrqty.
   wa_final-ztotprd = wa_final-qty_cls.
*   wa_final-ZTOT_SAL = WA_FINAL-SENDQTY + wa_final-zcaptve.

   wa_final-qty_cls = wa_final-ztotprd - wa_final-ZTOT_SAL.
          lv_qty2 = wa_final-qty_cls.
   MODIFY it_final INDEX sy-tabix FROM wa_final
                             TRANSPORTING
                             qty_beg
                             qty_cls
                             ztot_sal
                             ztotprd.



 clear: lv_qty1,
        wa_final-sendqty,
        wa_final-zcaptve,
        wa_final-zexport.

endif.
clear wa_final.
ENDLOOP.
