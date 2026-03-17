*&---------------------------------------------------------------------*
*& Report  Z_EMS_TS
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  z_ems_ts.
TYPE-POOLS slis.
TABLES : zimtab,zimlic.
TYPES :BEGIN OF t_zimlic,
        zlitno TYPE zimlic-posnr,   "Item number of the SD document
        posnr	TYPE zimlic-posnr,    "Item number of the SD document
        vbeln	TYPE zimlic-vbeln,    "Sales  Document Number
        zinboe TYPE zimlic-zinboe,  "Internal Bill of Entry Number
        zalno	TYPE zimlic-zalno,    "Advance Licence Number
        fkimg	TYPE zimlic-fkimg,    "Actual billed quantity
        zmeins TYPE zimlic-zmeins,  "Base Unit of Measure
        zlity	TYPE zimlic-zlity,    "License Type
        matgrp TYPE zimlic-matgrp,  "Material Group
        zdocdt TYPE zimlic-zdocdt,  "Document Date
       END OF t_zimlic.
*TYPES : BEGIN OF T_ZIMTAB,
*        ZLITNO TYPE ZIMTAB-ZLITNO,"Item number of the SD document
*        ZLITY TYPE ZIMTAB-ZLITY,"License Type
*        ZALNO TYPE ZIMTAB-ZALNO,"Advance Licence Number
*        FKIMG TYPE ZIMTAB-FKIMG,"Actual billed quantity
*        ZMEINS TYPE ZIMTAB-ZMEINS,"Base Unit of Measure
*        ZAPNO TYPE ZIMTAB-ZAPNO,"Attended Person Number
*       END OF T_ZIMTAB.
TYPES: BEGIN OF t_zadvimh,
        zinboe TYPE zadvimh-zinboe,    "Internal Bill of Entry Number
        ebeln TYPE zadvimh-ebeln,      "Purchasing Document Number
        vbeln TYPE zadvimh-vbeln,      "Inbound Delivery
        zpodt TYPE zadvimh-zpodt,      "Purchase Order Date
        ziddt TYPE zadvimh-ziddt,      "Inbound Delivery Date
        zexboe TYPE zadvimh-zexboe,    "External Bill of Entry
        zboedt TYPE zadvimh-zboedt,    "BOE Date
        zdtsav TYPE zadvimh-zdtsav,    "Duty saved
       END OF t_zadvimh.
TYPES: BEGIN OF t_zadvimi,
       vbeln  TYPE zadvimi-vbeln,   "Invoice Number
       zinboe TYPE zadvimi-zinboe,  "Internal Bill of Entry Number
       posnr  TYPE zadvimi-posnr,   "Item number of the SD document
       matnr TYPE   zadvimi-matnr,  "Material Number
       arktx TYPE zadvimi-arktx,    "Material Description
       zrqty TYPE zadvimi-zrqty,    "Received Quantity
       rmeins TYPE zadvimi-rmeins,  "Base Unit of Measure
       zdtsave TYPE zadvimi-zdtsave,"Duty Saved
      zacsval TYPE zadvimi-zacsval, "Assessible Value
      END OF t_zadvimi.
TYPES: BEGIN OF t_zmmast,
        bukrs TYPE  zmmast-bukrs,    "Company Code
        matnr TYPE  zmmast-matnr,    "Material Number
        matgrp TYPE zmmast-matgrp,   "Material Group
       END OF t_zmmast.
TYPES: BEGIN OF t_zmgrp,
         bukrs  TYPE zmgrp-bukrs,    "Company Code
         matgrp TYPE zmgrp-matgrp,   "Material Group
         zdesc TYPE zmgrp-zdesc,     "Material Description
       END OF t_zmgrp.

TYPES:BEGIN OF t_zdfceh,
       bukrs TYPE zdfceh-bukrs,  "Company Code
       zappno TYPE zdfceh-zapno, "Attended Person Number
       zalno TYPE zdfceh-zalno,  "Advance Licence Number
       zlsdt TYPE zdfceh-zlsdt,  " Licence issue date
      trtpv TYPE zdfceh-trtpv,   "Total Recev.Target+ Value
      END OF t_zdfceh.
TYPES:BEGIN OF t_zdfceh1,
       bukrs TYPE zdfceh-bukrs,  "Company Code
       zalno TYPE zdfceh-zalno,  "Advance Licence Number
       zlsdt TYPE zdfceh-zlsdt,  "Licence issue date
      END OF t_zdfceh1.

