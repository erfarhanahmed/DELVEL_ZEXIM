*&---------------------------------------------------------------------*
*& Report  Z_FPS_SUMMARY
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT Z_FPS_SUMMARY.

TABLES : zdepbaph,
         zdepbrvh,
         kna1,
         zdepbrvi,
         zadvimh,
         ekko,
         lfa1,
         zimlic.

TYPE-POOLS : slis.
*--DEPB Application Create Header data
TYPES : BEGIN OF t_zdepbaph,
          bukrs         LIKE  zdepbaph-bukrs,
          zflno         LIKE  zdepbaph-zflno,
          zfldt         LIKE  zdepbaph-zfldt,
          ztrans(17)    TYPE  c,

        END OF t_zdepbaph,

        BEGIN OF t_kna1,
          kunnr    LIKE  kna1-kunnr,
          name1    LIKE  kna1-name1,
        END OF t_kna1,

*--DEPB Application Receive Header data
        BEGIN OF t_zdepbrvh,
          bukrs    LIKE  zdepbrvh-bukrs,
          zflno    LIKE  zdepbrvh-zflno,
          zalno    LIKE  zdepbrvh-zalno,
          zlsdt    LIKE  zdepbrvh-zlsdt,
          zexdat   LIKE  zdepbrvh-zexdat,
          zfobrv   LIKE  zdepbrvh-zfobrv,
          zdocdt   LIKE  zdepbrvh-zdocdt,
          zsold    LIKE  zdepbrvh-zsold,
          buyer    LIKE  zdepbrvh-buyer,
          zfobso   LIKE  zdepbrvh-zfobso,
          zfobri   LIKE  zdepbrvh-zfobri,
          ztrans   LIKE  zdepbrvh-ztrans,
        END OF t_zdepbrvh,

*--DEPB Application Receive Item data
        BEGIN OF t_zdepbrvi,
          bukrs    LIKE  zdepbrvi-bukrs,
          zflno    LIKE  zdepbrvi-zflno,
          vbeln    LIKE  zdepbrvi-vbeln,
          zalno    LIKE  zdepbrvi-zalno,
          posnr    LIKE  zdepbrvi-posnr,
          fkdat    LIKE  zdepbrvi-fkdat,
          zsbno    LIKE  zdepbrvi-zsbno,
        END OF t_zdepbrvi,
*--Licence Imports Utilization Details
        BEGIN OF t_zadvimh,
          zinboe   LIKE  zadvimh-zinboe,
          ebeln    LIKE  zadvimh-ebeln,
          vbeln    LIKE  zadvimh-vbeln,
          zexboe   LIKE  zadvimh-zexboe,
          zboedt   LIKE  zadvimh-zboedt,
        END OF t_zadvimh,
*--Purchase Order Detials
        BEGIN OF t_ekko,
          ebeln    LIKE  ekko-ebeln,
          bedat    LIKE  ekko-bedat,
          lifnr    LIKE  ekko-lifnr,
          werks    LIKE  ekpo-werks,
        END OF t_ekko,

*--Supplier Details
        BEGIN OF t_lfa1,
          lifnr    LIKE  lfa1-lifnr,
          name1    LIKE  lfa1-name1,
        END OF t_lfa1,

*--Licence Imports Utilization Item Details
        BEGIN OF t_zimlic,
          vbeln    LIKE  zimlic-vbeln,
          zinboe   LIKE  zimlic-zinboe,
          zalno    LIKE  zimlic-zalno,
          fkimg    LIKE  zimlic-fkimg,
          zmeins   LIKE  zimlic-zmeins,
          matgrp   LIKE  zimlic-matgrp,
          zcdamt   LIKE  zimlic-zcdamt,
          zcvdamt  LIKE  zimlic-zcvdamt,
          zedamt   LIKE  zimlic-zedamt,
          zcvdcash LIKE  zimlic-zcvdcash,
          zseccvd  LIKE  zimlic-zseccvd,
          zectd    LIKE  zimlic-zectd,
          zsectd   LIKE  zimlic-zsectd,
          zadtam   LIKE  zimlic-zadtam,
*          ZTOTAMNT LIKE  zimlic-ZTOTAMNT,
        END OF t_zimlic,
*--To Get the F4 Help
        BEGIN OF t_help,
          zapno    LIKE  zdepbaph-zapno,
          zflno    LIKE  zdepbaph-zflno,
          zfldt    LIKE  zdepbaph-zfldt,
          zalno    LIKE  zdepbrvh-zalno,
        END OF t_help,
