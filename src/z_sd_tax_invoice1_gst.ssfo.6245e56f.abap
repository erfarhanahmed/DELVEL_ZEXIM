
break pmg-bp.
READ TABLE t_item INTO w_item INDEX 1.

*SELECT SINGLE zzfterms
*         FROM vbak
*         INTO v_zzfterms
*        WHERE vbeln EQ w_item-aubel.

SELECT SINGLE vbeln
              xblnr
              bukrs
              zterm
         FROM vbrk
         INTO (v_vbeln,v_xblnr,v_bukrs,v_zterm)
        WHERE vbeln = w_header-vbeln.

*  *  *  Date and time of removal
SELECT SINGLE vbelv FROM vbfa INTO v_vbelv
  WHERE vbeln = v_vbeln
  AND    vbtyp_v = 'J'.
SELECT SINGLE budat cputm FROM mkpf INTO
  (v_budat,v_cputm) WHERE
      le_vbeln = v_vbelv.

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

    CALL FUNCTION 'Z_GST_REGION'
      EXPORTING
        im_sregio = wa_consignee-region
      IMPORTING
        ex_gregio = wa_consignee-region.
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

select single LANDX from T005T into v_country where
        LAND1 = wa_biladrc-country
     and SPRAS ='EN'.
*--State description

CLEAR:v_bstate.
SELECT SINGLE bezei
              FROM t005u
              INTO v_bstate
              WHERE spras EQ 'EN' AND
                    land1 EQ wa_biladrc-country AND
                    bland EQ wa_biladrc-region.


    CALL FUNCTION 'Z_GST_REGION'
      EXPORTING
        im_sregio = WA_BILADRC-region
      IMPORTING
        ex_gregio = WA_BILADRC-region.

**Added on 27.12.2017 as per 303840
SELECT SINGLE  adrnr kunnr
FROM vbpa
INTO (v_shaddr,v_shkunnr)
WHERE parvw = 'ZH'
AND vbeln = w_header-vbeln.
if sy-subrc Ne '0'.
"End
SELECT SINGLE  adrnr kunnr
FROM vbpa
INTO (v_shaddr,v_shkunnr)
WHERE parvw = 'WE'
AND vbeln = w_header-vbeln.

ENDIF.

*BREAK-POINT.
SELECT SINGLE *
FROM adrc
INTO wa_shadrc
WHERE addrnumber = v_shaddr.

select single LANDX from T005T into v_country1 where
         LAND1 = wa_biladrc-country and SPRAS = 'EN'.
********DRUG LIC NO********
SELECT SINGLE zdl1no urnno FROM zcust_data INTO (v_drug2,v_urnno2)
                      WHERE kunnr = v_shkunnr.
***
****gstin no
SELECT SINGLE stcd3 J_1IPANNO FROM kna1
  INTO (v_shstdc3,v_J_1IPANNO) WHERE kunnr = v_shkunnr.
***SHIPPING STATECODE

*--State description

CLEAR:dstate.
SELECT SINGLE bezei
              FROM t005u
              INTO dstate
              WHERE spras EQ 'EN' AND
                    land1 EQ wa_shadrc-country AND
                    bland EQ wa_shadrc-region.

      CALL FUNCTION 'Z_GST_REGION'
      EXPORTING
        im_sregio = wa_shadrc-region
      IMPORTING
        ex_gregio = wa_shadrc-region.

*Insert begin Gurpreet 25.09.2017
*-- Bond/LUT
CLEAR:WA_STXH1,wa_lines1.
refresh:it_lines1.
SELECT SINGLE * from stxh INTO wa_stxh1
                        WHERE tdname = w_header-vbeln
                        and   TDSPRAS = 'EN'
                        AND   TDID = '0008'
                        AND   TDOBJECT = 'VBBK'.

