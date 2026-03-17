************************************************************************
* Program                : Z_EPC_STATUS                                *
* Creation Date          : 11-april-2006                               *
* Program Title          : Export Performance Certificate (EPC) Status *
* Program Author         : SYAMASUNDAR.S                               *
* Program Type           : Report                                      *
************************************************************************
* Technical Specification:                                             *
* Unit Test Case         :                                             *
* Source Code Review     :                                             *
* Transport No.          :                                             *
************************************************************************
* Program Description    :                                             *
************************************************************************
* Inputs                                                               *
*    Tables              :                                             *
*    Parameters          :                                             *
*                                                                      *
*    External files      : N/A                                         *
* Outputs                                                              *
*    Reports             : Report                                      *
*    Tables:             : N/A                                         *
*    Databases           : N/A                                         *
*    Screens             : N/A                                         *
*    Parameters          : N/A                                         *
*    External files      : N/A                                         *
*    Other objects       : N/A                                         *
* Return code set by ABAP: N/A                                         *
************************************************************************
* Modification ID        : N/A                                         *
* Date                   : DD-MM-YYYY                                  *
* Author                 : N/A                                         *
* Description            : N/A                                         *
* Transport No.          : N/A                                         *
************************************************************************
* Include Name           : N/A                                         *
* Description            : N/A                                         *
* Where called from      : N/A                                         *
*********************************************************************
REPORT  Z_EPC_STATUS.


TYPE-POOLS slis.
*--------------------------------------------------------------------*
*--        TYPE DECLARATIONS                                       --*
*--------------------------------------------------------------------*
*--To Obtain the Advance Licence Header Details(Export)
TABLES : zimlic.

TYPES: BEGIN OF t_ekko,
        ebeln   TYPE ekko-ebeln,     "Purchasing Document Number
        bukrs   TYPE ekko-bukrs,     "Company Code
       END OF t_ekko.

TYPES: BEGIN OF t_zadvimh,
        zinboe TYPE zadvimh-zinboe,     "Internal Bill of Entry Number
        ebeln  TYPE zadvimh-ebeln,      "Purchasing Document Number
        vbeln  TYPE zadvimh-vbeln,      "Inbound Delivery
        zpodt  TYPE zadvimh-zpodt,      "Purchase Order Date
        ziddt  TYPE zadvimh-ziddt,      "Inbound Delivery Date
        zexboe TYPE zadvimh-zexboe,     "External Bill of Entry
        zboedt TYPE zadvimh-zboedt,     "BOE Date
        zdtsav TYPE zadvimh-zdtsav,     "Duty saved
       END OF t_zadvimh.

TYPES : BEGIN OF t_zimlic,
        zlitno  TYPE zimlic-posnr,   "Item number of the SD document
        posnr	  TYPE zimlic-posnr,   "Item number of the SD document
        vbeln	  TYPE zimlic-vbeln,   "Sales  Document Number
        zinboe  TYPE zimlic-zinboe,  "Internal Bill of Entry Number
        zalno	  TYPE zimlic-zalno,   "Advance Licence Number
        fkimg	  TYPE zimlic-fkimg,   "Actual billed quantity
        zmeins  TYPE zimlic-zmeins,  "Base Unit of Measure
        zlity	  TYPE zimlic-zlity,   "License Type
        matgrp  TYPE zimlic-matgrp,  "Material Group
        zdocdt  TYPE zimlic-zdocdt,  "Document Date
        zcvdamt TYPE zimlic-zcvdamt,
        ICNO    TYPE ZIMLIC-ICNO,    "IC NUMBER
        ICDT    TYPE ZIMLIC-ICDT,    "IC DATE
        END OF t_zimlic.

TYPES: BEGIN OF t_zepch,
      bukrs  TYPE zepch-bukrs,      "Company Code
      zapno  TYPE zepch-zapno,      "Attended Person Number
      zalno  TYPE zepch-zalno,      "Advance Licence Number
      zlsdt  TYPE zepch-zlsdt,      "Licence Issue Date
      TEPCR  TYPE ZEPCH-TEPCR,      "Total EPC Entitlement Received
      END OF t_zepch.

