
CLEAR  v_country.
SELECT SINGLE landx FROM t005t
  INTO v_country
  WHERE spras = sy-langu
  AND land1 = wa_adrc-country.


TRANSLATE v_country TO UPPER CASE.





















