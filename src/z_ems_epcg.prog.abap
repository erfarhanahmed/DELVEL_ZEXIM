*&---------------------------------------------------------------------*
*& Report  Z_EMS_EPCG
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  Z_EMS_EPCG.


TYPE-POOLS SLIS.
*--------------------------------------------------------------------*
*--        TYPE DECLARATIONS                                       --*
*--------------------------------------------------------------------*
*--To Obtain the Advance Licence Header Details(Export)
TABLES : ZEPCGH.

TYPES: BEGIN OF T_EKKO,
        EBELN TYPE EKKO-EBELN,     "Purchasing Document Number
        BUKRS TYPE   EKKO-BUKRS,   "Company Code
       END OF T_EKKO.

TYPES: BEGIN OF T_ZADVIMH,
        ZINBOE TYPE ZADVIMH-ZINBOE,    "Internal Bill of Entry Number
        EBELN TYPE ZADVIMH-EBELN,      "Purchasing Document Number
        VBELN TYPE ZADVIMH-VBELN,      "Inbound Delivery
        ZPODT TYPE ZADVIMH-ZPODT,      "Purchase Order Date
        ZIDDT TYPE ZADVIMH-ZIDDT,      "Inbound Delivery Date
        ZEXBOE TYPE ZADVIMH-ZEXBOE,    "External Bill of Entry
        ZBOEDT TYPE ZADVIMH-ZBOEDT,    "BOE Date
        ZDTSAV TYPE ZADVIMH-ZDTSAV,    "Duty saved
       END OF T_ZADVIMH.

TYPES : BEGIN OF T_ZIMLIC,
        ZLITNO TYPE ZIMLIC-POSNR,   "Item number of the SD document
        POSNR	TYPE ZIMLIC-POSNR,  "Item number of the SD document
        VBELN	TYPE ZIMLIC-VBELN,  "Sales  Document Number
        ZINBOE TYPE ZIMLIC-ZINBOE, "Internal Bill of Entry Number
        ZALNO	TYPE ZIMLIC-ZALNO,   "Advance Licence Number
        FKIMG	TYPE ZIMLIC-FKIMG,   "Actual billed quantity
        ZMEINS TYPE ZIMLIC-ZMEINS,  "Base Unit of Measure
        ZLITY	TYPE ZIMLIC-ZLITY,  "License Type
        MATGRP TYPE ZIMLIC-MATGRP,"Material Group
        ZDOCDT TYPE ZIMLIC-ZDOCDT, "Document Date
        ZCVDAMT TYPE ZIMLIC-ZCVDAMT,
        END OF T_ZIMLIC.
TYPES: BEGIN OF T_ZEPCGH,
      BUKRS  TYPE ZEPCGH-BUKRS,    "Company Code
      ZAPNO  TYPE ZEPCGH-ZAPNO,    "Attended Person Number
      ZALNO TYPE ZEPCGH-ZALNO,     "Advance Licence Number
      ZLSDT TYPE ZEPCGH-ZLSDT,     "Licence Issue Date
*       TODTS TYPE ZEPCGH-TODTS,          "Total Duty Saved   8
      END OF T_ZEPCGH.
TYPES: BEGIN OF T_ZADVIMI,
       VBELN  TYPE ZADVIMI-VBELN,   "Invoice Number
       ZINBOE TYPE ZADVIMI-ZINBOE,  "Internal Bill of Entry Number
       POSNR  TYPE ZADVIMI-POSNR,   "Item number of the SD document
       MATNR TYPE   ZADVIMI-MATNR,  "Material Number
       ARKTX TYPE ZADVIMI-ARKTX,    "Material Description
       ZRQTY TYPE ZADVIMI-ZRQTY,    "Received Quantity
       RMEINS TYPE ZADVIMI-RMEINS,  "Base Unit of Measure
       ZDTSAVE TYPE ZADVIMI-ZDTSAVE,"Duty Saved
       ZACSVAL type ZADVIMI-ZACSVAL,"Acessable Val
       ZACPD   type ZADVIMI-ZACPD,
      END OF T_ZADVIMI.
TYPES : BEGIN OF T_ZEPCGI,
        BUKRS TYPE ZEPCGI-BUKRS,  "Company Code
        ZAPNO TYPE ZEPCGI-ZAPNO,  "Attended Person Number
        POSNR TYPE ZEPCGI-POSNR,  "Item number of the SD document
        MATNR TYPE ZEPCGI-MATNR,  "Material Number
        MAKTX TYPE ZEPCGI-MAKTX,  "Material description
        FKIMG TYPE ZEPCGI-FKIMG,  "Actual billed quantity
        ZMEINS TYPE ZEPCGI-ZMEINS,"Base Unit of Measure
       END OF T_ZEPCGI.