TYPES: BEGIN OF t_zadvimi,
       vbeln    TYPE zadvimi-vbeln,   "Invoice Number
       zinboe   TYPE zadvimi-zinboe,  "Internal Bill of Entry Number
       posnr    TYPE zadvimi-posnr,   "Item number of the SD document
       matnr    TYPE zadvimi-matnr,    "Material Number
       arktx    TYPE zadvimi-arktx,    "Material Description
       zrqty    TYPE zadvimi-zrqty,    "Received Quantity
       rmeins   TYPE zadvimi-rmeins,   "Base Unit of Measure
       zdtsave  TYPE zadvimi-zdtsave,  "Duty Saved
       zacsval  TYPE zadvimi-zacsval,  "Acessable Val
       zacpd    TYPE zadvimi-zacpd,
      END OF t_zadvimi.
TYPES : BEGIN OF t_zepcgi,
        bukrs   TYPE zepcgi-bukrs,  "Company Code
        zapno   TYPE zepcgi-zapno,  "Attended Person Number
       END OF t_zepcgi.

TYPES: BEGIN OF t_zmmast,
        bukrs   TYPE  zmmast-bukrs,       "Company Code
        matnr   TYPE  zmmast-matnr,       "Material Number
        matgrp  TYPE  zmmast-matgrp,      "Material Group
       END OF t_zmmast.

TYPES: BEGIN OF t_zmgrp,
         bukrs   TYPE zmgrp-bukrs,    "Company Code
         matgrp  TYPE zmgrp-matgrp,   "Material Group
         zdesc TYPE zmgrp-zdesc,     "Material Description
       END OF t_zmgrp.

DATA : BEGIN OF i_final OCCURS 0,
        bukrs   LIKE ekko-bukrs,        "Company Code
        ebeln   LIKE zadvimh-ebeln,     "Purchasing Document Number
        zpodt   LIKE zadvimh-zpodt,     "Purchase Order Date
        vbeln   LIKE zadvimh-vbeln,     "Inbound Delivery
        ziddt   LIKE zadvimh-ziddt,     "Inbound Delivery Date
        zalno   LIKE zepch-zalno,      "Advance Licence Number
        zlsdt   LIKE zepch-zlsdt,      "Licence Issue Date
        TEPCR   LIKE ZEPCH-TEPCR,
        zdtsave LIKE zadvimi-zdtsave,   "Total Duty Saved
        matgrp  LIKE zmmast-matgrp,     "Material Group
        zdesc   LIKE zmgrp-zdesc,       "Material Description
        matnr   LIKE zadvimi-matnr,     "Material Number
        arktx   LIKE zadvimi-arktx,     "Material Description
        zrqty   LIKE zadvimi-zrqty,     "Received Quantity
        rmeins  LIKE zadvimi-rmeins,    "Base Unit of Measure
        fkimg   LIKE zimlic-fkimg,      "Actual billed quantity
        zmeins  LIKE zimlic-zmeins,     "Base Unit of Measure
        ICNO    LIKE ZIMLIC-ICNO,       "IC NUMBER
        ICDT    LIKE ZIMLIC-ICDT,       "IC DATE
        zexboe  LIKE zadvimh-zexboe,    "External Bill of Entry
        zboedt  LIKE zadvimh-zboedt,    "BOE Date
        zacsval LIKE zadvimi-zacsval,
        tdwepcg LIKE zadvimi-zacpd,
        zacpd   LIKE zadvimi-zacpd,
        zdtsav  LIKE zadvimh-zdtsav,
        ztbal   LIKE zadvimh-zdtsav,    "Total Bal
        amepc   LIKE zadvimi-zacsval,
      END OF i_final.

