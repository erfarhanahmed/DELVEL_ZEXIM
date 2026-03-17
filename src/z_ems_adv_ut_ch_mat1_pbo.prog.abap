*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3000 OUTPUT.
  IF zadvmuth-vbeln IS INITIAL.
    SET PF-STATUS 'Z_EMS_ADV_UT_CR_MAT1' EXCLUDING 'SAVE'.
  ELSE.
    SET PF-STATUS 'Z_EMS_ADV_UT_CR_MAT1'.
  ENDIF.
  SET TITLEBAR 'Z_EMS_ADV_UT_CR_MAT1'.
  LOOP AT SCREEN.
    IF v_flag = c_1.
      IF screen-name = 'ZADVMUTH-VBELN'.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.      "IF SCREEN-NAME = 'ZADVMUTH-VBELN'
      IF screen-name = 'ZADVMUTH-STCEG' AND
         zadvmuth-stceg IS INITIAL.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.      "IF V_FLAG = C_1

*--if the licence type is other than ADVL than attach licence
*--tab is hidden
    IF zadvmuth-zlity NE 'ADVL'.
      IF zadvmuth-zlity NE 'AAVL'.
        IF zadvmuth-zlity NE 'DFIA'.
          IF screen-name = 'ZTABSTRIP_TAB6'.
            screen-invisible = c_one.
            MODIFY SCREEN.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.
    IF zadvmuth-zlity NE 'DBK' .
      IF zadvmuth-zlity NE 'RODT' .
        IF screen-name = 'ZTABSTRIP_TAB7'.
          screen-invisible = c_one.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.
    ENDIF.
    "+ BOC added by Rajesh_rathod on 09/10/23

    "+BOC added by Rajesh_Rathod on 10/10/23
    DATA :
      lv_ZLOAD    TYPE zadvmuth-zload,
      lv_ZDEST    TYPE zadvmuth-zdest,
      lv_ZFDEST   TYPE zadvmuth-zfdest,
      lv_ZPDIS    TYPE zadvmuth-zpdis,
      lv_ZCTTST   TYPE zadvmuth-zcttst,
      lv_ZSBNO    TYPE zadvmuth-zsbno,
      lv_ZSBDAT   TYPE zadvmuth-zsbdat,
      lv_ZCONTNO2 TYPE zadvmuth-zcontno2,
      lv_LRDT     TYPE zadvmuth-lrdt,
      lv_LRNO     TYPE zadvmuth-lrno,
      lv_ZAIRNO   TYPE zadvmuth-zairno,
      lv_LEXPDT   TYPE zadvmuth-lexpdt.

    DATA :
      lv_ZAIRNO1    TYPE zadvmuth1-zairno1,
      lv_MODEOFTR   TYPE zadvmuth1-modeoftr,
      lv_BSTDK      TYPE zadvmuth1-bstdk,
      lv_ZAIRDAT1   TYPE zadvmuth1-zairdat1,
      lv_ZNBNAME    TYPE zadvmuth1-znbname,
      lv_ZNBSTREET2 TYPE zadvmuth1-znbstreet2,
      lv_ZNBSTREET3 TYPE zadvmuth1-znbstreet3,
      lv_ZNBORT     TYPE zadvmuth1-znbort,
      lv_ZNBSWIFT   TYPE zadvmuth1-znbswift,
      lv_ZNBACNO    TYPE zadvmuth1-znbacno.
*
*
    DATA :
      lv_CHANO  TYPE  zadvmuth2-chano,
      lv_NETAMT TYPE  zadvmuth2-netamt,
      lv_TAXAMT TYPE  zadvmuth2-taxamt,
      lv_TOTAMT TYPE  zadvmuth2-totamt.

    DATA : temp_zadvmuth TYPE zadvmuth.  "+ boc added by rajesh_rathod on 11.01.2024
    DATA : temp_zadvmuth_1 TYPE zadvmuth1.  "+ boc added by rajesh_rathod on 11.01.2024

    temp_zadvmuth = zadvmuth.      "+ boc added by rajesh_rathod on 12.01.2024
    temp_zadvmuth_1 = zadvmuth1.      "+ boc added by rajesh_rathod on 12.01.2024


    "+Boc added by Rajesh Rathod on 21.12.2023

    IF zadvmuth-zlity NE 'RODT'.
      IF zadvmuth-zlity NE 'DBK' .