TYPES: BEGIN OF T_ZMMAST,
        BUKRS  TYPE  ZMMAST-BUKRS,       "Company Code
        MATNR  TYPE  ZMMAST-MATNR,       "Material Number
        MATGRP TYPE  ZMMAST-MATGRP,      "Material Group
        ZCD    TYPE  ZMMAST-ZCD,
        ZCVD   TYPE  ZMMAST-ZCVD,
        ZSAD   TYPE  ZMMAST-ZSAD,
        ZEDUCESS TYPE  ZMMAST-ZEDUCESS,
        ZADDTY  TYPE  ZMMAST-ZADDTY,
        ZECESS  TYPE  ZMMAST-ZECESS,
        ZECD    TYPE  ZMMAST-ZECD,
        ZCTM    TYPE  ZMMAST-ZCTM,
        ZECOC   TYPE  ZMMAST-ZECOC,
       END OF T_ZMMAST.

TYPES: BEGIN OF T_ZMGRP,
         BUKRS  TYPE ZMGRP-BUKRS,    "Company Code
         MATGRP TYPE ZMGRP-MATGRP,   "Material Group
         ZDESC TYPE ZMGRP-ZDESC,     "Material Description
       END OF T_ZMGRP.

DATA : BEGIN OF I_FINAL OCCURS 0,
        BUKRS   LIKE EKKO-BUKRS,        "Company Code
        EBELN   LIKE ZADVIMH-EBELN,     "Purchasing Document Number
        ZPODT   LIKE ZADVIMH-ZPODT,     "Purchase Order Date
        VBELN   LIKE ZADVIMH-VBELN,     "Inbound Delivery
        ZIDDT   LIKE ZADVIMH-ZIDDT,     "Inbound Delivery Date
        ZALNO   LIKE ZEPCGH-ZALNO,      "Advance Licence Number
        ZLSDT   LIKE ZEPCGH-ZLSDT,      "Licence Issue Date
        ZDTSAVE LIKE ZADVIMI-ZDTSAVE,   "Total Duty Saved
        MATGRP  LIKE ZMMAST-MATGRP,     "Material Group
        ZDESC   LIKE ZMGRP-ZDESC,       "Material Description
        MATNR   LIKE ZADVIMI-MATNR,     "Material Number
        ARKTX   LIKE ZADVIMI-ARKTX,     "Material Description
        ZRQTY   LIKE ZADVIMI-ZRQTY,     "Received Quantity
        RMEINS  LIKE ZADVIMI-RMEINS,    "Base Unit of Measure
        FKIMG   LIKE ZIMLIC-FKIMG,      "Actual billed quantity
        ZMEINS  LIKE ZIMLIC-ZMEINS,     "Base Unit of Measure
        ZEXBOE  LIKE ZADVIMH-ZEXBOE,    "External Bill of Entry
        ZBOEDT  LIKE ZADVIMH-ZBOEDT,    "BOE Date
        ZACSVAL LIKE zadvimi-zacsval,
        TDWEPCG LIKE ZADVIMI-ZACPD,
        ZACPD   LIKE ZADVIMI-ZACPD,
        ZDTSAV  LIKE ZADVIMH-ZDTSAV,   "Duty saved
        ztbal   LIKE ZADVIMH-ZDTSAV,   "Total Bal
      END OF I_FINAL.



************************************************************************
*                       Internal Tables                                *
************************************************************************

TYPES : BEGIN OF t_bukrs,
          bukrs    TYPE      zprofile-bukrs,
          butxt    TYPE      zprofile-butxt,
        END OF t_bukrs.

DATA : i_bukrs   TYPE STANDARD TABLE OF t_bukrs.

DATA : I_EKKO    TYPE STANDARD TABLE OF T_EKKO,
       I_ZIMLIC TYPE STANDARD TABLE OF T_ZIMLIC,
       I_ZADVIMH   TYPE STANDARD TABLE OF T_ZADVIMH,
       I_ZEPCGH  TYPE STANDARD TABLE OF T_ZEPCGH,
       I_ZEPCGI  TYPE STANDARD TABLE OF T_ZEPCGI,
       I_FINAL1 LIKE STANDARD TABLE OF I_FINAL,
       I_ZMMAST TYPE STANDARD TABLE OF T_ZMMAST,
       I_ZMGRP    TYPE STANDARD TABLE OF T_ZMGRP,
       I_ZADVIMI    TYPE STANDARD TABLE OF T_ZADVIMI.


************************************************************************
*      WORK ARES DECLARATIONS                                          *
************************************************************************
DATA : WA_EKKO    TYPE  T_EKKO,
       WA_ZIMLIC   TYPE T_ZIMLIC,
       WA_ZADVIMH TYPE T_ZADVIMH,
       WA_ZEPCGH  TYPE T_ZEPCGH,
       WA_ZEPCGI  TYPE T_ZEPCGI,
       WA_ZMMAST TYPE  T_ZMMAST,
       WA_ZMGRP  TYPE T_ZMGRP,
       WA_ZADVIMI TYPE T_ZADVIMI,
       WA_FINAL1 LIKE LINE OF I_FINAL,
       WA_FINAL LIKE LINE OF I_FINAL,
       WA_zimlic1 type zimlic-zalno,
       WA_epcgh1 type zepcgh-bukrs,
       wa_ZEPCGH2 type zepcgh-zlsdt.