TYPES :BEGIN OF t_zdepbrvh,
       bukrs TYPE zdepbrvh-bukrs, "company code
       zapno TYPE zdepbrvh-zapno, "Attended Person Number
       zalno TYPE zdepbrvh-zalno,"Advance Licence Number
       zlsdt LIKE zdepbrvh-zlsdt, "Licence Issue Date
       END OF t_zdepbrvh.
DATA : BEGIN OF i_final OCCURS 0,
       bukrs LIKE ekko-bukrs,        "Company Code
       ebeln LIKE zadvimh-ebeln,     "Purchasing Document Number
       zpodt LIKE zadvimh-zpodt,     "Purchase Order Date
       vbeln LIKE zadvimh-vbeln,     "Inbound Delivery
       ziddt LIKE zadvimh-ziddt,     "Inbound Delivery Date
       zalno LIKE zimtab-zalno,      "Advance Licence Number
       zlsdt LIKE zdfceh-zlsdt,    "Licence Issue Date
       trtpv LIKE zdfceh-trtpv,      "Total Recev.Target+ Value
       matgrp LIKE zmmast-matgrp,    "Material Group
       zdesc LIKE zmgrp-zdesc,       "Material Description
       matnr LIKE zadvimi-matnr,     "Material Number
       arktx LIKE zadvimi-arktx,     "Material Description
       zrqty LIKE zadvimi-zrqty,     "Received Quantity
       rmeins LIKE zadvimi-rmeins,   "Base Unit of Measure
       fkimg LIKE zimlic-fkimg,      "Actual billed quantity
       zmeins LIKE zimlic-zmeins,    "Base Unit of Measure
       zexboe LIKE zadvimh-zexboe,   "External Bill of Entry
       zboedt LIKE zadvimh-zboedt,   "BOE Date
       zacsval LIKE zadvimi-zacsval, "Assessible Value
       zdtsave LIKE zadvimi-zdtsave, "Total Duty Saved
*     "Actual Amount Paid under Target Plus (less duties)	
       zdtaap LIKE zadvimi-zdtsave,
	zdtbal LIKE zadvimi-zdtsave,  "TOTAL BALANCE
      END OF i_final.


*
************************************************************************
*
*                       Internal Tables                                *
************************************************************************
DATA :
*I_ZIMTAB   TYPE STANDARD TABLE OF T_ZIMTAB,
       i_zimlic TYPE STANDARD TABLE OF t_zimlic,
       i_zadvimh   TYPE STANDARD TABLE OF t_zadvimh,
       i_final1 LIKE STANDARD TABLE OF i_final,
       i_zmmast TYPE STANDARD TABLE OF t_zmmast,
       i_zmgrp    TYPE STANDARD TABLE OF t_zmgrp,
       i_zadvimi    TYPE STANDARD TABLE OF t_zadvimi,
       i_zdfceh TYPE STANDARD TABLE OF t_zdfceh,
       i_zdfceh1 TYPE STANDARD TABLE OF t_zdfceh1,
       i_zdepbrvh   TYPE STANDARD TABLE OF t_zdepbrvh.

************************************************************************
*      WORK ARES DECLARATIONS                                          *
************************************************************************
DATA :
*WA_ZIMTAB    TYPE  T_ZIMTAB,
       wa_zimlic   TYPE t_zimlic,
       wa_zadvimh TYPE t_zadvimh,
       wa_zdepbrvh  TYPE t_zdepbrvh,
       wa_zdfceh  TYPE t_zdfceh,
       wa_zmmast TYPE  t_zmmast,
       wa_zmgrp  TYPE t_zmgrp,
       wa_zadvimi TYPE t_zadvimi,
       wa_final1 LIKE LINE OF i_final,
       wa_final LIKE LINE OF i_final,
       wa_zdfceh1 TYPE  zdfceh-zalno,
       wa_zdfceh2 TYPE zdfceh-bukrs,
       wa_zdocdt TYPE  zimlic-zdocdt.

.

************************************************************************
*                        VARIABLES                                     *
************************************************************************
DATA : w_repid    LIKE  sy-repid,
       w_dynpro   LIKE  sy-dynnr,
       v_name(100) TYPE c,
       v_day(2)   TYPE  c,
       v_mon(2)   TYPE  c,
       v_year(4)  TYPE  c,
       v_fdate(10) TYPE  c,
       v_matgrp   LIKE  zmmast-matgrp,
       v_licno    LIKE  zadvmrh-zalno,
       v_flag TYPE i.

