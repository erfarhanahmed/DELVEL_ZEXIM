
if wa_item-matnr is not INITIAL
  and wa_item-werks is NOT INITIAL.
CALL FUNCTION 'J_1IG_GET_HSN_SAC'
 EXPORTING
   IM_MATNR         = wa_item-matnr
   IM_WERKS         = wa_item-werks
*   IM_ASNUM         =
*   IM_COUNTRY       = 'IN'
 IMPORTING
   EX_HSN_SAC       = v_hsn
          .
endif.





