************************************************************************
*                        VARIABLES                                     *
************************************************************************
DATA : W_REPID    LIKE  SY-REPID,
       W_DYNPRO   LIKE  SY-DYNNR,
       V_NAME(100) TYPE C,
       V_DAY(2)   TYPE  C,
       V_MON(2)   TYPE  C,
       V_YEAR(4)  TYPE  C,
       V_FDATE(10) TYPE  C,
       V_MATGRP   LIKE  ZMMAST-MATGRP,
       V_LICNO    LIKE  ZADVMRH-ZALNO,
       V_FLAG TYPE I.

  DATA : V_WBCD   TYPE  VBRP-NETWR,
         V_WCVD   TYPE  VBRP-NETWR,
         V_WECCVD TYPE  VBRP-NETWR,
         V_WECCUST TYPE  VBRP-NETWR,
         V_WZDDTY  TYPE  VBRP-NETWR.

************************************************************************
*--DECLARATION OF INTERNAL TABLES USED FOR ALV DISPLAY.                *
************************************************************************

*---INTERNAL TABLE USED FOR FIELD CATALOG
DATA: IT_FCAT    TYPE TABLE OF SLIS_FIELDCAT_ALV WITH NON-UNIQUE
                           DEFAULT KEY WITH HEADER LINE INITIAL SIZE 0,
      IT_FCAT1   TYPE TABLE OF SLIS_FIELDCAT_ALV WITH NON-UNIQUE
                           DEFAULT KEY WITH HEADER LINE INITIAL SIZE 0,

*---INTERNAL TABLE USED FOR ALV LAYOUT
      IT_LAYO    TYPE SLIS_LAYOUT_ALV,
      IT_LAYO1   TYPE SLIS_LAYOUT_ALV,

*---INTERBAL TABLE USED FOR ALV HEADER.
      I_HEADER  TYPE TABLE OF SLIS_LISTHEADER WITH NON-UNIQUE DEFAULT
                          KEY WITH HEADER LINE INITIAL SIZE 0,
      IT_HEADER1 TYPE TABLE OF SLIS_LISTHEADER WITH NON-UNIQUE DEFAULT
                          KEY WITH HEADER LINE INITIAL SIZE 0,

*---INTERNAL TABLE USED FOR ALV EVENTS.
      IT_FEVENTS TYPE TABLE OF SLIS_ALV_EVENT WITH NON-UNIQUE DEFAULT
                          KEY  WITH HEADER LINE INITIAL SIZE 0,
      IT_FEVENTS1 TYPE TABLE OF SLIS_ALV_EVENT WITH NON-UNIQUE DEFAULT
                          KEY  WITH HEADER LINE INITIAL SIZE 0,

*---INTERNAL TABLE TO SPECIFY THE SORT FIELDS
      IT_SORT TYPE SLIS_T_SORTINFO_ALV.

************************************************************************
*--DECLARATION OF WORK AREAS USED FOR ALV DISPLAY.                     *
************************************************************************
DATA : WA_FCAT     LIKE LINE OF IT_FCAT,
       WA_FCAT1    LIKE LINE OF IT_FCAT1,
       WA_HEADER   LIKE LINE OF I_HEADER,
       WA_HEADER1  LIKE LINE OF IT_HEADER1,
       WA_FEVENTS  LIKE LINE OF IT_FEVENTS,
       WA_FEVENTS1 LIKE LINE OF IT_FEVENTS1.

************************************************************************
*                    SELECTION-SCREEN                                  *
************************************************************************

SELECTION-SCREEN BEGIN OF BLOCK BLK WITH FRAME TITLE TEXT-001.
PARAMETERS     :P_BUKRS LIKE EKKO-BUKRS OBLIGATORY.
SELECT-OPTIONS S_ZALNO FOR ZEPCGH-ZALNO .
SELECT-OPTIONS S_ZLSDT FOR ZEPCGH-ZLSDT .
SELECTION-SCREEN END OF BLOCK BLK.
AT SELECTION-SCREEN ON S_ZALNO.
 SELECT SINGLE ZALNO
           FROM zimlic
           INTO WA_zimlic1
           WHERE ZALNO IN S_ZALNO.
  IF SY-SUBRC NE 0.
    MESSAGE 'License Number Does Not Exits' TYPE 'E'.
  ENDIF.

  AT SELECTION-SCREEN ON P_BUKRS.
  SELECT SINGLE BUKRS
           FROM zepcgh
           INTO WA_epcgh1
           WHERE BUKRS EQ P_BUKRS.
  IF SY-SUBRC NE 0.