IF WA_STXH1 IS NOT INITIAL.
  CALL FUNCTION 'READ_TEXT'
    EXPORTING
      id                            = wa_stxh1-TDID
      language                      = SY-LANGU
      NAME                          = wa_stxh1-TDNAME
      OBJECT                        = wa_stxh1-TDOBJECT
    TABLES
      lines                         = IT_LINES1.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

LOOP AT IT_LINES1 INTO WA_LINES1.
  IF SY-TABIX = '1'.
   V_TEXTLUT = WA_LINES1-TDLINE.
  ELSE.
   CONCATENATE V_TEXTLUT WA_LINES1-TDLINE INTO V_TEXTLUT SEPARATED BY
' '.
  ENDIF.
ENDLOOP.
ENDIF.

CLEAR:WA_STXH1,wa_lines1.
refresh:it_lines1.
SELECT SINGLE * from stxh INTO wa_stxh1
                        WHERE tdname = w_header-vbeln
                        and   TDSPRAS = 'EN'
                        AND   TDID = '0009'
                        AND   TDOBJECT = 'VBBK'.

IF WA_STXH1 IS NOT INITIAL.
  CALL FUNCTION 'READ_TEXT'
    EXPORTING
      id                            = wa_stxh1-TDID
      language                      = SY-LANGU
      NAME                          = wa_stxh1-TDNAME
      OBJECT                        = wa_stxh1-TDOBJECT
    TABLES
      lines                         = IT_LINES1.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

LOOP AT IT_LINES1 INTO WA_LINES1.
  IF SY-TABIX = '1'.
   V_TEXTval = WA_LINES1-TDLINE.
  ELSE.
   CONCATENATE V_TEXTval WA_LINES1-TDLINE INTO V_TEXTval SEPARATED BY
' '.
  ENDIF.
ENDLOOP.
ENDIF.

CLEAR:WA_STXH1,wa_lines1.
refresh:it_lines1.
SELECT SINGLE * from stxh INTO wa_stxh1
                        WHERE tdname = w_header-vbeln
                        and   TDSPRAS = 'EN'
                        AND   TDID = '0020'
                        AND   TDOBJECT = 'VBBK'.

IF WA_STXH1 IS NOT INITIAL.
  CALL FUNCTION 'READ_TEXT'
    EXPORTING
      id                            = wa_stxh1-TDID
      language                      = SY-LANGU
      NAME                          = wa_stxh1-TDNAME
      OBJECT                        = wa_stxh1-TDOBJECT
    TABLES
      lines                         = IT_LINES1.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

LOOP AT IT_LINES1 INTO WA_LINES1.
  IF SY-TABIX = '1'.
   V_TEXTlutval = WA_LINES1-TDLINE.
  ELSE.
   CONCATENATE V_TEXTlutval WA_LINES1-TDLINE INTO V_TEXTlutval
SEPARATED BY ' '.
  ENDIF.
ENDLOOP.
ENDIF.
*Insert end Gurpreet 25.09.2017
***************Added by Sreenivasulu 21.04.203************
CALL FUNCTION 'READ_TEXT'
  EXPORTING
*   CLIENT                        = SY-MANDT
    id                            = 'ST'
    language                      = 'E'
    NAME                          = 'PL NO'
    OBJECT                        = 'TEXT'
*   ARCHIVE_HANDLE                = 0
*   LOCAL_CAT                     = ' '
* IMPORTING
*   HEADER                        =
*   OLD_LINE_COUNTER              =
  TABLES
    lines                         = IT_LINES1
 EXCEPTIONS
   ID                            = 1
   LANGUAGE                      = 2
   NAME                          = 3
   NOT_FOUND                     = 4
   OBJECT                        = 5
   REFERENCE_CHECK               = 6
   WRONG_ACCESS_TO_ARCHIVE       = 7
   OTHERS                        = 8
          .

READ TABLE IT_LINES1 into wa_LINES1 INDEX 1.

IF sy-subrc = 0.
lv_PLNo =  wa_LINES1-tdline.
* Implement suitable error handling here
ENDIF.

***************Ended by Sreenivasulu 21.04.203************
