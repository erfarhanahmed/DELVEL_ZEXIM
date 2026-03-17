DATA : lc_adrnr     TYPE t001w-adrnr.

SELECT SINGLE adrnr FROM t001w INTO lc_adrnr
             WHERE werks = v_werks.

SELECT SINGLE * FROM adrc INTO w_adrc
        WHERE addrnumber = lc_adrnr.

CLEAR  v_cntry.
SELECT SINGLE landx FROM t005t
  INTO v_cntry
  WHERE spras = sy-langu
   AND  land1 = w_adrc-country.

CLEAR  v_reg.
SELECT SINGLE bezei FROM t005u
  INTO v_reg
  WHERE spras = sy-langu
   AND  land1 = w_adrc-country
   AND  bland = w_adrc-region.






















