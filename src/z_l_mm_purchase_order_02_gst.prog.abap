*&---------------------------------------------------------------------*
*& Report  Z_L_MM_PURCHASE_ORDER_02_GST
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT z_l_mm_purchase_order_02_gst.

TABLES : nast.
*&---------------------------------------------------------------------*
*& Declaration of Tabel types
*&---------------------------------------------------------------------*
TYPES : BEGIN OF t_ekko,                        " Header Details
          ebeln      TYPE ekko-ebeln,
          bukrs      TYPE ekko-bukrs,
          bstyp      TYPE ekko-bstyp,
          bsart      TYPE ekko-bsart,
          pincr      TYPE ekko-pincr,
          lifnr      TYPE ekko-lifnr,
          zterm      TYPE ekko-zterm,
          ekorg      TYPE ekko-ekorg,
          waers      TYPE ekko-waers,
          bedat      TYPE ekko-bedat,
          kdatb      TYPE ekko-kdatb,
          kdate      TYPE ekko-kdate,
          ihran      TYPE ekko-ihran,
          ihrez      TYPE ekko-ihrez,
          telf1      TYPE ekko-telf1,
          inco1      TYPE ekko-inco1,
          inco2      TYPE ekko-inco2,
          knumv      TYPE ekko-knumv,
          unsez      TYPE ekko-unsez,
          lands      TYPE ekko-lands,
          frgke      TYPE ekko-frgke,
          frgsx      TYPE ekko-frgsx,
          memory     TYPE ekko-memory,
          memorytype TYPE ekko-memorytype,
          RESWK      TYPE ekko-RESWK,       "Added by VSE 12/08/25
        END OF t_ekko,

        BEGIN OF t_ekpo,                        " Item Details
          ebeln  TYPE ekpo-ebeln,
          ebelp  TYPE ekpo-ebelp,
          txz01  TYPE ekpo-txz01,
          matnr  TYPE ekpo-matnr,
          werks  TYPE ekpo-werks,
          matkl  TYPE ekpo-matkl,
          ktmng  TYPE ekpo-ktmng,
          menge  TYPE ekpo-menge,
          meins  TYPE ekpo-meins,
          netwr  TYPE ekpo-netwr,
          brtwr  TYPE ekpo-brtwr,
          mwskz  TYPE ekpo-mwskz,
          bwtar  TYPE ekpo-bwtar,
          pstyp  TYPE ekpo-pstyp,
          txjcd  TYPE ekpo-txjcd,
          packno TYPE ekpo-packno,
          emlif  TYPE ekpo-emlif,
          lblkz  TYPE ekpo-lblkz,
          adrn2  TYPE ekpo-adrn2,
          banfn  TYPE ekpo-banfn,
          bnfpo  TYPE ekpo-bnfpo,
          mtart  TYPE ekpo-mtart,
          kzwi1  TYPE ekpo-kzwi1,
          kzwi2  TYPE ekpo-kzwi2,
          kzwi3  TYPE ekpo-kzwi3,
          kzwi4  TYPE ekpo-kzwi4,
          kzwi5  TYPE ekpo-kzwi5,
          kzwi6  TYPE ekpo-kzwi6,
          retpo  TYPE ekpo-retpo,
        END OF t_ekpo,

*************************ADDED BY RAJABABU DATE : 22-03-2022***********************
        BEGIN OF TY_t001W,
          werks TYPE t001W-werks,
          adrnr TYPE t001w-adrnr,
        END OF TY_t001W,

        BEGIN OF TY_adrc,
          addrnumber TYPE adrc-addrnumber,
          region     TYPE adrc-region,
        END OF ty_adrc,