************************************************************************
*--DECLARATION OF INTERNAL TABLES USED FOR ALV DISPLAY.                *
************************************************************************
TYPES : BEGIN OF t_bukrs,
          bukrs    TYPE      zprofile-bukrs,
          butxt    TYPE      zprofile-butxt,
        END OF t_bukrs.

DATA : i_bukrs   TYPE STANDARD TABLE OF t_bukrs.

*---INTERNAL TABLE USED FOR FIELD CATALOG
DATA: it_fcat    TYPE TABLE OF slis_fieldcat_alv WITH NON-UNIQUE
                           DEFAULT KEY WITH HEADER LINE INITIAL SIZE 0,
      it_fcat1   TYPE TABLE OF slis_fieldcat_alv WITH NON-UNIQUE
                           DEFAULT KEY WITH HEADER LINE INITIAL SIZE 0,

*---INTERNAL TABLE USED FOR ALV LAYOUT
      it_layo    TYPE slis_layout_alv,
      it_layo1   TYPE slis_layout_alv,

*---INTERBAL TABLE USED FOR ALV HEADER.
      i_header  TYPE TABLE OF slis_listheader WITH NON-UNIQUE DEFAULT
                          KEY WITH HEADER LINE INITIAL SIZE 0,
      it_header1 TYPE TABLE OF slis_listheader WITH NON-UNIQUE DEFAULT
                          KEY WITH HEADER LINE INITIAL SIZE 0,

*---INTERNAL TABLE USED FOR ALV EVENTS.
      it_fevents TYPE TABLE OF slis_alv_event WITH NON-UNIQUE DEFAULT
                          KEY  WITH HEADER LINE INITIAL SIZE 0,
      it_fevents1 TYPE TABLE OF slis_alv_event WITH NON-UNIQUE DEFAULT
                          KEY  WITH HEADER LINE INITIAL SIZE 0,

*---INTERNAL TABLE TO SPECIFY THE SORT FIELDS
      it_sort TYPE slis_t_sortinfo_alv.

************************************************************************
*--DECLARATION OF WORK AREAS USED FOR ALV DISPLAY.                     *
************************************************************************
DATA : wa_fcat     LIKE LINE OF it_fcat,
       wa_fcat1    LIKE LINE OF it_fcat1,
       wa_header   LIKE LINE OF i_header,
       wa_header1  LIKE LINE OF it_header1,
       wa_fevents  LIKE LINE OF it_fevents,
       wa_fevents1 LIKE LINE OF it_fevents1.

************************************************************************
*                    SELECTION-SCREEN                                  *
************************************************************************

SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-001.
PARAMETERS     :p_bukrs LIKE ekko-bukrs OBLIGATORY.
SELECT-OPTIONS s_zalno FOR zimtab-zalno .
SELECT-OPTIONS s_zdocdt FOR zimlic-zdocdt .
SELECTION-SCREEN END OF BLOCK blk.

AT SELECTION-SCREEN ON s_zalno.
  SELECT SINGLE zalno
           FROM zimlic
           INTO wa_zdfceh1
           WHERE zalno IN s_zalno.
  IF sy-subrc NE 0.
    MESSAGE 'License Number Does Not Exits' TYPE 'E'.
  ENDIF.

AT SELECTION-SCREEN ON p_bukrs.
  SELECT SINGLE bukrs
           FROM zdfceh
           INTO wa_zdfceh2
           WHERE bukrs EQ p_bukrs.
  IF sy-subrc NE 0.
**    MESSAGE 'Company Code Does Not Exits' TYPE 'E'.
    MESSAGE 'No Data Exists for Selected Company Code' TYPE 'E'.
  ENDIF.

AT SELECTION-SCREEN ON s_zdocdt.
  SELECT SINGLE zdocdt
           FROM zimlic
           INTO wa_zdocdt
           WHERE zdocdt IN s_zdocdt.
  IF sy-subrc NE 0.
    MESSAGE 'DATE Does Not Exits' TYPE 'E'.
  ENDIF.


