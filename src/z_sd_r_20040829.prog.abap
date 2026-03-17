*&---------------------------------------------------------------------*
*& Report  Z_SD_R_20040829                                             *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  z_sd_r_20040829.

TABLES : zadvmh,
         zadvmi,
         zadvmrh,
         zadvmri,
         zadvmuth,
         zadvmuti,
         vbrk,
         vbrp,
         kna1,
         zadlr.

TYPE-POOLS : slis.
*--Types for Advance licence Application Create Header
TYPES : BEGIN OF t_zadvmh,
           zapno    LIKE  zadvmh-zapno,
           zflno    LIKE  zadvmh-zflno,
           zfldt    LIKE  zadvmh-zfldt,
           matgrp   LIKE  zadvmh-matgrp,
           maktx    LIKE  zadvmh-maktx,
           fkimg    LIKE  zadvmh-fkimg,
        END OF t_zadvmh,
*--Types for Advance licence Application Receive Header
        BEGIN OF t_zadvmrh,
           zapno    LIKE  zadvmrh-zapno,
           zflno    LIKE  zadvmrh-zflno,
           zalno    LIKE  zadvmrh-zalno,
           zlsdt    LIKE  zadvmrh-zlsdt,
           zexdat   LIKE  zadvmrh-zexdat,
           fkimg    LIKE  zadvmrh-fkimg,
           zradat   LIKE  zadvmrh-zradat,
        END OF t_zadvmrh,
*--Types for Advance licence Utilization Header Details
        BEGIN OF t_zadvmuth,
          vbeln     LIKE  zadvmuth-vbeln,
          zsbno     LIKE  zadvmuth-zsbno,
          zsbdat    LIKE  zadvmuth-zsbdat,
          zbfob     LIKE  zadvmuth-zbfob,
          zbex      LIKE  zadvmuth-zbex,
          zrvdat    LIKE  zadvmuth-zrvdat,
          zbrvdt    LIKE  zadvmuth-zbrvdt,
          fkdat     LIKE  zadvmuth-fkdat,
        END OF t_zadvmuth,
*--Types for Advance licence Utilization Item Details
        BEGIN OF t_zadvmuti,
           vbeln    LIKE  zadvmuti-vbeln,
           posnr    LIKE  zadvmuti-posnr,
           zalno    LIKE  zadvmuti-zalno,
           zflno    LIKE  zadvmuti-zflno,
           fkimg    LIKE  zadvmuti-fkimg,
           netwr    LIKE  zadvmuti-netwr,
        END OF t_zadvmuti,
*--Types for Adding the Data
        BEGIN OF t_local1,
           zalno    LIKE  zadvmuti-zalno,
           zflno    LIKE  zadvmuti-zflno,
           fkimg    LIKE  zadvmuti-fkimg,
           fkdat    LIKE  zadvmuth-fkdat,
        END OF t_local1,

        BEGIN OF t_local,
           zalno    LIKE  zadvmuti-zalno,
           zflno    LIKE  zadvmuti-zflno,
           fkimg    LIKE  zadvmuti-fkimg,
        END OF t_local,
*--Types for Billing Document Header
        BEGIN OF t_vbrk,
           vbeln    LIKE  vbrk-vbeln,
           fkdat    LIKE  vbrk-fkdat,
           kunrg    LIKE  vbrk-kunrg,
           knumv    LIKE  vbrk-knumv,
           waerk    LIKE  vbrk-waerk,
           kurrf    LIKE  vbrk-kurrf,
        END OF t_vbrk,
*--Types for Billing Document Item
        BEGIN OF t_vbrp,
           vbeln    LIKE  vbrp-vbeln,
           posnr    LIKE  vbrp-posnr,
           matnr    LIKE  vbrp-matnr,
           arktx    LIKE  vbrp-arktx,
           fkimg    LIKE  vbrp-fkimg,
           netwr    LIKE  vbrp-netwr,
        END OF t_vbrp,