*----> to get the Country of Export
        BEGIN OF t_zadvmuth,
         vbeln TYPE zadvmuth-vbeln,
         zdest TYPE zadvmuth-zdest,
        END OF t_zadvmuth,

        BEGIN OF t_t001w,
         werks TYPE t001w-werks,
         name1 TYPE t001w-name1,
        END OF t_t001w.


*------------------------------------------------------------------*
*--      FINAL HEADER INTERNAL TABLE                             --*
*------------------------------------------------------------------*
*--Final Internal Table to Display Header Data
*------------------------------------------------------------------*
DATA : BEGIN OF i_header OCCURS 0,
         bukrs      LIKE  zdepbaph-bukrs,
         zflno      LIKE  zdepbaph-zflno,
         zfldt      LIKE  zdepbaph-zfldt,
         zalno      LIKE  zdepbrvh-zalno,
         zlsdt      LIKE  zdepbrvh-zlsdt,
         zexdat     LIKE  zdepbrvh-zexdat,
         vbeln      LIKE  zdepbrvi-vbeln,
         zsbno      LIKE  zdepbrvi-zsbno,
         zdest      LIKE  zadvmuth-zdest,
         ztrans(17) TYPE  c,
         zfobrv     LIKE  zdepbrvh-zfobrv,
         zutil      LIKE  zdepbrvh-zfobrv,
         zsold      LIKE  zdepbrvh-zfobrv,
         name1      LIKE  kna1-name1,
         zfobri     LIKE  zdepbrvh-zfobrv,
         zbal       LIKE  zdepbrvh-zfobrv,
       END OF i_header.

*--Final Internal Table to Display Drill-Down Data
DATA : BEGIN OF i_final OCCURS 0,
         ebeln    LIKE  zadvimh-ebeln,
         werks    LIKE  ekpo-werks,
         namep    LIKE  t001w-name1,
         bedat    LIKE  ekko-bedat,
         name1    LIKE  lfa1-name1,
         matgrp   LIKE  zimlic-matgrp,
         maktx    LIKE  zmgrp-zdesc,
         fkimg    LIKE  zimlic-fkimg,
         zmeins   LIKE  zimlic-zmeins,
         zexboe   LIKE  zadvimh-zexboe,
         zboedt   LIKE  zadvimh-zboedt,
         zcdamt   LIKE  zimlic-zcdamt,
         zcvdamt  LIKE  zimlic-zcvdamt,
         zedamt   LIKE  zimlic-zedamt,
         zseccvd  LIKE  zimlic-zseccvd,
         zectd    LIKE  zimlic-zectd,
         zsectd   LIKE  zimlic-zsectd,
         zadtam   LIKE  zimlic-zadtam,
         ztotamnt LIKE  zimlic-zcdamt,
         zcvdcash LIKE  zimlic-zcvdcash,
         bal      LIKE  zimlic-zcdamt,
       END OF i_final.

*------------------------------------------------------------------*
*--      INTERNAL TABLE DECLARATIONS                             --*
*------------------------------------------------------------------*
*--DEPB Application Header Details
DATA : i_zdepbaph   TYPE TABLE OF t_zdepbaph,
*--DEPB Apllication Receive Header Details
       i_zdepbrvh   TYPE TABLE OF t_zdepbrvh,
*--DEPB Apllication Buyer Details
       i_kna1       TYPE TABLE OF t_kna1,
*--DEPB Apllication Receive Item Details
       i_zdepbrvi   TYPE TABLE OF t_zdepbrvi,
*--To get the Total Utilized Amount
       i_zimlic     TYPE TABLE OF zimlic,
*--To get Imports Utilized Line items
       i_zimlic1    TYPE TABLE OF t_zimlic,
       i_zimlic2    TYPE TABLE OF t_zimlic,
*--To get BOE no and BOE date
       i_zadvimh    TYPE TABLE OF t_zadvimh,
*--To get PO Date and Supplier Number
       i_ekko       TYPE TABLE OF t_ekko,
*--To Get Supplier Name
       i_lfa1       TYPE TABLE OF t_lfa1,
*--To get the File Number Help
       i_help       TYPE TABLE OF t_help,
*----> To get the Country of export Details
       it_zadvmuth  TYPE TABLE OF t_zadvmuth,
       it_t001w     TYPE TABLE OF t_t001w.

