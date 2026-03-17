*&---------------------------------------------------------------------*
*& Report  Z_SD_R_20050426
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  z_sd_r_20050426.


************************************************************************
*                       TABLES USED                                    *
************************************************************************



TABLES  : vbrk,          "Billing Document: Header Data
          vbrp,          "Billing Document: Item Data
          zadvmuth,      "Advance Licence Utilization Details
          zadvmuti.      "Advance Licence Utilization Item Details



************************************************************************
*                       Global Types                                   *
************************************************************************

TYPE-POOLS : slis.




************************************************************************
*                       TYPE DECLARATIONS                              *
************************************************************************


TYPES :
*---TYPE FOR VBRK.
  BEGIN OF t_vbrk,
    vbeln    LIKE vbrk-vbeln,    "Billing Document
    fkdat    LIKE vbrk-fkdat,    "Billing date
    kunag    LIKE vbrk-kunag,    "Sold-to party
    kunrg    LIKE vbrk-kunrg,    "payer
    netwr    LIKE vbrk-netwr,
    kurrf    LIKE vbrk-kurrf,
    v_inr1   TYPE vbrp-netwr,
    ted      LIKE vbrk-netwr,
    total    LIKE vbrk-netwr,
    waerk    LIKE vbrk-waerk,
  END OF t_vbrk,

*---TYPE FOR VBRP.
  BEGIN OF t_vbrp,
    vbeln    LIKE vbrp-vbeln,
    posnr    LIKE vbrp-posnr,    "Billing Document
    fkimg    LIKE vbrp-fkimg,    "Actual Invoiced Quantity
    werks    LIKE vbrp-werks,    "Plant
    matnr    LIKE vbrp-matnr,    "Material no
    arktx    LIKE vbrp-arktx,
    vrkme    LIKE vbrp-vrkme,
    aubel    LIKE vbrp-aubel,
    aupos    LIKE vbrp-aupos,
    v_inr    TYPE vbrp-netwr,
    v_tot    TYPE vbrp-netwr,
  END OF t_vbrp,

  BEGIN OF t_vbpa,
    vbeln    TYPE vbrk-vbeln,
    kunnr    TYPE vbpa-kunnr,
  END OF t_vbpa,

*---TYPE FOR ZADVMUTH.
  BEGIN OF t_zadvmuth,
    bukrs    LIKE zadvmuth-bukrs,         " copany code
    vkorg    LIKE vbrk-vkorg,
    vbeln    LIKE zadvmuth-vbeln,         " Sales Document
    zlity    LIKE zadvmuth-zlity,         " License Type
    zalno    TYPE zadvmuth-zalno,         " Advanced License No
    zsbno    LIKE zadvmuth-zsbno,         " Shipping Bill No
    zsbdat   LIKE zadvmuth-zsbdat,        " Shipping Bill Date
    zspfrt   LIKE zadvmuth-zspfrt,        " Shipping Frieght
    zspin    LIKE zadvmuth-zspin,         " Shipping Insurance
    zspcom   LIKE zadvmuth-zspcom,        " Shipping Commision
    fkimg    LIKE zadvmuth-fkimg,         " Actual Invoiced Quantity
    zship    LIKE zadvmuth-zship,         " SHIP-TO-PARTY
    zbill    LIKE zadvmuth-zbill,         " BILL-TO-PARTY
    zspdis   LIKE zadvmuth-zspdis,        " Shipping discount
    zspfob   LIKE zadvmuth-zspfob,        " Shipping FOB
    zspex    LIKE zadvmuth-zspex,         " Shipping Exchange Rate
    zbex     LIKE zadvmuth-zbex,
    zbex2    LIKE zadvmuth-zbex2,
    zbex3    LIKE zadvmuth-zbex3,
    zbex4    LIKE zadvmuth-zbex4,
    zbinv    LIKE zadvmuth-zbinv,
    zbinv2   LIKE zadvmuth-zbinv2,
    zbinv3   LIKE zadvmuth-zbinv3,
    zbinv4   LIKE zadvmuth-zbinv4,
    zbfrt    LIKE zadvmuth-zbfrt,
    zbins    LIKE zadvmuth-zbins,
    zbcomm   LIKE zadvmuth-zbcomm,
    zbdis    LIKE zadvmuth-zbdis,
    zbfob    LIKE zadvmuth-zbfob,
    maktx    LIKE zadvmuth-maktx,
    meins    LIKE zadvmuth-meins,
    zblno    LIKE zadvmuth-zblno,
    zcnf     LIKE zadvmuth-zcnf,
    fwdag    LIKE zadvmuth-fwdag,
    zcontno  LIKE zadvmuth-zcontno,
    stceg    LIKE zadvmuth-stceg,
    inco1    LIKE zadvmuth-inco1,
    bezei    LIKE zadvmuth-bezei,
    zaname   LIKE zadvmuth-zaname,
    zcname   LIKE zadvmuth-zcname,
    zshtyp   LIKE zadvmuth-zshtyp,
    zbrcdt   LIKE zadvmuth-zbrcdt,
    zbankref LIKE zadvmuth-zbankref,
    zrvdat   LIKE zadvmuth-zrvdat,
    zbldat   LIKE zadvmuth-zbldat,
    epsbno   LIKE zadvmuth-epsbno,
    epsbdt   LIKE zadvmuth-epsbdt,
    zairno   LIKE zadvmuth-zairno,
    zairdat  LIKE zadvmuth-zairdat,
    hawbno   LIKE zadvmuth-hawbno,
    hawbdt   LIKE zadvmuth-hawbdt,
    mripno   LIKE zadvmuth-mripno,
    mripdt   LIKE zadvmuth-mripdt,
    brgew    LIKE zadvmuth-brgew,
    ntgew    LIKE zadvmuth-ntgew,
    nntgew   LIKE zadvmuth-nntgew,
    volum    LIKE zadvmuth-volum,
    voleh    LIKE zadvmuth-voleh,
    zcbm     LIKE zadvmuth-zcbm,
    netwr    LIKE zadvmuth-netwr,
    lexpdt   LIKE zadvmuth-lexpdt,
    zsagent  LIKE zadvmuth-zsagent,
    zcontno2 LIKE zadvmuth-zcontno2,
  END OF t_zadvmuth,

*---TYPE FOR ZADVMUTI.
  BEGIN OF t_zadvmuti,
    vbeln    LIKE zadvmuti-vbeln,    "Sales Document
    posnr    LIKE zadvmuti-posnr,    "Sales Document Item
    zalno    LIKE zadvmuti-zalno,    "Licence Number
    zflno    LIKE zadvmuti-zflno,    "File No
    fkimg    LIKE zadvmuti-fkimg,    "Actual Invoiced Quantity
  END OF t_zadvmuti,
  BEGIN OF t_zadvmuth1,
    vbeln    LIKE zadvmuth1-vbeln,
    zianame  LIKE zadvmuth1-zianame,
    lcno     LIKE zadvmuth1-lcno,
    fdnum    LIKE zadvmuth1-fdnum,
    znbname  LIKE zadvmuth1-znbname,
  END OF t_zadvmuth1,
  BEGIN OF t_zmatdesc,
    vbeln    LIKE zmatdesc-vbeln,
    posnr    LIKE zmatdesc-posnr,
    matnr    LIKE zmatdesc-matnr,
    maktx    LIKE zmatdesc-maktx,
    rate     LIKE zmatdesc-rate,
    waerk    LIKE zmatdesc-waerk,
  END OF t_zmatdesc,
*---TYPE FOR kna1.
  BEGIN OF t_kna1,
    kunnr    LIKE kna1-kunnr,    "customer
    name1    LIKE kna1-name1,    "name
  END OF t_kna1,

*---TYPE FOR LFA1.
  BEGIN OF t_lfa1,
    lifnr    LIKE lfa1-lifnr,    "Vendor
    name1    LIKE lfa1-name1,    "name
  END OF t_lfa1,

  BEGIN OF t_akkp,
    lcnum    TYPE akkp-lcnum,
    wrtak    TYPE akkp-wrtak,
    waers    TYPE akkp-waers,
  END OF t_akkp,

  BEGIN OF t_mara,
    matnr  TYPE  mara-matnr,
    bismt  TYPE  mara-bismt,
  END OF t_mara,

  BEGIN OF t_vbkd,
    vbeln    TYPE   vbkd-vbeln,
    posnr    TYPE   vbkd-posnr,
    bstkd    TYPE   vbkd-bstkd,
  END OF t_vbkd,

  BEGIN OF t_zadvmuth2,
    vbeln    TYPE zadvmuth2-vbeln,
    chano    TYPE zadvmuth2-chano,
    chadt    TYPE zadvmuth2-chadt,
    netamt   TYPE zadvmuth2-netamt,
    taxamt   TYPE zadvmuth2-taxamt,
    totamt   TYPE zadvmuth2-totamt,
    sbcamt   TYPE zadvmuth2-sbcamt,
  END OF t_zadvmuth2,

  BEGIN OF t_vbap,
    vbeln    TYPE   vbap-vbeln,
    posnr    TYPE   vbap-posnr,
    kwmeng   TYPE   vbap-kwmeng,
    vrkme    TYPE   vbap-vrkme,
  END OF t_vbap,