*--Types for Customer Master
        BEGIN OF t_kna1,
           kunnr    LIKE  kna1-kunnr,
           name1    LIKE  kna1-name1,
        END OF t_kna1,
*--Types for Advance Licence Revalidation Details
        BEGIN OF t_zadlr,
           zalno    LIKE  zadlr-zalno,
           item     LIKE  zadlr-item,
           zexpdat  LIKE  zadlr-zexpdat,
        END OF t_zadlr.
*--Final Internal Table used to pass data to ALV
DATA :  BEGIN OF i_final OCCURS 0,
           zapno    LIKE  zadvmh-zapno,
           zflno    LIKE  zadvmh-zflno,
           zfldt    LIKE  zadvmh-zfldt,
           zalno    LIKE  zadvmrh-zalno,
           zlsdt    LIKE  zadvmrh-zlsdt,
           maktx    LIKE  zadvmh-maktx,
           fkimg    LIKE  zadvmh-fkimg,
           expqty   LIKE  zadvmh-fkimg,
           balqty   LIKE  zadvmh-fkimg,
           zexdat   LIKE  zadvmrh-zexdat,
           revdat   LIKE  zadvmrh-zexdat,
           zreddat  LIKE  zadvmrh-zexdat,
*           fkdat    LIKE  zadvmuth-fkdat,
        END OF i_final,
*--Internal table usd to pass data when Drilling Down
        BEGIN OF i_final1 OCCURS 0,
          vbeln     LIKE  vbrk-vbeln,
          fkdat     LIKE  vbrk-fkdat,
          zsbno     LIKE  zadvmuth-zsbno,
          zsbdat    LIKE  zadvmuth-zsbdat,
          arktx     LIKE  vbrp-arktx,
          invfkimg  LIKE  vbrp-fkimg,
          attfkimg  LIKE  vbrp-fkimg,
          netwr     LIKE  vbrp-netwr,
          netinr    LIKE  vbrp-netwr,
          zbfob     LIKE  zadvmuth-zbfob,
          zbinr     LIKE  zadvmuth-zbfob,
          zrvdat    LIKE  zadvmuth-zrvdat,
          zbrvdt    LIKE  zadvmuth-zbrvdt,
       END OF i_final1,
*--For providing F4 Help on Material Group
       BEGIN OF i_zmmast OCCURS 0,
          matgrp    LIKE  zmmast-matgrp,
          matnr     LIKE  zmmast-matnr,
          maktx     LIKE  zmmast-maktx,
       END OF i_zmmast,
*--For providing F4 Help on Licence Number
       BEGIN OF i_lichelp OCCURS 0,
          zalno    LIKE  zadvmrh-zalno,
          zflno    LIKE  zadvmrh-zflno,
          maktx    LIKE  zadvmrh-maktx,
          fkimg    LIKE  zadvmrh-fkimg,
       END OF i_lichelp.

************************************************************************
*                       Internal Tables                                *
************************************************************************
DATA : i_zadvmh    TYPE STANDARD TABLE OF t_zadvmh,
       i_zadvmrh   TYPE STANDARD TABLE OF t_zadvmrh,
       i_zadvmuth  TYPE STANDARD TABLE OF t_zadvmuth,
       i_zadvmuti  TYPE STANDARD TABLE OF t_zadvmuti,
       i_local     TYPE STANDARD TABLE OF t_local,
       i_local1    TYPE STANDARD TABLE OF t_local1,
       i_bal       TYPE STANDARD TABLE OF t_local,
       i_vbrk      TYPE STANDARD TABLE OF t_vbrk,
       i_vbrp      TYPE STANDARD TABLE OF t_vbrp,
       i_kna1      TYPE STANDARD TABLE OF t_kna1,
       i_zadlr     TYPE STANDARD TABLE OF t_zadlr.


