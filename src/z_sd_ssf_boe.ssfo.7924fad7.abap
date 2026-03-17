DATA:lc_adrnr TYPE t001-adrnr,
     lc_werks TYPE vbrp-werks.

SELECT SINGLE werks FROM vbrp INTO lc_werks
        WHERE vbeln EQ wa_zadvmuth-vbeln.

SELECT SINGLE adrnr FROM t001w INTO lc_adrnr
             WHERE werks = lc_werks.

SELECT SINGLE * FROM adrc INTO wa_adrc
        WHERE addrnumber = lc_adrnr.

CLEAR  v_country.
SELECT SINGLE landx FROM t005t
  INTO v_country
  WHERE spras = sy-langu
   AND  land1 = wa_adrc-country.

CLEAR  v_region.
SELECT SINGLE bezei FROM t005u
  INTO v_region
  WHERE spras = sy-langu
   AND  land1 = wa_adrc-country
   AND  bland = wa_adrc-region.