*---TYPE FOR J_1IEXCHDR.
  BEGIN OF t_j_1iexchdr,
    trntyp   LIKE j_1iexchdr-trntyp,  "Excise Transaction Type
    docno    LIKE j_1iexchdr-docno,   "Internal Excise Doc No
    werks    LIKE j_1iexchdr-werks,   "Plant
    exbed    LIKE j_1iexchdr-exbed,   "Basic Excise Duty
    rdoc     LIKE j_1iexchdr-rdoc,    "Reference Document 1
  END OF t_j_1iexchdr.

************************************************************************
*                       Internal Tables                                *
************************************************************************
*---INTERNAL TABLES FOR TYPES.
DATA: i_vbrk        TYPE STANDARD TABLE OF t_vbrk,
      i_vbrp        TYPE STANDARD TABLE OF t_vbrp,
      i_zadvmuth    TYPE STANDARD TABLE OF t_zadvmuth,
      i_zadvmuti    TYPE STANDARD TABLE OF t_zadvmuti,
      i_zadvmuth1   TYPE STANDARD TABLE OF t_zadvmuth1,
      i_zadvmuth2   TYPE STANDARD TABLE OF t_zadvmuth2,
      i_zmatdesc    TYPE STANDARD TABLE OF t_zmatdesc,
      i_j_1iexchdr  TYPE STANDARD TABLE OF t_j_1iexchdr,
      i_vbpa        TYPE STANDARD TABLE OF t_vbpa,
      i_kna1        TYPE STANDARD TABLE OF t_kna1,
      i_kna2        TYPE STANDARD TABLE OF t_kna1,
      i_kna3        TYPE STANDARD TABLE OF t_kna1,
      i_lfa1        TYPE STANDARD TABLE OF t_lfa1,
      i_lfa2        TYPE STANDARD TABLE OF t_lfa1,
      i_mara        TYPE STANDARD TABLE OF t_mara,
      i_vbkd        TYPE STANDARD TABLE OF t_vbkd,
      i_vbap        TYPE STANDARD TABLE OF t_vbap,
      i_akkp        TYPE STANDARD TABLE OF t_akkp.
************************************************************************
*                       Final Internal Table                           *
************************************************************************
*---INTERNAL TABLE FOR FINAL ITAB.

DATA:
  BEGIN OF i_final OCCURS 0,
    werks     LIKE vbrp-werks,             " Plant
    vkorg     LIKE vbrk-vkorg,             " Sales Org
    meins     LIKE vbrp-meins,             " UOM
    vbeln     LIKE vbrk-vbeln,             " Billing Doc No.
    stceg     LIKE zadvmuth-stceg,         " VAT Reg No.
    bismt     LIKE mara-bismt,             " Style
    bstkd     LIKE vbkd-bstkd,
    fkdat     LIKE vbrk-fkdat,             " Billing Doc Date
    zsbno     LIKE zadvmuth-zsbno,         " Shipping Bill No
    zsbdat    LIKE zadvmuth-zsbdat,        " Shipping Bill Date
    name1     LIKE kna1-name1,             " Ship-to-party
    name2     LIKE kna1-name2,             " Bill-to-Party
    name3     LIKE kna1-name2,             " Payer
    maktx     LIKE zadvmuth-maktx,         " Material Desc
    aubel     LIKE vbrp-aubel,             " S.O
    kwmeng    LIKE vbap-kwmeng,
    fkimg     LIKE vbrp-fkimg,             " Qty
    netwr     LIKE vbrk-netwr,             " Value in FC
    waerk     LIKE vbrk-waerk,             " Currency (Standard)
    kurrf     LIKE vbrk-kurrf,             " Exchange Rate
    kurrf1    LIKE zadvmuth-zbex,          " Exchange Rate from 'ZEMS'
    net_inr   LIKE vbrk-netwr,             " Value in INR
    rate      LIKE zmatdesc-rate,
    totqty    LIKE vbrp-fkimg,             " Total Qty
    avgrate   LIKE zmatdesc-rate,
    v_tot     LIKE vbrk-netwr,             " Total
    zspfrt    LIKE zadvmuth-zspfrt,        " Shipping Frieght
    zspin     LIKE zadvmuth-zspin,         " Shipping Insurance
    zspcom    LIKE zadvmuth-zspcom,        " Shipping Commision
    zspdis    LIKE zadvmuth-zspdis,        " Shipping Discount
    zspfob    LIKE zadvmuth-zspfob,        " Shipping FOB
    waerk1    LIKE zmatdesc-waerk,         " Currency fro 'ZEMS'
   sfob_inr   LIKE zadvmuth-zspfob,        " Value in FOB
    zbfrt     LIKE zadvmuth-zbfrt,
    zbins     LIKE zadvmuth-zbins,
    zbcomm    LIKE zadvmuth-zbcomm,
    zbdis     LIKE zadvmuth-zbdis,
    zbfob     LIKE zadvmuth-zbfob,
   bfob_inr   LIKE zadvmuth-zspfob,        " Value in FOB
    zlity     TYPE char11,"" zadvmuth-zlity,         " Licence Type
    zflno     LIKE zadvmuti-zflno,         " File No
    zalno     LIKE zadvmuti-zalno,         " Licence Number
    zalno1     LIKE zadvmuti-zalno,         " Licence Number
    zspex     LIKE zadvmuth-zspex,         " Shipping Exchange Rate
    kunag     LIKE vbrk-kunag,             " Sold-to-party
    kunrg     LIKE vbrk-kunrg,
    zblno     LIKE zadvmuth-zblno,
    zcnf      LIKE lfa1-name1,
    fwdag     LIKE lfa1-name1,
    zcontno   LIKE zadvmuth-zcontno,
    inco1     LIKE zadvmuth-inco1,
    inco2     LIKE zadvmuth-bezei,
    zaname    LIKE zadvmuth-zaname,
    zianame   LIKE zadvmuth1-zianame,
    lcno      LIKE zadvmuth1-lcno,
    lcvalue   LIKE akkp-wrtak,
    lccurr    LIKE akkp-waers,
    lc_op     LIKE zadvmuth-zcname,
    lc_neg    LIKE zadvmuth1-znbname,
    zshtyp    LIKE zadvmuth-zshtyp,
    zbrcdt    LIKE zadvmuth-zbrcdt,
   zbankref   LIKE zadvmuth-zbankref,
    zrvdat    LIKE zadvmuth-zrvdat,
    blno      LIKE zadvmuth-zblno,
    bldate    LIKE zadvmuth-zbldat,
    sbno      LIKE zadvmuth-zsbno,
    sbdate    LIKE zadvmuth-zsbdat,
    epsb_no   LIKE zadvmuth-epsbno,
    epsb_dt   LIKE zadvmuth-epsbdt,
    awb_no    LIKE zadvmuth-zairno,
    awb_dt    LIKE zadvmuth-zairdat,
    hawb_no   LIKE zadvmuth-hawbno,
    hawb_dt   LIKE zadvmuth-hawbdt,
    mi_no     LIKE zadvmuth-mripno,
    mi_dt     LIKE zadvmuth-mripdt,
   gross_wt   LIKE zadvmuth-brgew,
    net_wt    LIKE zadvmuth-ntgew,
    nnet_wt   LIKE zadvmuth-nntgew,
    no_pack   LIKE zadvmuth-volum,
  pack_unit   LIKE zadvmuth-voleh,
    tot_cbm   LIKE zadvmuth-zcbm,
 sb_inv_amt   LIKE zadvmuth-netwr,
 sb_ex_rate   LIKE zadvmuth-zspex,
 sb_inv_inr   LIKE zadvmuth-netwr,
  END OF i_final,
  BEGIN OF i_hdr OCCURS 0,
    vkorg     LIKE vbrk-vkorg,             " Sales Org
    vbeln     LIKE vbrk-vbeln,             " Billing Doc No.
    stceg     LIKE zadvmuth-stceg,         " VAT Reg No.
    fkdat     LIKE vbrk-fkdat,             " Billing Doc Date
    so        TYPE char20,
    kwmeng    LIKE vbap-kwmeng,
    cust_po   TYPE char40,
    style     TYPE char40,
    zsbno     LIKE zadvmuth-zsbno,         " Shipping Bill No
    zsbdat    LIKE zadvmuth-zsbdat,        " Shipping Bill Date
    name1     LIKE kna1-name1,             " Ship-to-party
    name2     LIKE kna1-name2,             " Bill-to-Party
    name3     LIKE kna1-name2,             " Payer
    totqty    LIKE vbrp-fkimg,             " Total Qty
    uom       LIKE vbrp-meins,
    avgrate   LIKE zmatdesc-rate,
    waerk     LIKE vbrk-waerk,             " Currency (Standard)
    netwr     LIKE vbrk-netwr,             " Inv. Value
    kurrf     LIKE vbrk-kurrf,             " Exchange rate (Standard)
    net_inr   LIKE vbrk-netwr,             " Value in INR
    zspfrt    LIKE zadvmuth-zspfrt,        " Shipping Frieght
    zspin     LIKE zadvmuth-zspin,         " Shipping Insurance
    zspcom    LIKE zadvmuth-zspcom,        " Shipping Commision
    zspdis    LIKE zadvmuth-zspdis,        " Shipping Discount
    zspfob    LIKE zadvmuth-zspfob,        " Shipping FOB
    kurrf1    LIKE zadvmuth-zbex,          " Avg Exchange rate
   sfob_inr   LIKE vbrp-netwr,             " Value of Shipping FOB in INR
    zbfrt     LIKE zadvmuth-zbfrt,
    zbins     LIKE zadvmuth-zbins,
    zbcomm    LIKE zadvmuth-zbcomm,
    zbdis     LIKE zadvmuth-zbdis,
    zbfob     LIKE zadvmuth-zbfob,
   bfob_inr   LIKE vbrp-netwr,             " Value of Bank FOB in INR
    zlity     LIKE zadvmuth-zlity,         " Licence Type
    zflno     LIKE zadvmuti-zflno,         " File No
    zalno     LIKE zadvmuti-zalno,         " Licence Number
    zalno1     LIKE zadvmuti-zalno,         " Licence Number
    zblno     LIKE zadvmuth-zblno,
    zcnf      LIKE lfa1-name1,
    fwdag     LIKE lfa1-name1,             " Forwarding Agent
    zcontno   LIKE zadvmuth-zcontno,
    inco1     LIKE zadvmuth-inco1,
    inco2     LIKE zadvmuth-bezei,
    zaname    LIKE zadvmuth-zaname,
    zianame   LIKE zadvmuth1-zianame,
    lcno      LIKE zadvmuth1-lcno,
    lcvalue   LIKE akkp-wrtak,
    lccurr    LIKE akkp-waers,
    lc_op     LIKE zadvmuth-zcname,
    lc_neg    LIKE zadvmuth1-znbname,
    zshtyp    LIKE zadvmuth-zshtyp,
    zbrcdt    LIKE zadvmuth-zbrcdt,
   zbankref   LIKE zadvmuth-zbankref,
    zrvdat    LIKE zadvmuth-zrvdat,
    blno      LIKE zadvmuth-zblno,
    bldate    LIKE zadvmuth-zbldat,
    sbno      LIKE zadvmuth-zsbno,
    sbdate    LIKE zadvmuth-zsbdat,
    epsb_no   LIKE zadvmuth-epsbno,
    epsb_dt   LIKE zadvmuth-epsbdt,
    awb_no    LIKE zadvmuth-zairno,
    awb_dt    LIKE zadvmuth-zairdat,
    hawb_no   LIKE zadvmuth-hawbno,
    hawb_dt   LIKE zadvmuth-hawbdt,
    mi_no     LIKE zadvmuth-mripno,
    mi_dt     LIKE zadvmuth-mripdt,
   gross_wt   LIKE zadvmuth-brgew,
    net_wt    LIKE zadvmuth-ntgew,
    nnet_wt   LIKE zadvmuth-nntgew,
    no_pack   LIKE zadvmuth-volum,
  pack_unit   LIKE zadvmuth-voleh,
    tot_cbm   LIKE zadvmuth-zcbm,
 sb_inv_amt   LIKE zadvmuth-netwr,
 sb_ex_rate   LIKE zadvmuth-zspex,
 sb_inv_inr   LIKE zadvmuth-netwr,
    zcontno2  LIKE zadvmuth-zcontno2,
    chano     LIKE zadvmuth2-chano,
    chadt     LIKE zadvmuth2-chadt,
    netamt    LIKE zadvmuth2-netamt,
    taxamt    LIKE zadvmuth2-taxamt,
    totamt    LIKE zadvmuth2-totamt,
    sbcamt    LIKE zadvmuth2-sbcamt,
    expand,
  END OF i_hdr,

  BEGIN OF i_details OCCURS 0,
    vbeln   LIKE vbrp-vbeln,
    maktx   LIKE zadvmuth-maktx,         " Material Desc
    aubel   LIKE vbrp-aubel,
    bstkd   LIKE vbkd-bstkd,
    bismt   LIKE mara-bismt,             " Style
    fkimg   LIKE vbrp-fkimg,             " Qty
    meins   LIKE vbrp-meins,             " UOM
    rate    LIKE zmatdesc-rate,
    waerk1  LIKE zmatdesc-waerk,         " Currency From 'ZEMS'
  END OF i_details,