TYPES : BEGIN OF t_bukrs,
          bukrs    TYPE      zprofile-bukrs,
          butxt    TYPE      zprofile-butxt,
        END OF t_bukrs.

DATA : i_bukrs   TYPE STANDARD TABLE OF t_bukrs.


************************************************************************
*                       Internal Tables                                *
************************************************************************
DATA : i_ekko     TYPE STANDARD TABLE OF t_ekko,
       i_zimlic   TYPE STANDARD TABLE OF t_zimlic,
       i_zadvimh  TYPE STANDARD TABLE OF t_zadvimh,
       i_ZEPCH    TYPE STANDARD TABLE OF t_ZEPCH,
       i_zepcgi   TYPE STANDARD TABLE OF t_zepcgi,
       i_final1   LIKE STANDARD TABLE OF i_final,
       i_zmmast   TYPE STANDARD TABLE OF t_zmmast,
       i_zmgrp    TYPE STANDARD TABLE OF t_zmgrp,
       i_zadvimi  TYPE STANDARD TABLE OF t_zadvimi.


************************************************************************
*      WORK ARES DECLARATIONS                                          *
************************************************************************
DATA : wa_ekko     TYPE  t_ekko,
       wa_zimlic   TYPE t_zimlic,
       wa_zadvimh  TYPE t_zadvimh,
       wa_ZEPCH    TYPE t_ZEPCH,
       wa_zepcgi   TYPE t_zepcgi,
       wa_zmmast   TYPE t_zmmast,
       wa_zmgrp    TYPE t_zmgrp,
       wa_zadvimi  TYPE t_zadvimi,
       wa_final1   LIKE LINE OF i_final,
       wa_final    LIKE LINE OF i_final,
       wa_zimlic1  TYPE zimlic-zalno,
       wa_epch1   TYPE ZEPCH-bukrs,
       wa_ZEPCH2  TYPE ZEPCH-zlsdt.


************************************************************************
*                        VARIABLES                                     *
************************************************************************
DATA : w_repid     LIKE  sy-repid,
       w_dynpro    LIKE  sy-dynnr,
       v_name(100) TYPE  c,
       v_day(2)    TYPE  c,
       v_mon(2)    TYPE  c,
       v_year(4)   TYPE  c,
       v_fdate(10) TYPE  c,
       v_matgrp    LIKE  zmmast-matgrp,
       v_licno     LIKE  zadvmrh-zalno,
       v_flag TYPE i.

DATA : v_wbcd    TYPE  vbrp-netwr,
       v_wcvd    TYPE  vbrp-netwr,
       v_weccvd  TYPE  vbrp-netwr,
       v_weccust TYPE  vbrp-netwr,
       v_wzddty  TYPE  vbrp-netwr,
       V_STRING  TYPE  zimlic-zalno,
       V_STRING1(10)  TYPE  C.

************************************************************************
*--DECLARATION OF INTERNAL TABLES USED FOR ALV DISPLAY.                *
************************************************************************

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
SELECT-OPTIONS s_zalno FOR zimlic-zalno .
SELECT-OPTIONS s_ZDOCDT FOR zimlic-ZDOCDT .
SELECTION-SCREEN END OF BLOCK blk.

AT SELECTION-SCREEN ON s_zalno.
  SELECT SINGLE zalno
            FROM zimlic
            INTO wa_zimlic1
            WHERE zalno IN s_zalno.
  IF sy-subrc NE 0.
    MESSAGE 'License Number Does Not Exits' TYPE 'E'.
  ENDIF.

AT SELECTION-SCREEN ON p_bukrs.
  SELECT SINGLE bukrs
           FROM ZEPCH
           INTO wa_epch1
           WHERE bukrs EQ p_bukrs.
  IF sy-subrc NE 0.
