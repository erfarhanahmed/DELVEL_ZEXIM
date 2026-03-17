break pmg-bp.
READ TABLE t_item INTO w_item INDEX 1.

*SELECT SINGLE zzfterms
*         FROM vbak
*         INTO v_zzfterms
*        WHERE vbeln EQ w_item-aubel.

SELECT SINGLE
              xblnr
              bukrs
              zterm
         FROM vbrk
         INTO (v_xblnr,v_bukrs,v_zterm)
        WHERE vbeln = w_header-vbeln.

*--Get the GSTIN
CALL FUNCTION 'J_1IG_GET_PLANT_DETAILS'
  EXPORTING
    im_werks  = w_item-werks
    im_bukrs  = v_bukrs
  IMPORTING
    ex_branch = lv_branch
    ex_gstin  = lv_gstin.

**--BUPLA Adress number
SELECT SINGLE *
              FROM j_1bbranch
              INTO wa_branch
              WHERE bukrs EQ v_bukrs AND
                    branch EQ lv_branch.



***********Payment Terms*********
SELECT SINGLE vtext FROM tvzbt INTO v_text1
WHERE zterm = v_zterm
AND spras = 'EN'.


*******Due Date

**IF v_zterm NE 'PV19'.
**
**v_due = v_tag + is_bil_invoice-hd_gen-bil_date.
**
**ELSE.
**
**v_due = is_bil_invoice-hd_gen-bil_date + 21.
**
**ENDIF.


**********Place of supply*****
SELECT SINGLE adrnr
  FROM vbpa
  INTO lv_adrnr
  WHERE vbeln = w_header-vbeln
      AND parvw = 'WE'.
SELECT SINGLE * FROM adrc INTO wa_consignee WHERE
                   addrnumber = lv_adrnr.

SELECT SINGLE bezei
        INTO v_place
         FROM t005u
       WHERE land1 = wa_consignee-country
       AND bland = wa_consignee-region
       AND spras = 'E'.

**************Billing Address
SELECT SINGLE  adrnr kunnr
FROM vbpa
INTO (v_biladdr,v_bilkunnr)
WHERE parvw = 'RE'
AND vbeln = w_header-vbeln.
********DRUG LIC NO********
SELECT SINGLE zdl1no urnno FROM zcust_data INTO (v_drug1,v_urnno1)
                      WHERE kunnr = v_bilkunnr.
***gstin no
SELECT SINGLE stcd3 J_1IPANNO FROM kna1
  INTO (v_bilstdc3,v_J_1IPANNO)
               WHERE kunnr = v_bilkunnr.
SELECT SINGLE *
FROM adrc
INTO wa_biladrc
WHERE addrnumber = v_biladdr.

*--State description
CALL FUNCTION 'Z_GST_REGION'
  EXPORTING
    im_sregio = wa_biladrc-region
  IMPORTING
    ex_gregio = wa_biladrc-region.

CLEAR:v_bstate.
SELECT SINGLE bezei
              FROM t005u
              INTO v_bstate
              WHERE spras EQ 'EN' AND
                    land1 EQ wa_biladrc-country AND
                    bland EQ wa_biladrc-region.




*********SHIPPING ADDRESS*********

SELECT SINGLE  adrnr kunnr
FROM vbpa
INTO (v_shaddr,v_shkunnr)
WHERE parvw = 'WE'
AND vbeln = w_header-vbeln.

SELECT SINGLE *
FROM adrc
INTO wa_shadrc
WHERE addrnumber = v_shaddr.

********DRUG LIC NO********
SELECT SINGLE zdl1no urnno FROM zcust_data INTO (v_drug2,v_urnno2)
                      WHERE kunnr = v_shkunnr.
***
****gstin no
SELECT SINGLE stcd3 J_1IPANNO FROM kna1
  INTO (v_shstdc3,v_J_1IPANNO) WHERE kunnr = v_shkunnr.
***SHIPPING STATECODE

*--State description
CALL FUNCTION 'Z_GST_REGION'
  EXPORTING
    im_sregio = wa_shadrc-region
  IMPORTING
    ex_gregio = wa_shadrc-region.
CLEAR:dstate.
SELECT SINGLE bezei
              FROM t005u
              INTO dstate
              WHERE spras EQ 'EN' AND
                    land1 EQ wa_shadrc-country AND
                    bland EQ wa_shadrc-region.