************************************************************************
*      WORK ARES DECLARATIONS                                          *
************************************************************************

*---WORK AREAS FOR TYPES
  wa_vbrk       TYPE t_vbrk,
  wa_mara       TYPE t_mara,
  wa_vbkd       TYPE   t_vbkd,
  wa_vbrp       TYPE t_vbrp,
  wa_vbap       TYPE t_vbap,
  wa_zadvmuth   TYPE t_zadvmuth,
  wa_zadvmuth1  TYPE t_zadvmuth1,
  wa_zadvmuth2  TYPE t_zadvmuth2,
  wa_zadvmuti   TYPE t_zadvmuti,
  wa_zmatdesc   TYPE t_zmatdesc,
  wa_vbpa       TYPE t_vbpa,
  wa_kna1       TYPE t_kna1,
  wa_kna2       TYPE t_kna1,
  wa_kna3       TYPE t_kna1,
  wa_lfa1       TYPE t_lfa1,
  wa_lfa2       TYPE t_lfa1,
  wa_akkp       TYPE t_akkp,
  wa_j_1iexchdr TYPE t_j_1iexchdr,
  wa_final      LIKE LINE OF i_final,
  wa_hdr        LIKE LINE OF i_hdr,
  wa_details    LIKE LINE OF i_details.
************************************************************************
*                        VARIABLES                                     *
************************************************************************
DATA :
  v_total      TYPE vbrp-netwr,
  v_inrc       TYPE i,
  v_inrc1      TYPE i,
  v_total1     TYPE i,
  v_avgrate LIKE zmatdesc-rate,
  v_no_of_items TYPE i,
  v_totqty  LIKE vbrp-fkimg,
  w_repid      LIKE sy-repid,
  w_dynpro     LIKE sy-dynnr,
  v_fkdat(100) TYPE c,
  v_day(2)     TYPE c,
  v_mon(2)     TYPE c,
  v_year(4)    TYPE c,
  v_fdate(10)  TYPE c,
  v_day1(2)    TYPE c,
  v_mon1(2)    TYPE c,
  v_year1(4)   TYPE c,
  v_fdate1(10) TYPE c,
  v_aubel      LIKE vbrp-aubel,
  v_bismt      LIKE mara-bismt,
  v_bstkd      LIKE vbkd-bstkd,
  v_kwmeng     LIKE vbap-kwmeng,
  name3(5)     TYPE c.

*----------------------------------------------------------------------*
*DECLARATION OF INTERNAL TABLES USED FOR ALV DISPLAY.                  *
*----------------------------------------------------------------------*

*---INTERNAL TABLE USED FOR FIELD CATALOG
DATA :
  it_fcat    TYPE TABLE OF slis_fieldcat_alv WITH NON-UNIQUE
                           DEFAULT KEY WITH HEADER LINE INITIAL SIZE 0,

*---INTERNAL TABLE USED FOR ALV LAYOUT
  wa_layout    TYPE slis_layout_alv,

*---INTERBAL TABLE USED FOR ALV HEADER.
  it_header  TYPE TABLE OF slis_listheader WITH NON-UNIQUE DEFAULT
                          KEY WITH HEADER LINE INITIAL SIZE 0,

*---INTERNAL TABLE USED FOR ALV EVENTS.
  it_fevents TYPE TABLE OF slis_alv_event WITH NON-UNIQUE DEFAULT
                          KEY  WITH HEADER LINE INITIAL SIZE 0,

*---INTERNAL TABLE TO SPECIFY THE SORT FIELDS
  it_sort TYPE slis_t_sortinfo_alv.

DATA :
  wa_fcat    LIKE LINE OF it_fcat,
  wa_header  LIKE LINE OF it_header,
  wa_fevents LIKE LINE OF it_fevents,
  gs_key    TYPE slis_keyinfo_alv,
  gs_layout TYPE slis_layout_alv.




************************************************************************
*                    SELECTION-SCREEN                                  *
************************************************************************

SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE tit.

SELECT-OPTIONS :
  s_werks   FOR   vbrp-werks,  "NO-DISPLAY,
  s_vkorg   FOR   vbrk-vkorg OBLIGATORY,
  s_vbeln   FOR   vbrk-vbeln,
  s_fkdat   FOR   vbrk-fkdat,
  s_kunrg   FOR   vbrk-kunrg,
  s_kunag   FOR   vbrk-kunag,
  s_zcnf    FOR   zadvmuth-zcnf,
  s_fwdag   FOR   zadvmuth-fwdag,
  s_zblno   FOR   zadvmuth-zblno   NO-EXTENSION NO INTERVALS,
  s_zsbno   FOR   zadvmuth-zsbno   NO-EXTENSION NO INTERVALS,
  s_zcont   FOR   zadvmuth-zcontno NO-EXTENSION NO INTERVALS,
  s_zlity   FOR   zadvmuth-zlity. "NO INTERVALS.