************************************************************************
*      WORK ARES DECLARATIONS                                          *
************************************************************************
DATA : wa_zadvmh   TYPE  t_zadvmh,
       wa_zadvmrh  TYPE  t_zadvmrh,
       wa_zadvmuth TYPE  t_zadvmuth,
       wa_zadvmuti TYPE  t_zadvmuti,
       wa_local    TYPE  t_local,
       wa_local1   TYPE  t_local1,
       wa_bal      TYPE  t_local,
       wa_zadlr    TYPE  t_zadlr,
       wa_vbrk     TYPE  t_vbrk,
       wa_vbrp     TYPE  t_vbrp,
       wa_kna1     TYPE  t_kna1,
       wa_final    LIKE LINE OF i_final,
       wa_final1   LIKE LINE OF i_final1.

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
       v_licno    LIKE  zadvmrh-zalno.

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
      it_header  TYPE TABLE OF slis_listheader WITH NON-UNIQUE DEFAULT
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
       wa_header   LIKE LINE OF it_header,
       wa_header1  LIKE LINE OF it_header1,
       wa_fevents  LIKE LINE OF it_fevents,
       wa_fevents1 LIKE LINE OF it_fevents1.

************************************************************************
*                    SELECTION-SCREEN                                  *
************************************************************************

SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-001.
PARAMETERS     : p_date LIKE zadvmh-zdate OBLIGATORY DEFAULT sy-datum.
SELECT-OPTIONS : s_matgrp FOR zadvmrh-matgrp,
                 s_zalno FOR zadvmrh-zalno.
*                 s_exdat FOR zadvmrh-zexdat NO INTERVALS NO-EXTENSION.
SELECTION-SCREEN END OF BLOCK blk.


AT SELECTION-SCREEN ON VALUE-REQUEST FOR s_matgrp-low.
  REFRESH i_zmmast[].
  MOVE sy-repid TO w_repid.
  MOVE sy-dynnr TO w_dynpro.
  SELECT matnr
         matgrp
         maktx
    FROM zmmast
    INTO CORRESPONDING FIELDS OF TABLE i_zmmast.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield     = 'MATGRP'
      dynpprog     = w_repid
      dynpnr       = w_dynpro
      dynprofield  = 'S_MATGRP-LOW'
      window_title = 'Material Group'
      value_org    = 'S'
    TABLES
      value_tab    = i_zmmast[].
  IF sy-subrc <> 0.
  ENDIF.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR s_matgrp-high.
  REFRESH i_zmmast[].
  MOVE sy-repid TO w_repid.
  MOVE sy-dynnr TO w_dynpro.
  SELECT matnr
         matgrp
         maktx
    FROM zmmast
    INTO CORRESPONDING FIELDS OF TABLE i_zmmast.
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield     = 'MATGRP'
      dynpprog     = w_repid
      dynpnr       = w_dynpro
      dynprofield  = 'S_MATGRP-HIGH'
      window_title = 'Material Group'
      value_org    = 'S'
    TABLES
      value_tab    = i_zmmast[].
  IF sy-subrc <> 0.
  ENDIF.


AT SELECTION-SCREEN ON VALUE-REQUEST FOR s_zalno-low.
  REFRESH i_lichelp[].
  MOVE sy-repid TO w_repid.
  MOVE sy-dynnr TO w_dynpro.
  SELECT zalno
         zflno
         fkimg
         maktx
    FROM zadvmrh
    INTO CORRESPONDING FIELDS OF TABLE i_lichelp
    WHERE zlity = 'ADVL'.
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield     = 'ZALNO'
      dynpprog     = w_repid
      dynpnr       = w_dynpro
      dynprofield  = 'S_ZALNO-LOW'
      window_title = 'Licence Number'
      value_org    = 'S'
    TABLES
      value_tab    = i_lichelp[].
  IF sy-subrc <> 0.
  ENDIF.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR s_zalno-high.
  REFRESH i_lichelp[].
  MOVE sy-repid TO w_repid.
  MOVE sy-dynnr TO w_dynpro.
  SELECT zalno
         zflno
         fkimg
         maktx
    FROM zadvmrh
    INTO CORRESPONDING FIELDS OF TABLE i_lichelp
    WHERE zlity = 'ADVL'.
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield     = 'ZALNO'
      dynpprog     = w_repid
      dynpnr       = w_dynpro
      dynprofield  = 'S_ZALNO-HIGH'
      window_title = 'Licence Number'
      value_org    = 'S'
    TABLES
      value_tab    = i_lichelp[].
  IF sy-subrc <> 0.
  ENDIF.