*------------------------------------------------------------------*
*--      WORKAREA DECLARATIONS                                   --*
*------------------------------------------------------------------*
DATA : wa_zdepbaph   TYPE  t_zdepbaph,
       wa_zdepbrvh   TYPE  t_zdepbrvh,
       wa_kna1       TYPE  t_kna1,
       wa_zdepbrvi   TYPE  t_zdepbrvi,
       wa_zimlic     TYPE  zimlic,
       wa_zimlic1    TYPE  t_zimlic,
       wa_zimlic2    TYPE  t_zimlic,
       wa_zadvimh    TYPE  t_zadvimh,
       wa_ekko       TYPE  t_ekko,
       wa_lfa1       TYPE  t_lfa1,
       wa_zadvmuth   LIKE LINE OF it_zadvmuth,
       wa_t001w      LIKE LINE OF it_t001w.


*------------------------------------------------------------------*
*--DECLARATION OF INTERNAL TABLES USED FOR ALV DISPLAY.
*------------------------------------------------------------------*
*---INTERNAL TABLE USED FOR FIELD CATALOG
DATA: it_fcat    TYPE TABLE OF slis_fieldcat_alv WITH NON-UNIQUE
                           DEFAULT KEY WITH HEADER LINE INITIAL SIZE 0,
*---INTERNAL TABLE USED FOR FIELD CATALOG(DRILL-DOWN)
      it_fcat1   TYPE TABLE OF slis_fieldcat_alv WITH NON-UNIQUE
                           DEFAULT KEY WITH HEADER LINE INITIAL SIZE 0,
*---INTERNAL TABLE USED FOR ALV LAYOUT
      it_layo    TYPE slis_layout_alv,
*---INTERNAL TABLE USED FOR ALV LAYOUT(DRILL-DOWN)
      it_layo1   TYPE slis_layout_alv,
*---INTERBAL TABLE USED FOR ALV HEADER
      it_header  TYPE TABLE OF slis_listheader WITH NON-UNIQUE DEFAULT
                          KEY WITH HEADER LINE INITIAL SIZE 0,
*---INTERBAL TABLE USED FOR ALV HEADER(DRILL-DOWN)
      it_header1 TYPE TABLE OF slis_listheader WITH NON-UNIQUE DEFAULT
                          KEY WITH HEADER LINE INITIAL SIZE 0,
*---INTERNAL TABLE USED FOR ALV EVENTS
      it_fevents TYPE TABLE OF slis_alv_event WITH NON-UNIQUE DEFAULT
                          KEY  WITH HEADER LINE INITIAL SIZE 0,
*---INTERNAL TABLE USED FOR ALV EVENTS(DRILL-DOWN)
      it_fevents1 TYPE TABLE OF slis_alv_event WITH NON-UNIQUE DEFAULT
                          KEY  WITH HEADER LINE INITIAL SIZE 0,
*---INTERNAL TABLE TO SPECIFY THE SORT FIELDS
      it_sort TYPE slis_t_sortinfo_alv.

*------------------------------------------------------------------*
*--DECLARATION OF WORK AREAS USED FOR ALV DISPLAY.                 *
*------------------------------------------------------------------*
DATA : wa_fcat     LIKE LINE OF it_fcat,
       wa_fcat1    LIKE LINE OF it_fcat1,
       wa_header   LIKE LINE OF it_header,
       wa_header1  LIKE LINE OF it_header1,
       wa_fevents  LIKE LINE OF it_fevents,
       wa_fevents1 LIKE LINE OF it_fevents1.

*------------------------------------------------------------------*
*                        VARIABLES                                 *
*------------------------------------------------------------------*
*--Variable to pass Program Name and Screen Number to ALV
DATA : w_repid     LIKE  sy-repid,
       w_dynpro    LIKE  sy-dynnr,
*--Variable for Validation of Selection Screen Field S_ZFLNO
       v_zflno     LIKE  zdepbaph-zflno,
*--Variable to obtain the Utilized Amount
       v_utilized  LIKE  zimlic-zcvdamt,
*--Variable to Hold Balance Amount
       v_bal       LIKE  zimlic-zcvdamt,
*--Variable to get Material Description
       v_zdesc     LIKE  zmgrp-zdesc,
*--Variable to get The Heading in the ALV Report
       v_name(100) TYPE c,
       v_day(2)    TYPE  c,
       v_mon(2)    TYPE  c,
       v_year(4)   TYPE  c,
       v_fdate(10) TYPE  c,
       lv_count    TYPE  i,
       lv_open     TYPE  zdepbrvh-zfobusd.

*------------------------------------------------------------------*
*                    SELECTION-SCREEN                              *
*------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-001.
PARAMETERS : p_date   LIKE zdepbaph-zdate OBLIGATORY DEFAULT sy-datum.
SELECT-OPTIONS : s_zflno FOR zdepbaph-zflno.
SELECTION-SCREEN END OF BLOCK blk.