SELECTION-SCREEN END OF BLOCK blk.

**AT SELECTION-SCREEN ON VALUE-REQUEST FOR S_ZLITY-LOW.
**AT SELECTION-SCREEN ON VALUE-REQUEST FOR S_ZLITY-HIGH.

************************************************************************
*                   LOAD-OF-PROGRAM                                    *
************************************************************************

**CHECK WHETHER PROGRAM IS EXECUTED USING T.CODE.
LOAD-OF-PROGRAM.
*  IF sy-tcode NE 'ZESR'.
*    MESSAGE e001.
*  ENDIF.

  MOVE sy-datum TO s_fkdat-low.
  MOVE sy-datum TO s_fkdat-high.
  APPEND s_fkdat.

START-OF-SELECTION.

*** SELECTING DATA REQUIRED FROM VBRK AND VBRP TABLES **********
  PERFORM select_data_sh.
***BUILD FIELD CATALOG******
  PERFORM alv_fcat_sh.
***BULID ALV EVENTS ********
  PERFORM alv_events_esr.

  PERFORM key_info.
***BUILD ALV DISPLAY *******
  PERFORM alv_display_esr.

************************************************************************
*                FORM FOR SELECTING DATA                               *
************************************************************************
FORM select_data_sh .
*******SELECTION FROM ZADVMUTH TABLE *************
******ZADVMUTH TO GET Bill NO, Bill .DATE,License type.
  SELECT zadvmuth~bukrs
         zadvmuth~vbeln
         zadvmuth~zlity
         zadvmuth~zalno
         zadvmuth~zsbno
         zadvmuth~zsbdat
         zadvmuth~zspfrt
         zadvmuth~zspin
         zadvmuth~zspcom
         zadvmuth~zship
         zadvmuth~zbill
         zadvmuth~zspdis
         zadvmuth~zspfob
         zadvmuth~zspex
         zadvmuth~zbex
         zadvmuth~zbex2
         zadvmuth~zbex3
         zadvmuth~zbex4
         zadvmuth~zbinv
         zadvmuth~zbinv2
         zadvmuth~zbinv3
         zadvmuth~zbinv4
         zadvmuth~zbfrt
         zadvmuth~zbins
         zadvmuth~zbcomm
         zadvmuth~zbdis
         zadvmuth~zbfob
         zadvmuth~zblno
         zadvmuth~zcnf
         zadvmuth~fwdag
         zadvmuth~zcontno
         zadvmuth~stceg
         zadvmuth~inco1
         zadvmuth~bezei
         zadvmuth~zaname
         zadvmuth~zcname
         zadvmuth~zshtyp
         zadvmuth~zbrcdt
         zadvmuth~zbankref
         zadvmuth~zrvdat
         zadvmuth~zblno
         zadvmuth~zbldat
         zadvmuth~zsbdat
         zadvmuth~epsbno
         zadvmuth~epsbdt
         zadvmuth~zairno
         zadvmuth~zairdat
         zadvmuth~hawbno
         zadvmuth~hawbdt
         zadvmuth~mripno
         zadvmuth~mripdt
         zadvmuth~brgew
         zadvmuth~ntgew
         zadvmuth~nntgew
         zadvmuth~volum
         zadvmuth~voleh
         zadvmuth~zcbm
         zadvmuth~netwr
         zadvmuth~lexpdt
         zadvmuth~zsagent
         vbrk~vkorg
         zadvmuth~zcontno2
    FROM zadvmuth INNER JOIN vbrk
      ON zadvmuth~vbeln = vbrk~vbeln
    INTO CORRESPONDING FIELDS OF TABLE i_zadvmuth
   WHERE zadvmuth~vbeln IN s_vbeln
     AND zadvmuth~fkdat IN s_fkdat
     AND zship IN s_kunag
     AND zbill IN s_kunrg
     AND zcnf  IN s_zcnf
     AND fwdag IN s_fwdag
     AND zblno IN s_zblno
     AND zsbno IN s_zsbno
     AND zcontno IN s_zcont
     AND zlity IN s_zlity
     AND vbrk~vkorg IN s_vkorg.

  SELECT vbeln
         zianame
         lcno
         fdnum
         znbname
    FROM zadvmuth1
    INTO CORRESPONDING FIELDS OF TABLE i_zadvmuth1
     FOR ALL ENTRIES IN i_zadvmuth
   WHERE vbeln = i_zadvmuth-vbeln.

  SELECT vbeln
         chano
         chadt
         netamt
         taxamt
         totamt
         sbcamt
    FROM zadvmuth2
    INTO TABLE i_zadvmuth2
     FOR ALL ENTRIES IN i_zadvmuth
   WHERE vbeln = i_zadvmuth-vbeln.

  SELECT lcnum
         wrtak
         waers
    FROM akkp
    INTO CORRESPONDING FIELDS OF TABLE i_akkp
     FOR ALL ENTRIES IN i_zadvmuth1
   WHERE lcnum = i_zadvmuth1-fdnum.

**********SELECTION FROM zadvmuti TABLE *************

  IF NOT i_zadvmuth IS INITIAL.

*--- item details of ADV License
    SELECT  vbeln
            posnr
            zflno
            zalno
            fkimg
        FROM zadvmuti
        INTO CORRESPONDING FIELDS OF TABLE i_zadvmuti
        FOR ALL ENTRIES IN i_zadvmuth
        WHERE vbeln = i_zadvmuth-vbeln.

*--- item details
    SELECT vbeln
           posnr
           matnr
           maktx
           rate
           waerk
      FROM zmatdesc
      INTO CORRESPONDING FIELDS OF TABLE i_zmatdesc
       FOR ALL ENTRIES IN i_zadvmuth
     WHERE vbeln = i_zadvmuth-vbeln.

    SELECT vbeln
           kunnr
      FROM vbpa
      INTO CORRESPONDING FIELDS OF TABLE i_vbpa
       FOR ALL ENTRIES IN i_zadvmuth
     WHERE vbeln = i_zadvmuth-vbeln
       AND parvw = 'RG'.

**********SELECTION FROM KNA1 TABLE *************
*---customer name

    SELECT kunnr
           name1
      FROM kna1
      INTO CORRESPONDING FIELDS OF TABLE i_kna1
       FOR ALL ENTRIES IN i_zadvmuth
     WHERE kunnr = i_zadvmuth-zship.

    SELECT kunnr
           name1
      FROM kna1
      INTO CORRESPONDING FIELDS OF TABLE i_kna2
       FOR ALL ENTRIES IN i_zadvmuth
     WHERE kunnr = i_zadvmuth-zbill.

    SELECT kunnr
           name1
      FROM kna1
      INTO CORRESPONDING FIELDS OF TABLE i_kna3
       FOR ALL ENTRIES IN i_vbpa
     WHERE kunnr = i_vbpa-kunnr.

    SELECT lifnr
           name1
      FROM lfa1
      INTO CORRESPONDING FIELDS OF TABLE i_lfa1
       FOR ALL ENTRIES IN i_zadvmuth
     WHERE lifnr = i_zadvmuth-zcnf.

    SELECT lifnr
           name1
      FROM lfa1
      INTO CORRESPONDING FIELDS OF TABLE i_lfa2
       FOR ALL ENTRIES IN i_zadvmuth
     WHERE lifnr = i_zadvmuth-fwdag.

*******SELECTION FROM J_1IEXCHDR TABLE *************
*---Exise Duty.

    SELECT trntyp
           docyr
           docno
           werks
           exbed
           rdoc
      FROM j_1iexchdr
      INTO CORRESPONDING FIELDS OF TABLE i_j_1iexchdr
       FOR ALL ENTRIES IN i_vbrk
     WHERE rdoc = i_vbrk-vbeln.

**********SELECTION FROM VBRK TABLE *************
*--- Exchange Rate, Currency

    SELECT vbeln
           fkdat
           kunag
           kunrg
           netwr
           kurrf
           waerk
      FROM vbrk
      INTO CORRESPONDING FIELDS OF TABLE i_vbrk
       FOR ALL ENTRIES IN i_zadvmuth
     WHERE vbeln EQ i_zadvmuth-vbeln.

**********SELECTION FROM VBRP TABLE *************
*---plant.
    IF NOT i_vbrk IS INITIAL.

      SELECT vbeln
             posnr
             fkimg
             matnr
             werks
             vrkme
             arktx
             aubel
             aupos
        FROM vbrp
        INTO CORRESPONDING FIELDS OF TABLE i_vbrp
         FOR ALL ENTRIES IN i_vbrk
       WHERE vbeln = i_vbrk-vbeln
         AND werks IN s_werks.
****    Following document types need not be considered.
*deleting the line items with zero quantity
      break pmg-abap02.
      DELETE i_vbrp WHERE fkimg IS INITIAL.
      break pmg-abap02.
*   Style
      SELECT matnr
             bismt
        FROM mara
        INTO CORRESPONDING FIELDS OF TABLE i_mara
         FOR ALL ENTRIES IN i_vbrp
       WHERE matnr = i_vbrp-matnr.