*IF 1 = 2.
        SELECT SINGLE
           znbname     znbstreet2 znbstreet3 znbort
           znbswift    znbacno    zinbname   zinbstreet2
           zinbstreet3 zinbort    zinbswift  zinbacno
           zianame     ziastreet2 ziastreet3 ziastras
           ziaort      ziapstl    ziaregio   zialand1
*           modbdate

           bstnk bstdk
           zboedt vtext
*             conl1 portl1 vasl1 etal1 edtl1 vatno
             fdnum
           modinvamt
          "MODEOFTR
*           trsp3

           FROM zadvmuth1 INTO CORRESPONDING FIELDS OF zadvmuth1 WHERE vbeln = zadvmuth-vbeln AND ( zlity = 'DBK' or zlity = 'RODT').
*       FROM zadvmuth1 INTO @data(zadvmuth_r) WHERE vbeln = zadvmuth-vbeln ."AND zlity = 'DBK'.
***soc by farhan on dated 19.02.2024
IF temp_zadvmuth_1-znbname IS NOT INITIAL.
zadvmuth1-znbname = temp_zadvmuth_1-znbname.
ENDIF.

IF temp_zadvmuth_1-ZNBSTREET2 IS NOT INITIAL.
zadvmuth1-ZNBSTREET2 = temp_zadvmuth_1-ZNBSTREET2.
ENDIF.

IF temp_zadvmuth_1-ZNBSTREET3 IS NOT INITIAL.
zadvmuth1-ZNBSTREET3 = temp_zadvmuth_1-ZNBSTREET3.
ENDIF.

IF temp_zadvmuth_1-ZNBORT IS NOT INITIAL.
zadvmuth1-ZNBORT = temp_zadvmuth_1-ZNBORT.
ENDIF.

IF temp_zadvmuth_1-ZNBORT IS NOT INITIAL.
zadvmuth1-ZNBORT = temp_zadvmuth_1-ZNBORT.
ENDIF.

IF temp_zadvmuth_1-ZNBSWIFT IS NOT INITIAL.
zadvmuth1-ZNBSWIFT = temp_zadvmuth_1-ZNBSWIFT.
ENDIF.

IF temp_zadvmuth_1-ZNBACNO IS NOT INITIAL.
zadvmuth1-ZNBACNO = temp_zadvmuth_1-ZNBACNO.
ENDIF.

IF temp_zadvmuth_1-ZBOEDT IS NOT INITIAL.
zadvmuth1-ZBOEDT = temp_zadvmuth_1-ZBOEDT.
ENDIF.

***eoc by farhan on dated 21.02.2024

        "+ BOC Added By Rajesh_Rathod on 05.12.2023

        SELECT SINGLE
           BUKRS FKDAT "added by farhan on dated 15.02.20.24
*          ZBINS1 ZBEX ZBINV ZBFRT1 ZBCOMM1 ZBDIS1 ZSUBDAT
           zsname   zstras    zstreet3  zchnst
           zsort    zspstl    zsregio   zsland1
           zcname   zcadd1    zcadd2    zcadd3
           zctel    zcfax     zcswift   zcattn_per
           zbname   zbstras   zbstreet3 zbhnst
           zbort    zbpstl    zbregio   zbland1
           znname   znstras   znstreet3 znhnst
           zncity   znpcod    znregio   znland1
           zaname   zastreet2 zastreet3 zastras
           zaort    zapstl    zaregio   zaland1
           zterm    length    width     height
           ntgew GEWEI   nntgew    brgew     rtgew
           volwtin  volwtcm
           zcontno2 zcontno4 zdest
*          ZLOAD ZRVPLACE ZDEST ZFDEST zpcar zpdis
*           zcttst zvessel zsbno zgrno zsbdat zgrdat zvessel zairno zairdat
*          trsp1 trsp2 zblno1
            zbldat1
           zblno2 zbldat2
           zblno3 zbldat3
           zblno4 zbldat4
           zcontno1 zcontno3  lexpdt
           banka
           inco1 bezei zoref
           fkimg meins netwr
           matnr zshtyp
*           BEZEI "lrno lrdt
*           LEXPDT   "+11.01.2024
           FROM zadvmuth INTO CORRESPONDING FIELDS OF zadvmuth WHERE vbeln = zadvmuth-vbeln AND zlity = 'DBK'.
       clear zadvmuth-zlity.

IF temp_zadvmuth-ZSNAME IS NOT INITIAL..
ZADVMUTH-ZSNAME = temp_zadvmuth-ZSNAME.
ENDIF.

IF temp_zadvmuth-ZSTRAS IS NOT INITIAL..
ZADVMUTH-ZSTRAS = temp_zadvmuth-ZSTRAS.
ENDIF.