*------------------------------------------------------------------*
* Validations on input fields
*------------------------------------------------------------------*
AT SELECTION-SCREEN ON VALUE-REQUEST FOR s_zflno-low.
  REFRESH i_help.
*--Obtaining all File Numbers from DEPB application Header
  SELECT a~zapno
         a~zflno
         a~zfldt
         b~zalno
    INTO TABLE i_help
         FROM zdepbaph AS a
         INNER JOIN zdepbrvh AS b
         ON a~zapno = b~zapno
        WHERE a~zlity EQ 'FPS'.

*-- Vlaue Help
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield     = 'ZFLNO'
      dynpprog     = w_repid
      dynpnr       = w_dynpro
      dynprofield  = 'S_ZFLNO-LOW'
      window_title = 'File Number'
      value_org    = 'S'
    TABLES
      value_tab    = i_help.
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR s_zflno-high.
  REFRESH i_help.
  SELECT a~zapno
         a~zflno
         a~zfldt
         b~zalno
    INTO TABLE i_help
         FROM zdepbaph AS a
         INNER JOIN zdepbrvh AS b
         ON a~zapno = b~zapno
        WHERE a~zlity EQ 'FPS'.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield     = 'ZFLNO'
      dynpprog     = w_repid
      dynpnr       = w_dynpro
      dynprofield  = 'S_ZFLNO-HIGH'
      window_title = 'File Number'
      value_org    = 'S'
    TABLES
      value_tab    = i_help.
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.
*--Selection Screen Input Validation
AT SELECTION-SCREEN ON s_zflno.
  IF NOT s_zflno IS INITIAL.
    SELECT SINGLE zflno
             FROM zdepbaph
             INTO v_zflno
            WHERE zflno IN s_zflno.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e012(zems) WITH s_zflno.
    ENDIF.
  ENDIF.

*------------------------------------------------------------------*
*--  INITIALIZATION                                                *
*------------------------------------------------------------------*
INITIALIZATION.
  MOVE sy-repid TO w_repid.
  MOVE sy-dynnr TO w_dynpro.

*------------------------------------------------------------------*
*--  Start OF Selection Event                                      *
*------------------------------------------------------------------*
START-OF-SELECTION.
* Get Data.
  PERFORM select_data.

  PERFORM alv_merge_esr.

  PERFORM alv_fcat_sh.

  PERFORM alv_events_esr.

  PERFORM alv_display_esr.

*&---------------------------------------------------------------------*
*&      Form  select_data
*&---------------------------------------------------------------------*
FORM select_data .
  SELECT bukrs
         zflno
         zfldt
    FROM zdepbaph
    INTO CORRESPONDING FIELDS OF TABLE i_zdepbaph
   WHERE zdate LE p_date
     AND zflno IN s_zflno
     AND zflno NE ' '
     AND zlity EQ 'FPS'.
  IF NOT i_zdepbaph IS INITIAL.
    SELECT bukrs
           zflno
           zalno
           zlsdt
           zexdat
           zfobrv
           zdocdt
           zsold
           buyer
           zfobso
           zfobri
           ztrans
      FROM zdepbrvh
      INTO CORRESPONDING FIELDS OF TABLE i_zdepbrvh
       FOR ALL ENTRIES IN i_zdepbaph
     WHERE zflno = i_zdepbaph-zflno
       AND zdocdt LE p_date
       AND zlity EQ 'FPS'.
    IF NOT i_zdepbrvh IS INITIAL.
      SELECT vbeln
           zinboe
           zalno
           fkimg
           zmeins
           matgrp
           zcdamt
           zcvdamt
           zedamt
           zcvdcash
           zseccvd
           zectd
           zsectd
           zadtam
      FROM zimlic
      INTO CORRESPONDING FIELDS OF TABLE i_zimlic2
      FOR ALL ENTRIES IN i_zdepbrvh
     WHERE zalno = i_zdepbrvh-zalno
       AND zlity = 'FPS'
       AND zdocdt LE p_date.

*----> Get the Item details
      SELECT  bukrs
              zflno
              vbeln
              zalno
              posnr
              fkdat
              zsbno
              FROM zdepbrvi
              INTO TABLE i_zdepbrvi
              FOR ALL ENTRIES IN i_zdepbrvh
              WHERE bukrs = i_zdepbrvh-bukrs
              AND   zflno = i_zdepbrvh-zflno.
      IF NOT i_zdepbrvi[] IS INITIAL.
*----> Get the Country of export
        SELECT vbeln
               zdest
               FROM zadvmuth
               INTO TABLE it_zadvmuth
               FOR ALL ENTRIES IN i_zdepbrvi
               WHERE vbeln = i_zdepbrvi-vbeln.
      ENDIF.