*  Customer PO
      SELECT vbeln
             posnr
             bstkd
        FROM vbkd
        INTO CORRESPONDING FIELDS OF TABLE i_vbkd
         FOR ALL ENTRIES IN i_vbrp
       WHERE vbeln = i_vbrp-aubel.

*  Sale Order Qty
      SELECT vbeln
             posnr
             kwmeng
             vrkme
        FROM vbap
        INTO CORRESPONDING FIELDS OF TABLE i_vbap
         FOR ALL ENTRIES IN i_vbrp
       WHERE vbeln = i_vbrp-aubel
         AND posnr = i_vbrp-aupos.
    ENDIF.

  ENDIF.

  SORT i_zadvmuth BY vbeln.
  SORT i_zadvmuti BY vbeln.
  SORT i_vbrk BY vbeln.
  SORT i_vbrp BY vbeln.

  CLEAR : wa_final,
          wa_vbrk,
          wa_zadvmuth,
          wa_kna1,
          wa_kna2,
          wa_lfa1,
          wa_lfa2,
          wa_final,
          wa_zadvmuth,
          wa_vbrk.

  LOOP AT i_vbrp INTO wa_vbrp.
    wa_final-aubel = wa_vbrp-aubel.
    v_totqty = v_totqty + wa_vbrp-fkimg.
    READ TABLE i_zadvmuth INTO wa_zadvmuth WITH KEY
                                        vbeln = wa_vbrp-vbeln.
    IF sy-subrc IS INITIAL.
      break pmg-abap02.
      MOVE-CORRESPONDING wa_zadvmuth TO wa_final.
      wa_final-zalno1 = wa_final-zalno.
      CLEAR wa_final-zalno.
*      MOVE wa_zadvmuth-zlity TO wa_final-zlity.
      DATA lv_adv TYPE char10.
*      IF wa_final-zalno IS NOT INITIAL .
*        CONCATENATE wa_final-zlity
*                    wa_final-zalno
*                    INTO lv_adv SEPARATED BY ','.
*      ENDIF.


      wa_final-inco2       =   wa_zadvmuth-bezei.
      wa_final-lc_op       =   wa_zadvmuth-zcname.
      wa_final-blno        =   wa_zadvmuth-zblno.
      wa_final-bldate      =   wa_zadvmuth-zbldat.
      wa_final-sbno        =   wa_zadvmuth-zsbno.
      wa_final-sbdate      =   wa_zadvmuth-zsbdat.
      wa_final-epsb_no     =   wa_zadvmuth-epsbno.
      wa_final-epsb_dt     =   wa_zadvmuth-epsbdt.
      wa_final-awb_no      =   wa_zadvmuth-zairno.
      wa_final-awb_dt      =   wa_zadvmuth-zairdat.
      wa_final-hawb_no     =   wa_zadvmuth-hawbno.
      wa_final-hawb_dt     =   wa_zadvmuth-hawbdt.
      wa_final-mi_no       =   wa_zadvmuth-mripno.
      wa_final-mi_dt       =   wa_zadvmuth-mripdt.
      wa_final-gross_wt    =   wa_zadvmuth-brgew.
      wa_final-net_wt      =   wa_zadvmuth-ntgew.
      wa_final-nnet_wt     =   wa_zadvmuth-nntgew.
      wa_final-no_pack     =   wa_zadvmuth-volum.
      wa_final-pack_unit   =   wa_zadvmuth-voleh.
      wa_final-tot_cbm     =   wa_zadvmuth-zcbm.
      wa_final-sb_inv_amt  =   wa_zadvmuth-netwr.
      wa_final-sb_ex_rate  =   wa_zadvmuth-zspex.
      wa_final-sb_inv_inr  =   wa_zadvmuth-netwr.

      wa_final-kurrf1 = ( ( wa_zadvmuth-zbex   * wa_zadvmuth-zbinv  ) +
                          ( wa_zadvmuth-zbex2  * wa_zadvmuth-zbinv2 ) +
                          ( wa_zadvmuth-zbex3  * wa_zadvmuth-zbinv3 ) +
                          ( wa_zadvmuth-zbex4  * wa_zadvmuth-zbinv4 ) ) /
                          ( wa_zadvmuth-zbinv  + wa_zadvmuth-zbinv2   +
                            wa_zadvmuth-zbinv3 + wa_zadvmuth-zbinv4 ).
      wa_final-sfob_inr = wa_final-kurrf1 * wa_final-zspfob.
      wa_final-bfob_inr = wa_final-kurrf1 * wa_final-zbfob.
    ENDIF.

    READ TABLE i_zadvmuth1 INTO wa_zadvmuth1 WITH KEY
                                        vbeln = wa_vbrp-vbeln.
    IF sy-subrc IS INITIAL.
      wa_final-zianame  = wa_zadvmuth1-zianame.
      wa_final-lcno     = wa_zadvmuth1-lcno.
      wa_final-lc_neg   = wa_zadvmuth1-znbname.
      READ TABLE i_akkp INTO wa_akkp WITH KEY lcnum = wa_zadvmuth1-fdnum.
      IF sy-subrc IS INITIAL.
        wa_final-lcvalue    = wa_akkp-wrtak.
        wa_final-lccurr     = wa_akkp-waers.
      ENDIF.

    ENDIF.
    READ TABLE i_vbrk INTO wa_vbrk WITH KEY
                                   vbeln = wa_zadvmuth-vbeln.
    IF sy-subrc IS INITIAL.
      MOVE wa_vbrk-fkdat TO wa_final-fkdat.
      MOVE wa_vbrk-kunag TO wa_final-kunag.
      MOVE wa_vbrk-kunrg TO wa_final-kunrg.
      MOVE wa_vbrk-netwr TO wa_final-netwr.
      MOVE wa_vbrk-waerk TO wa_final-waerk.
      MOVE wa_vbrk-kurrf TO wa_final-kurrf.
      wa_final-net_inr = wa_final-kurrf * wa_final-netwr.
      wa_final-sb_inv_inr = wa_final-sb_inv_inr * wa_final-kurrf.
    ENDIF.

    READ TABLE i_zmatdesc INTO wa_zmatdesc WITH KEY
                                           vbeln = wa_vbrp-vbeln
                                           posnr = wa_vbrp-posnr.
    IF sy-subrc = 0.
      wa_final-rate = wa_zmatdesc-rate.
      wa_final-waerk1 = wa_zmatdesc-waerk.
      v_avgrate = v_avgrate + wa_zmatdesc-rate.
      v_no_of_items  = v_no_of_items  + 1.
    ENDIF.

*   Style
    READ TABLE i_mara INTO wa_mara WITH KEY matnr = wa_vbrp-matnr.
    wa_final-bismt   =  wa_mara-bismt.

*  SO Qty
    READ TABLE i_vbap INTO wa_vbap WITH KEY vbeln = wa_vbrp-aubel
                                            posnr = wa_vbrp-aupos.
    wa_final-kwmeng   =  wa_vbap-kwmeng.

*   Reference no.
    READ TABLE i_vbkd INTO wa_vbkd WITH KEY vbeln = wa_vbrp-aubel
                                            posnr = wa_vbrp-aupos.
    IF sy-subrc = 0.
      IF wa_vbkd-bstkd IS NOT INITIAL.
        wa_final-bstkd   =  wa_vbkd-bstkd.
      ELSE.
        READ TABLE i_vbkd INTO wa_vbkd WITH KEY vbeln = wa_vbrp-aubel
                                                posnr = '000000'.
        wa_final-bstkd   =  wa_vbkd-bstkd.
      ENDIF.
    ELSE.
      READ TABLE i_vbkd INTO wa_vbkd WITH KEY vbeln = wa_vbrp-aubel
                                              posnr = '000000'.
      wa_final-bstkd   =  wa_vbkd-bstkd.
    ENDIF.


*--SHIP-TO-PARTY NAME
    READ TABLE i_kna1 INTO wa_kna1 WITH KEY
                                   kunnr = wa_zadvmuth-zship.
    IF sy-subrc IS INITIAL.
      MOVE wa_kna1-name1 TO wa_final-name1.
    ENDIF.

*--BILL-TO-PARTY NAME
    READ TABLE i_kna2 INTO wa_kna2 WITH KEY
                                   kunnr = wa_zadvmuth-zbill.
    IF sy-subrc IS INITIAL.
      MOVE wa_kna2-name1 TO wa_final-name2.
    ENDIF.

*  PAYER
    READ TABLE i_vbpa INTO wa_vbpa WITH KEY vbeln = wa_vbrp-vbeln.
    READ TABLE i_kna3 INTO wa_kna3 WITH KEY
                                   kunnr = wa_vbpa-kunnr.
    MOVE wa_kna3-name1 TO wa_final-name3.

*--CNF AGENT
    READ TABLE i_lfa1 INTO wa_lfa1 WITH KEY
                                   lifnr = wa_zadvmuth-zcnf.
    IF sy-subrc IS INITIAL.
      MOVE wa_lfa1-name1 TO wa_final-zcnf.
    ENDIF.