IF temp_zadvmuth-ZSTREET3 IS NOT INITIAL..
ZADVMUTH-ZSTREET3 = temp_zadvmuth-ZSTREET3 .
ENDIF.

IF temp_zadvmuth-ZCHNST IS NOT INITIAL..
ZADVMUTH-ZCHNST = temp_zadvmuth-ZCHNST.
ENDIF.

IF temp_zadvmuth-ZSORT IS NOT INITIAL..
ZADVMUTH-ZSORT = temp_zadvmuth-ZSORT.
ENDIF.

IF temp_zadvmuth-ZSPSTL  IS NOT INITIAL..
ZADVMUTH-ZSPSTL = temp_zadvmuth-ZSPSTL.
ENDIF.

IF temp_zadvmuth-ZSREGIO IS NOT INITIAL..
ZADVMUTH-ZSREGIO = temp_zadvmuth-ZSREGIO.
ENDIF.

IF temp_zadvmuth-ZSLAND1 IS NOT INITIAL..
ZADVMUTH-ZSLAND1 = temp_zadvmuth-ZSLAND1.
ENDIF.

IF temp_zadvmuth-ZBNAME IS NOT INITIAL..
ZADVMUTH-ZBNAME = temp_zadvmuth-ZBNAME.
ENDIF.

IF temp_zadvmuth-ZBSTRAS IS NOT INITIAL..
ZADVMUTH-ZBSTRAS = temp_zadvmuth-ZBSTRAS.
ENDIF.

IF temp_zadvmuth-ZBSTREET3 IS NOT INITIAL..
ZADVMUTH-ZBSTREET3 = temp_zadvmuth-ZBSTREET3.
ENDIF.

IF temp_zadvmuth-ZBHNST IS NOT INITIAL..
ZADVMUTH-ZBHNST = temp_zadvmuth-ZBHNST.
ENDIF.

IF temp_zadvmuth-ZBORT IS NOT INITIAL..
ZADVMUTH-ZBORT = temp_zadvmuth-ZBORT.
ENDIF.

IF temp_zadvmuth-ZBPSTL IS NOT INITIAL..
ZADVMUTH-ZBPSTL = temp_zadvmuth-ZBPSTL.
ENDIF.

IF temp_zadvmuth-ZBREGIO IS NOT INITIAL..
ZADVMUTH-ZBREGIO = temp_zadvmuth-ZBREGIO.
ENDIF.

IF temp_zadvmuth-ZBLAND1 IS NOT INITIAL..
ZADVMUTH-ZBLAND1 = temp_zadvmuth-ZBLAND1.
ENDIF.


IF temp_zadvmuth-ZTERM <> ZADVMUTH-ZTERM and temp_zadvmuth-ZTERM IS NOT INITIAL.
SELECT SINGLE  VTEXT
    FROM tvzbt
    into ZADVMUTH-vtext
   WHERE spras EQ 'EN' AND ZTERM = temp_zadvmuth-ZTERM.
ENDIF.

IF  temp_zadvmuth-ZTERM IS NOT INITIAL.
ZADVMUTH-ZTERM =  temp_zadvmuth-ZTERM.
ENDIF.

IF  temp_zadvmuth-INCO1 IS NOT INITIAL.
ZADVMUTH-INCO1 =  temp_zadvmuth-INCO1.
ENDIF.

***soc by farhan on dated 19.02.2024



SELECT SINGLE *
                 FROM zadvmuth
                 INTO @DATA(wa_zadvmuth_temp1)   WHERE vbeln = @zadvmuth-vbeln AND zlity = 'DBK'.

IF zadvmuth-BANKA IS INITIAL.
zadvmuth-BANKA = wa_zadvmuth_temp1-banka.
ENDIF.
IF  zadvmuth-ZSUBDAT IS INITIAL.
zadvmuth-ZSUBDAT = wa_zadvmuth_temp1-zsubdat.
ENDIF.
IF zadvmuth-ZBEX IS INITIAL.
zadvmuth-ZBEX = wa_zadvmuth_temp1-zbex.
ENDIF.
IF zadvmuth-ZBINV IS INITIAL.
zadvmuth-ZBINV = wa_zadvmuth_temp1-ZBINV.
ENDIF.
IF zadvmuth-NETWR IS INITIAL.
zadvmuth-NETWR = wa_zadvmuth_temp1-netwr.
ENDIF.
IF zadvmuth-ZBFRT1 IS INITIAL.
zadvmuth-zbfrt1 = wa_zadvmuth_temp1-zbfrt1.
ENDIF.
IF zadvmuth-ZBINS1 IS INITIAL.
 zadvmuth-ZBINS1 = wa_zadvmuth_temp1-zbins1.