**    MESSAGE 'Company Code Does Not Exits' TYPE 'E'.
    MESSAGE 'No Data Exists for Selected Company Code' TYPE 'E'.
  ENDIF.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR S_ZALNO-LOW.

  MOVE SY-REPID TO W_REPID.
  MOVE SY-DYNNR TO W_DYNPRO.
  SELECT BUKRS
         ZAPNO
         ZALNO
         ZLSDT
        FROM ZEPCGH
        INTO TABLE I_ZEPCGH.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      RETFIELD     = 'ZALNO'
      DYNPPROG     = W_REPID
      DYNPNR       = W_DYNPRO
      DYNPROFIELD  = 'S_ZALNO-LOW'
      WINDOW_TITLE = 'Advance Licence Number'
      VALUE_ORG    = 'S'
    TABLES
      VALUE_TAB    = I_ZEPCGH[].
  IF SY-SUBRC <> 0.
  ENDIF.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR S_ZALNO-HIGH.

  MOVE SY-REPID TO W_REPID.
  MOVE SY-DYNNR TO W_DYNPRO.
  SELECT BUKRS
         ZAPNO
         ZALNO
         ZLSDT
        FROM ZEPCGH
        INTO TABLE I_ZEPCGH.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      RETFIELD     = 'ZALNO'
      DYNPPROG     = W_REPID
      DYNPNR       = W_DYNPRO
      DYNPROFIELD  = 'S_ZALNO-HIGH'
      WINDOW_TITLE = 'Advance Licence Number'
      VALUE_ORG    = 'S'
    TABLES
      VALUE_TAB    = I_ZEPCGH[].
  IF SY-SUBRC <> 0.
  ENDIF.
AT SELECTION-SCREEN ON  S_ZLSDT.
  SELECT single
         ZLSDT
        FROM ZEPCGH
        INTO wa_ZEPCGH2 where ZALNO in s_ZALNO.
  IF SY-SUBRC <> 0.
 MESSAGE 'DATE Does Not Exits' TYPE 'E'.
  ENDIF.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR P_BUKRS.
  MOVE SY-REPID TO W_REPID.
  MOVE SY-DYNNR TO W_DYNPRO.

  SELECT bukrs
         butxt
    FROM zprofile
    INTO TABLE i_bukrs.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield     = 'BUKRS'
      dynpprog     = w_repid
      dynpnr       = w_dynpro
      dynprofield  = 'P_BUKRS'
      window_title = 'Company Code'
      value_org    = 'S'
    TABLES
      value_tab    = i_bukrs[].
  IF sy-subrc <> 0.
  ENDIF.

**  SELECT BUKRS
**         ZAPNO
**         ZALNO
**         ZLSDT
**        FROM ZEPCGH
**        INTO TABLE I_ZEPCGH.
**
**  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
**    EXPORTING
**      RETFIELD     = 'BUKRS'
**      DYNPPROG     = W_REPID
**      DYNPNR       = W_DYNPRO
**      DYNPROFIELD  = 'P_ZALNO'
**      WINDOW_TITLE = 'Company code'
**      VALUE_ORG    = 'S'
**    TABLES
**      VALUE_TAB    = I_ZEPCGH[].
**  IF SY-SUBRC <> 0.
**  ENDIF.

START-OF-SELECTION.
  PERFORM SELECT_DATA.
***BULID ALV MERGE ********
  PERFORM ALV_MERGE.
***BUILD FIELD CATALOG******
  PERFORM ALV_FCAT.
***BULID ALV EVENTS ********
  PERFORM ALV_EVENTS.
***BUILD ALV DISPLAY *******
  PERFORM ALV_DISPLAY.
*&---------------------------------------------------------------------*
*&      Form  SELECT_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM SELECT_DATA .
  MOVE SY-REPID TO W_REPID.
  MOVE SY-DYNNR TO W_DYNPRO.
  REFRESH I_ZEPCGH.
  SELECT  ZLITNO    "Item number of the SD document
           POSNR   "Item number of the SD document
           VBELN	  "Sales  Document Number
           ZINBOE  "Internal Bill of Entry Number
           ZALNO	  "Advance Licence Number
           FKIMG	  "Actual billed quantity
           ZMEINS "Base Unit of Measure
           ZLITY	 "License Type
           MATGRP "Material Group
           ZCVDAMT
    FROM  ZIMLIC
    INTO  CORRESPONDING FIELDS OF TABLE I_ZIMLIC
    WHERE ZALNO IN S_ZALNO AND ZLITY = 'EPCG' .
  IF SY-SUBRC IS INITIAL.
    SELECT BUKRS
               ZAPNO
               ZALNO
               ZLSDT
        FROM ZEPCGH INTO  TABLE I_ZEPCGH
         WHERE BUKRS = P_BUKRS
         AND ZALNO IN S_ZALNO AND ZLSDT
     IN S_ZLSDT.
  ENDIF.
  IF SY-SUBRC IS INITIAL.
    SELECT BUKRS
           ZAPNO
           POSNR
           MATNR
           MAKTX
           FKIMG
           ZMEINS
        FROM ZEPCGI INTO TABLE I_ZEPCGI
        FOR ALL ENTRIES IN I_ZEPCGH
        WHERE BUKRS = I_ZEPCGH-BUKRS
             AND ZAPNO = I_ZEPCGH-ZAPNO.
  ENDIF.
  IF SY-SUBRC IS INITIAL.
    SELECT VBELN     "Invoice Number
           ZINBOE   "Internal Bill of Entry Number
           POSNR     "Item number of the SD document
           MATNR  "Material Number
           ARKTX     "Material Description
           ZRQTY     "Received Quantity
           RMEINS  "Base Unit of Measure
           ZDTSAVE "Duty Saved
           ZACSVAL
           ZACPD
      FROM ZADVIMI
      INTO TABLE I_ZADVIMI
       FOR ALL ENTRIES IN I_ZIMLIC
     WHERE VBELN = I_ZIMLIC-VBELN
          AND POSNR = I_ZIMLIC-POSNR
          AND ZINBOE = I_ZIMLIC-ZINBOE.
    IF NOT I_ZADVIMI IS INITIAL.
      SELECT BUKRS
             MATNR
             MATGRP
             ZCD
             ZCVD
             ZSAD
             ZEDUCESS
             ZADDTY
             ZECESS
             ZECD
             ZCTM
             ZECOC
        FROM ZMMAST
        INTO TABLE I_ZMMAST
         FOR ALL ENTRIES IN I_ZADVIMI
       WHERE MATNR EQ I_ZADVIMI-MATNR.
      ENDIF.
  ENDIF.
  IF SY-SUBRC IS INITIAL.
    SELECT  ZINBOE    "Internal Bill of Entry Number
             EBELN       "Purchasing Document Number
             VBELN      "Inbound Delivery
             ZPODT      "Purchase Order Date
             ZIDDT       "Inbound Delivery Date
             ZEXBOE     "External Bill of Entry
             ZBOEDT     "BOE Date
             ZDTSAV     "Duty saved
   FROM ZADVIMH
   INTO TABLE I_ZADVIMH
   FOR ALL ENTRIES IN I_ZADVIMI
   WHERE VBELN = I_ZADVIMI-VBELN
         AND ZINBOE  = I_ZADVIMI-ZINBOE.
  ENDIF.
  IF SY-SUBRC IS INITIAL .
    SELECT BUKRS
          MATGRP
          ZDESC