AT SELECTION-SCREEN ON s_matgrp.
  CLEAR v_matgrp.
  IF NOT s_matgrp IS INITIAL.
    SELECT SINGLE matgrp
             FROM zmmast
             INTO v_matgrp
            WHERE matgrp IN s_matgrp.
    IF v_matgrp IS INITIAL.
      MESSAGE e050(zems).
    ELSE.
      CLEAR v_matgrp.
    ENDIF.
  ENDIF.

AT SELECTION-SCREEN ON s_zalno.
  CLEAR v_licno.
  IF NOT s_zalno IS INITIAL.
    SELECT SINGLE zalno
             FROM zadvmrh
             INTO v_licno
            WHERE zalno IN s_zalno
            AND zlity = 'ADVL'.
    IF v_licno IS INITIAL.
      MESSAGE e051(zems).
    ELSE.
      CLEAR v_licno.
    ENDIF.
  ENDIF.



START-OF-SELECTION.
  PERFORM select_data_sh.
***BULID ALV MERGE ********
  PERFORM alv_merge_esr.
***BUILD FIELD CATALOG******
  PERFORM alv_fcat_sh.
***BULID ALV EVENTS ********
  PERFORM alv_events_esr.
***BUILD ALV DISPLAY *******
  PERFORM alv_display_esr.
*&---------------------------------------------------------------------*
*&      Form  select_data_sh
*&---------------------------------------------------------------------*
FORM select_data_sh .
*--Obtaining All Advance Licence Application Numbers
*--Whose File Date is Below the Date Entered
  SELECT zapno
         zflno
         zfldt
         matgrp
         maktx
         fkimg
    FROM zadvmh
    INTO CORRESPONDING FIELDS OF TABLE i_zadvmh
   WHERE zfldt LE p_date
     AND zlity = 'ADVL'
     AND matgrp IN s_matgrp.

  IF NOT i_zadvmh IS INITIAL.
*--Obtaining the Corresponding Licence Details from
*--Licence Received header Table
    SELECT zapno
           zflno
           zalno
           fkimg
           zlsdt
           zexdat
           zradat
      FROM zadvmrh
      INTO CORRESPONDING FIELDS OF TABLE i_zadvmrh
       FOR ALL ENTRIES IN i_zadvmh
     WHERE zapno = i_zadvmh-zapno
       AND zflno = i_zadvmh-zflno
       AND zlity = 'ADVL'
       AND zalno IN s_zalno.

    IF NOT i_zadvmrh IS INITIAL.
*--Obtaining the Revalidation Details If Any for the Licences
      SELECT zalno
             item
             zexpdat
        FROM zadlr
        INTO CORRESPONDING FIELDS OF TABLE i_zadlr
         FOR ALL ENTRIES IN i_zadvmrh
       WHERE zalno = i_zadvmrh-zalno
         AND zapdat LE p_date.
    ENDIF.