AT SELECTION-SCREEN ON VALUE-REQUEST FOR s_zalno-low.

  MOVE sy-repid TO w_repid.
  MOVE sy-dynnr TO w_dynpro.
  SELECT bukrs   "Company Code
         zalno   "Advance Licence Number
         zlsdt   "Licence Issue Date
       FROM zdfceh
       INTO TABLE i_zdfceh1.

  SORT i_zdfceh1.
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield     = 'ZALNO'
      dynpprog     = w_repid
      dynpnr       = w_dynpro
      dynprofield  = 'S_ZALNO-LOW'
      window_title = 'Advance Licence Number'
      value_org    = 'S'
    TABLES
      value_tab    = i_zdfceh1[].
  IF sy-subrc <> 0.
  ENDIF.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR s_zalno-high.

  MOVE sy-repid TO w_repid.
  MOVE sy-dynnr TO w_dynpro.
  SELECT bukrs   "Company Code
        zalno   "Advance Licence Number
        zlsdt   "Licence Issue Date
       FROM zdfceh
       INTO TABLE i_zdfceh1.

  SORT i_zdfceh1.
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield     = 'ZALNO'
      dynpprog     = w_repid
      dynpnr       = w_dynpro
      dynprofield  = 'S_ZALNO-HIGH'
      window_title = 'Advance Licence Number'
      value_org    = 'S'
    TABLES
      value_tab    = i_zdfceh1[].
  IF sy-subrc <> 0.
  ENDIF.


AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_bukrs.

  MOVE sy-repid TO w_repid.
  MOVE sy-dynnr TO w_dynpro.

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


**  select bukrs   "Company Code
**        zalno   "Advance Licence Number
**        zlsdt   "Licence Issue Date
**       from zdfceh
**       into table i_zdfceh1.
**
**  sort i_zdfceh1.
**  call function 'F4IF_INT_TABLE_VALUE_REQUEST'
**    exporting
**      retfield     = 'BUKRS'
**      dynpprog     = w_repid
**      dynpnr       = w_dynpro
**      dynprofield  = 'P_BUKRS'
**      window_title = 'Company Code'
**      value_org    = 'S'
**    tables
**      value_tab    = i_zdfceh1[].
**  if sy-subrc <> 0.
**  endif.







START-OF-SELECTION.
  PERFORM select_data.
  PERFORM fcat_alv.
  PERFORM alv_events.
  PERFORM alv_display.
*&---------------------------------------------------------------------*
*&      Form  SELECT_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM select_data .

  MOVE sy-repid TO w_repid.
  MOVE sy-dynnr TO w_dynpro.

  SELECT  zlitno    "Item number of the SD document
          posnr   "Item number of the SD document
          vbeln	  "Sales  Document Number
          zinboe  "Internal Bill of Entry Number
          zalno	  "Advance Licence Number
          fkimg	  "Actual billed quantity
          zmeins "Base Unit of Measure
          zlity	 "License Type
          matgrp "Material Group
          zdocdt  "Document Date
   FROM  zimlic
   INTO  TABLE i_zimlic
   WHERE zalno IN s_zalno AND zdocdt IN s_zdocdt AND zlity = 'DFCE'.
  IF sy-subrc IS INITIAL.

  ENDIF.

  IF sy-subrc IS INITIAL.

    SELECT vbeln     "Invoice Number
          zinboe   "Internal Bill of Entry Number
          posnr     "Item number of the SD document
          matnr  "Material Number
          arktx     "Material Description
          zrqty     "Received Quantity
          rmeins  "Base Unit of Measure
          zdtsave "Duty Saved
         zacsval  "Assessible Value
    FROM zadvimi
    INTO TABLE i_zadvimi
    FOR ALL ENTRIES IN i_zimlic
    WHERE vbeln = i_zimlic-vbeln
          AND posnr = i_zimlic-posnr
          AND zinboe = i_zimlic-zinboe.

  ENDIF.
  IF sy-subrc IS INITIAL.
    SELECT  zinboe    "Internal Bill of Entry Number
             ebeln       "Purchasing Document Number
             vbeln      "Inbound Delivery
             zpodt      "Purchase Order Date
             ziddt       "Inbound Delivery Date
             zexboe     "External Bill of Entry
             zboedt     "BOE Date
             zdtsav     "Duty saved
   FROM zadvimh
   INTO TABLE i_zadvimh
   FOR ALL ENTRIES IN i_zadvimi
   WHERE vbeln = i_zadvimi-vbeln
         AND zinboe  = i_zadvimi-zinboe.
  ENDIF.
  IF sy-subrc IS INITIAL .
    SELECT bukrs
          matgrp
          zdesc