************************************************************************************
*        BEGIN OF ty_ekkn,
*          EBELN TYPE ekkn-EBELN,
*          EBELP TYPE ekkn-EBELP,
*          ZEKKN TYPE ekkn-ZEKKN,
*          KOSTL TYPE ekkn-KOSTL,
*          ANLN1 TYPE ekkn-ANLN1,
*          AUFNR TYPE ekkn-AUFNR,
*        END OF ty_ekkn,
*
*        BEGIN OF ty_cskt,
*         SPRAS TYPE cskt-spras,
*         KOSTL TYPE cskt-KOSTL,
*         MCTXT TYPE cskt-MCTXT,
*        END OF ty_cskt,
*
*        BEGIN OF ty_eslh,
*         PACKNO TYPE eslh-packno,
*         EBELN  TYPE eslh-EBELN,
*         EBELP  TYPE eslh-EBELP,
*        END OF ty_eslh,
*
*        BEGIN OF ty_esll,
*         PACKNO TYPE esll-PACKNO,
*         EXTROW TYPE esll-EXTROW,
*         SRVPOS TYPE esll-SRVPOS,
*         KTEXT1 TYPE esll-KTEXT1,
*
*        END OF ty_esll,
*
        BEGIN OF ty_t052u,
          spras TYPE t052u-spras,
          zterm TYPE t052u-zterm,
          text1 TYPE t052u-text1,

        END OF ty_t052u,

        BEGIN OF t_eket,                        " Schedule Lines Details
          ebeln TYPE eket-ebeln,
          ebelp TYPE eket-ebelp,
          etenr TYPE eket-etenr,
          eindt TYPE eket-eindt,
          menge TYPE eket-menge,
          rsnum TYPE eket-rsnum,
        END OF t_eket,

        BEGIN OF t_lfa1,                        " Vendor Details
          lifnr TYPE lfa1-lifnr,
          stceg TYPE lfa1-stceg,
        END OF t_lfa1,

        BEGIN OF t_j_1imovend,                  " Vendor Excise Details
          lifnr     TYPE j_1imovend-lifnr,
          j_1icstno TYPE j_1imovend-j_1icstno,
          j_1ilstno TYPE j_1imovend-j_1ilstno,
          j_1ipanno TYPE j_1imovend-j_1ipanno,
          j_1isern  TYPE j_1imovend-j_1isern,
        END OF t_j_1imovend,

        BEGIN OF t_j_1imocomp,                  " Plant Excise Details
          bukrs     TYPE j_1imocomp-bukrs,
          werks     TYPE j_1imocomp-werks,
          j_1iexcd  TYPE j_1imocomp-j_1iexcd,
          j_1icstno TYPE j_1imocomp-j_1icstno,
          j_1ilstno TYPE j_1imocomp-j_1ilstno,
          j_1ipanno TYPE j_1imocomp-j_1ipanno,
          j_1isern  TYPE j_1imocomp-j_1isern,
        END OF t_j_1imocomp,

*        BEGIN OF t_konv,
*          knumv TYPE konv-knumv,
*          kposn TYPE konv-kposn,
*          stunr TYPE konv-stunr,
*          zaehk TYPE konv-zaehk,
*          kschl TYPE konv-kschl,
*          krech TYPE konv-krech,
*          kbetr TYPE konv-kbetr,
*          kkurs TYPE konv-kkurs,
*          waers TYPE konv-waers,
*          kpein TYPE konv-kpein,
*          kmein TYPE konv-kmein,
*          kntyp TYPE konv-kntyp,
*          lifnr TYPE konv-lifnr,
*          kwert TYPE konv-kwert,
*          kinak TYPE konv-kinak,
*        END OF t_konv,

        BEGIN OF t_prcd_elements,
          knumv TYPE prcd_elements-knumv,
          kposn TYPE prcd_elements-kposn,
          stunr TYPE prcd_elements-stunr,
          zaehk TYPE prcd_elements-zaehk,
          kschl TYPE prcd_elements-kschl,
          krech TYPE prcd_elements-krech,
          kbetr TYPE prcd_elements-kbetr,
          kkurs TYPE prcd_elements-kkurs,
          waers TYPE prcd_elements-waers,
          kpein TYPE prcd_elements-kpein,
          kmein TYPE prcd_elements-kmein,
          kntyp TYPE prcd_elements-kntyp,
          lifnr TYPE prcd_elements-lifnr,
          kwert TYPE prcd_elements-kwert,
          kinak TYPE prcd_elements-kinak,
        END OF t_prcd_elements,

        BEGIN OF t_t007s,
          spras TYPE t007s-spras,
          kalsm TYPE t007s-kalsm,
          mwskz TYPE t007s-mwskz,
          text1 TYPE t007s-text1,

        END OF t_t007s.

 TYPES :  BEGIN OF t_MBEW,                 "Added by VSE
          MATNR TYPE MBEW-MATNR,
          BWKEY TYPE MBEW-BWKEY,
          VPRSV TYPE MBEW-VPRSV,
          STPRS TYPE MBEW-STPRS,
          VERPR TYPE MBEW-VERPR,
        END OF t_MBEW.

*&---------------------------------------------------------------------*
*& Declaration of Varibles
*&---------------------------------------------------------------------*
DATA : v_kalsm   TYPE t005-kalsm,
       v_fname   TYPE tdsfname,
       v_menge   TYPE ekpo-menge,
       v_fm_name TYPE rs38l_fnam.

DATA : wa_MBEW TYPE t_MBEW,
      IT_MBEW TYPE TABLE OF t_MBEW.
