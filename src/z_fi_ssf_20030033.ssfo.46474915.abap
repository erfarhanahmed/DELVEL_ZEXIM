

CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
  EXPORTING
    input  = w_prctr
  IMPORTING
    output = v_prctr.

SELECT SINGLE adrnr FROM t001w INTO v_adrnr WHERE werks = v_prctr.
SELECT addrnumber
name1
street
city1
post_code1
region
country
FROM adrc INTO CORRESPONDING FIELDS OF TABLE i_adrc
WHERE addrnumber EQ v_adrnr.


READ TABLE i_adrc INTO wa_adrc WITH KEY addrnumber = v_adrnr.


MOVE wa_adrc-name1  TO v_name1.
MOVE wa_adrc-street TO v_street.
MOVE wa_adrc-city1  TO v_city1.
MOVE wa_adrc-post_code1 TO v_post_code1.
MOVE wa_adrc-region  TO v_region.
MOVE wa_adrc-country TO v_country.

SELECT SINGLE landx  INTO v_landx FROM t005t
WHERE land1 EQ v_country
AND spras EQ 'EN'.

SELECT SINGLE bezei INTO v_bezei FROM t005u
WHERE bland EQ v_region
AND land1 EQ v_country.



