FROM zmgrp INTO TABLE i_zmgrp
FOR ALL ENTRIES IN i_zimlic
WHERE matgrp = i_zimlic-matgrp .
  ENDIF.
  SELECT bukrs   "Company Code
         zapno  "Attended Person Number
         zalno   "Advance Licence Number
         zlsdt   "Licence Issue Date
         trtpv    "Total Recev.Target+ Value
      FROM zdfceh
      INTO TABLE i_zdfceh
      WHERE bukrs = p_bukrs
      AND zalno IN s_zalno.
  LOOP AT i_zimlic INTO wa_zimlic.
    MOVE wa_zimlic-fkimg TO wa_final-fkimg.      "Actual billed quantity
    MOVE wa_zimlic-zmeins TO wa_final-zmeins.    "Base Unit of Measure
    READ TABLE i_zdfceh INTO wa_zdfceh WITH KEY
                  zalno = wa_zimlic-zalno.
    IF sy-subrc IS INITIAL .
      MOVE wa_zdfceh-bukrs TO wa_final-bukrs.
      MOVE wa_zdfceh-zalno TO wa_final-zalno.      "Advance Licence Number
      MOVE wa_zdfceh-zlsdt TO wa_final-zlsdt.    "Licence Issue Date
      MOVE wa_zdfceh-trtpv TO wa_final-trtpv.  "Total Recev.Target+ Value
    ENDIF.
    READ TABLE i_zadvimi INTO wa_zadvimi
        WITH KEY vbeln = wa_zimlic-vbeln
                posnr = wa_zimlic-posnr
           zinboe = wa_zimlic-zinboe.
    MOVE wa_zadvimi-matnr TO wa_final-matnr.     "Material Number
    MOVE wa_zadvimi-arktx TO wa_final-arktx.     "Material Description
    MOVE wa_zadvimi-zrqty TO wa_final-zrqty.     "Received Quantity
    MOVE wa_zadvimi-rmeins TO wa_final-rmeins.   "Base Unit of Measure
    MOVE wa_zadvimi-zacsval TO wa_final-zacsval. "Assessible Value
    MOVE wa_zadvimi-zdtsave TO wa_final-zdtsave. "Total Duty Saved
    wa_final-zdtaap = wa_zadvimi-zacsval - wa_zadvimi-zdtsave.

    wa_final-zdtbal = wa_final-trtpv - wa_final-zdtsave .

    IF sy-subrc IS INITIAL.
      READ TABLE i_zadvimh INTO wa_zadvimh
          WITH KEY vbeln = wa_zadvimi-vbeln
                  zinboe = wa_zadvimi-zinboe.
      MOVE wa_zadvimh-ebeln TO wa_final-ebeln. "Purchasing Document Number
      MOVE wa_zadvimh-zpodt TO wa_final-zpodt.     "Purchase Order Date
      MOVE wa_zadvimh-vbeln TO wa_final-vbeln.     "Inbound Delivery
      MOVE wa_zadvimh-ziddt TO wa_final-ziddt.     "Inbound Delivery Date
      MOVE wa_zadvimh-zexboe TO wa_final-zexboe.   "External Bill of Entry
      MOVE wa_zadvimh-zboedt TO wa_final-zboedt.   "BOE Date
    ENDIF.

    IF sy-subrc IS INITIAL.
    ENDIF.
    READ TABLE i_zmgrp INTO wa_zmgrp WITH KEY matgrp = wa_zimlic-matgrp.
    IF sy-subrc IS INITIAL.
      MOVE wa_zmgrp-matgrp TO wa_final-matgrp.    "Material Group
      MOVE wa_zmgrp-zdesc TO wa_final-zdesc.       "Material Description
      APPEND wa_final TO i_final.
