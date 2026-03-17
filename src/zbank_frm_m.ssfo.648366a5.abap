***TABLES : ZLICMAST.
***DATA : V_USD(4) TYPE C.
***
***
***V_CONT = V_CONT + 1.
***
***V_USD = 'USD'.
***read table i_final into wa_final index 1.
***
***read table i_comp into wa_comp with key bukrs = wa_final-bukrs.
***READ TABLE I_VBRK INTO WA_VBRK WITH KEY VBELN = WA_FINAL-VBELN.
***READ TABLE I_ZINVDET INTO WA_ZINVDET WITH KEY VBELN = WA_FINAL-VBELN.
***READ TABLE I_ZPLANT INTO WA_ZPLANT WITH KEY WERKS = V_WERKS.
***READ TABLE I_BNKA INTO WA_BNKA WITH KEY BANKL = WA_FINAL-BANKL.
***
***
***MOVE WA_ZINVDET-MAKTX TO V_MAKTX.
***MOVE WA_ZPLANT-LIAUTH TO V_LIAUTH.
***MOVE WA_ZPLANT-ADDR1 TO V_ADDR1.
***MOVE WA_ZPLANT-ADDR2 TO V_ADDR2.
***MOVE WA_ZPLANT-CITY TO V_CITY.
***MOVE WA_ZPLANT-ZAUSIG TO VV_ZAUSIG.
***MOVE WA_ZPLANT-ZDESG TO VV_ZDESG.
***MOVE WA_ZPLANT-ZADDR1 TO VV_ZADDR1.
***MOVE WA_ZPLANT-ZADDR2 TO VV_ZADDR2.
***MOVE WA_ZPLANT-ZCITY  TO VV_ZCITY.
***MOVE WA_BNKA-BANKA TO V_BANKA.
***MOVE WA_BNKA-PROVZ TO V_PROVZ.
***MOVE WA_BNKA-STRAS TO V_STRAS.
***MOVE WA_BNKA-ORT01 TO V_ORT01.
***
***BREAK KNR.
***MOVE wa_final-fkimg TO v_tfkimg.
***move wa_final-zbfob to v_zbfob.
****--zbinv--
***if wa_final-zbinv1 is initial.
***  move wa_final-zbinv to v_zbinv.
***  IF wa_vbrk-waerk NE 'INR'.
***    v_zbinvi = wa_final-zbinv * wa_final-zbex.
***  ELSE.
***    MOVE wa_final-zbinv TO v_zbinvi.
***  ENDIF.
***else.
***  move wa_final-zbinv1 to v_zbinv.
***  IF wa_vbrk-waerk NE 'INR'.
***    v_zbinvi = wa_final-zbinv1.
***  ELSE.
***    MOVE wa_final-zbinv1 TO v_zbinvi.
***  ENDIF.
***endif.
****--zbfrt--
***if wa_final-zbfrt1 is initial.
***  move wa_final-zbfrt to v_zbfrt.
***  IF wa_vbrk-waerk NE 'INR'.
***    v_zbfrti = wa_final-zbfrt * wa_final-zbex.
***  ELSE.
***    MOVE wa_final-zbfrt TO v_zbfrti.
***  ENDIF.
***else.
***  move wa_final-zbfrt1 to v_zbfrt.
***  IF wa_vbrk-waerk NE 'INR'.
***    v_zbfrti = wa_final-zbfrt1.
***  ELSE.
***    MOVE wa_final-zbfrt1 TO v_zbfrti.
***  ENDIF.
***endif.
****--zbins--
***if wa_final-zbins1 is initial.
***  move wa_final-zbins to v_zbins.
***  IF wa_vbrk-waerk NE 'INR'.
***    v_zbinsi = wa_final-zbins * wa_final-zbex.
***  ELSE.
***    MOVE wa_final-zbins TO v_zbinsi.
***  ENDIF.
***else.
***  move wa_final-zbins1 to v_zbins.
***  IF wa_vbrk-waerk NE 'INR'.
***    v_zbinsi = wa_final-zbins1 .
***  ELSE.
***    MOVE wa_final-zbins1 TO v_zbinsi.
***  ENDIF.
***endif.
****--zbcomm---& zbdis--
***if wa_final-zbcomm1 is initial.
***  v_comm = wa_final-zbdis + wa_final-zbcomm.
***  V_COM1 = WA_FINAL-ZBCOMM.
***  V_DIS = WA_FINAL-ZBDIS.
***else.
***  v_comm = wa_final-zbdis1 + wa_final-zbcomm1.
***  V_COM1 = WA_FINAL-ZBCOMM1.
***  V_DIS = WA_FINAL-ZBDIS1.
***endif.
***
***IF wa_vbrk-waerk NE 'INR'.
***  v_commi = v_com1 * wa_final-zbex.
***  V_DIS1  = V_DIS  * WA_FINAL-ZBEX.
***ELSE.
***  MOVE v_com1 TO v_commi.
***  MOVE V_DIS TO V_DIS1.
***ENDIF.
***
****--zbfob---
***if wa_final-zbfob1 is initial.
***  IF wa_vbrk-waerk NE 'INR'.
***    v_inr = wa_final-zbfob * wa_final-zbex.
***  ELSE.
***    MOVE wa_final-zbfob TO v_inr.
***  ENDIF.
***else.
***  IF wa_vbrk-waerk NE 'INR'.
***    v_inr = wa_final-zbfob1 .
***  ELSE.
***    MOVE wa_final-zbfob1 TO v_inr.
***  ENDIF.
***endif.
***
****LICENCE DESCRIPTION
****------------------------------
***READ TABLE I_ZLDESC INTO WA_ZLDESC
***        WITH KEY ZLICTY = WA_FINAL-ZLITY.
***IF SY-SUBRC = 0.
***V_LIC = WA_ZLDESC-ZLDESC.
***ELSE.
***V_LIC = 'NIL'.
***ENDIF.
****------------------------------
****SELECT SINGLE ZLDESC INTO V_LIC
****      FROM ZLICMAST WHERE ZLICTY = wa_final-ZLITY.
***
***V_CONV = WA_FINAL-ZBEX.
***
***MOVE WA_FINAL-ZBFOBUSD TO  V2_ZBFOBUSD.
***
***IF WA_FINAL-ZBFOBUSD IS INITIAL.
***V1_ZBFOBUSD = ' '.
***ELSE.
***CONCATENATE 'USD' V2_ZBFOBUSD INTO V1_ZBFOBUSD.
****MOVE WA_FINAL-ZBFOBUSD TO V_ZBFOBUSD.
***ENDIF.
***
***
***
***SELECT SINGLE  WERKS AUBEL INTO (V1_WERKS, V_AUBEL) FROM VBRP
***  WHERE VBELN = WA_FINAL-VBELN.
***
***  SELECT SINGLE  ADRNR INTO  V1_ADRNR FROM T001W
***  WHERE WERKS = V_WERKS.
***
***
***
***  SELECT SINGLE NAME1 NAME2 CITY1 STREET REGION COUNTRY INTO
***  (V1_NAME1, V1_NAME2, V1_CITY1, V1_STREET, V1_REGION, V1_COUNTRY)
***                FROM ADRC WHERE ADDRNUMBER = V1_ADRNR.
***
******COUNTRY
***
***   SELECT SINGLE LANDX INTO V2_COUNTRY FROM T005T
***           WHERE LAND1 EQ V1_COUNTRY
***           AND SPRAS EQ 'EN'.
***
***   SELECT SINGLE LANDX INTO V3_COUNTRY FROM T005T
***           WHERE LAND1 EQ WA_COMP-ZLAND1
***           AND SPRAS EQ 'EN'.
****------------------------------
****READ TABLE I_LANDX INTO WA_LANDX
****            WITH KEY WA_FINAL-ZSLAND1.
***
****V4_COUNTRY = WA_LANDX-LANDX.
****------------------------------
****SELECT SINGLE LANDX INTO V4_COUNTRY FROM T005T
****           WHERE LAND1 EQ WA_final-ZsLAND1
****           AND SPRAS EQ 'EN'.
***
*******REGION
***
*** SELECT SINGLE BEZEI INTO V2_REGION FROM T005U
***            WHERE BLAND EQ V1_REGION
***            AND LAND1 EQ V1_COUNTRY.
***
***
***SELECT SINGLE  SPART INTO V_SPRAS FROM VBAK
***       WHERE VBELN = V_AUBEL
***       AND SPART IN (10, 15).
***
*** IF V_SPRAS IS INITIAL.
***
***  V1_TEXT = V_MAKTX.
***
***  ELSE.
***
***  V1_TEXT = 'EMPTY HARD GELATIN CAPSULES'.
***  ENDIF.
***
******EPCG NO
***
***SELECT SINGLE ZALNO INTO V_ZALNO FROM ZEPCGAT
***            WHERE VBELN  = WA_FINAL-VBELN.
***
***
***
***SELECT SINGLE SWIFT
***              brnch
***              adrnr
***         INTO (V_SWIFT,
***               V_BRNCH,
***               V_ADRNR)
***         FROM BNKA
***        WHERE BANKL = WA_FINAL-BANKL.
***IF NOT V_ADRNR IS INITIAL.
***  SELECT SINGLE CITY1
***                CITY2
***           INTO (V_CITY1,
***                 V_CITY2)
***           FROM ADRC
***          WHERE ADDRNUMBER EQ V_ADRNR.
***ENDIF.
******BLNO AND BL DATE.
***IF WA_FINAL-ZBLNO EQ SPACE.
***  MOVE WA_FINAL-ZAIRNO TO V_ZBLNO.
***
***  ELSE.
***  MOVE WA_FINAL-ZBLNO TO V_ZBLNO.
***ENDIF.
***
***IF WA_FINAL-ZBLDAT IS INITIAL.
***MOVE WA_FINAL-ZAIRDAT TO V_ZBLDAT.
***
***ELSE.
***  MOVE WA_FINAL-ZBLDAT TO V_ZBLDAT.
***
*** ENDIF.
****************
*****AIR DATE OR SEA DATE
****BREAK KNR.
***IF WA_FINAL-ZSHTYP EQ '05'.
***  MOVE WA_FINAL-ZEGDAT TO V_EG.
***ELSEIF WA_FINAL-ZSHTYP EQ '04'.
***  MOVE WA_FINAL-MRECDT TO V_MR.
*** ENDIF.
***
****BREAK KNR.
****WA_FINAL-ZBCOMM
***
***CALL FUNCTION 'ZSPELL_AMOUNT'
***  EXPORTING
***    amount        = V_COMMI
*** IMPORTING
***   WORDS         = V_AMT_WORDS
***   WORT          = V_WORDS
*** EXCEPTIONS
***   EXCEED        = 1
***   OTHERS        = 2
***          .
***IF sy-subrc <> 0.
*** MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
***         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
***ENDIF.
***
***CONDENSE V_WORDS.
***IF V_WORDS EQ 'ZERO'.
***CONCATENATE  V_AMT_WORDS  'ONLY'  INTO WORT1.
***ELSE.
***CONCATENATE  V_AMT_WORDS  'AND'  V_WORDS  'PAISE ONLY'  INTO WORT1
***                   SEPARATED BY SPACE.
***ENDIF.
***
***
***
***
***
***
***
***
***
***
***
***
***
***
***
***
***
***
***
***
***
***
***
***
***
***
***
***
***
***
***
***