**    MESSAGE 'Company Code Does Not Exits' TYPE 'E'.
    MESSAGE 'No Data Exists for Selected Company Code' TYPE 'E'.
  ENDIF.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR s_zalno-low.

  MOVE sy-repid TO w_repid.
  MOVE sy-dynnr TO w_dynpro.
  SELECT bukrs
         zapno
         zalno
         zlsdt
        FROM ZEPCH
        INTO TABLE i_ZEPCH.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield     = 'ZALNO'
      dynpprog     = w_repid
      dynpnr       = w_dynpro
      dynprofield  = 'S_ZALNO-LOW'
      window_title = 'Advance Licence Number'
      value_org    = 'S'
    TABLES
      value_tab    = i_ZEPCH[].
  IF sy-subrc <> 0.
  ENDIF.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR s_zalno-high.

  MOVE sy-repid TO w_repid.
  MOVE sy-dynnr TO w_dynpro.
  SELECT bukrs
         zapno
         zalno
         zlsdt
        FROM ZEPCH
        INTO TABLE i_ZEPCH.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield     = 'ZALNO'
      dynpprog     = w_repid
      dynpnr       = w_dynpro
      dynprofield  = 'S_ZALNO-HIGH'
      window_title = 'Advance Licence Number'
      value_org    = 'S'
    TABLES
      value_tab    = i_ZEPCH[].
  IF sy-subrc <> 0.
  ENDIF.

*AT SELECTION-SCREEN ON  s_zlsdt.
*  SELECT SINGLE
*         zlsdt
*        FROM ZEPCGH
*        INTO wa_ZEPCGH2 WHERE zalno IN s_zalno.
*  IF sy-subrc <> 0.
*    MESSAGE 'DATE Does Not Exits' TYPE 'E'.
*  ENDIF.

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

**  SELECT bukrs
**         zapno
**         zalno
**         zlsdt
**        FROM ZEPCH
**        INTO TABLE i_ZEPCH.
**
**  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
**    EXPORTING
**      retfield     = 'BUKRS'
**      dynpprog     = w_repid
**      dynpnr       = w_dynpro
**      dynprofield  = 'P_ZALNO'
**      window_title = 'Company code'
**      value_org    = 'S'
**    TABLES
**      value_tab    = i_ZEPCH[].
**  IF sy-subrc <> 0.
**  ENDIF.

START-OF-SELECTION.
  PERFORM select_data.
***BULID ALV MERGE ********
  PERFORM alv_merge.
***BUILD FIELD CATALOG******
  PERFORM alv_fcat.
***BULID ALV EVENTS ********
  PERFORM alv_events.