FROM ZMGRP INTO TABLE I_ZMGRP
FOR ALL ENTRIES IN I_ZIMLIC
WHERE MATGRP = I_ZIMLIC-MATGRP .
  ENDIF.


  LOOP AT I_ZIMLIC INTO WA_ZIMLIC.
    READ TABLE I_ZMGRP INTO WA_ZMGRP WITH KEY
                                  MATGRP = WA_ZIMLIC-MATGRP.
    IF SY-SUBRC IS INITIAL.
      MOVE WA_ZMGRP-MATGRP TO WA_FINAL1-MATGRP.
      MOVE WA_ZMGRP-ZDESC TO WA_FINAL1-ZDESC.
    ENDIF.

    READ TABLE I_ZADVIMI INTO WA_ZADVIMI WITH KEY
                                  VBELN = WA_ZIMLIC-VBELN
                                  POSNR = WA_ZIMLIC-POSNR
                                  ZINBOE = WA_ZIMLIC-ZINBOE.
    IF SY-SUBRC IS INITIAL.
      MOVE WA_ZADVIMI-MATNR TO WA_FINAL1-MATNR.
      MOVE WA_ZADVIMI-ARKTX TO WA_FINAL1-ARKTX.
      MOVE WA_ZADVIMI-ZRQTY TO WA_FINAL1-ZRQTY.
      MOVE WA_ZADVIMI-RMEINS TO WA_FINAL1-RMEINS.
      MOVE WA_ZADVIMI-ZDTSAVE TO WA_FINAL1-ZDTSAVE.
      MOVE WA_ZADVIMI-ZACSVAL TO WA_FINAL1-ZACSVAL.
      MOVE WA_ZADVIMI-ZACPD   TO WA_FINAL1-ZACPD.
      READ TABLE I_ZEPCGI INTO WA_ZEPCGI WITH KEY
                                  MATNR = WA_ZADVIMI-MATNR
                                  POSNR = WA_ZADVIMI-POSNR.
      IF SY-SUBRC IS INITIAL.
        MOVE WA_ZEPCGI-FKIMG TO WA_FINAL1-FKIMG.
        MOVE WA_ZEPCGI-ZMEINS TO WA_FINAL1-ZMEINS.
        READ TABLE I_ZEPCGH INTO WA_ZEPCGH WITH KEY
                                  ZAPNO = WA_ZEPCGI-ZAPNO .
        IF SY-SUBRC IS INITIAL.
          MOVE WA_ZEPCGH-ZALNO TO WA_FINAL1-ZALNO.
          MOVE WA_ZEPCGH-ZLSDT TO WA_FINAL1-ZLSDT.
          MOVE WA_ZEPCGH-BUKRS TO WA_FINAL1-BUKRS.
        ENDIF.
      ENDIF.

      READ TABLE I_ZMMAST INTO WA_ZMMAST WITH KEY
                                    MATNR = WA_ZADVIMI-MATNR.
      IF SY-SUBRC IS INITIAL.
        V_WBCD = ( WA_ZADVIMI-ZACSVAL * WA_ZMMAST-ZCD ) / 100.
        V_WCVD = ( ( WA_ZADVIMI-ZACSVAL + V_WBCD ) *
                                      WA_ZMMAST-ZCVD ) / 100.
        V_WECCVD = ( ( V_WCVD + WA_ZIMLIC-ZCVDAMT ) *
                                      WA_ZMMAST-ZEDUCESS ) / 100.

        V_WECCUST = ( ( V_WBCD + V_WCVD + WA_ZIMLIC-ZCVDAMT + V_WECCVD )
                                    * WA_ZMMAST-ZSAD ) / 100.

        V_WZDDTY  = ( ( V_WBCD + V_WCVD + WA_ZIMLIC-ZCVDAMT + V_WECCVD +
                        V_WECCUST ) * wa_ZMMAST-ZADDTY ) / 100.
        WA_FINAL1-TDWEPCG =  V_WBCD + V_WCVD + WA_ZIMLIC-ZCVDAMT +
                             V_WECCVD + V_WECCUST + V_WZDDTY.
      ENDIF.

      WA_FINAL1-ZDTSAV = WA_FINAL1-TDWEPCG - WA_FINAL1-ZACPD.
      WA_FINAL1-ztbal = WA_FINAL1-ZDTSAVe - WA_FINAL1-ZDTSAV.

      READ TABLE I_ZADVIMH INTO WA_ZADVIMH WITH KEY
                                  VBELN = WA_ZADVIMI-VBELN
                                  ZINBOE = WA_ZADVIMI-ZINBOE.
      IF SY-SUBRC IS INITIAL.
        MOVE WA_ZADVIMH-EBELN TO WA_FINAL1-EBELN.
        MOVE WA_ZADVIMH-ZPODT TO WA_FINAL1-ZPODT.
        MOVE WA_ZADVIMH-VBELN TO WA_FINAL1-VBELN.
        MOVE WA_ZADVIMH-ZIDDT TO WA_FINAL1-ZIDDT.
        MOVE WA_ZADVIMH-ZEXBOE TO WA_FINAL1-ZEXBOE.
        MOVE WA_ZADVIMH-ZBOEDT TO WA_FINAL1-ZBOEDT.
      ENDIF.
    ENDIF.
    APPEND WA_FINAL1 TO I_FINAL.
    CLEAR : WA_FINAL1,
            WA_ZIMLIC,
            WA_ZMGRP,
            WA_ZADVIMI,
            WA_ZEPCGI,
            WA_ZEPCGH,
            WA_ZMMAST,
            WA_ZADVIMH,
            V_WBCD,
            V_WCVD,
            V_WECCVD,
            V_WECCUST,
            V_WZDDTY.
  ENDLOOP.

  SORT I_FINAL by zalno.

  data: v_alno type zdfceh-zalno,
   flag type i,
   v_index type i,
   v_bal type zadvimi-zdtsave.

  loop at i_final into wa_final.

    if v_alno eq wa_final-zalno.

      if flag eq 0.
        v_index = sy-tabix - 1.
        read table i_final into wa_final1 index v_index.
        if sy-subrc eq 0.
          wa_final-ztbal = WA_FINAL-ZDTSAVe - ( wa_final-zdtsav +
                                                wa_final1-zdtsav ).
           move wa_final-ztbal to v_bal.

          endif.
          flag = 1.

        else.
          wa_final-ztbal = v_bal - wa_final-zdtsav.
        v_bal  = v_bal - wa_final-zdtsav.
        endif.

 modify i_final from wa_final.