*--Obtaining the Export Details of corresponding Licences
    SELECT vbeln
           posnr
           zalno
           zflno
           fkimg
           netwr
      FROM zadvmuti
      INTO CORRESPONDING FIELDS OF TABLE i_zadvmuti
       FOR ALL ENTRIES IN i_zadvmh
     WHERE zflno = i_zadvmh-zflno
       AND zdocdt LE p_date.

    IF NOT i_zadvmuti IS INITIAL.
      SELECT vbeln
             fkdat
        FROM zadvmuth
        INTO CORRESPONDING FIELDS OF TABLE i_zadvmuth
         FOR ALL ENTRIES IN i_zadvmuti
       WHERE vbeln = i_zadvmuti-vbeln
         AND zdocdt LE p_date.
    ENDIF.
  ENDIF.

  REFRESH i_local1.
  REFRESH i_local.

  LOOP AT i_zadvmuti INTO wa_zadvmuti.
    READ TABLE i_zadvmuth INTO wa_zadvmuth WITH KEY
                                vbeln = wa_zadvmuti-vbeln.
    IF sy-subrc IS INITIAL.
      MOVE wa_zadvmuth-fkdat TO wa_local1-fkdat.
    ENDIF.
    MOVE wa_zadvmuti-zflno  TO  wa_local1-zflno.
    MOVE wa_zadvmuti-zalno  TO  wa_local1-zalno.
    MOVE wa_zadvmuti-fkimg  TO  wa_local1-fkimg.
    APPEND wa_local1 TO i_local1.
    CLEAR wa_local1.
    CLEAR wa_zadvmuti.
  ENDLOOP.

  LOOP AT i_local1 INTO wa_local1.
    IF wa_local1-fkdat LE p_date.
      MOVE-CORRESPONDING wa_local1 TO wa_local.
    ENDIF.
    APPEND wa_local TO i_local.
    CLEAR wa_local1.
    CLEAR wa_local.
  ENDLOOP.

  LOOP AT i_local INTO wa_local.
    COLLECT wa_local INTO i_bal.
  ENDLOOP.

  LOOP AT i_zadvmh INTO wa_zadvmh.
    READ TABLE i_zadvmrh INTO wa_zadvmrh WITH KEY
                                            zflno = wa_zadvmh-zflno.
    IF sy-subrc IS INITIAL.
      MOVE wa_zadvmh-zapno  TO wa_final-zapno.
      MOVE wa_zadvmh-zflno  TO wa_final-zflno.
      MOVE wa_zadvmh-zfldt  TO wa_final-zfldt.
      MOVE wa_zadvmh-fkimg  TO wa_final-fkimg.
      MOVE wa_zadvmh-maktx  TO wa_final-maktx.
      MOVE wa_zadvmrh-zalno TO wa_final-zalno.
      MOVE wa_zadvmrh-zlsdt TO wa_final-zlsdt.
      MOVE wa_zadvmrh-fkimg  TO wa_final-fkimg.
      MOVE wa_zadvmrh-zexdat TO wa_final-zexdat.
      MOVE wa_zadvmrh-zradat TO wa_final-zreddat.
      APPEND wa_final TO i_final.
    ENDIF.
    CLEAR wa_final.
    CLEAR wa_zadvmh.
    CLEAR wa_zadvmrh.
  ENDLOOP.

  LOOP AT i_final INTO wa_final.
    READ TABLE i_zadlr INTO wa_zadlr WITH KEY
                                   zalno = wa_final-zalno.
    IF sy-subrc IS INITIAL.
      IF wa_zadlr-item EQ 2.
        MOVE wa_zadlr-zexpdat TO wa_final-revdat.
      ELSE.
        MOVE wa_zadlr-zexpdat TO wa_final-revdat.
      ENDIF.
    ENDIF.

    READ TABLE i_bal INTO wa_bal WITH KEY zflno = wa_final-zflno.
    IF sy-subrc IS INITIAL.
      MOVE wa_bal-fkimg TO wa_final-expqty.
    ENDIF.
    wa_final-balqty = wa_final-fkimg - wa_final-expqty.
    MODIFY i_final FROM wa_final.
    CLEAR wa_zadlr.
    CLEAR wa_final.
    CLEAR wa_bal.
  ENDLOOP.



  MOVE sy-repid TO w_repid.
  MOVE sy-dynnr TO w_dynpro.
