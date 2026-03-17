

SELECT SINGLE werks INTO v_werks FROM zplant
WHERE bukrs = v_bukrs.

SELECT SINGLE  adrnr INTO v1_adrnr FROM t001w
WHERE werks = v_werks.

SELECT SINGLE name1 name2 city1 post_code1 street tel_number
fax_number country  region
INTO (v1_name1, v1_name2, v1_city1,
v1_post_code1, v1_street,
v1_tel_number, v1_fax_number,
v1_country, v1_region)
FROM adrc WHERE addrnumber = v1_adrnr.

***COUNTRY

SELECT SINGLE landx INTO v1_landx FROM t005t
WHERE land1 EQ v1_country
AND spras EQ 'EN'.

****REGION

SELECT SINGLE bezei INTO v1_regio FROM t005u
WHERE bland EQ v1_region
AND land1 EQ v1_country
AND spras EQ 'EN'.