else.
v_alno = wa_final-zalno.
clear: v_bal,flag,v_index.



    clear : wa_final, wa_final1.
 endif.

    endloop.








*  LOOP AT I_FINAL1 INTO WA_FINAL1.
*    V_FLAG = 0.
*    MOVE-CORRESPONDING WA_FINAL1 TO WA_FINAL.
*    AT NEW ZALNO.
*      V_FLAG = 1.
*      APPEND WA_FINAL TO I_FINAL.
*    ENDAT.
*    IF V_FLAG = 0.
*      CLEAR : WA_FINAL1-ZALNO,
*              WA_FINAL1-ZLSDT,
*              WA_FINAL1-FKIMG,
*              WA_FINAL1-ZMEINS,
*              WA_FINAL1-BUKRS,
*              WA_FINAL1-EBELN,
*              WA_FINAL1-VBELN,
*              WA_FINAL1-ZPODT,
*              WA_FINAL1-ZIDDT.
*
*      APPEND WA_FINAL1 TO I_FINAL.
*    ENDIF.
*  ENDLOOP.
ENDFORM.                    " SELECT_DATA
*&---------------------------------------------------------------------*
*&      Form  ALV_MERGE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM ALV_MERGE .

ENDFORM.                    " ALV_MERGE
*&---------------------------------------------------------------------*
*&      Form  ALV_FCAT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM ALV_FCAT .

  WA_FCAT-FIELDNAME = 'BUKRS'.
  WA_FCAT-COL_POS = 1.
  WA_FCAT-SELTEXT_L = 'Company Code'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'EBELN'.
  WA_FCAT-COL_POS = 2.
  WA_FCAT-SELTEXT_L = 'PO No.'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'ZPODT'.
  WA_FCAT-COL_POS = 3.
  WA_FCAT-SELTEXT_L = 'PO Date'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'VBELN'.
  WA_FCAT-COL_POS = 4.
  WA_FCAT-SELTEXT_L = 'Inb.Del No'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'ZIDDT'.
  WA_FCAT-COL_POS = 5.
  WA_FCAT-SELTEXT_L = 'Inb.Del Date'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'ZALNO'.
  WA_FCAT-COL_POS = 6.
  WA_FCAT-SELTEXT_L = 'Lic.No'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'ZLSDT'.
  WA_FCAT-COL_POS = 7.
  WA_FCAT-SELTEXT_L = 'Lic.Date'.