*&---------------------------------------------------------------------*
*& Declaration of Internal Tables
*&---------------------------------------------------------------------*

DATA : it_ekpo           TYPE TABLE OF t_ekpo,
       it_t001W          type TABLE of ty_t001W,                                            "added by Rajababu   Date : 22-03-2022
       it_adrc           type TABLE of ty_adrc,                                             "added by Rajababu   Date : 22-03-2022
*       it_konv TYPE TABLE OF t_konv,
       it_prcd_elements  TYPE TABLE OF prcd_elements, "T_prcd_elements,
*       i_konv  TYPE TABLE OF t_konv,
       I_prcd_elements   TYPE TABLE OF prcd_elements, " T_prcd_elements,
       it_eket           TYPE TABLE OF eket,
       it_eke            TYPE TABLE OF t_eket, "" delivery date
       it_esll           TYPE TABLE OF esll,
       i_esll            TYPE TABLE OF esll,
       it_eslh           TYPE TABLE OF eslh,
       it_komv           TYPE TABLE OF komv, "t_prcd_elements,"
**       it_prcd_elementsm type TABLE of prcd_elements,
**       it_komvn TYPE TABLE OF komv,"added on 02022015
       it_prcd_elementsn TYPE TABLE OF prcd_elements, " t_prcd_elements," prcd_elements,
       it_erev           TYPE TABLE OF erev,
       it_line           TYPE TABLE OF tline,
       it_cdoc           TYPE TABLE OF mecdgrid,
       i_cdoc            TYPE TABLE OF mecdgrid,
       it_item           TYPE TABLE OF zstmm_item_gst,
       i_eket            TYPE TABLE OF eket,
       it_comp           TYPE TABLE OF zstmm_comp_gst,
       it_tax            TYPE TABLE OF zstmm_tax_gst,
       it_tax1           TYPE TABLE OF zstmm_tax_gst,
*       it_ekkn TYPE TABLE OF ty_ekkn,
*       it_cskt TYPE TABLE OF ty_cskt,
*       it_esh TYPE TABLE OF ty_eslh,
*       it_esl TYPE TABLE OF ty_esll,
*       it_tline      TYPE TABLE OF tline WITH HEADER LINE,
       it_t052u          TYPE TABLE OF ty_t052u,
       it_t007s          TYPE TABLE OF t_t007s.
*&---------------------------------------------------------------------*
*& Declaration of Work Areas
*&---------------------------------------------------------------------*
DATA : wa_ekko           TYPE t_ekko,
       wa_ekpo           TYPE t_ekpo,
**************************Added by Rajababu Date : 22-03-2022****************************
       wa_t001W          type ty_t001W,
       wa_adrc           type ty_adrc,
*****************************************************************************************
       wa_eket           TYPE eket,
*       wa_konv TYPE t_konv,
       WA_prcd_elements  TYPE prcd_elements, " T_prcd_elements,
       wa_esll           TYPE esll,
       wa_erev           TYPE erev,
       w_esll            TYPE esll,
       wa_eslh           TYPE eslh,
       wa_pexc           TYPE t_j_1imocomp,
       wa_vexc           TYPE t_j_1imovend,
       wa_lfa1           TYPE t_lfa1,
       wa_komk           TYPE komk,
       wa_komp           TYPE komp,
       wa_komv           TYPE komv,
**     wa_komv type t_prcd_elements,
**wa_prcd_elementsm type prcd_elements,
       wa_line           TYPE tline,
       wa_cdoc           TYPE mecdgrid,
       w_cdoc            TYPE mecdgrid,
       wa_opt            TYPE ssfcompop,
       wa_head           TYPE zstmm_head,
       wa_item           TYPE zstmm_item_gst,
       wa_comp           TYPE zstmm_comp_gst,
       wa_tax            TYPE zstmm_tax_gst,
       wa_tax1           TYPE zstmm_tax_gst, "Added on 08.12.2015
       wa_eke            TYPE t_eket,     "" delivery date
*       wa_ekkn TYPE ty_ekkn,
*       wa_cskt TYPE ty_cskt.
*       wa_esh TYPE ty_eslh,
*       wa_esl TYPE ty_esll,
*       wa_stxh    TYPE  stxh,
*       wa_tline   TYPE  tline,
       wa_t052u          TYPE  ty_t052u,
       wa_t007s          TYPE t_t007s,
*       wa_konv1 TYPE komv."added on 02022015
       WA_prcd_elements1 TYPE prcd_elements.

DATA : p_ebeln TYPE ekko-ebeln .

