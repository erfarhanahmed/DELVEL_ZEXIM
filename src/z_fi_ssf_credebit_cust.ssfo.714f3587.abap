
CLEAR:V_HSN.

SELECT SINGLE HSN_SAC FROM BSEG
  INTO V_HSN
  WHERE BELNR = WA_ITEM-BELNR AND
        gjahr = wa_item-gjahr AND
        HSN_SAC <> ''.




