*--Obtaining the Details of Imports Utilized
      SELECT kunnr
             name1
        FROM kna1
        INTO CORRESPONDING FIELDS OF TABLE i_kna1
         FOR ALL ENTRIES IN i_zdepbrvh
       WHERE kunnr = i_zdepbrvh-buyer.

      SELECT *
        FROM zimlic
        INTO CORRESPONDING FIELDS OF TABLE i_zimlic
         FOR ALL ENTRIES IN i_zdepbrvh
       WHERE zalno = i_zdepbrvh-zalno
         AND zlity = 'FPS'
         AND zdocdt LE p_date.

*--Calculating the Total Import Amount
      IF NOT i_zimlic IS INITIAL.
        CLEAR v_utilized.

*        LOOP AT i_zimlic INTO wa_zimlic.
**--If Paid By Cash NE 'X' then Calculaitng the Total
*          IF wa_zimlic-zcvdcash NE 'X'.
*            v_utilized = v_utilized +
*                         wa_zimlic-zcdamt +
*                         wa_zimlic-zcvdamt +
*                         wa_zimlic-zedamt.
*          ELSE.
**--If Paid By Cash EQ 'X' then Calculaitng the Total
*            v_utilized = v_utilized +
*                         wa_zimlic-zcdamt +
*                         wa_zimlic-zedamt.
*          ENDIF.
*        ENDLOOP.
      ENDIF.
    ENDIF.
  ENDIF.

  LOOP AT i_zdepbaph INTO wa_zdepbaph.
    CLEAR v_utilized.
    MOVE wa_zdepbaph-bukrs TO i_header-bukrs.
    MOVE wa_zdepbaph-zflno TO i_header-zflno.
    MOVE wa_zdepbaph-zfldt TO i_header-zfldt.
    READ TABLE i_zdepbrvh INTO wa_zdepbrvh WITH KEY
                                  zflno = wa_zdepbaph-zflno.
    IF sy-subrc IS INITIAL.
      IF wa_zdepbrvh-ztrans = 'X'.
        MOVE 'Transferable' TO i_header-ztrans.
      ELSE.
        MOVE 'Not Transferable' TO i_header-ztrans.
      ENDIF.


      READ TABLE i_kna1 INTO wa_kna1 WITH KEY
                                  kunnr = wa_zdepbrvh-buyer.
      IF sy-subrc IS INITIAL.
        MOVE wa_kna1-name1 TO i_header-name1.
      ENDIF.
      IF wa_zdepbrvh-zsold EQ 'X'.
        MOVE wa_zdepbrvh-zfobso TO i_header-zsold.
*        v_utilized = v_utilized + wa_zdepbrvh-zfobso.
      ENDIF.
      MOVE wa_zdepbrvh-zalno  TO  i_header-zalno.
      MOVE wa_zdepbrvh-zlsdt  TO  i_header-zlsdt.
      MOVE wa_zdepbrvh-zexdat TO  i_header-zexdat.
      MOVE wa_zdepbrvh-zfobrv TO  i_header-zfobrv.

      MOVE wa_zdepbrvh-zfobri TO  i_header-zfobri.

      LOOP AT i_zimlic2 INTO wa_zimlic2 WHERE zalno = wa_zdepbrvh-zalno.
        v_utilized = v_utilized + wa_zimlic2-zcdamt + wa_zimlic2-zcvdamt
                  + wa_zimlic2-zedamt + wa_zimlic2-zseccvd
                  + wa_zimlic2-zectd  + wa_zimlic2-zsectd
                  + wa_zimlic2-zadtam.
        CLEAR wa_zimlic2.
      ENDLOOP.
      MOVE v_utilized         TO  i_header-zutil.
      v_bal = wa_zdepbrvh-zfobrv - ( v_utilized + wa_zdepbrvh-zfobso ).
      MOVE v_bal              TO i_header-zbal.

    ENDIF.