* WA_FCAT1-DO_SUM = 'X'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'ZDTSAVE'.
  WA_FCAT-COL_POS = 8.
  WA_FCAT-SELTEXT_L = 'Tot.Dty Saved'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'MATGRP'.
  WA_FCAT-COL_POS = 9.
  WA_FCAT-SELTEXT_L = 'Mat.Group'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'ZDESC'.
  WA_FCAT-COL_POS = 10.
  WA_FCAT-SELTEXT_L = 'GROUP Desc'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'MATNR'.
  WA_FCAT-COL_POS = 11.
  WA_FCAT-SELTEXT_L = 'Material'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'ARKTX'.
  WA_FCAT-COL_POS = 12.
  WA_FCAT-SELTEXT_L = 'Description'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

***  WA_FCAT-FIELDNAME = 'FKIMG'.
***  WA_FCAT-COL_POS = 13.
***  WA_FCAT-NO_OUT = 'X'.
***  WA_FCAT-SELTEXT_L = 'Actual billed quantity'.
***  WA_FCAT-TABNAME = 'IT_FINAL'.
***  APPEND WA_FCAT TO IT_FCAT .
***
***  WA_FCAT-FIELDNAME = 'ZMEINS'.
***  WA_FCAT-COL_POS = 14.
***  WA_FCAT-NO_OUT = 'X'.
***  WA_FCAT-SELTEXT_L = 'Base Unit of Measure'.
***  WA_FCAT-TABNAME = 'IT_FINAL'.
***  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'ZRQTY'.
  WA_FCAT-COL_POS = 13.
  WA_FCAT-SELTEXT_L = 'Received Qty'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'RMEINS'.
  WA_FCAT-COL_POS = 14.
  WA_FCAT-SELTEXT_L = 'UOM'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'ZEXBOE'.
  WA_FCAT-COL_POS = 15.
  WA_FCAT-SELTEXT_L = 'External BOE'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'ZBOEDT'.
  WA_FCAT-COL_POS = 16.
  WA_FCAT-SELTEXT_L = 'BOE Date'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'ZACSVAL'.
  WA_FCAT-COL_POS = 17.
  WA_FCAT-SELTEXT_L = 'Assessible Value'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'TDWEPCG'.
  WA_FCAT-COL_POS = 18.
  WA_FCAT-SELTEXT_L = 'Tot Dty W/o EPCG'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'ZACPD'.
  WA_FCAT-COL_POS = 19.
  WA_FCAT-SELTEXT_L = 'Actual Dty Paid'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'ZDTSAV'.
  WA_FCAT-COL_POS = 20.
  WA_FCAT-SELTEXT_L = 'Tot.Dty saved under EPCG'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  WA_FCAT-FIELDNAME = 'ZTBAL'.
  WA_FCAT-COL_POS = 21.
  WA_FCAT-SELTEXT_L = 'Tot.Balance'.
  WA_FCAT-TABNAME = 'IT_FINAL'.
  APPEND WA_FCAT TO IT_FCAT .

  IT_LAYO-ZEBRA = 'X'.

ENDFORM.                    " ALV_FCAT
*&---------------------------------------------------------------------*
*&      Form  ALV_EVENTS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM ALV_EVENTS .
  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
    EXPORTING
      I_LIST_TYPE     = 0
    IMPORTING
      ET_EVENTS       = IT_FEVENTS[]
    EXCEPTIONS
      LIST_TYPE_WRONG = 1
      OTHERS          = 2.
  READ TABLE IT_FEVENTS INTO WA_FEVENTS WITH KEY NAME = 'TOP_OF_PAGE'.
  IF SY-SUBRC = 0 .
    WA_FEVENTS-FORM = 'TOPOFPAGE'.
    MODIFY IT_FEVENTS FROM WA_FEVENTS INDEX SY-TABIX.
    CLEAR WA_FEVENTS.
  ENDIF.
* Append COMPANY NAME TO be displayed
  WA_HEADER-TYP  = 'H'.
  WA_HEADER-KEY = 'COMPANY NAME'.
  WA_HEADER-INFO = 'EPCG License Status'.
  APPEND WA_HEADER TO I_HEADER.
  CLEAR WA_HEADER.