*--FORWARDING AGENT
    READ TABLE i_lfa2 INTO wa_lfa2 WITH KEY
                                   lifnr = wa_zadvmuth-fwdag.
    IF sy-subrc IS INITIAL.
      MOVE wa_lfa2-name1 TO wa_final-fwdag.
    ENDIF.
    MOVE wa_vbrp-arktx TO wa_final-maktx.
    MOVE wa_vbrp-fkimg TO wa_final-fkimg.
    MOVE wa_vbrp-werks TO wa_final-werks.
    MOVE wa_vbrp-vrkme TO wa_final-meins.

    CLEAR v_inrc.
***LICENCE TYPE
    break pmg-abap02.
    IF wa_zadvmuth-zlity = 'ADVL'.
*      IF wa_final-zalno IS NOT INITIAL .
*        wa_final-zlity = lv_adv.
*      ENDIF.
      LOOP AT i_zadvmuti INTO wa_zadvmuti WHERE
                                   vbeln = wa_zadvmuth-vbeln.
        MOVE wa_zadvmuti-zflno TO wa_final-zflno.
        MOVE wa_zadvmuti-zalno TO wa_final-zalno.
        APPEND wa_final TO i_final.

      ENDLOOP.
    ELSE.
      break pmg-abap02.
*      IF wa_final-zalno IS NOT INITIAL .
*        wa_final-zlity = lv_adv.
*      ENDIF.
      APPEND wa_final TO i_final.
    ENDIF.

    AT END OF vbeln.
      wa_final-totqty = v_totqty.
      wa_final-avgrate = v_avgrate / v_no_of_items.
      MODIFY i_final
        FROM wa_final TRANSPORTING avgrate totqty
       WHERE vbeln = wa_vbrp-vbeln.

      CLEAR: v_totqty,
             v_avgrate,
             v_no_of_items.
    ENDAT.

    CLEAR : wa_final,
            wa_zmatdesc,
            wa_vbpa,
            wa_kna3,
            wa_zadvmuth,
            wa_kna1,
            wa_kna2,
            wa_kna3,
            wa_lfa1,
            wa_lfa2,
            v_inrc,
            v_total1,
            wa_vbrk,
             lv_adv.

  ENDLOOP.

  SORT i_final BY vbeln.

  LOOP AT i_final INTO wa_final.
    AT NEW vbeln.
      wa_hdr-uom = wa_final-meins.
      CLEAR: wa_hdr-so, wa_hdr-style,
             wa_hdr-cust_po, wa_hdr-kwmeng.
    ENDAT.

*  Cumilating SO Qty
    v_kwmeng = v_kwmeng + wa_final-kwmeng.

*  For Sales orders at header level. Distinct SO are to be separaed by ','
*   '#' to Identify each SO
    WRITE: wa_final-aubel TO v_aubel NO-ZERO.
    CONDENSE v_aubel.
    CONCATENATE '#' v_aubel '#' INTO v_aubel.
    SEARCH wa_hdr-so
       FOR v_aubel.
    IF sy-subrc IS NOT INITIAL.
      IF wa_hdr-so IS NOT INITIAL.
        REPLACE '#' IN v_aubel WITH space.
        CONDENSE v_aubel.
      ENDIF.
      CONCATENATE wa_hdr-so v_aubel INTO wa_hdr-so.
    ENDIF.

*  For Style at header level. Distinct Styles are to be separaed by ','
*   '#' to Identify each Style
    WRITE: wa_final-bismt TO v_bismt NO-ZERO.
    CONDENSE v_bismt.
    CONCATENATE '#' v_bismt '#' INTO v_bismt.
    SEARCH wa_hdr-style
       FOR v_bismt.
    IF sy-subrc IS NOT INITIAL.
      IF wa_hdr-style IS NOT INITIAL.
        REPLACE '#' IN v_bismt WITH space.
        CONDENSE v_bismt.
      ENDIF.
      CONCATENATE wa_hdr-style v_bismt INTO wa_hdr-style.
    ENDIF.

*  For Customer PO at header level. Distinct PO are to be separaed by ','
*   '#' to Identify each PO
    WRITE: wa_final-bstkd TO v_bstkd NO-ZERO.
    CONDENSE v_bstkd.
    CONCATENATE '#' v_bstkd '#' INTO v_bstkd.
    SEARCH wa_hdr-cust_po
       FOR v_bstkd.
    IF sy-subrc IS NOT INITIAL.
      IF wa_hdr-cust_po IS NOT INITIAL.
        REPLACE '#' IN v_bstkd WITH space.
        CONDENSE v_bstkd.
      ENDIF.
      CONCATENATE wa_hdr-cust_po v_bstkd INTO wa_hdr-cust_po.
    ENDIF.

    CLEAR : wa_zadvmuth2.
    READ TABLE i_zadvmuth2 INTO wa_zadvmuth2
                           WITH KEY vbeln = wa_final-vbeln.
    IF sy-subrc IS INITIAL.
      MOVE : wa_zadvmuth2-chano    TO wa_hdr-chano,
             wa_zadvmuth2-chadt    TO wa_hdr-chadt,
             wa_zadvmuth2-netamt   TO wa_hdr-netamt,
             wa_zadvmuth2-taxamt   TO wa_hdr-taxamt,
             wa_zadvmuth2-totamt   TO wa_hdr-totamt,
             wa_zadvmuth2-sbcamt   TO wa_hdr-sbcamt.
    ENDIF.

    CLEAR : wa_zadvmuth.
    READ TABLE i_zadvmuth INTO wa_zadvmuth
                          WITH KEY vbeln = wa_final-vbeln.
    IF sy-subrc IS INITIAL.
      MOVE : wa_zadvmuth-zcontno2   TO wa_hdr-zcontno2.
    ENDIF.

    MOVE-CORRESPONDING wa_final TO wa_hdr.
    MOVE-CORRESPONDING wa_final TO wa_details.
    APPEND wa_hdr TO i_hdr.
    APPEND wa_details TO i_details.
    AT END OF vbeln.
      REPLACE ALL OCCURRENCES OF '#' IN wa_hdr-so WITH ','.
      REPLACE ALL OCCURRENCES OF '#' IN wa_hdr-style WITH ','.
      REPLACE ALL OCCURRENCES OF '#' IN wa_hdr-cust_po WITH ','.
      REPLACE ',' IN wa_hdr-so WITH space .
      REPLACE ',' IN wa_hdr-style WITH space .
      REPLACE ',' IN wa_hdr-cust_po WITH space .
      wa_hdr-kwmeng = v_kwmeng.
      MODIFY i_hdr
        FROM wa_hdr TRANSPORTING so style cust_po kwmeng
       WHERE vbeln = wa_final-vbeln.
    ENDAT.
  ENDLOOP.

  SORT i_hdr BY vbeln.
  DELETE ADJACENT DUPLICATES FROM i_hdr.
  SORT i_details BY vbeln.

  MOVE sy-repid TO w_repid.
  MOVE sy-dynnr TO w_dynpro.
  w_repid = sy-repid.


ENDFORM.                    " SELECT_DATA_SH

************************************************************************
*              FOR ALV MERG  E                                           *
************************************************************************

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

************************************************************************
*              FIELD CATALOG MERGE                                     *
************************************************************************

FORM alv_fcat_sh .

  wa_fcat-fieldname = 'VKORG'.
  wa_fcat-outputlen = '10'.
  wa_fcat-seltext_m = 'Sales Org.'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** FOR DISPLAYING INVOICE NO **************************
  wa_fcat-fieldname = 'VBELN'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Billing No'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** FOR DISPLAYING INVOICE NO( VAT No. ) ***********
  wa_fcat-fieldname = 'STCEG'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Other Inv No.(VAT No)'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** FOR DISPLAYING INVOICE DATE **************************
  wa_fcat-fieldname = 'FKDAT'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Bill Date'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** SO **************************
  wa_fcat-fieldname = 'SO'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Sale Order'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** Customer PO **************************
  wa_fcat-fieldname = 'CUST_PO'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Customer_PO'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** SO Qty **************************
  wa_fcat-fieldname = 'KWMENG'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Order Qty'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** Style **************************
  wa_fcat-fieldname = 'STYLE'.
  wa_fcat-outputlen = '25'.
  wa_fcat-seltext_m = 'Style'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

************ FOR DISPLAYING SHIPPING BILL NO ******************
*  wa_fcat-fieldname = 'ZSBNO'.
*  wa_fcat-outputlen = '15'.
*  wa_fcat-seltext_m = 'SB No'.
*  wa_fcat-tabname   = 'I_HDR'.
*  APPEND wa_fcat TO it_fcat.
*  CLEAR wa_fcat .
*
************ FOR DISPLAYING SHIPPING BILL DATE ******************
*  wa_fcat-fieldname = 'ZSBDAT'.
*  wa_fcat-outputlen = '12'.
*  wa_fcat-seltext_m = 'SB Date'.
*  wa_fcat-tabname   = 'I_HDR'.
*  APPEND wa_fcat TO it_fcat.
*  CLEAR wa_fcat .