*    break pmg-abap02.
    CLEAR lv_count.
    LOOP AT i_zdepbrvi INTO wa_zdepbrvi
                       WHERE zflno = i_header-zflno.
      lv_count = lv_count + 1.
      IF lv_count EQ 1.
        MOVE : wa_zdepbrvi-vbeln TO i_header-vbeln,
               wa_zdepbrvi-zsbno TO i_header-zsbno.
        READ TABLE it_zadvmuth INTO wa_zadvmuth
                               WITH KEY vbeln = wa_zdepbrvi-vbeln.
        IF sy-subrc IS INITIAL.
          MOVE wa_zadvmuth-zdest TO i_header-zdest.
        ENDIF.
        APPEND i_header.
      ELSE.
        CLEAR i_header.
        MOVE : wa_zdepbrvi-vbeln TO i_header-vbeln,
               wa_zdepbrvi-zsbno TO i_header-zsbno.
        READ TABLE it_zadvmuth INTO wa_zadvmuth
                               WITH KEY vbeln = wa_zdepbrvi-vbeln.
        IF sy-subrc IS INITIAL.
          MOVE wa_zadvmuth-zdest TO i_header-zdest.
        ENDIF.

        APPEND i_header.
      ENDIF.
      CLEAR : wa_zadvmuth, wa_zdepbrvi.
    ENDLOOP.

    CLEAR : i_header,
            wa_zdepbaph,
            wa_zdepbrvh.
  ENDLOOP.
ENDFORM.                    " select_data

*&---------------------------------------------------------------------*
*&      Form  alv_merge_esr
*&---------------------------------------------------------------------*
FORM alv_merge_esr .
  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
    EXPORTING
      i_program_name         = w_repid
      i_internal_tabname     = 'I_HEADER'
      i_inclname             = w_repid
    CHANGING
      ct_fieldcat            = it_fcat[]
    EXCEPTIONS
      inconsistent_interface = 1
      program_error          = 2
      OTHERS                 = 3.
  IF NOT sy-subrc IS INITIAL.
  ENDIF.
ENDFORM.                    " alv_merge_esr

*&---------------------------------------------------------------------*
*&      Form  alv_fcat_sh
*&---------------------------------------------------------------------*
FORM alv_fcat_sh .
  CLEAR wa_fcat.
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'BUKRS'.
  IF sy-subrc IS INITIAL.
    wa_fcat-key  =  ''.
    wa_fcat-no_out = 'X'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

  CLEAR wa_fcat.
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZFLDT'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Date'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

  CLEAR wa_fcat.
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZLSDT'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Date'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

  CLEAR wa_fcat.
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'VBELN'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Invoice No'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

  CLEAR wa_fcat.
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZSBNO'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'S/B No'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

  CLEAR wa_fcat.
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZDEST'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Country of Export'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

  CLEAR wa_fcat.
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZFOBRV'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'FPS Amount'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.


  CLEAR wa_fcat.
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZBAL'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Balance Amt'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

  CLEAR wa_fcat.
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZSOLD'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'FPS Sale Amt'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

  CLEAR wa_fcat.
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZUTIL'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Utilized Amt'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

  CLEAR wa_fcat.
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'NAME1'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Buyer'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

  CLEAR wa_fcat.
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZFOBRI'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Realized Amt'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.

  CLEAR wa_fcat.
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZTRANS'.
  IF sy-subrc IS INITIAL.
    wa_fcat-key  =  ''.
    wa_fcat-seltext_l   =  'Status'.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.


ENDFORM.                    " alv_fcat_sh

*&---------------------------------------------------------------------*
*&      Form  alv_events_esr
*&---------------------------------------------------------------------*
FORM alv_events_esr .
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

* Append header information to be displayed
  v_day = p_date+6(2).
  v_mon = p_date+4(2).
  v_year = p_date(4).
  CONCATENATE v_day v_mon v_year INTO v_fdate SEPARATED BY '.'.
  CONCATENATE 'Status of FPS Licences as on' v_fdate
                                       INTO v_name SEPARATED BY space.
  wa_header-typ  = 'H'.
  wa_header-info = v_name.
  APPEND wa_header TO it_header.
  CLEAR wa_header.

  it_layo-zebra = 'X'.
ENDFORM.                    " alv_events_esr

*&---------------------------------------------------------------------*
*&      Form  alv_display_esr
*&---------------------------------------------------------------------*
FORM alv_display_esr .
  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      i_callback_program      = w_repid
      i_callback_user_command = 'DRILL_DOWN'
      is_layout               = it_layo
      it_fieldcat             = it_fcat[]
      it_events               = it_fevents[]
    TABLES
      t_outtab                = i_header[].
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.
ENDFORM.                    " alv_display_esr

*&--------------------------------------------------------------------*
*&      Form  TOPOFPAGE
*&--------------------------------------------------------------------*
FORM topofpage .
  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = it_header[].
ENDFORM.                    " TOP-OF-PAGE

