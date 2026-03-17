
*READ TABLE IT_SO INTO WA_SO WITH KEY BELNR = WA_MHND-BELNR.

READ TABLE it_so INTO wa_so WITh KEY belnr = WA_MHND-BELNR.
if sy-subrc = 0.
v_po = wa_so-bstnk.
else.

  SELECT SINGLE
*    a~bukrs
*    a~kunnr
*    a~belnr
    c~bstnk
*    a~zuonr   " assignment
*    b~AUBEL   "Sales Document
    INTO v_po
*    from bseg as a
    from vbrp as b
    INNER JOIN vbak as c
      on c~vbeln = b~aubel
    where b~vbeln  = wa_mhnd-ZUONR.



*CLEAR v_po.
  ENDIF.