*DATA : V1 TYPE STRING,
*       V2 TYPE STRING,
*       V3 TYPE STRING,
*       V4 TYPE STRING,
*       V5 TYPE STRING,
*       V6 TYPE STRING,
*       V TYPE STRING.



*&---------------------------------------------------------------------*
*& Initialization Event
*&---------------------------------------------------------------------*
INITIALIZATION.
  CLEAR : wa_ekko, wa_ekpo, wa_eket, wa_prcd_elements, wa_pexc, wa_vexc, wa_lfa1,
          wa_komk, wa_komp, wa_komv, it_ekpo, it_eket, it_prcd_elements, v_kalsm,
          v_fname, v_fm_name, wa_tax,wa_tax1, it_tax, it_tax1.

*&---------------------------------------------------------------------*
*& Start of Selection Event
*&---------------------------------------------------------------------*

FORM entry_neu USING ent_retco ent_screen.

  MOVE : nast-objky TO p_ebeln.
  CLEAR ent_retco.

  PERFORM fetch_po_details.
  PERFORM fetch_service_details.
  PERFORM fetch_vendor_details.
  PERFORM fetch_plant_details.
  PERFORM fetch_price_details.
  PERFORM fetch_amendment_details.
  PERFORM perpare_final_data.
  PERFORM display_data.
ENDFORM.                    "entry_neu
"entry_neu
INCLUDE z_l_mm_purchase_order_s02_gst.

INCLUDE z_l_mm_purchase_order_e02_gst.

INCLUDE z_l_mm_purchase_order_f02_gst.
*&---------------------------------------------------------------------*
*&      Form  BUILD_VAT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM build_vat .


ENDFORM.                    " BUILD_VAT
*&---------------------------------------------------------------------*
*&      Form  BUILD_TAX_PF
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM build_tax_pf .
  CLEAR : v_menge.

*  MOVE: wa_konv-kwert TO wa_tax-kwert,    "" comment on 09.02.2014
*        wa_konv-waers TO wa_tax-waers.

  MOVE: wa_prcd_elements-kwert TO wa_tax-kwert,    "" comment on 09.02.2014
        wa_prcd_elements-waers TO wa_tax-waers.


*added on 24.3.2017
*  IF wa_konv-kschl <> 'ZP40'.
*    MOVE wa_konv-kbetr TO wa_tax-kbetr. "" adding
*  ENDIF.

**  IF wa_konv-kschl <> 'ZP40'.
  IF wa_prcd_elements-kschl <> 'ZP40'.
*    or wa_konv-kschl <>  'ZT10'
*    or wa_konv-kschl <>  'ZT11'
*    or wa_konv-kschl <>  'ZT30'.
**    MOVE wa_konv-kbetr TO wa_tax-kbetr. "" adding
    MOVE wa_prcd_elements-kbetr TO wa_tax-kbetr.
  ENDIF.

*  MOVE :  wa_konv-kschl TO wa_tax-kschl,
*          wa_konv-kwert TO wa_tax-kwert,
*          wa_konv-waers TO wa_tax-waers.
*
**  CASE wa_konv-krech.
  CASE wa_prcd_elements-krech.
    WHEN 'A'.              "Percentage
*      IF WA_KONV-KSCHL NE 'SKTO'.
**      wa_konv-kbetr = wa_konv-kbetr / 10.
      wa_prcd_elements-kbetr = wa_prcd_elements-kbetr. " / 10.
*      ENDIF.
**      MOVE : wa_konv-kbetr TO wa_tax-kbetr.
      MOVE : wa_prcd_elements-kbetr TO wa_tax-kbetr.
      CONDENSE wa_tax-kbetr.
      wa_tax-krech = '%'.
    WHEN 'B'.             "Fixed amount
      MOVE : "wa_konv-kbetr TO wa_tax-kbetr,
**             wa_konv-kwert TO wa_tax-kwert.
            wa_prcd_elements-kbetr TO wa_tax-kbetr.
    WHEN 'C'.             "Quantity
**      wa_konv-kbetr = wa_konv-kbetr / wa_konv-kpein.
      wa_prcd_elements-kbetr = wa_prcd_elements-kbetr / wa_prcd_elements-kpein.
      v_menge = wa_ekpo-menge.
**      IF wa_konv-kmein NE wa_ekpo-meins.
      IF wa_prcd_elements-kmein NE wa_ekpo-meins.
        CALL FUNCTION 'MD_CONVERT_MATERIAL_UNIT'
          EXPORTING
            i_matnr              = wa_ekpo-matnr
            i_in_me              = wa_ekpo-meins
            i_out_me             = wa_prcd_elements-kmein "wa_konv-kmein
            i_menge              = v_menge
          IMPORTING
            e_menge              = v_menge
          EXCEPTIONS
            error_in_application = 1
            error                = 2
            OTHERS               = 3.
        IF sy-subrc <> 0.
        ENDIF.

