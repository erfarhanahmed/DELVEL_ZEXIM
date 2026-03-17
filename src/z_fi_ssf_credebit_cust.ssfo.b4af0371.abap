
*BREAK-POINT.

READ TABLE lt_bseg into lw_bseg with key "bukrs = wa_item-bukrs
                                         belnr = wa_item-belnr
                                         GJAHR = wa_item-GJAHR.
*                                         BUZEI = wa_item-BUZEI.


IF lw_bseg-PSWSL = 'USD' .
  lv_syb = '36'.
*  ELSEIF lw_bseg-pswsl = 'INR'.
*    lv_syb = .
    ELSEIF lw_bseg-pswsl = 'GBP'.
      lv_syb = '163'.
      elseif lw_bseg-pswsl = 'YEN'.
        lv_syb = '165'.
          ELSEIF lw_bseg-pswsl = 'EUR'.
            lv_syb = '156'.
ENDIF.





