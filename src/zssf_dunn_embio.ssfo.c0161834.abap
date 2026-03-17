CLEAR:v_amount.
    READ TABLE it_total2 INTO wa_total2 WITH KEY kunnr = wa_mhnd-kunnr.
    IF sy-subrc = 0.
      v_amount = wa_total2-dmbtr.
    ENDIF.






















