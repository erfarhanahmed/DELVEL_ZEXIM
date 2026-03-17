*data : v_STR1 TYPE ADRC-STR_SUPPL1,
*       v_STR2 TYPE ADRC-STR_SUPPL2.


call function 'CONVERSION_EXIT_ALPHA_OUTPUT'
  exporting
    input  = w_prctr
  importing
    output = v_prctr.

select single adrnr from t001w into v_adrnr where werks = v_prctr.
select addrnumber
name1
CITY1
post_code1
street
STR_SUPPL1
STR_SUPPL2
region
country
from adrc into corresponding fields of table i_adrc
where addrnumber eq v_adrnr.


read table i_adrc into wa_adrc with key addrnumber = v_adrnr.

move wa_adrc-name1  to h_name1.
move wa_adrc-street to h_street.
move wa_adrc-STR_SUPPL1 to h_STR1.
move wa_adrc-STR_SUPPL2 to h_STR2.
move wa_adrc-city1  to h_city1.
move wa_adrc-post_code1 to h_post_code1.
move wa_adrc-region  to h_region.
move wa_adrc-country to h_country.

select single landx  into h_landx from t005t
where land1 eq h_country
and spras eq 'EN'.

select single bezei into h_bezei from t005u
where bland eq h_region
and land1 eq h_country.























