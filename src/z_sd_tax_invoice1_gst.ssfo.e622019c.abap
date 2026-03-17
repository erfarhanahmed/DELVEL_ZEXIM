*SELECT SINGLE MAKTX FROM MAKT INTO V_MAKTX WHERE
*                        MATNR = W_ITEM-MATNR AND
*                        SPRAS = 'EN'.

*break pmg-bp.
LOOP AT t_item INTO w_item1 .
  IF v_flag IS INITIAL.
    AT FIRST.
      v_flag = 'X'.
    ENDAT.
  ENDIF.
ENDLOOP.











