***BUILD ALV DISPLAY *******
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
  REFRESH i_ZEPCH.


    SELECT zlitno      "Item number of the SD document
           posnr       "Item number of the SD document
           vbeln	   "Sales  Document Number
           zinboe      "Internal Bill of Entry Number
           zalno	  "Advance Licence Number
           fkimg	  "Actual billed quantity
           zmeins      "Base Unit of Measure
           zlity	  "License Type
           matgrp      "Material Group
           zcvdamt
           ICNO
           ICDT
           ZDOCDT
    FROM  zimlic
    INTO  CORRESPONDING FIELDS OF TABLE i_zimlic
    WHERE zalno IN S_zalno
    and  ZDOCDT in S_ZDOCDT
    AND zlity = 'EPC' .


  IF sy-subrc IS INITIAL.

  SELECT bukrs
         zapno
         zalno
         zlsdt
         tepcr
        FROM ZEPCH INTO  TABLE i_ZEPCH
        FOR ALL ENTRIES IN i_zimlic
         WHERE bukrs = p_bukrs
         AND zalno EQ i_zimlic-zalno.


  ENDIF.

  IF sy-subrc IS INITIAL.
    SELECT vbeln     "Invoice Number
           zinboe    "Internal Bill of Entry Number
           posnr     "Item number of the SD document
           matnr     "Material Number
           arktx     "Material Description
           zrqty     "Received Quantity
           rmeins    "Base Unit of Measure
           zdtsave   "Duty Saved
           zacsval
           zacpd
      FROM zadvimi
      INTO TABLE i_zadvimi
       FOR ALL ENTRIES IN i_zimlic
     WHERE vbeln = i_zimlic-vbeln
          AND posnr = i_zimlic-posnr
          AND zinboe = i_zimlic-zinboe.
    IF NOT i_zadvimi IS INITIAL.
      SELECT bukrs
             matnr
             matgrp
        FROM zmmast
        INTO TABLE i_zmmast
         FOR ALL ENTRIES IN i_zadvimi
       WHERE matnr EQ i_zadvimi-matnr.
    ENDIF.
  ENDIF.
  IF sy-subrc IS INITIAL.
    SELECT  zinboe      "Internal Bill of Entry Number
             ebeln      "Purchasing Document Number
             vbeln      "Inbound Delivery
             zpodt      "Purchase Order Date
             ziddt      "Inbound Delivery Date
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



  LOOP AT i_zimlic INTO wa_zimlic.


     MOVE wa_zimlic-ICNO TO wa_final1-ICNO.
     MOVE wa_zimlic-ICDT TO wa_final1-ICDT.

    READ TABLE i_zmgrp INTO wa_zmgrp WITH KEY
                                  matgrp = wa_zimlic-matgrp.
    IF sy-subrc IS INITIAL.
      MOVE wa_zmgrp-matgrp TO wa_final1-matgrp.
      MOVE wa_zmgrp-zdesc TO wa_final1-zdesc.
    ENDIF.

    READ TABLE i_zadvimi INTO wa_zadvimi WITH KEY
                                  vbeln = wa_zimlic-vbeln
                                  posnr = wa_zimlic-posnr
                                  zinboe = wa_zimlic-zinboe.
    IF sy-subrc IS INITIAL.
      MOVE wa_zadvimi-matnr   TO wa_final1-matnr.
      MOVE wa_zadvimi-arktx   TO wa_final1-arktx.
      MOVE wa_zadvimi-zrqty   TO wa_final1-zrqty.
      MOVE wa_zadvimi-rmeins  TO wa_final1-rmeins.
      MOVE wa_zadvimi-zdtsave TO wa_final1-zdtsave.
      MOVE wa_zadvimi-zacsval TO wa_final1-zacsval.
      MOVE wa_zadvimi-zacpd   TO wa_final1-zacpd.

        READ TABLE i_ZEPCH INTO wa_ZEPCH WITH KEY
                                  zalno = wa_zimlic-zalno .
        IF sy-subrc IS INITIAL.
          MOVE wa_ZEPCH-zalno TO wa_final1-zalno.
          MOVE wa_ZEPCH-zlsdt TO wa_final1-zlsdt.
          MOVE wa_ZEPCH-bukrs TO wa_final1-bukrs.
          MOVE WA_ZEPCH-TEPCR TO WA_FINAL1-TEPCR.
        ENDIF.
      ENDIF.

      READ TABLE i_zmmast INTO wa_zmmast WITH KEY
                                    matnr = wa_zadvimi-matnr.

*     wa_final1-amepc  = wa_final1-zacsval - wa_final1-ZDTSAVE.
      wa_final1-ztbal  = wa_final1-TEPCR - wa_final1-zacsval.

      READ TABLE i_zadvimh INTO wa_zadvimh WITH KEY
                                  vbeln = wa_zadvimi-vbeln
                                  zinboe = wa_zadvimi-zinboe.
      IF sy-subrc IS INITIAL.
        MOVE wa_zadvimh-ebeln TO wa_final1-ebeln.
        MOVE wa_zadvimh-zpodt TO wa_final1-zpodt.
        MOVE wa_zadvimh-vbeln TO wa_final1-vbeln.
        MOVE wa_zadvimh-ziddt TO wa_final1-ziddt.
        MOVE wa_zadvimh-zexboe TO wa_final1-zexboe.
        MOVE wa_zadvimh-zboedt TO wa_final1-zboedt.
      ENDIF.

    APPEND wa_final1 TO i_final1.
    CLEAR : wa_final1,
            wa_zimlic,
            wa_zmgrp,
            wa_zadvimi,
            wa_ZEPCH,
            wa_zmmast,
            wa_zadvimh,
            v_wbcd,
            v_wcvd,
            v_weccvd,
            v_weccust,
            v_wzddty.
  ENDLOOP.

  SORT i_final1.

  LOOP AT i_final1 INTO wa_final1.
    v_flag = 0.
    MOVE-CORRESPONDING wa_final1 TO wa_final.
    APPEND wa_final TO i_final.
  ENDLOOP.