ENDIF.
IF zadvmuth-ZBCOMM1 IS INITIAL.
zadvmuth-ZBCOMM1 = wa_zadvmuth_temp1-zbcomm1.
ENDIF.
IF zadvmuth-ZBDIS1 IS INITIAL.
zadvmuth-ZBDIS1 = wa_zadvmuth_temp1-zbdis1.
ENDIF.
CLEAR:wa_zadvmuth_temp1.
***EOC by farhan on dated 19.02.2024
*ENDIF.
        "+ BOC added by rajesh_rathod on 04.01.2024

*READ TABLE it_shiptyp INTO wa_shiptyp WITH KEY vsart = zadvmuth-zshtyp.
*
* zadvmuth1-modeoftr =  wa_shiptyp-bezei.

        DATA : temp_No1 TYPE t173t-bezei.

        SELECT SINGLE modeoftr FROM zadvmuth1 INTO zadvmuth1-modeoftr WHERE  vbeln EQ zadvmuth-vbeln
                                                                       AND zlity  = 'DBK'.


        temp_No1 = zadvmuth1-modeoftr.
        IF temp_no1 CA '1234567890'.
          SELECT SINGLE bezei
            FROM t173t
            INTO @data(wa-bezei1) WHERE vsart = @temp_No1 AND spras = 'E'.

          zadvmuth1-modeoftr =  wa-bezei1.
        ENDIF.

        "+ EOC added by rajesh_rathod on 04.01.2024

      ENDIF.
    ENDIF.

    zadvmuth-lexpdt = temp_zadvmuth-lexpdt. "+ BOC added by rajesh_rathod on 11.01.2024
    zadvmuth-bezei = temp_zadvmuth-bezei. "+ BOC added by rajesh_rathod on 12.01.2024

IF ZADVMUTH-vtext <> temp_zadvmuth_1-vtext.
zadvmuth1-vtext =  ZADVMUTH-vtext.
else.
    zadvmuth1-vtext = temp_zadvmuth_1-vtext. "+ BOC added by rajesh_rathod on 12.01.2024
ENDIF.

    "+ BOC added by rajesh_rathod on 08.01.2024

    "+ BOC added by rajesh_rathod on 19.01.2024
    zadvmuth-zblno1     =  temp_zadvmuth-zblno1  .
    zadvmuth-zbldat1    =  temp_zadvmuth-zbldat1 .
    zadvmuth-zblno2     =  temp_zadvmuth-zblno2  .
    zadvmuth-zbldat2    =  temp_zadvmuth-zbldat2 .
    zadvmuth-zblno3     =  temp_zadvmuth-zblno3  .
    zadvmuth-zbldat3    =  temp_zadvmuth-zbldat3 .
    zadvmuth-zblno4     =  temp_zadvmuth-zblno4  .
    zadvmuth-zbldat4    =  temp_zadvmuth-zbldat4 .
    zadvmuth-zcontno1   =  temp_zadvmuth-zcontno1.
    zadvmuth-zcontno2   =  temp_zadvmuth-zcontno2.
    zadvmuth-zcontno3   =  temp_zadvmuth-zcontno3.

    zadvmuth-lrno   =  temp_zadvmuth-lrno.   "+ added on 20.01.2024
    zadvmuth1-zairdat1   =  temp_zadvmuth_1-zairdat1.   "+ added on 20.01.2024
    zadvmuth1-zairno1   =  temp_zadvmuth_1-zairno1.   "+ added on 20.01.2024
    "+ EOC added by rajesh_rathod on 19.01.2024

    IF zadvmuth-zlity = 'RODT'.


      DATA : temp_No4 TYPE t173t-bezei.

      SELECT SINGLE modeoftr FROM zadvmuth1 INTO zadvmuth1-modeoftr WHERE  vbeln EQ zadvmuth-vbeln
                                                                     AND zlity  = 'DBK'.

      temp_No4 = zadvmuth1-modeoftr.
      IF temp_no4 CA '1234567890'.
        SELECT SINGLE bezei
          FROM t173t
          INTO @data(wa-bezei4) WHERE vsart = @temp_No4 AND spras = 'E'..

        zadvmuth1-modeoftr =  wa-bezei4.
      ENDIF.
      "+ BOC added by rajesh_rathod on 08.01.2024

    ENDIF.