* APPEND WA_FINAL TO I_FINAL1.

    ENDIF.
  ENDLOOP.

  SORT i_final BY bukrs ebeln zalno.
  DATA: v_alno TYPE zdfceh-zalno,
   flag TYPE i,
   v_index TYPE i,
   v_bal TYPE zadvimi-zdtsave.

  LOOP AT i_final INTO wa_final.

    IF v_alno EQ wa_final-zalno.

      IF flag EQ 0.
        v_index = sy-tabix - 1.
        READ TABLE i_final INTO wa_final1 INDEX v_index.
        IF sy-subrc EQ 0.
          wa_final-zdtbal = wa_final-trtpv - ( wa_final-zdtsave +
                                                wa_final1-zdtsave ).
          MOVE wa_final-zdtbal TO v_bal.

        ENDIF.
        flag = 1.

      ELSE.
        wa_final-zdtbal = v_bal - wa_final-zdtsave .
        v_bal  = v_bal - wa_final-zdtsave.
      ENDIF.

      MODIFY i_final FROM wa_final.
    ELSE.
      v_alno = wa_final-zalno.
      CLEAR: v_bal,flag,v_index.



      CLEAR : wa_final, wa_final1.
    ENDIF.

  ENDLOOP.


ENDFORM.                    " SELECT_DATA
*&---------------------------------------------------------------------*
*&      Form  FCAT_ALV
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fcat_alv .
  wa_fcat-fieldname = 'BUKRS'.
  wa_fcat-col_pos = 1.
  wa_fcat-seltext_l = 'Company Code'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'EBELN'.
  wa_fcat-col_pos = 2.
  wa_fcat-seltext_l = 'PO Number'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'ZPODT'.
  wa_fcat-col_pos = 3.
  wa_fcat-seltext_l = 'PO Date'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'VBELN'.
  wa_fcat-col_pos = 4.
  wa_fcat-seltext_l = 'Inbound Delivery'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'ZIDDT'.
  wa_fcat-col_pos = 5.
  wa_fcat-seltext_l = 'Inbound Delivery Date'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'ZALNO'.
  wa_fcat-col_pos = 6.
  wa_fcat-seltext_l = 'Licence Number'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'ZLSDT'.
  wa_fcat-col_pos = 7.
  wa_fcat-seltext_l = 'Licence Date'.
*WA_FCAT1-DO_SUM = 'X'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'TRTPV'.
  wa_fcat-col_pos = 8.
  wa_fcat-seltext_l = 'Total Target Plus Value'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'MATGRP'.
  wa_fcat-col_pos = 9.
  wa_fcat-seltext_l = 'Mat Grp'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'ZDESC'.
  wa_fcat-col_pos = 10.
  wa_fcat-seltext_l = 'Mat GRP Desc'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'MATNR'.
  wa_fcat-col_pos = 11.
  wa_fcat-seltext_l = 'Mat No'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'ARKTX'.
  wa_fcat-col_pos = 12.
  wa_fcat-seltext_l = 'Mat Desc'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'FKIMG'.
  wa_fcat-col_pos = 13.
  wa_fcat-seltext_l = 'Actual billed quantity'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'ZMEINS'.
  wa_fcat-col_pos = 14.
  wa_fcat-seltext_l = 'Base Unit of Measure'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'ZRQTY'.
  wa_fcat-col_pos = 15.
  wa_fcat-seltext_l = 'Received Quantity'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'RMEINS'.
  wa_fcat-col_pos = 16.
  wa_fcat-seltext_l = 'Unit of Measure'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'ZEXBOE'.
  wa_fcat-col_pos = 17.
  wa_fcat-seltext_l = 'External Bill of Entry'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'ZBOEDT'.
  wa_fcat-col_pos = 18.
  wa_fcat-seltext_l = 'BOE Date'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'ZACSVAL'.
  wa_fcat-col_pos = 19.
  wa_fcat-seltext_l = 'Assessable Value'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'ZDTSAVE'.
  wa_fcat-col_pos = 19.
  wa_fcat-seltext_l = 'Duty Saved Under Target Plus'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'ZDTAAP'.
  wa_fcat-col_pos = 20.
  wa_fcat-seltext_l = 'Actual Amount Paid Under Target Plus'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  wa_fcat-fieldname = 'ZDTBAL'.
  wa_fcat-col_pos = 21.
  wa_fcat-seltext_l = 'Total Balance'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .
  it_layo-zebra = 'X'.
ENDFORM.                    " FCAT_ALV
*&---------------------------------------------------------------------*
*&      Form  ALV_EVENTS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM alv_events .
  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
    EXPORTING
      i_list_type     = 0
    IMPORTING
      et_events       = it_fevents[]
    EXCEPTIONS
      list_type_wrong = 1
      OTHERS          = 2.
  READ TABLE it_fevents INTO wa_fevents WITH KEY name = 'TOP_OF_PAGE'.
  IF sy-subrc = 0 .
    wa_fevents-form = 'TOPOFPAGE'.
    MODIFY it_fevents FROM wa_fevents INDEX sy-tabix.
    CLEAR wa_fevents.
  ENDIF.
