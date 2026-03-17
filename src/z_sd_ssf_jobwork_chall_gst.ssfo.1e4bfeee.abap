CLEar:lv_text.


CASE sfsy-copycount.
  WHEN '1'.
    LV_TEXT = 'ORIGINAL'.
  WHEN '2'.
    LV_TEXT = 'DUPLICATE'.
  WHEN '3'.
    LV_TEXT = 'TRIPLICATE'.
ENDCASE.
