*        wa_konv-kbetr = wa_konv-kbetr * v_menge.
**        MOVE : wa_konv-kbetr TO wa_tax-kbetr.
        MOVE : wa_prcd_elements-kbetr TO wa_tax-kbetr.
        CONDENSE wa_tax-kbetr.
        CONCATENATE 'Per 1'  wa_ekpo-meins INTO wa_tax-krech SEPARATED BY space.
      ELSE.
**        MOVE : wa_konv-kbetr TO wa_tax-kbetr.
        MOVE : wa_prcd_elements-kbetr TO wa_tax-kbetr.
        CONDENSE wa_tax-kbetr.
        CONCATENATE 'Per 1'  wa_ekpo-meins INTO wa_tax-krech SEPARATED BY space.
        CONDENSE wa_tax-krech.
      ENDIF.
  ENDCASE.

ENDFORM.                    " BUILD_TAX_PF
*&---------------------------------------------------------------------*
*&      Form  BUILD_TAX_ZO20
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM build_tax_zo20 .

  CLEAR : v_menge.

**  MOVE: wa_konv-kwert TO wa_tax-kwert,    "" comment on 09.02.2014
**        wa_konv-waers TO wa_tax-waers.
  MOVE: wa_prcd_elements-kwert TO wa_tax-kwert,    "" comment on 09.02.2014
        wa_prcd_elements-waers TO wa_tax-waers.
*        wa_konv-kbetr TO wa_tax-kbetr. "" adding

*  MOVE :  wa_konv-kschl TO wa_tax-kschl,
*          wa_konv-kwert TO wa_tax-kwert,
*          wa_konv-waers TO wa_tax-waers.
*
**  CASE wa_konv-krech.
  CASE wa_prcd_elements-krech.
    WHEN 'A'.              "Percentage
*      IF WA_KONV-KSCHL NE 'SKTO'.
**      wa_konv-kbetr = wa_konv-kbetr / 10.
      wa_prcd_elements-kbetr = wa_prcd_elements-kbetr . "/ 10.
*      ENDIF.
**      MOVE : wa_konv-kbetr TO wa_tax-kbetr.
      MOVE : wa_prcd_elements-kbetr TO wa_tax-kbetr.
      CONDENSE wa_tax-kbetr.
      wa_tax-krech = '%'.
    WHEN 'B'.             "Fixed amount
      MOVE : "wa_konv-kbetr TO wa_tax-kbetr,
**             wa_konv-kwert TO wa_tax-kwert.
              wa_prcd_elements-kwert TO wa_tax-kwert.
    WHEN 'C'.             "Quantity
**      wa_konv-kbetr = wa_konv-kbetr / wa_konv-kpein.
      wa_prcd_elements-kbetr = wa_prcd_elements-kbetr / wa_prcd_elements-kpein.
      v_menge = wa_ekpo-menge.
**      IF wa_konv-kmein NE wa_ekpo-meins.
      IF wa_prcd_elements-kmein NE wa_ekpo-meins.
        CALL FUNCTION 'MD_CONVERT_MATERIAL_UNIT'
          EXPORTING
            i_matnr              = wa_ekpo-matnr
            i_in_me              = wa_ekpo-meins
            i_out_me             = wa_prcd_elements-kmein "wa_konv-kmein
            i_menge              = v_menge
          IMPORTING
            e_menge              = v_menge
          EXCEPTIONS
            error_in_application = 1
            error                = 2
            OTHERS               = 3.
        IF sy-subrc <> 0.
        ENDIF.

*        wa_konv-kbetr = wa_konv-kbetr * v_menge.
**        MOVE : wa_konv-kbetr TO wa_tax-kbetr.
        MOVE : wa_prcd_elements-kbetr TO wa_tax-kbetr.
        CONDENSE wa_tax-kbetr.
        CONCATENATE 'Per 1'  wa_ekpo-meins INTO wa_tax-krech SEPARATED BY space.
      ELSE.
**        MOVE : wa_konv-kbetr TO wa_tax-kbetr.
        MOVE : wa_prcd_elements-kbetr TO wa_tax-kbetr.
        CONDENSE wa_tax-kbetr.
        CONCATENATE 'Per 1'  wa_ekpo-meins INTO wa_tax-krech SEPARATED BY space.
        CONDENSE wa_tax-krech.
      ENDIF.
  ENDCASE.

ENDFORM.                    " BUILD_TAX_ZO20