*IF  zadvmuth-zlity = 'DBK' .
*        SELECT zload, zrvplace, zdest, zfdest
*          FROM zadvmuth INTO @DATA(zadvmuth_d) WHERE vbeln = @zadvmuth-vbeln AND zlity = 'DBK'.
*          "+Boc added by Rajesh Rathod on 21.12.2023
*          IF sy-subrc = 0.
*            IF zadvmuth-zload IS INITIAL.
*
*              zadvmuth-zload = zadvmuth_d-zload.
*
*            ENDIF.
*          ENDIF.
*        ENDSELECT.
*ENDIF.



* IF  zadvmuth1-zairno1 is not INITIAL.
***    SELECT SINGLE
***                 zload
***                 zdest
***                 zfdest
***                 zpdis
***                 zcttst
***                 zsbno
***                 zsbdat
***                 zcontno2
***                 lrdt
***                 lrno
***                 zairno
***                 lexpdt
***       FROM zadvmuth INTO
***          ( lv_ZLOAD ,
***            lv_ZDEST,
***            lv_ZFDEST,
***            lv_ZPDIS,
***            lv_ZCTTST,
***            lv_ZSBNO,
***            lv_ZSBDAT,
***            lv_ZCONTNO2,
***            lv_LRDT,
***            lv_LRNO,
***            lv_ZAIRNO,
***            lv_LEXPDT )
***       WHERE vbeln =  zadvmuth-vbeln
***           and zlity = 'DBK'.
***
***    zadvmuth-zload     = lv_ZLOAD .
***    zadvmuth-zdest     = lv_ZDEST.
***    zadvmuth-zfdest    = lv_ZFDEST.
***    zadvmuth-zpdis     = lv_ZPDIS.
***    zadvmuth-zcttst    = lv_ZCTTST.
***    zadvmuth-zsbno     = lv_ZSBNO.
***    zadvmuth-zsbdat    = lv_ZSBDAT.
***    zadvmuth-zcontno2  = lv_ZCONTNO2.
***    zadvmuth-lrdt      = lv_LRDT.
***    zadvmuth-lrno      = lv_LRNO.
***    zadvmuth-zairno    = lv_ZAIRNO.
***    zadvmuth-lexpdt    = lv_LEXPDT .
***
***    SELECT SINGLE
***           zairno1
***           modeoftr
***           bstdk
***           zairdat1
***           znbname
***           znbstreet2
***           znbstreet3
***           znbort
***           znbswift
***           znbacno
***       FROM zadvmuth1 INTO
***        ( lv_ZAIRNO1   ,
***         lv_MODEOFTR  ,
***         lv_BSTDK     ,
***         lv_ZAIRDAT1  ,
***         lv_ZNBNAME   ,
***         lv_ZNBSTREET2,
***         lv_ZNBSTREET3,
***         lv_ZNBORT    ,
***         lv_ZNBSWIFT  ,
***         lv_ZNBACNO   )
***      WHERE vbeln =  zadvmuth-vbeln
***      and zlity = 'DBK'..
***
***    zadvmuth1-zairno1    =  lv_ZAIRNO1    .
***    zadvmuth1-modeoftr   =  lv_MODEOFTR  .
***    zadvmuth1-bstdk      =  lv_BSTDK     .
***    zadvmuth1-zairdat1   =  lv_ZAIRDAT1  .
***    zadvmuth1-znbname    =  lv_ZNBNAME   .
***    zadvmuth1-znbstreet2 =  lv_ZNBSTREET2.
***    zadvmuth1-znbstreet3 =  lv_ZNBSTREET3.
***    zadvmuth1-znbort     =  lv_ZNBORT    .
***    zadvmuth1-znbswift   =  lv_ZNBSWIFT  .
***    zadvmuth1-znbacno    =  lv_ZNBACNO   .
***
***
***    SELECT SINGLE
***             chano
***             netamt
***             taxamt
***             totamt
***           FROM zadvmuth2 INTO
***            ( lv_CHANO ,
***              lv_NETAMT,
***              lv_TAXAMT ,
***              lv_TOTAMT )
***      WHERE vbeln =  zadvmuth-vbeln.
***
***zadvmuth2-chano   =    lv_CHANO .
***zadvmuth2-netamt  =    lv_NETAMT.
***zadvmuth2-taxamt  =    lv_TAXAMT.
***zadvmuth2-totamt  =    lv_TOTAMT.
*ENDIF.

    "+EOC added by Rajesh_Rathod on 10/10/23
  ENDLOOP.

  "+ added by rajesh_rathod on 04.01.2024
  SELECT SINGLE zload, zrvplace, zfdest, zpcar, zpdis,
                zcttst, zsbno, zgrno, zsbdat, zgrdat,
                zvessel, trsp1, trsp2 , zairno, zairdat, lexpdt, bezei,
                zspex , zspfob, lrno, lrdt,
                zblno1, zbldat1 ,
                zblno2, zbldat2 ,
                zblno3, zbldat3 ,
                zblno4, zbldat4 ,
                zcontno1, zcontno2, zcontno3,
                zspfrt, zspin, zspcom, zspdis   "+ Added by rajesh_rathod on 22.01.2024
    FROM zadvmuth INTO @DATA(wazload) WHERE vbeln = @zadvmuth-vbeln AND zlity = 'DBK'.

  IF sy-subrc = 0.
    IF zadvmuth-zload IS INITIAL.
      zadvmuth-zload = wazload-zload.
    ENDIF.

    IF zadvmuth-zrvplace IS INITIAL.
      zadvmuth-zrvplace = wazload-zrvplace.
    ENDIF.

    IF zadvmuth-zfdest IS INITIAL.
      zadvmuth-zfdest = wazload-zfdest.
    ENDIF.

    IF zadvmuth-zpcar IS INITIAL.
      zadvmuth-zpcar = wazload-zpcar.
    ENDIF.

    IF zadvmuth-zpdis IS INITIAL.
      zadvmuth-zpdis = wazload-zpdis.
    ENDIF.

    IF zadvmuth-zcttst IS INITIAL.
      zadvmuth-zcttst = wazload-zcttst.
    ENDIF.

    IF zadvmuth-zsbno IS INITIAL.
      zadvmuth-zsbno  = wazload-zsbno.
    ENDIF.

    IF zadvmuth-zgrno IS INITIAL.
      zadvmuth-zgrno  = wazload-zgrno.
    ENDIF.

    IF zadvmuth-zsbdat IS INITIAL.
      zadvmuth-zsbdat  = wazload-zsbdat.
    ENDIF.

    IF zadvmuth-zgrdat IS INITIAL.
      zadvmuth-zgrdat  = wazload-zgrdat.
    ENDIF.

    IF zadvmuth-zvessel IS INITIAL.
      zadvmuth-zvessel  = wazload-zvessel.
    ENDIF.

    IF zadvmuth-trsp1 IS INITIAL.
      zadvmuth-trsp1  = wazload-trsp1.
    ENDIF.

    IF  zadvmuth-trsp2 IS INITIAL.
      zadvmuth-trsp2  = wazload-trsp2.
    ENDIF.

    IF  zadvmuth-zairno IS INITIAL.
      zadvmuth-zairno  = wazload-zairno.
    ENDIF.

    IF  zadvmuth-zairdat IS INITIAL.
      zadvmuth-zairdat  = wazload-zairdat.
    ENDIF.

    "+ BOC added by rajesh_rathod on 11.01.2024
    IF  zadvmuth-lexpdt IS INITIAL.
      zadvmuth-lexpdt  = wazload-lexpdt.
    ENDIF.
    "+ BOC added by rajesh_rathod on 11.01.2024

    "+ BOC added by rajesh_rathod on 12.01.2024
    IF  zadvmuth-bezei IS INITIAL.
      zadvmuth-bezei  = wazload-bezei.
    ENDIF.

    IF  zadvmuth-zspex IS INITIAL.
      zadvmuth-zspex  = wazload-zspex.
    ENDIF.

    IF  zadvmuth-zspfob IS INITIAL.
      zadvmuth-zspfob  = wazload-zspfob.
    ENDIF.
    "+ EOC added by rajesh_rathod on 12.01.2024

    "+ BOC added by rajesh_rathod on 19.01.2024

    IF  zadvmuth-zblno1 IS INITIAL.
      zadvmuth-zblno1  = wazload-zblno1.
    ENDIF.

    IF  zadvmuth-zbldat1 IS INITIAL.
      zadvmuth-zbldat1  = wazload-zbldat1.
    ENDIF.

    IF  zadvmuth-zblno2 IS INITIAL.
      zadvmuth-zblno2  = wazload-zblno2.
    ENDIF.

    IF  zadvmuth-zbldat2 IS INITIAL.
      zadvmuth-zbldat2  = wazload-zbldat2.
    ENDIF.

    IF  zadvmuth-zblno3 IS INITIAL.
      zadvmuth-zblno3  = wazload-zblno3.
    ENDIF.

    IF  zadvmuth-zbldat3 IS INITIAL.
      zadvmuth-zbldat3  = wazload-zbldat3.
    ENDIF.

    IF  zadvmuth-zblno4 IS INITIAL.
      zadvmuth-zblno4  = wazload-zblno4.
    ENDIF.

    IF  zadvmuth-zbldat4 IS INITIAL.
      zadvmuth-zbldat4  = wazload-zbldat4.
    ENDIF.

    IF  zadvmuth-zcontno1 IS INITIAL.
      zadvmuth-zcontno1  = wazload-zcontno1.
    ENDIF.

    IF  zadvmuth-zcontno2 IS INITIAL.
      zadvmuth-zcontno2  = wazload-zcontno2.
    ENDIF.

    IF  zadvmuth-zcontno3 IS INITIAL.
      zadvmuth-zcontno3  = wazload-zcontno3.
    ENDIF.
    "+ BOC added by rajesh_rathod on 19.01.2024

    "+ BOC added by rajesh_rathod on 16.01.2024
    IF  zadvmuth-lrno IS INITIAL.
      zadvmuth-lrno  = wazload-lrno.
    ENDIF.

    IF  zadvmuth-lrdt IS INITIAL.
      zadvmuth-lrdt  = wazload-lrdt.
    ENDIF.
    "+ EOC added by rajesh_rathod on 16.01.2024

        "+ BOC added by rajesh_rathod on 22.01.2024
    IF  zadvmuth-ZSPFRT IS INITIAL.   "+ added on 22.01.2024
      zadvmuth-ZSPFRT  = wazload-ZSPFRT.
    ENDIF.

    IF  zadvmuth-ZSPIN IS INITIAL.   "+ added on 22.01.2024
      zadvmuth-ZSPIN  = wazload-ZSPIN.
    ENDIF.

    IF  zadvmuth-ZSPCOM IS INITIAL.   "+ added on 22.01.2024
      zadvmuth-ZSPCOM  = wazload-ZSPCOM.
    ENDIF.

    IF  zadvmuth-ZSPDIS IS INITIAL.   "+ added on 22.01.2024
      zadvmuth-ZSPDIS  = wazload-ZSPDIS.
    ENDIF.

    "+ EOC added by rajesh_rathod on 22.01.2024




    "+ BOC added by rajesh_rathod on 12.01.2024
    SELECT SINGLE vtext, ztfreight, ztins, ztcomm, ztdisc,
                  zttestc, ztficost, ztpack, ztddchar,
                  ztregc, ztduty, text, zspfob1, zairno1, zairdat1
      FROM zadvmuth1 INTO @DATA(wavtext) WHERE vbeln = @zadvmuth-vbeln
                                                AND zlity = 'DBK'..
    IF  zadvmuth1-vtext IS INITIAL.
      zadvmuth1-vtext  = wavtext-vtext.
    ENDIF.

    IF  zadvmuth1-ztfreight IS INITIAL.
      zadvmuth1-ztfreight  = wavtext-ztfreight.
    ENDIF.

    IF  zadvmuth1-ztins IS INITIAL.
      zadvmuth1-ztins  = wavtext-ztins.
    ENDIF.

    IF  zadvmuth1-ztcomm IS INITIAL.
      zadvmuth1-ztcomm  = wavtext-ztcomm.
    ENDIF.

    IF  zadvmuth1-ztdisc IS INITIAL.
      zadvmuth1-ztdisc  = wavtext-ztdisc.
    ENDIF.

    IF  zadvmuth1-zttestc IS INITIAL.
      zadvmuth1-zttestc  = wavtext-zttestc.
    ENDIF.

    IF  zadvmuth1-ztficost IS INITIAL.
      zadvmuth1-ztficost  = wavtext-ztficost.
    ENDIF.

    IF  zadvmuth1-ztpack IS INITIAL.
      zadvmuth1-ztpack  = wavtext-ztpack.
    ENDIF.

    IF  zadvmuth1-ztddchar IS INITIAL.
      zadvmuth1-ztddchar  = wavtext-ztddchar.
    ENDIF.

    IF  zadvmuth1-ztregc IS INITIAL.
      zadvmuth1-ztregc  = wavtext-ztregc.
    ENDIF.

    IF  zadvmuth1-ztduty IS INITIAL.
      zadvmuth1-ztduty  = wavtext-ztduty.
    ENDIF.

    IF  zadvmuth1-text IS INITIAL.
      zadvmuth1-text  = wavtext-text.
    ENDIF.

    IF  zadvmuth1-zspfob1 IS INITIAL.
      zadvmuth1-zspfob1  = wavtext-zspfob1.
    ENDIF.

    IF  zadvmuth1-zairno1 IS INITIAL.   "+ added on 16.01.2024
      zadvmuth1-zairno1  = wavtext-zairno1.
    ENDIF.

    IF  zadvmuth1-zairdat1 IS INITIAL.   "+ added on 16.01.2024
      zadvmuth1-zairdat1  = wavtext-zairdat1.
    ENDIF.

    "+ EOC added by rajesh_rathod on 12.01.2024


    SELECT SINGLE chano, netamt, taxamt, chadt, sbcamt, totamt, ship1 , ship2
      FROM zadvmuth2 INTO @DATA(wa_ZADVMUTH2) WHERE vbeln = @zadvmuth-vbeln.

    IF zadvmuth2-chano IS INITIAL.
      zadvmuth2-chano   = wa_ZADVMUTH2-chano.
    ENDIF.

    IF zadvmuth2-netamt IS INITIAL.
      zadvmuth2-netamt  = wa_ZADVMUTH2-netamt.
    ENDIF.

    IF  zadvmuth2-taxamt IS INITIAL.
      zadvmuth2-taxamt  = wa_ZADVMUTH2-taxamt.
    ENDIF.

    IF zadvmuth2-chadt IS INITIAL.
      zadvmuth2-chadt   = wa_ZADVMUTH2-chadt.
    ENDIF.

    IF zadvmuth2-sbcamt IS INITIAL.
      zadvmuth2-sbcamt  = wa_ZADVMUTH2-sbcamt.
    ENDIF.

    IF zadvmuth2-totamt IS INITIAL.
      zadvmuth2-totamt  = wa_ZADVMUTH2-totamt.
    ENDIF.

    IF zadvmuth2-ship1 IS INITIAL.
      zadvmuth2-ship1   = wa_ZADVMUTH2-ship1.
    ENDIF.

    IF zadvmuth2-ship2 IS INITIAL.
      zadvmuth2-ship2   = wa_ZADVMUTH2-ship2.
    ENDIF.

  ENDIF.
  "+ added by rajesh_rathod on 04.01.2024