*&--------------------------------------------------------------------*
*&      Form  DRILL_DOWN
*&--------------------------------------------------------------------*
FORM drill_down  USING r_ucomm LIKE sy-ucomm
                       rs_selfield TYPE slis_selfield.

  READ TABLE i_header INDEX rs_selfield-tabindex.
  REFRESH i_zimlic1.
  REFRESH i_zadvimh.
  REFRESH i_final.
  REFRESH i_final[].
  REFRESH i_ekko.
  REFRESH i_lfa1.
  CLEAR lv_open.

  SELECT SINGLE zfobrv
       FROM zdepbrvh
       INTO lv_open
       WHERE zalno = i_header-zalno.
  i_final-bal  = lv_open.
  i_final-name1 = 'Opening Balance'.
  APPEND i_final.
  CLEAR i_final.

  SELECT vbeln
         zinboe
         zalno
         fkimg
         zmeins
         matgrp
         zcdamt
         zcvdamt
         zedamt
         zcvdcash
         zseccvd
         zectd
         zsectd
         zadtam
    FROM zimlic
    INTO CORRESPONDING FIELDS OF TABLE i_zimlic1
   WHERE zalno = i_header-zalno
     AND zlity = 'FPS'
     AND zdocdt LE p_date.
  IF NOT i_zimlic1 IS INITIAL.
    SELECT zinboe
           ebeln
           vbeln
           zexboe
           zboedt
      FROM zadvimh
      INTO CORRESPONDING FIELDS OF TABLE i_zadvimh
       FOR ALL ENTRIES IN i_zimlic1
     WHERE vbeln = i_zimlic1-vbeln
       AND zinboe = i_zimlic1-zinboe.

    IF NOT i_zadvimh IS INITIAL.
      SELECT a~ebeln
             a~bedat
             a~lifnr
             b~werks
        INTO CORRESPONDING FIELDS OF TABLE i_ekko
        FROM ekko AS a
       INNER JOIN ekpo AS b
          ON a~ebeln = b~ebeln
         FOR ALL ENTRIES IN i_zadvimh
       WHERE a~ebeln = i_zadvimh-ebeln.

      IF NOT i_ekko IS INITIAL.

        SELECT werks
               name1
          FROM t001w
          INTO TABLE it_t001w
           FOR ALL ENTRIES IN i_ekko
         WHERE werks = i_ekko-werks.

        SELECT lifnr
               name1
          FROM lfa1
          INTO CORRESPONDING FIELDS OF TABLE i_lfa1
           FOR ALL ENTRIES IN i_ekko
         WHERE lifnr = i_ekko-lifnr.
      ENDIF.
    ENDIF.
  ENDIF.


  LOOP AT i_zimlic1 INTO wa_zimlic1.

    MOVE wa_zimlic1-fkimg  TO i_final-fkimg.
    MOVE wa_zimlic1-zmeins TO i_final-zmeins.
    SELECT SINGLE zdesc FROM zmgrp INTO v_zdesc WHERE
                                  matgrp = wa_zimlic-matgrp.
    IF sy-subrc IS INITIAL.
      MOVE v_zdesc TO i_final-maktx.
    ENDIF.
    MOVE wa_zimlic1-matgrp   TO i_final-matgrp.
    MOVE wa_zimlic1-zcdamt   TO i_final-zcdamt.
    MOVE wa_zimlic1-zcvdamt  TO i_final-zcvdamt.
    MOVE wa_zimlic1-zedamt   TO i_final-zedamt.
    MOVE wa_zimlic1-zcvdcash TO i_final-zcvdcash.
    MOVE wa_zimlic1-zseccvd  TO i_final-zseccvd.
    MOVE wa_zimlic1-zectd    TO i_final-zectd.
    MOVE wa_zimlic1-zsectd   TO i_final-zsectd.
    MOVE wa_zimlic1-zadtam   TO i_final-zadtam.
    i_final-ztotamnt = i_final-zcdamt + i_final-zcvdamt
                     + i_final-zedamt + i_final-zseccvd
                     + i_final-zectd  + i_final-zsectd
                     + i_final-zadtam.