ENDFORM.                    " select_data_sh
*&---------------------------------------------------------------------*
*&      Form  ALV_MERGE_ESR
*&---------------------------------------------------------------------*
FORM alv_merge_esr .

  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
    EXPORTING
      i_program_name         = w_repid
      i_internal_tabname     = 'I_FINAL'
      i_inclname             = w_repid
    CHANGING
      ct_fieldcat            = it_fcat[]
    EXCEPTIONS
      inconsistent_interface = 1
      program_error          = 2
      OTHERS                 = 3.
  IF NOT sy-subrc IS INITIAL.
  ENDIF.

ENDFORM.                    " ALV_MERGE_ESR
*&---------------------------------------------------------------------*
*&      Form  ALV_FCAT_SH
*&---------------------------------------------------------------------*
FORM alv_fcat_sh .
*********** FOR DISPLAYING  File No. **************************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZFLNO'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'File No.'.
    wa_fcat-key  =  'X'.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.
*********** FOR DISPLAYING  Date. **************************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZFLDT'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Date'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.
*********** FOR DISPLAYING  Licence No.. **************************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZALNO'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Licence No.'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.
*********** FOR DISPLAYING  Date. **************************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZLSDT'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Date'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.
*********** FOR DISPLAYING  Export Product Name.
***************************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'MAKTX'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Export Product Name'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.
*********** FOR DISPLAYING  EOqty. **************************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'FKIMG'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'EO Qty'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.
*********** FOR DISPLAYING  Exported Qty. **************************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'EXPQTY'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Exported Qty'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.
*********** FOR DISPLAYING  Balance Qty. **************************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'BALQTY'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Balance Qty'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.
*********** FOR DISPLAYING  Expiry Date. **************************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZEXDAT'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Expiry Date'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.
*********** FOR DISPLAYING  Reval Date. **************************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'REVDAT'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Reval Date'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.
*********** FOR DISPLAYING  Redempsion Date. **************************
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZREDDAT'.
  IF sy-subrc IS INITIAL.
    wa_fcat-seltext_l   =  'Redempsion Date'.
    wa_fcat-key  =  ''.
    wa_fcat-ddictxt     = 'L'.
    MODIFY it_fcat   FROM wa_fcat INDEX sy-tabix.
  ENDIF.
*--For Hyding the ZAPNO field
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'ZAPNO'.
  IF sy-subrc EQ 0.
    wa_fcat-key = ''.
    wa_fcat-no_out = 'X'.
    MODIFY it_fcat FROM wa_fcat INDEX sy-tabix.
  ENDIF.
*--For Hyding the VBELN field
  READ TABLE it_fcat INTO wa_fcat WITH KEY fieldname = 'VBELN'.
  IF sy-subrc EQ 0.
    wa_fcat-key = ''.
    wa_fcat-no_out = 'X'.
    MODIFY it_fcat FROM wa_fcat INDEX sy-tabix.
  ENDIF.

ENDFORM.                    " ALV_FCAT_SH
*&---------------------------------------------------------------------*
*&      Form  ALV_EVENTS_ESR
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
  CONCATENATE 'Status of Advance Licences as on' v_fdate
                                       INTO v_name SEPARATED BY space.
  wa_header-typ  = 'H'.
  wa_header-info = v_name.
  APPEND wa_header TO it_header.
  CLEAR wa_header.


  it_layo-zebra = 'X'.
ENDFORM.                    " ALV_EVENTS_ESR


*&---------------------------------------------------------------------*
*&      Form  ALV_display_ESR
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
      t_outtab                = i_final[].
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

ENDFORM.                    " ALV_display_ESR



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

  READ TABLE i_final INTO wa_final INDEX rs_selfield-tabindex.
  REFRESH i_zadvmuti.