ENDMODULE.                 " STATUS_3000  OUTPUT

*----------------------------------------------------------------------*
*  MODULE ztabstrip_active_tab_set OUTPUT
*----------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
MODULE ztabstrip_active_tab_set OUTPUT.
  ztabstrip-activetab = g_ztabstrip-pressed_tab.
  CASE g_ztabstrip-pressed_tab.
    WHEN c_ztabstrip-tab1.
      g_ztabstrip-subscreen = '3001'.
    WHEN c_ztabstrip-tab2.
      g_ztabstrip-subscreen = '3002'.
    WHEN c_ztabstrip-tab3.
      g_ztabstrip-subscreen = '3003'.
    WHEN c_ztabstrip-tab4.
      g_ztabstrip-subscreen = '3004'.
    WHEN c_ztabstrip-tab5.
      g_ztabstrip-subscreen = '3005'.
    WHEN c_ztabstrip-tab6.
      g_ztabstrip-subscreen = '3006'.
    WHEN c_ztabstrip-tab7.
      g_ztabstrip-subscreen = '3011'.
    WHEN c_ztabstrip-tab8.
      g_ztabstrip-subscreen = '3007'.

    WHEN OTHERS.
  ENDCASE.
ENDMODULE.                    "ZTABSTRIP_ACTIVE_TAB_SET OUTPUT
*&---------------------------------------------------------------------*
*&      Module  set_cursor  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE set_cursor OUTPUT.
  IF NOT tc_cursor-field IS INITIAL.
    IF tc_cursor-field = 'MUL' OR
       tc_cursor-field = 'SIN'.
      SET CURSOR FIELD 'ZADVMUTH-ZBEX'.
    ELSE.
      SET CURSOR FIELD tc_cursor-field
                 LINE  tc_cursor-line.
    ENDIF.
  ENDIF.

ENDMODULE.                 " set_cursor  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  STATUS_3007  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3007 OUTPUT.
*  SET PF-STATUS 'xxxxxxxx'.
*  SET TITLEBAR 'xxx'.
  fl_chk = 'X'.
  IF zvbak IS INITIAL.
    SELECT SINGLE * FROM zvbak
      WHERE vbeln = zadvmuth-vbeln.
  ENDIF.
ENDMODULE.                 " STATUS_3007  OUTPUT