*    i_final-bal = lv_open - i_final-zcdamt.
    i_final-bal = lv_open - i_final-ztotamnt.
    lv_open = i_final-bal.

    READ TABLE i_zadvimh INTO wa_zadvimh WITH KEY
                                   zinboe = wa_zimlic1-zinboe
                                    vbeln = wa_zimlic1-vbeln.
    IF sy-subrc IS INITIAL.
      MOVE wa_zadvimh-zexboe TO i_final-zexboe.
      MOVE wa_zadvimh-zboedt TO i_final-zboedt.
      READ TABLE i_ekko INTO wa_ekko WITH KEY
                                   ebeln = wa_zadvimh-ebeln.
      IF sy-subrc IS INITIAL.
        MOVE wa_ekko-ebeln TO i_final-ebeln.
        MOVE wa_ekko-bedat TO i_final-bedat.
        MOVE wa_ekko-werks TO i_final-werks.
        READ TABLE it_t001w INTO wa_t001w
                            WITH KEY werks = wa_ekko-werks.
        IF sy-subrc IS INITIAL.
          MOVE wa_t001w-name1 TO i_final-namep.
        ENDIF.

        READ TABLE i_lfa1 INTO wa_lfa1 WITH KEY
                                   lifnr = wa_ekko-lifnr.
        IF sy-subrc IS INITIAL.
          MOVE wa_lfa1-name1 TO i_final-name1.
        ENDIF.
      ENDIF.
    ENDIF.
    APPEND i_final.
    CLEAR : i_final,
            wa_zimlic1,
            wa_zadvimh,
            wa_ekko,
            wa_lfa1.
  ENDLOOP.

  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
    EXPORTING
      i_program_name         = w_repid
      i_internal_tabname     = 'I_FINAL'
      i_inclname             = w_repid
    CHANGING
      ct_fieldcat            = it_fcat1[]
    EXCEPTIONS
      inconsistent_interface = 1
      program_error          = 2
      OTHERS                 = 3.
*               IF SY-SUBRC <> 0.
  IF NOT sy-subrc IS INITIAL.
  ENDIF.


  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'EBELN'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'PO No.'.
    wa_fcat1-key  =  'X'.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'WERKS'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Plant'.
    wa_fcat1-key  =  ' '.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'NAMEP'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Plant Name'.
    wa_fcat1-key  =  ' '.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'BEDAT'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Date'.
    wa_fcat1-key  =  ''.
    wa_fcat1-outputlen = 9.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'MAKTX'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Material'.
    wa_fcat1-key  =  ''.
    wa_fcat1-outputlen = 20.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'NAME1'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Supplier Name'.
    wa_fcat1-key  =  ''.
    wa_fcat1-outputlen = 25.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'FKIMG'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Qty'.
    wa_fcat1-key  =  ''.
    wa_fcat1-outputlen = 10.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'MATGRP'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-no_out     = 'X'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'ZMEINS'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'UOM'.
    wa_fcat1-key  =  ''.
    wa_fcat1-outputlen = 4.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'ZEXBOE'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'BOE No.'.
    wa_fcat1-key  =  ''.
    wa_fcat1-outputlen = 11.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'ZBOEDT'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Date'.
    wa_fcat1-key  =  ''.
    wa_fcat1-outputlen = 9.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'ZCVDCASH'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Cash'.
    wa_fcat1-key  =  ''.
    wa_fcat1-outputlen = 4.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'ZTOTAMNT'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Total Duty Amount'.
    wa_fcat1-key  =  ''.
    wa_fcat1-outputlen = 15.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'BAL'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Balance'.
    wa_fcat1-key  =  ''.
    wa_fcat1-outputlen = 10.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  REFRESH it_header1.
  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
    EXPORTING
      i_list_type     = 0
    IMPORTING
      et_events       = it_fevents1[]
    EXCEPTIONS
      list_type_wrong = 1
      OTHERS          = 2.

  READ TABLE it_fevents1 INTO wa_fevents1 WITH KEY name = 'TOP_OF_PAGE'.
  IF sy-subrc = 0 .
    wa_fevents1-form = 'TOPOFPAGE1'.
    MODIFY it_fevents1 FROM wa_fevents1 INDEX sy-tabix.
    CLEAR wa_fevents1.
  ENDIF.

* Append header information to be displayed
  v_day = p_date+6(2).
  v_mon = p_date+4(2).
  v_year = p_date(4).
  CONCATENATE v_day v_mon v_year INTO v_fdate SEPARATED BY '.'.
  MOVE 'Details of FPS Licenses Utilization'
                                       TO v_name .

  wa_header1-typ  = 'H'.
  wa_header1-info = v_name.
  APPEND wa_header1 TO it_header1.
  CLEAR wa_header1.

  it_layo-zebra = 'X'.

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      i_callback_program = w_repid
      is_layout          = it_layo1
      it_fieldcat        = it_fcat1[]
      it_events          = it_fevents1[]
    TABLES
      t_outtab           = i_final[]
    EXCEPTIONS
      program_error      = 1
      OTHERS             = 2.
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.
ENDFORM.                    "DRILL_DOWN

*&--------------------------------------------------------------------*
*&      Form  TOPOFPAGE
*&--------------------------------------------------------------------*
FORM topofpage1 .
  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = it_header1[].
ENDFORM.                    " TOP-OF-PAGE