*--Obtaining the Billing document details from zadvmuti table
  SELECT vbeln
         posnr
         zalno
         zflno
         fkimg
         netwr
    FROM zadvmuti
    INTO CORRESPONDING FIELDS OF TABLE i_zadvmuti
   WHERE zalno = wa_final-zalno
     AND zdocdt LE p_date.

  IF NOT i_zadvmuti IS INITIAL.
    SELECT vbeln
           fkdat
           kunrg
           waerk
           kurrf
      FROM vbrk
      INTO CORRESPONDING FIELDS OF TABLE i_vbrk
       FOR ALL ENTRIES IN i_zadvmuti
     WHERE vbeln =  i_zadvmuti-vbeln.
    IF NOT i_vbrk IS INITIAL.
      SELECT kunnr
             name1
        FROM kna1
        INTO CORRESPONDING FIELDS OF TABLE i_kna1
         FOR ALL ENTRIES IN i_vbrk
       WHERE kunnr = i_vbrk-kunrg.

      SELECT vbeln
             posnr
             fkimg
             arktx
             netwr
        FROM vbrp
        INTO CORRESPONDING FIELDS OF TABLE i_vbrp
         FOR ALL ENTRIES IN i_vbrk
       WHERE vbeln = i_vbrk-vbeln.

      SELECT vbeln
             zsbno
             zsbdat
             zbfob
             zbex
             zrvdat
             zbrvdt
             fkdat
        FROM zadvmuth
        INTO CORRESPONDING FIELDS OF TABLE i_zadvmuth
         FOR ALL ENTRIES IN i_vbrk
       WHERE vbeln = i_vbrk-vbeln
         AND zdocdt LE p_date.
    ENDIF.
  ENDIF.

  REFRESH i_final1.

  LOOP AT i_zadvmuti INTO wa_zadvmuti.
    READ TABLE i_zadvmuth INTO wa_zadvmuth WITH KEY
                                           vbeln = wa_zadvmuti-vbeln.
    IF sy-subrc IS INITIAL.
      IF wa_zadvmuth-fkdat GT p_date.
        DELETE i_zadvmuti.
      ENDIF.
    ENDIF.
  ENDLOOP.

  IF NOT i_zadvmuti IS INITIAL.
    LOOP AT i_vbrp INTO wa_vbrp.
      READ TABLE i_vbrk INTO wa_vbrk WITH KEY vbeln = wa_vbrp-vbeln.
      IF sy-subrc IS INITIAL.
        MOVE wa_vbrk-vbeln  TO wa_final1-vbeln.
        MOVE wa_vbrk-fkdat  TO wa_final1-fkdat.
        MOVE wa_vbrp-arktx  TO wa_final1-arktx.
        MOVE wa_vbrp-fkimg  TO wa_final1-invfkimg.
        MOVE wa_vbrp-netwr  TO wa_final1-netwr.
        IF wa_vbrk-waerk NE 'INR'.
          wa_final1-netinr = wa_vbrp-netwr * wa_vbrk-kurrf.
        ELSE.
          wa_final1-netinr = wa_vbrp-netwr.
        ENDIF.
      ENDIF.
      APPEND wa_final1 TO i_final1.
      CLEAR wa_final1.
      CLEAR wa_vbrk.
      CLEAR wa_vbrp.
    ENDLOOP.

    LOOP AT i_final1 INTO wa_final1.
      READ TABLE i_zadvmuti INTO wa_zadvmuti WITH KEY
                                        vbeln = wa_final1-vbeln.
      IF sy-subrc IS INITIAL.
        MOVE wa_zadvmuti-fkimg  TO wa_final1-attfkimg.
        READ TABLE i_zadvmuth INTO wa_zadvmuth WITH KEY
                                       vbeln = wa_zadvmuti-vbeln.
        IF sy-subrc IS INITIAL.
          MOVE wa_zadvmuth-zsbno  TO  wa_final1-zsbno.
          MOVE wa_zadvmuth-zsbdat TO  wa_final1-zsbdat.