******** FOR DISPLAYING CONSIGNEE *******
  wa_fcat-fieldname = 'NAME1'.
  wa_fcat-outputlen = '20'.
  wa_fcat-seltext_m = 'Consignee'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

******** FOR BILL-TO-PARTY CUSTOMER *****
  wa_fcat-fieldname = 'NAME2'.
  wa_fcat-outputlen = '20'.
  wa_fcat-seltext_m = 'Bill to Party'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** FOR PAYER *******************
  wa_fcat-fieldname = 'NAME3'.
  wa_fcat-outputlen = '20'.
  wa_fcat-seltext_m = 'Payer'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** TOTAL QTY *******************
  wa_fcat-fieldname = 'TOTQTY'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Total Qty'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** UOM *************************
  wa_fcat-fieldname = 'UOM'.
  wa_fcat-outputlen = '5'.
  wa_fcat-seltext_m = 'UOM'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** AVG RATE ********************
  wa_fcat-fieldname = 'AVGRATE'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Avg. Rate'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** INV. VALUE ******************
  wa_fcat-fieldname = 'NETWR'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Inv. Amt'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** CURRENCY **************************
  wa_fcat-fieldname = 'WAERK'.
  wa_fcat-outputlen = '10'.
  wa_fcat-seltext_m = 'Currency'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** EXCHANGE RATE ***************
  wa_fcat-fieldname = 'KURRF'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Exchange Rate'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** INV. VALUE IN INR ***********
  wa_fcat-fieldname = 'NET_INR'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Inv. Amt(INR) '.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** FREIGHT ************
  wa_fcat-fieldname = 'ZBFRT'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Freight'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** Insurance **********
  wa_fcat-fieldname = 'ZBINS'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Insurance'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** Commision **********
  wa_fcat-fieldname = 'ZBCOMM'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Commision'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** Discount ***********
  wa_fcat-fieldname = 'ZBDIS'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Discount'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** FOB ****************
  wa_fcat-fieldname = 'ZBFOB'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'FOB'.
*  WA_FCAT-JUST = 'C'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** AVG EXCHANGE RATE ***********
  wa_fcat-fieldname = 'KURRF1'.
  wa_fcat-outputlen = '17'.
  wa_fcat-seltext_m = 'Avg. Exchg Rate'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** FOB(INR) ***********
  wa_fcat-fieldname = 'BFOB_INR'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'FOB(INR)'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** SHIPPING FREIGHT ************
  wa_fcat-fieldname = 'ZSPFRT'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Shipping Freight'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** Shipping Insurance **********
  wa_fcat-fieldname = 'ZSPIN'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Shipping Insurance'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** Shipping Commision **********
  wa_fcat-fieldname = 'ZSPCOM'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Shipping Commision'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** Shipping Discount ***********
  wa_fcat-fieldname = 'ZSPDIS'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Shipping Discount'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** Shipping FOB ****************
  wa_fcat-fieldname = 'ZSPFOB'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Shipping FOB'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** Shipping FOB(INR) ***********
  wa_fcat-fieldname = 'SFOB_INR'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Shipping FOB(INR)'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** Licence Type ****************
  wa_fcat-fieldname = 'ZLITY'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Licence Type'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** File No *********************
  wa_fcat-fieldname = 'ZFLNO'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'File No'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .



*********** Licence Number **************
  wa_fcat-fieldname = 'ZALNO'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Licence No.'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** Licence Number1 **************
  wa_fcat-fieldname = 'ZALNO1'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Licence No2.'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

************ BL Number *******************
*  wa_fcat-fieldname = 'ZBLNO'.
*  wa_fcat-outputlen = '15'.
*  wa_fcat-seltext_m = 'BL No.'.
*  wa_fcat-tabname   = 'I_HDR'.
*  APPEND wa_fcat TO it_fcat.
*  CLEAR wa_fcat .
*
*********** CHA *************************
*  wa_fcat-fieldname = 'ZCNF'.
*  wa_fcat-outputlen = '15'.
*  wa_fcat-seltext_m = 'CHA'.
*  wa_fcat-tabname   = 'I_HDR'.
*  APPEND wa_fcat TO it_fcat.
*  CLEAR wa_fcat .

*********** Forwarding Agent **************************
  wa_fcat-fieldname = 'FWDAG'.
  wa_fcat-outputlen = '25'.
  wa_fcat-seltext_m = 'Forwarding Agent'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** Container No.**************************
  wa_fcat-fieldname = 'ZCONTNO'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Container No.'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** INCO1 **************************
  wa_fcat-fieldname = 'INCO1'.
  wa_fcat-outputlen = '10'.
  wa_fcat-seltext_m = 'Inco1'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** INCO2 **************************
  wa_fcat-fieldname = 'INCO2'.
  wa_fcat-outputlen = '10'.
  wa_fcat-seltext_m = 'Inco2'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** Overseas Agent **************************
  wa_fcat-fieldname = 'ZANAME'.
  wa_fcat-outputlen = '20'.
  wa_fcat-seltext_m = 'Overseas Agent'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** Inland Agent **************************
  wa_fcat-fieldname = 'ZIANAME'.
  wa_fcat-outputlen = '20'.
  wa_fcat-seltext_m = 'Inland Agent'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** LC No**************************
  wa_fcat-fieldname = 'LCNO'.
  wa_fcat-outputlen = '12'.
  wa_fcat-seltext_m = 'LC No.'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** LC Value **************************
  wa_fcat-fieldname = 'LCVALUE'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'LC Value'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** LC Currency **************************
  wa_fcat-fieldname = 'LCCURR'.
  wa_fcat-outputlen = '11'.
  wa_fcat-seltext_m = 'LC Currency'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** LC Op. Bank **************************
  wa_fcat-fieldname = 'LC_OP'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'LC Op. Bank'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** LC Neg. Bank **************************
  wa_fcat-fieldname = 'LC_NEG'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'LC Neg. Bank'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** Ship. Mode**************************
  wa_fcat-fieldname = 'ZSHTYP'.
  wa_fcat-outputlen = '11'.
  wa_fcat-seltext_m = 'Ship. Mode'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** Neg. Dt **************************
  wa_fcat-fieldname = 'ZBRCDT'.
  wa_fcat-outputlen = '11'.
  wa_fcat-seltext_m = 'Neg. Date'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** Bank Ref. No. **************************
  wa_fcat-fieldname = 'ZBANKREF'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Bank Ref. No.'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** Realised date **************************
  wa_fcat-fieldname = 'ZRVDAT'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Realised Date'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** BL No **************************
  wa_fcat-fieldname = 'BLNO'.
  wa_fcat-outputlen = '12'.
  wa_fcat-seltext_m = 'BL No.'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** BL Date**************************
  wa_fcat-fieldname = 'BLDATE'.
  wa_fcat-outputlen = '11'.
  wa_fcat-seltext_m = 'BL Date'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** SB No **************************
  wa_fcat-fieldname = 'SBNO'.
  wa_fcat-outputlen = '12'.
  wa_fcat-seltext_m = 'SB No.'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** SB Date**************************
  wa_fcat-fieldname = 'SBDATE'.
  wa_fcat-outputlen = '11'.
  wa_fcat-seltext_m = 'SB Date'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** EP SB No **************************
  wa_fcat-fieldname = 'EPSB_NO'.
  wa_fcat-outputlen = '12'.
  wa_fcat-seltext_m = 'EP SB No.'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** EP SB Date**************************
  wa_fcat-fieldname = 'EPSB_DT'.
  wa_fcat-outputlen = '11'.
  wa_fcat-seltext_m = 'EP SB Date'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** AWB No **************************
  wa_fcat-fieldname = 'AWB_NO'.
  wa_fcat-outputlen = '12'.
  wa_fcat-seltext_m = 'AWB No.'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** AWB Date**************************
  wa_fcat-fieldname = 'AWB_DT'.
  wa_fcat-outputlen = '11'.
  wa_fcat-seltext_m = 'AWB Date'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** HAWB No **************************
  wa_fcat-fieldname = 'HAWB_NO'.
  wa_fcat-outputlen = '12'.
  wa_fcat-seltext_m = 'HAWB No.'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** HAWB Date**************************
  wa_fcat-fieldname = 'HAWB_DT'.
  wa_fcat-outputlen = '11'.
  wa_fcat-seltext_m = 'HAWB Date'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** MI Policy No. **************************
  wa_fcat-fieldname = 'MI_NO'.
  wa_fcat-outputlen = '14'.
  wa_fcat-seltext_m = 'MI Policy No.'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** MI Policy Date**************************
  wa_fcat-fieldname = 'MI_DT'.
  wa_fcat-outputlen = '13'.
  wa_fcat-seltext_m = 'MI Policy Dt'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** Gross Wt **************************
  wa_fcat-fieldname = 'GROSS_WT'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Gross Wt'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** Net Wt **************************
  wa_fcat-fieldname = 'NET_WT'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Net Wt'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** NET-NET Wt **************************
  wa_fcat-fieldname = 'NNET_WT'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Net-Net Wt'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** No, of Packages **************************
  wa_fcat-fieldname = 'NO_PACK'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'No. Of Packages'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** Package Unit **************************
  wa_fcat-fieldname = 'PACK_UNIT'.
  wa_fcat-outputlen = '10'.
  wa_fcat-seltext_m = 'Pack. Unit'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** Total CBM **************************
  wa_fcat-fieldname = 'TOT_CBM'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Total CBM'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** SB Inv Amt **************************
  wa_fcat-fieldname = 'SB_INV_AMT'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'SB Inv Amt'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** SB Ex. Rate **************************
  wa_fcat-fieldname = 'SB_EX_RATE'.
  wa_fcat-outputlen = '12'.
  wa_fcat-seltext_m = 'SB Ex. Rate'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** SB INR Value **************************
  wa_fcat-fieldname = 'SB_INV_INR'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'SB INR Value'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** CHA Invoice Number **************************
  wa_fcat-fieldname = 'CHANO'.
  wa_fcat-outputlen = '20'.
  wa_fcat-seltext_m = 'CHA Inv. No.'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** CHA Invoice Date **************************
  wa_fcat-fieldname = 'CHADT'.
  wa_fcat-outputlen = '12'.
  wa_fcat-seltext_m = 'CHA Inv. Dt.'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** CHA Name **************************
  wa_fcat-fieldname = 'ZCONTNO2'.
  wa_fcat-outputlen = '40'.
  wa_fcat-seltext_m = 'CHA Name'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** CHA Invoice Sub Total **************************
  wa_fcat-fieldname = 'NETAMT'.
  wa_fcat-outputlen = '20'.
  wa_fcat-seltext_m = 'CHA Inv. Sub Tot.'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** CHA Invoice Service Tax **************************
  wa_fcat-fieldname = 'TAXAMT'.
  wa_fcat-outputlen = '20'.
  wa_fcat-seltext_m = 'CHA Inv. S.Tax'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** CHA Invoice Swatch Bharat Cess **************************
  wa_fcat-fieldname = 'SBCAMT'.
  wa_fcat-outputlen = '20'.
  wa_fcat-seltext_m = 'CHA Inv. SB Cess'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

