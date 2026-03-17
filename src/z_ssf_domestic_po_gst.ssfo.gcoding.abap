DATA : v_code TYPE char10.
DATA : v_code1 TYPE char10.
*sort it_tax by kposn ascending.
*BREAK pmg-bp.
** Get Vendor Address

*break pmg-bp.
MOVE : wa_head-lifnr TO v_code.
CALL FUNCTION 'Z_N_CD_ADDRESS'
  EXPORTING
    code     = v_code
    code_typ = 'V'
  IMPORTING
    eadrc    = wa_vadrc.
if v_code is NOT  INITIAL.
  select SINGLE stcd3
       from lfa1
       INTO  v_vengst
    where lifnr = v_code.
    endif.



*    if wa_vadrc is NOT INITIAL.
*      select single SMTP_ADDR
*        FROM adr6
*             into v_venmail
*        where ADDRNUMBER = wa_vadrc-ADRNR.
*    endif.

***************************adding on 20.05.2014

if wa_head-emlif is NOT INITIAL.
MOVE : wa_head-emlif TO v_code.
CALL FUNCTION 'Z_N_CD_ADDRESS'
  EXPORTING
    code     = v_code
    code_typ = 'V'
  IMPORTING
    eadrc    = wa_vend.

SELECT ADDRNUMBER
       TELNR_LONG
       from adr2
       INTO TABLE it_adr2
       WHERE ADDRNUMBER = wa_vend-adrnr.
  LOOP at it_adr2 INTO wa_adr2 .
*    MOVE : wa_adr2-TELNR_LONG to wa_vend-tel_number.
  ENDLOOP.
***************************end add

* Get Plant Address

else.

MOVE : wa_head-werks TO v_code.
CALL FUNCTION 'Z_N_CD_ADDRESS'
  EXPORTING
    code     = v_code
    code_typ = 'P'
  IMPORTING
    eadrc    = wa_padrc.

ENDIF.

read table it_item into wa_item index 1.
if "wa_item-pstyp = 'L' and
  wa_item-lblkz = 'X'.
  if wa_item-emlif is not INITIAL.
    MOVE : wa_item-emlif TO v_code1.
    if v_code1 is not INITIAL.
  CALL FUNCTION 'Z_N_CD_ADDRESS'
  EXPORTING
    code     = v_code1
    code_typ = 'V'
  IMPORTING
    eadrc    = wa_supply.

    endif.
    endif.
    endif.

    if v_code1 is NOT  INITIAL.
  select SINGLE stcd3
       from lfa1
       INTO  v_supgst
    where lifnr = v_code1.
    endif.

    if wa_vadrc is NOT INITIAL.
      select single SMTP_ADDR
        FROM adr6
             into v_supmail
        where ADDRNUMBER = wa_supply-ADRNR.
    endif.
    if wa_item-ebeln is not INITIAL.
      select single eindt
            from eket
           into v_deldate
          where ebeln = wa_item-ebeln.
      endif.
   if wa_vadrc-region is not INITIAL.
CALL FUNCTION 'Z_GST_REGION'
  EXPORTING
    im_sregio       = wa_vadrc-region
 IMPORTING
   EX_GREGIO       = wa_vadrc-region.
endif.
if wa_supply-region is not INITIAL.
  CALL FUNCTION 'Z_GST_REGION'
  EXPORTING
    im_sregio       = wa_supply-region
 IMPORTING
   EX_GREGIO       = wa_supply-region.
  endif.

************Added by Rajababu DATE : 22-03-2022***********************************
IF WA_HEAD-REGION IS NOT INITIAL.
  CALL FUNCTION 'Z_GST_REGION'
  EXPORTING
    im_sregio       = wa_head-region
 IMPORTING
   EX_GREGIO       = wa_region-region.
  endif.

*************************************************************
"Added by VSE 12-08-2025
*BREAK-POINT.
SELECT SINGLE WERKS
              LIFNR
              NAME1
              NAME2
              ADRNR
              STRAS
              MCOD2
              ORT01
              PSTLZ
              REGIO
              LAND1

FROM LFA1
  INTO WA_LFA1_ADR
  WHERE WERKS = WA_HEAD-RESWK.
*         AND LIFNR = WA_HEAD-LIFNR.

SELECT SINGLE smtp_addr
    FROM ADR6
    INTO wa_mail_lfa12
    WHERE ADDRNUMBER = WA_LFA1_ADR-ADRNR.

SELECT SINGLE TEL_NUMBER
              FAX_NUMBER
              FLAGCOMM6
              FLAGCOMM7
  FROM ADRC
  INTO WA_ADRC1
  WHERE ADDRNUMBER = WA_LFA1_ADR-ADRNR.

  SELECT SINGLE LANDX
     FROM  T005T
     INTO wa_landx2
     WHERE SPRAS = 'EN'
     AND LAND1 = WA_LFA1_ADR-LAND1.

  SELECT SINGLE BEZEI
     FROM  T005U
     INTO wa_regio2
     WHERE SPRAS = 'EN'
     AND LAND1 = WA_LFA1_ADR-LAND1
    AND BLAND = WA_LFA1_ADR-REGIO.

  SELECT SINGLE EBELN
                VSTEL
                KUNNR
    INTO WA_EKPV
    FROM EKPV
    WHERE EBELN = WA_HEAD-EBELN.

    SELECT SINGLE KUNNR
                  NAME1
                  NAME2
                  ADRNR
                  STRAS
                  ORT01
                  PSTLZ
                  REGIO
                  LAND1
                  STCD3
                  J_1IPANNO
                  TELF1
                  TELFX
      INTO WA_KNA1
      FROM KNA1
      WHERE KUNNR = WA_EKPV-KUNNR.

    SELECT SINGLE smtp_addr
    FROM ADR6
    INTO wa_mail_lfa1
    WHERE ADDRNUMBER = WA_KNA1-ADRNR.

DATA : v_namev TYPE knvk-namev,
       v_name1 TYPE knvk-name1.

SELECT SINGLE namev
              name1
         FROM knvk
  INTO  (v_namev,v_name1)
  WHERE kunnr = wa_ekpv-kunnr..

CONCATENATE v_namev v_name1 INTO v_contact2 SEPARATED BY ' '.

SELECT SINGLE smtp_addr
  INTO wa_mail
  FROM adr6
  WHERE addrnumber = wa_kna1-adrnr.

SELECT SINGLE tel_number
  INTO wa_telno
  FROM adcp
  WHERE addrnumber = wa_kna1-adrnr.

   SELECT SINGLE LANDX
     FROM  T005T
     INTO wa_landx
     WHERE SPRAS = 'EN'
     AND LAND1 = WA_KNA1-LAND1.

  SELECT SINGLE BEZEI
     FROM  T005U
     INTO wa_regio
     WHERE SPRAS = 'EN'
     AND LAND1 = WA_KNA1-LAND1
    AND BLAND = WA_KNA1-REGIO.






SELECT SINGLE *
         FROM j_1imocomp
         INTO wa_mocomp1
        WHERE bukrs = wa_head-bukrs
          AND werks = wa_item-werks.


CALL FUNCTION 'J_1IG_GET_PLANT_DETAILS'
  EXPORTING
    im_werks        = wa_item-werks
    im_bukrs        = wa_head-bukrs
 IMPORTING
*   EX_BRANCH       =
   EX_GSTIN        = v_wgstin1
          .