*           MOVE wa_zadvmuth-zbfob  TO  wa_final1-zbfob.
*           wa_final1-zbinr = wa_zadvmuth-zbfob * wa_zadvmuth-zbex.
          MOVE wa_zadvmuti-netwr  TO  wa_final1-zbfob.
          wa_final1-zbinr = wa_zadvmuti-netwr * wa_zadvmuth-zbex.
          MOVE wa_zadvmuth-zrvdat TO  wa_final1-zrvdat.
          MOVE wa_zadvmuth-zbrvdt TO  wa_final1-zbrvdt.
        ENDIF.
      ENDIF.
      MODIFY i_final1 FROM wa_final1.
      CLEAR wa_final1.
      CLEAR wa_zadvmuth.
    ENDLOOP.
  ENDIF.

  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
    EXPORTING
      i_program_name         = w_repid
      i_internal_tabname     = 'I_FINAL1'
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

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'VBELN'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Billing Doc. No.'.
    wa_fcat1-key  =  'X'.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'FKDAT'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Date'.
    wa_fcat1-key  =  ''.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'ZSBNO'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Shipping Bill No.'.
    wa_fcat1-key  =  ''.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'ZSBDAT'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Date'.
    wa_fcat1-key  =  ''.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'NAME1'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Customer Name'.
    wa_fcat1-key  =  ''.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'ARKTX'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Product Name'.
    wa_fcat1-key  =  ''.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'INVFKIMG'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Invoice Qty'.
    wa_fcat1-key  =  ''.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'ATTFKIMG'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Attached Qty'.
    wa_fcat1-key  =  ''.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'NETWR'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Invoice Value(USD)'.
    wa_fcat1-key  =  ''.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'NETINR'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Invoice Value(INR)'.
    wa_fcat1-key  =  ''.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'ZBFOB'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'FOB in USD'.
    wa_fcat1-key  =  ''.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'ZBINR'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'FOB in INR'.
    wa_fcat1-key  =  ''.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'ZRVDAT'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'Realization Date'.
    wa_fcat1-key  =  ''.
    wa_fcat1-outputlen   = '14'.
    wa_fcat1-ddictxt     = 'L'.
    MODIFY it_fcat1  FROM wa_fcat1 INDEX sy-tabix.
  ENDIF.

  READ TABLE it_fcat1 INTO wa_fcat1 WITH KEY fieldname = 'ZBRVDT'.
  IF sy-subrc IS INITIAL.
    wa_fcat1-seltext_l   =  'BRC Received Date'.
    wa_fcat1-key  =  ''.
    wa_fcat1-outputlen   = '16'.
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
  CONCATENATE 'Status of Advance Licences as on' v_fdate
                                       INTO v_name SEPARATED BY space.

  wa_header1-typ  = 'H'.
  wa_header1-info = v_name.
  APPEND wa_header1 TO it_header1.
  CLEAR wa_header1.

  it_layo-zebra = 'X'.

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
   EXPORTING
     i_callback_program               =  w_repid
     is_layout                         = it_layo1
     it_fieldcat                       = it_fcat1[]
*   IT_EXCLUDING                      =
*   IT_SPECIAL_GROUPS                 =
*   IT_SORT                           =
*   IT_FILTER                         =
*   IS_SEL_HIDE                       =
*   I_DEFAULT                         = 'X'
*   I_SAVE                            = ' '
*   IS_VARIANT                        =
   it_events                         = it_fevents1[]
*   IT_EVENT_EXIT                     =
*   IS_PRINT                          =
*   IS_REPREP_ID                      =
*   I_SCREEN_START_COLUMN             = 0
*   I_SCREEN_START_LINE               = 0
*   I_SCREEN_END_COLUMN               = 0
*   I_SCREEN_END_LINE                 = 0
*   IT_ALV_GRAPHICS                   =
*   IT_HYPERLINK                      =
*   IT_ADD_FIELDCAT                   =
*   IT_EXCEPT_QINFO                   =
*   I_HTML_HEIGHT_TOP                 =
*   I_HTML_HEIGHT_END                 =
* IMPORTING
*   E_EXIT_CAUSED_BY_CALLER           =
*   ES_EXIT_CAUSED_BY_USER            =
    TABLES
      t_outtab                          = i_final1[]
* EXCEPTIONS
*   PROGRAM_ERROR                     = 1
*   OTHERS                            = 2
            .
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
