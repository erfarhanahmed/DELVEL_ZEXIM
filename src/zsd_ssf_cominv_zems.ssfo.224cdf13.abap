
SELECT addrnumber
       name1
       street
       city1
       post_code1
       tel_number
       fax_number
       country
  FROM adrc
  INTO CORRESPONDING FIELDS OF TABLE i_adrc
 WHERE addrnumber EQ v_adrnr.

READ TABLE i_adrc INTO wa_adrc WITH KEY addrnumber = v_adrnr.

MOVE:
wa_adrc-name1       TO v_name1,
wa_adrc-street      TO v_street,
wa_adrc-city1       TO v_city1,
wa_adrc-post_code1  TO v_post_code1,
wa_adrc-tel_number  TO v_tel_number,
wa_adrc-fax_number  TO v_fax_number,
wa_adrc-country     TO v_country.


SELECT SINGLE landx
INTO v_landx
FROM t005t
WHERE land1 EQ v_country
AND   spras EQ 'EN'.

CALL FUNCTION '2054_TRANSLATE_2_UPPERCASE'
  EXPORTING
    i_string = v_landx
  IMPORTING
    e_string = v_landx.

SELECT SINGLE landx
INTO v_landx1
FROM t005t
WHERE land1 EQ t_zadvmuth-zbland1
AND spras EQ 'EN'.

CALL FUNCTION '2054_TRANSLATE_2_UPPERCASE'
  EXPORTING
    i_string = v_landx1
  IMPORTING
    e_string = v_landx1.


SELECT SINGLE landx
INTO v_landx3
FROM t005t
WHERE land1 EQ t_zadvmuth-zsland1
AND spras   EQ 'EN'.

CALL FUNCTION '2054_TRANSLATE_2_UPPERCASE'
  EXPORTING
    i_string = v_landx3
  IMPORTING
    e_string = v_landx3.


SELECT SINGLE landx
INTO v_landx5
FROM t005t
WHERE land1 EQ t_zadvmuth-znland1
AND spras EQ 'EN'.

CALL FUNCTION '2054_TRANSLATE_2_UPPERCASE'
  EXPORTING
    i_string = v_landx5
  IMPORTING
    e_string = v_landx5.

*---REGION
*break pmg-bp.
TABLES:vbrk,
vbrp,
vbak.

SELECT SINGLE * FROM vbrk  WHERE vbeln = t_vbrp-vbeln.
IF vbrk-fkart EQ 'ZF52'.
  DATA : v_bstnk TYPE vbrk-vbeln.
  SELECT SINGLE * FROM vbrp WHERE vbeln = vbrk-vbeln.
  SELECT SINGLE bstnk FROM vbak INTO v_bstnk WHERE vbeln = vbrp-vgbel.
  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = v_bstnk
    IMPORTING
      output = v_bstnk.


  SELECT *
  FROM vbrp
  INTO TABLE i_vbrp
  WHERE vbeln = v_bstnk.

  IF sy-subrc IS NOT  INITIAL.

    indzf52 = 'X'.
    SELECT *
    FROM vbrp
    INTO TABLE i_vbrp
    WHERE vbeln = t_vbrp-vbeln.

  ENDIF.

ELSE.
  SELECT *
  FROM vbrp
  INTO TABLE i_vbrp
  WHERE vbeln = t_vbrp-vbeln.
ENDIF.
READ TABLE i_vbrp INTO wa_vbrp INDEX 1.
IF wa_vbrp-werks NE  1100 AND
   wa_vbrp-werks NE  1101 AND
   wa_vbrp-werks NE  1110 AND
   wa_vbrp-werks NE  1111 .
  cntother = 'X'.
ENDIF.

SELECT SINGLE butxt adrnr
FROM t001 INTO (v_textname,v_adrnr1)
WHERE bukrs = t_zadvmuth-bukrs.

SELECT SINGLE bezei
INTO v_landx2
FROM t005u
WHERE bland EQ t_zadvmuth-zbregio.

CALL FUNCTION '2054_TRANSLATE_2_UPPERCASE'
  EXPORTING
    i_string = v_landx2
  IMPORTING
    e_string = v_landx2.

SELECT SINGLE bezei
INTO v_landx4
FROM t005u
WHERE bland EQ t_zadvmuth-zsregio.

CALL FUNCTION '2054_TRANSLATE_2_UPPERCASE'
  EXPORTING
    i_string = v_landx4
  IMPORTING
    e_string = v_landx4.

SELECT SINGLE bezei
INTO v_landx6
FROM t005u
WHERE bland EQ t_zadvmuth-znregio.

CALL FUNCTION '2054_TRANSLATE_2_UPPERCASE'
  EXPORTING
    i_string = v_landx6
  IMPORTING
    e_string = v_landx6.


SELECT SINGLE bezei
INTO v_regio1
FROM t005u
WHERE land1 EQ v_country
AND   bland EQ v_regio.

CALL FUNCTION '2054_TRANSLATE_2_UPPERCASE'
  EXPORTING
    i_string = v_regio1
  IMPORTING
    e_string = v_regio1.

SELECT SINGLE  spart INTO v_spras FROM vbak
WHERE vbeln EQ v_aubel
AND   spart IN (10, 15).

IF v_spras IS INITIAL.
  v1_text = ' '.
ELSE.
  v1_text = 'EMPTY HARD GELATIN CAPSULES'.
ENDIF.



*added on 17.04.2015*
DESCRIBE table I_VBRP lines v_line.
*ended of 17.04.20415*