********** CHA Invoice Total **************************
  wa_fcat-fieldname = 'TOTAMT'.
  wa_fcat-outputlen = '20'.
  wa_fcat-seltext_m = 'CHA Inv. Total'.
  wa_fcat-tabname   = 'I_HDR'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .


*********** Material Desc **************************
  wa_fcat-fieldname = 'MAKTX'.
  wa_fcat-outputlen = '30'.
  wa_fcat-seltext_m = 'Material Desc'.
  wa_fcat-tabname   = 'I_DETAILS'.
  wa_fcat-key = 'X'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** SO**************************
  wa_fcat-fieldname = 'AUBEL'.
  wa_fcat-outputlen = '11'.
  wa_fcat-seltext_m = 'Sale Order'.
  wa_fcat-tabname   = 'I_DETAILS'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** Customer PO **************************
  wa_fcat-fieldname = 'BSTKD'.
  wa_fcat-outputlen = '11'.
  wa_fcat-seltext_m = 'Customer PO'.
  wa_fcat-tabname   = 'I_DETAILS'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** Style **************************
  wa_fcat-fieldname = 'BISMT'.
  wa_fcat-outputlen = '15'.
  wa_fcat-seltext_m = 'Style'.
  wa_fcat-tabname   = 'I_DETAILS'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** Inv Qty.**************************
  wa_fcat-fieldname = 'FKIMG'.
  wa_fcat-outputlen = '20'.
  wa_fcat-seltext_m = 'Inv. Qty'.
  wa_fcat-tabname   = 'I_DETAILS'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** UOM **************************
  wa_fcat-fieldname = 'MEINS'.
  wa_fcat-outputlen = '5'.
  wa_fcat-seltext_m = 'UOM'.
  wa_fcat-tabname   = 'I_DETAILS'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** RATE **************************
  wa_fcat-fieldname = 'RATE'.
  wa_fcat-outputlen = '20'.
  wa_fcat-seltext_m = 'Rate'.
  wa_fcat-tabname   = 'I_DETAILS'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .

*********** CURRENCY **************************
  wa_fcat-fieldname = 'WAERK1'.
  wa_fcat-outputlen = '10'.
  wa_fcat-seltext_m = 'Currency'.
  wa_fcat-tabname   = 'I_DETAILS'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat .


  wa_layout-expand_fieldname = 'EXPAND'.
*  wa_layout-expand_all = 'X'.
  wa_layout-zebra = 'X'.

ENDFORM.                    " ALV_FCAT_SH


************************************************************************
*                  FOR ALV EVENTS                                      *
************************************************************************

FORM alv_events_esr .

  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
    EXPORTING
      i_list_type     = 0
    IMPORTING
      et_events       = it_fevents[]
    EXCEPTIONS
      list_type_wrong = 1
      OTHERS          = 2.

*---top-of-page

  READ TABLE it_fevents INTO wa_fevents WITH KEY name = 'TOP_OF_PAGE'.
  IF sy-subrc = 0 .
    wa_fevents-form = 'TOPOFPAGE'.
    MODIFY it_fevents FROM wa_fevents INDEX sy-tabix.
    CLEAR wa_fevents.
  ENDIF.


*--- Append header information to be displayed

  wa_header-typ  = 'H'.
  wa_header-info = 'Export Sales Register'.
  APPEND wa_header TO it_header.
  CLEAR wa_header.
  name3 = '     '.

****DATE FKDAT-LOW
  v_day  = s_fkdat-low+6(2).
  v_mon  = s_fkdat-low+4(2).
  v_year = s_fkdat-low(4).

  CONCATENATE v_day v_mon v_year INTO v_fdate SEPARATED BY '.'.

****DATE FKDAT-HIGH

  v_day1  = s_fkdat-high+6(2).
  v_mon1  = s_fkdat-high+4(2).
  v_year1 = s_fkdat-high(4).


  CONCATENATE v_day1 v_mon1 v_year1 INTO v_fdate1 SEPARATED BY '.'.


  IF NOT s_fkdat-high IS INITIAL.

    CONCATENATE 'Export Sales for the Period Date'
          v_fdate 'To' v_fdate1 INTO v_fkdat SEPARATED BY space.
  ELSE.

    CONCATENATE 'Export Sales for the Date'
          v_fdate INTO v_fkdat SEPARATED BY space.

  ENDIF.


  IF NOT  s_fkdat-low IS INITIAL.
    wa_header-typ  = 'S'.
    wa_header-info = v_fkdat.
    APPEND wa_header TO it_header.
    CLEAR wa_header.
  ENDIF.

ENDFORM.                    " ALV_EVENTS_ESR

*&---------------------------------------------------------------------*
*&      Form  key_info
*&---------------------------------------------------------------------*
FORM key_info.
  gs_key-header01 = 'VBELN'.
  gs_key-item01   = 'VBELN'.
ENDFORM.                    " key_info_MO
************************************************************************
*                 FOR ALV DISPLAY                                      *
************************************************************************

FORM alv_display_esr .

  CALL FUNCTION 'REUSE_ALV_HIERSEQ_LIST_DISPLAY'
    EXPORTING
*   I_INTERFACE_CHECK              = ' '
     i_callback_program             = w_repid
*   I_CALLBACK_PF_STATUS_SET       = ' '
*   I_CALLBACK_USER_COMMAND        = ' '
     is_layout                      = wa_layout
     it_fieldcat                    = it_fcat[]
*   IT_EXCLUDING                   =
*   IT_SPECIAL_GROUPS              =
*   it_sort                        = it_sort
*   IT_FILTER                      =
*   IS_SEL_HIDE                    =
*   I_SCREEN_START_COLUMN          = 0
*   I_SCREEN_START_LINE            = 0
*   I_SCREEN_END_COLUMN            = 0
*   I_SCREEN_END_LINE              = 0
     i_default                      = 'X'
     i_save                         = 'X'
*   IS_VARIANT                     =
   it_events                      = it_fevents[]
*   IT_EVENT_EXIT                  =
      i_tabname_header               = 'I_HDR'
      i_tabname_item                 = 'I_DETAILS'
*   I_STRUCTURE_NAME_HEADER        =
*   I_STRUCTURE_NAME_ITEM          =
      is_keyinfo                     = gs_key
*   IS_PRINT                       =
*   IS_REPREP_ID                   =
*   I_BYPASSING_BUFFER             =
*   I_BUFFER_ACTIVE                =
*   IR_SALV_HIERSEQ_ADAPTER        =
*   IT_EXCEPT_QINFO                =
*   I_SUPPRESS_EMPTY_DATA          = ABAP_FALSE
* IMPORTING
*   E_EXIT_CAUSED_BY_CALLER        =
*   ES_EXIT_CAUSED_BY_USER         =
    TABLES
      t_outtab_header                = i_hdr
      t_outtab_item                  = i_details
 EXCEPTIONS
   program_error                  = 1
   OTHERS                         = 2.
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.
ENDFORM.                    " ALV_display_ESR


************************************************************************
*                FORM FOR TOPOFPAGE                                    *
************************************************************************

FORM topofpage .

  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = it_header[].


ENDFORM.                    " TOP-OF-PAGE