* Append COMPANY NAME TO be displayed
  wa_header-typ  = 'H'.
  wa_header-key = 'COMPANY NAME'.
  wa_header-info = 'Target Plus Status'.
  APPEND wa_header TO i_header.
  CLEAR wa_header.
** APPEND lICENCE
  DATA  v_zalnolow TYPE zimlic-zalno.
  DATA  v_zalnohigh TYPE zimlic-zalno.
  DATA v_finzalno(30) TYPE c.
  IF s_zalno-high IS NOT INITIAL.
    MOVE s_zalno-low TO v_zalnolow.
    MOVE s_zalno-high TO v_zalnohigh.
    CONCATENATE v_zalnolow space 'TO' space  v_zalnohigh INTO v_finzalno
    SEPARATED BY space.
    wa_header-typ  = 'S'.
    wa_header-key = text-h04.
    wa_header-info = v_finzalno.
    APPEND wa_header TO i_header.
    CLEAR wa_header.
  ELSE.
    IF s_zalno-low IS NOT INITIAL.
      MOVE s_zalno-low TO v_finzalno.
      wa_header-typ  = 'S'.
      wa_header-key = text-h04.
      wa_header-info = v_finzalno.
      APPEND wa_header TO i_header.
      CLEAR wa_header.
    ENDIF.
  ENDIF.
** Company Code
  wa_header-typ  = 'S'.
  wa_header-key = text-h08.
  wa_header-info = p_bukrs.
  APPEND wa_header TO i_header.
  CLEAR wa_header.
** Licence Issue Date
  DATA  v_zlsdtlow TYPE zimlic-zdocdt.
  DATA  v_zlsdthigh TYPE zimlic-zdocdt.
  DATA v_finzlsdt(50) TYPE c.
  IF s_zdocdt-high IS NOT INITIAL.
    MOVE s_zdocdt-low TO v_zlsdtlow.
    MOVE s_zdocdt-high TO v_zlsdthigh.
    CONCATENATE v_zlsdtlow space 'TO' space  v_zlsdthigh INTO v_finzlsdt
    SEPARATED BY space.
    wa_header-typ  = 'S'.
    wa_header-key = text-h05.
    wa_header-info = v_finzlsdt.
    APPEND wa_header TO i_header.
    CLEAR wa_header.
  ELSE.
    IF s_zdocdt-low IS NOT INITIAL.
      MOVE s_zdocdt-low TO v_finzlsdt.
      wa_header-typ  = 'S'.
      wa_header-key = text-h05.
      wa_header-info = v_finzlsdt.
      APPEND wa_header TO i_header.
      CLEAR wa_header.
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
FORM alv_display .

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
   EXPORTING
*   I_INTERFACE_CHECK                 = ' '
*   I_BYPASSING_BUFFER                = ' '
*   I_BUFFER_ACTIVE                   = ' '
     i_callback_program                = w_repid
*   I_CALLBACK_PF_STATUS_SET          = ' '
*   I_CALLBACK_USER_COMMAND           = ' '
*   I_CALLBACK_TOP_OF_PAGE            = ' '
*   I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
*   I_CALLBACK_HTML_END_OF_LIST       = ' '
*   I_STRUCTURE_NAME                  =
*   I_BACKGROUND_ID                   = ' '
*   I_GRID_TITLE                      =
*   I_GRID_SETTINGS                   =
     is_layout                         = it_layo
     it_fieldcat                       = it_fcat[]
*   IT_EXCLUDING                      =
*   IT_SPECIAL_GROUPS                 =
*   IT_SORT                           =
*   IT_FILTER                         =
*   IS_SEL_HIDE                       =
     i_default                         = 'X'
     i_save                            = 'X'
*   IS_VARIANT                        =
     it_events                         = it_fevents[]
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
      t_outtab                          = i_final[]
 EXCEPTIONS
   program_error                     = 1
   OTHERS                            = 2
            .
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
ENDFORM.                    " ALV_DISPLAY
*&---------------------------------------------------------------------*
*&      Form  TOPOFPAGE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM topofpage .
  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = i_header[].
ENDFORM.                    " TOP-OF-PAGE