DELETE i_final WHERE bukrs = ''.

**********************************************************************************************
******************total balance when the licence number is same*******************************
**********************************************************************************************
   sort i_final by bukrs ebeln zalno.
   data: v_alno type zepch-zalno,
   flag type i,
   v_index type i,
   v_bal type zadvimi-zacsval.

   loop at i_final into wa_final.

    if v_alno eq wa_final-zalno.

      if flag eq 0.
        v_index = sy-tabix - 1.
        read table i_final into wa_final1 index v_index.
        if sy-subrc eq 0.
          wa_final-ztbal = wa_final-TEPCR - ( wa_final-zacsval +
                                                wa_final1-zacsval ).
           move wa_final-ztbal to v_bal.

          endif.
          flag = 1.

        else.
          wa_final-ztbal = v_bal - wa_final-zacsval .
        v_bal  = v_bal - wa_final-zacsval.
        endif.

      modify i_final from wa_final.
   else.
      v_alno = wa_final-zalno.
      clear: v_bal,flag,v_index.

      clear : wa_final, wa_final1.
   endif.

  endloop.

ENDFORM.                    " SELECT_DATA
*&---------------------------------------------------------------------*
*&      Form  ALV_MERGE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM alv_merge .

ENDFORM.                    " ALV_MERGE
*&---------------------------------------------------------------------*
*&      Form  ALV_FCAT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM alv_fcat .

  wa_fcat-fieldname = 'BUKRS'.
  wa_fcat-col_pos = 1.
  wa_fcat-seltext_l = 'Company Code'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'EBELN'.
  wa_fcat-col_pos = 2.
  wa_fcat-seltext_l = 'PO No.'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'ZPODT'.
  wa_fcat-col_pos = 3.
  wa_fcat-seltext_l = 'PO Date'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'VBELN'.
  wa_fcat-col_pos = 4.
  wa_fcat-seltext_l = 'Inb.Del No'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'ZIDDT'.
  wa_fcat-col_pos = 5.
  wa_fcat-seltext_l = 'Inb.Del Date'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'ZALNO'.
  wa_fcat-col_pos = 6.
  wa_fcat-seltext_l = 'Lic.No'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'ZLSDT'.
  wa_fcat-col_pos = 7.
  wa_fcat-seltext_l = 'Lic.Date'.
* WA_FCAT1-DO_SUM = 'X'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'TEPCR'.
  wa_fcat-col_pos = 8.
  wa_fcat-seltext_l = 'Total EPC Value Recvd.'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'MATGRP'.
  wa_fcat-col_pos = 9.
  wa_fcat-seltext_l = 'Mat.Group'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'ZDESC'.
  wa_fcat-col_pos = 10.
  wa_fcat-seltext_l = 'GROUP Desc'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'MATNR'.
  wa_fcat-col_pos = 11.
  wa_fcat-seltext_l = 'Material'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'ARKTX'.
  wa_fcat-col_pos = 12.
  wa_fcat-seltext_l = 'Description'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'ZRQTY'.
  wa_fcat-col_pos = 13.
  wa_fcat-seltext_l = 'Received Qty'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'RMEINS'.
  wa_fcat-col_pos = 14.
  wa_fcat-seltext_l = 'UNIT'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'ICNO '.
  wa_fcat-col_pos = 15.
  wa_fcat-seltext_l = 'ICNO'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'ICDT '.
  wa_fcat-col_pos = 16.
  wa_fcat-seltext_l = 'ICDATE'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'ZEXBOE'.
  wa_fcat-col_pos = 17.
  wa_fcat-seltext_l = 'External BOE'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'ZBOEDT'.
  wa_fcat-col_pos = 18.
  wa_fcat-seltext_l = 'BOE Date'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'ZACSVAL'.
  wa_fcat-col_pos = 19.
  wa_fcat-seltext_l = 'Assessible Value'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'ZDTSAVE'.
  wa_fcat-col_pos = 20.
  wa_fcat-seltext_l = 'Tot.Dty saved under EPC'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

