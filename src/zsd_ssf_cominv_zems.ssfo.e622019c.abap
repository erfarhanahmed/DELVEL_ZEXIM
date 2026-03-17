break spddev01.
READ TABLE i_vbrp INTO wa_vbrp INDEX 1.
IF wa_vbrp-werks EQ 1100 OR
   wa_vbrp-werks EQ 1101 OR
   wa_vbrp-werks EQ 1110 OR
   wa_vbrp-werks EQ 1111 .

  DATA : wat TYPE vbrk.

  SELECT SINGLE * FROM vbrk INTO wat WHERE vbeln = wa_vbrp-vbeln
  AND   fkart = 'ZF54'.
  IF sy-subrc IS INITIAL.
    wasteind = 'X'.
  ENDIF.
ENDIF.






















