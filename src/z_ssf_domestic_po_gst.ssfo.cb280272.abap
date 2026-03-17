
SELECT SINGLE *
         FROM j_1imocomp
         INTO wa_mocomp
        WHERE bukrs = wa_head-bukrs
          AND werks = wa_item-werks.


CALL FUNCTION 'J_1IG_GET_PLANT_DETAILS'
  EXPORTING
    im_werks        = wa_item-werks
    im_bukrs        = wa_head-bukrs
 IMPORTING
*   EX_BRANCH       =
   EX_GSTIN        = v_wgstin
          .


