*  wa_fcat-fieldname = 'AMEPC'.
*  wa_fcat-col_pos = 21.
*  wa_fcat-seltext_l = 'Actual Dty Paid'.
*  wa_fcat-tabname = 'IT_FINAL'.
*  APPEND wa_fcat TO it_fcat .

  wa_fcat-fieldname = 'ZTBAL'.
  wa_fcat-col_pos = 21.
  wa_fcat-seltext_l = 'Tot.Balance'.
  wa_fcat-tabname = 'IT_FINAL'.
  APPEND wa_fcat TO it_fcat .

  it_layo-zebra = 'X'.

ENDFORM.                    " ALV_FCAT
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
  wa_header-key  = 'COMPANY NAME'.
  wa_header-info = 'STALLION GARMENTS'.
  APPEND wa_header TO i_header.
  CLEAR wa_header.

* User name
  wa_header-typ = 'S'.
  wa_header-key = text-h01.
  WRITE sy-uname TO wa_header-info.
  APPEND wa_header TO i_header.
  CLEAR wa_header.

* Date run
  wa_header-typ = 'S'.
  wa_header-key = text-h02.
  WRITE sy-datum TO wa_header-info.
  APPEND wa_header TO i_header.
  CLEAR wa_header.

* Time run
  wa_header-typ = 'S'.
  wa_header-key = text-h03.
  WRITE sy-uzeit TO wa_header-info.
  APPEND wa_header TO i_header.
  CLEAR wa_header.


* Append header information to be displayed
  wa_header-typ  = 'S'.
  WA_HEADER-KEY = '(EPC)-Status'.
*  wa_header-info = 'Export Performance Certificate (EPC)-Status'.
  APPEND wa_header TO i_header.
  CLEAR wa_header.

* APPEND Company Code
  wa_header-typ  = 'S'.
  wa_header-key = text-h04.
  wa_header-info = p_bukrs.
  APPEND wa_header TO i_header.
  CLEAR wa_header.

* Licence Number
  IF NOT s_zalno IS INITIAL.
  wa_header-typ  = 'S'.
  wa_header-key = text-h08.
  WRITE s_zalno-low TO wa_header-info.
** Checking for high range
  IF s_zalno-high NE ''.
  WRITE s_zalno-high TO v_string.
  CONCATENATE wa_header-info 'To' v_string
  INTO wa_header-info
  SEPARATED BY space.
  ENDIF.
  APPEND wa_header TO i_header.
  CLEAR wa_header.
  ENDIF.

  IF NOT s_ZDOCDT IS INITIAL.
  wa_header-typ  = 'S'.
  wa_header-key = text-h05.
  WRITE s_ZDOCDT-low TO wa_header-info.
** Checking for high range
  IF s_ZDOCDT-high NE '00000000'.
  CONCATENATE s_ZDOCDT-high+6(2) s_ZDOCDT-high+4(2) s_ZDOCDT-high+0(4) INTO v_string1
           SEPARATED BY '.'.
  CONCATENATE wa_header-info 'To' v_string1
  INTO wa_header-info
  SEPARATED BY space.
  ENDIF.
  APPEND wa_header TO i_header.
  CLEAR wa_header.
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
i_grid_title    = 'Export Performance Certificate (EPC)-Status'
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