** APPEND lICENCE
  DATA  V_ZALNOLOW TYPE ZEPCGH-ZALNO.
  DATA  V_ZALNOHIGH TYPE ZEPCGH-ZALNO.
  DATA V_FINZALNO(30) TYPE C.
  IF S_ZALNO-HIGH IS NOT INITIAL.
    MOVE S_ZALNO-LOW TO V_ZALNOLOW.
    MOVE S_ZALNO-HIGH TO V_ZALNOHIGH.
   CONCATENATE V_ZALNOLOW SPACE 'TO' SPACE  V_ZALNOHIGH INTO V_FINZALNO
   SEPARATED BY SPACE.
    WA_HEADER-TYP  = 'S'.
    WA_HEADER-KEY = TEXT-H04.
    WA_HEADER-INFO = V_FINZALNO.
    APPEND WA_HEADER TO I_HEADER.
    CLEAR WA_HEADER.
  ELSE.
    IF S_ZALNO-LOW IS NOT INITIAL.
      MOVE S_ZALNO-LOW TO V_FINZALNO.
      WA_HEADER-TYP  = 'S'.
      WA_HEADER-KEY = TEXT-H04.
      WA_HEADER-INFO = V_FINZALNO.
      APPEND WA_HEADER TO I_HEADER.
      CLEAR WA_HEADER.
    ENDIF.
  ENDIF.
** Company Code
  WA_HEADER-TYP  = 'S'.
  WA_HEADER-KEY = TEXT-H08.
  WA_HEADER-INFO = P_BUKRS.
  APPEND WA_HEADER TO I_HEADER.
  CLEAR WA_HEADER.
* Licence Issue Date
  DATA  V_ZLSDTLOW TYPE ZEPCGH-ZLSDT.
  DATA  V_ZLSDTHIGH TYPE ZEPCGH-ZLSDT.
  DATA V_FINZLSDT(50) TYPE C.
  IF S_ZLSDT-HIGH IS NOT INITIAL.
    MOVE S_ZLSDT-LOW TO V_ZLSDTLOW.
    MOVE S_ZLSDT-HIGH TO V_ZLSDTHIGH.
   CONCATENATE V_ZLSDTLOW SPACE 'TO' SPACE  V_ZLSDTHIGH INTO V_FINZLSDT
   SEPARATED BY SPACE.
    WA_HEADER-TYP  = 'S'.
    WA_HEADER-KEY = TEXT-H05.
    WA_HEADER-INFO = V_FINZLSDT.
    APPEND WA_HEADER TO I_HEADER.
    CLEAR WA_HEADER.
  ELSE.
    IF S_ZLSDT-HIGH IS NOT INITIAL.
      MOVE S_ZLSDT-LOW TO V_FINZLSDT.
      WA_HEADER-TYP  = 'S'.
      WA_HEADER-KEY = TEXT-H05.
      WA_HEADER-INFO = V_FINZLSDT.
      APPEND WA_HEADER TO I_HEADER.
      CLEAR WA_HEADER.
    ENDIF.
  ENDIF.
ENDFORM.                    " ALV_EVENTS
*&---------------------------------------------------------------------*
*&      Form  ALV_DISPLAY
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM ALV_DISPLAY .
   CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
   EXPORTING
*   I_INTERFACE_CHECK                 = ' '
*   I_BYPASSING_BUFFER                = ' '
*   I_BUFFER_ACTIVE                   = ' '
     I_CALLBACK_PROGRAM                = W_REPID
*   I_CALLBACK_PF_STATUS_SET          = ' '
*   I_CALLBACK_USER_COMMAND           = ' '
*   I_CALLBACK_TOP_OF_PAGE            = ' '
*   I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
*   I_CALLBACK_HTML_END_OF_LIST       = ' '
*   I_STRUCTURE_NAME                  =
*   I_BACKGROUND_ID                   = ' '
*   I_GRID_TITLE                      =
*   I_GRID_SETTINGS                   =
     IS_LAYOUT                         = IT_LAYO
     IT_FIELDCAT                       = IT_FCAT[]
*   IT_EXCLUDING                      =
*   IT_SPECIAL_GROUPS                 =
*   IT_SORT                           =
*   IT_FILTER                         =
*   IS_SEL_HIDE                       =
     I_DEFAULT                         = 'X'
     I_SAVE                            = 'X'
*   IS_VARIANT                        =
     IT_EVENTS                         = IT_FEVENTS[]
*   IT_EVENT_EXIT                     =
*   IS_PRINT                          =
*   IS_REPREP_ID                      =
*   I_SCREEN_START_COLUMN             = 0
*   I_SCREEN_START_LINE               = 0
*   I_SCREEN_END_COLUMN               = 0
*   I_SCREEN_END_LINE                 = 0
*   I_HTML_HEIGHT_TOP                 = 0
*   I_HTML_HEIGHT_END                 = 0
*   IT_ALV_GRAPHICS                   =
*   IT_HYPERLINK                      =
*   IT_ADD_FIELDCAT                   =
*   IT_EXCEPT_QINFO                   =
*   IR_SALV_FULLSCREEN_ADAPTER        =
* IMPORTING
*   E_EXIT_CAUSED_BY_CALLER           =
*   ES_EXIT_CAUSED_BY_USER            =
    TABLES
      T_OUTTAB                          = I_FINAL[]
 EXCEPTIONS
   PROGRAM_ERROR                     = 1
   OTHERS                            = 2
            .
  IF SY-SUBRC <> 0.
 MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.
ENDFORM.                    " ALV_DISPLAY


*&---------------------------------------------------------------------*
*&      Form  TOPOFPAGE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM TOPOFPAGE .
  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      IT_LIST_COMMENTARY = I_HEADER[].
ENDFORM.                    " TOP-OF-PAGE
