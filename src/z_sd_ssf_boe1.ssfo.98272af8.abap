

clear  v_country.
select single landx from t005t
  into v_country
  where spras = sy-langu
  and land1 = wa_adrc-country.

translate v_country to upper case.



















