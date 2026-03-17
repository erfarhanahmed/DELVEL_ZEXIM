*&---------------------------------------------------------------------*
*& Report  Z_PP_PRODUCTION_PLANNING
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*
REPORT  z_pp_production_planning.
************************************************************************
*                       TABLES USED                                    *
************************************************************************
TABLES : mast,mbew,mard.

************************************************************************
*                       Global Types                                   *
************************************************************************

TYPE-POOLS : slis.

************************************************************************
*                       TYPE DECLARATIONS                              *
************************************************************************

TYPES : BEGIN OF ty_mast,
         matnr TYPE mast-matnr,
         werks TYPE mast-werks,
         stlan TYPE mast-stlan,
         stlnr TYPE mast-stlnr,
         stlal TYPE mast-stlal,
        END OF ty_mast,

        BEGIN OF ty_mard,
          matnr  TYPE mard-matnr,
          werks  TYPE mard-werks,
          labst  TYPE mard-labst,
       END OF ty_mard,

       BEGIN OF ty_mbew,
         matnr TYPE mbew-matnr,
         bwkey TYPE mbew-bwkey,
         bwtar TYPE mbew-bwtar,
         lbkum TYPE mbew-lbkum,
         salk3 TYPE mbew-salk3,
         verpr type mbew-verpr,
       END OF ty_mbew,

        BEGIN OF t_final,
          matnr TYPE mast-matnr,
*          lbkum TYPE mbew-lbkum,
*          MENGE  TYPE csxgen-MENGE,
          mngko  type csxgen-Mngko,
          meins type csxgen-meins,
          mnglg TYPE csxgen-mnglg,
          labst TYPE mard-labst,
          meins1 type csxgen-meins,
          bal   TYPE stpo-menge,
          prqty TYPE stpo-menge,
          salk3 TYPE mbew-salk3,
          waers type t001-waers,
          maktx type makt-maktx,
        END OF t_final.

************************************************************************
*                       Internal Tables                                *
************************************************************************
DATA : it_mast  TYPE TABLE OF ty_mast,
       it_mard  TYPE TABLE OF ty_mard,
       it_mard1 TYPE TABLE OF ty_mard,
       it_mard2 TYPE TABLE OF ty_mard,
       it_mbew  TYPE TABLE OF ty_mbew,
       it_mbew1  TYPE TABLE OF ty_mbew,
       i_final  TYPE TABLE OF t_final.


DATA  :it_stbp     TYPE TABLE OF csxgen,
       it_stbp1    type table of csxgen,
       it_stbd     TYPE TABLE OF csxdoc,
       i_stbp      TYPE TABLE OF csxgen,
       it_stbe     TYPE TABLE OF csxequi,
       it_stbk     TYPE TABLE OF csxkla,
       it_stbm     TYPE TABLE OF csxmat,
       it_stbt     TYPE TABLE OF csxtpl,
       it_stb      TYPE TABLE OF stpox,
       bal         TYPE stpo-menge.

************************************************************************
*      WORK ARES DECLARATIONS                                          *
************************************************************************
DATA : wa_mast  TYPE ty_mast,
       wa_mard  TYPE ty_mard,
       wa_mard1 TYPE ty_mard,
       wa_mbew  TYPE ty_mbew,
       wa_mbew1  TYPE ty_mbew,
       wa_stb   TYPE stpox,
       wa_stbp  TYPE csxgen,
       wa_stbp1 type csxgen,
       w_stbp   TYPE csxgen,
       wa_final TYPE t_final.

*----------------------------------------------------------------------*
*DECLARATION OF INTERNAL TABLES USED FOR ALV DISPLAY.                  *
*----------------------------------------------------------------------*
DATA: i_fcat    TYPE slis_t_fieldcat_alv,
       w_layout TYPE slis_layout_alv,
       w_fcat   TYPE slis_fieldcat_alv.

************************************************************************
*                    SELECTION-SCREEN                                  *
************************************************************************
SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE tit.
PARAMETERS : p_werks TYPE marc-werks OBLIGATORY,
             p_matnr TYPE mast-matnr OBLIGATORY,
             p_qty   TYPE mbew-lbkum OBLIGATORY,
             p_date  TYPE sy-datum OBLIGATORY DEFAULT sy-datum.
SELECTION-SCREEN END OF BLOCK blk.

************************************************************************
*                   LOAD-OF-PROGRAM                                    *
************************************************************************
START-OF-SELECTION.
  PERFORM get_data.
  PERFORM process_data.
  PERFORM build_field_catalog.
  PERFORM layout.
  PERFORM display_data.
*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_data .
*  break pmg-bp.
  SELECT  matnr
          werks
          stlan
          stlnr
          stlal
          FROM mast
          INTO TABLE it_mast
          WHERE matnr = p_matnr AND
                werks = p_werks.

  CALL FUNCTION 'CS_BOM_EXPLOSION'
    EXPORTING
      capid = 'PI01'
      datuv = p_date
      emeng = p_qty
      mehrs = 'X'
      mtnrv = p_matnr
      werks = p_werks
    TABLES
      stbd  = it_stbd
      stbe  = it_stbe
      stbk  = it_stbk
      stbm  = it_stbm
      stbp  = it_stbp
      stbt  = it_stbt.

  SORT it_stbp BY objnr.

 delete it_stbp where objnr+10(2) eq '12'.
 delete it_stbp where objnr+10(2) eq '13'.
 delete it_stbp where objnr+10(2) eq '14'.
* DELETE it_stbp WHERE ALTST EQ 'X'.
 delete it_stbp where mngko lt '0'.

  IF NOT it_stbp[] IS INITIAL.
*    SELECT matnr
*           werks
*           labst
*           FROM mard
*           INTO TABLE it_mard
*           FOR ALL ENTRIES IN it_stbp
*           WHERE matnr  = it_stbp-objnr+0(18)
*           AND   werks  = p_werks.
    SELECT matnr
           werks
           labst
           FROM mard
           INTO TABLE it_mard
           FOR ALL ENTRIES IN it_stbp
           WHERE matnr  = it_stbp-objnr+0(40)
           AND   werks  = p_werks.

    LOOP AT it_stbp INTO wa_stbp.
      DATA(lv_temp) = wa_stbp-objnr+0(40).
    ENDLOOP.

    DELETE it_mard[] WHERE labst IS INITIAL.
  ENDIF.

  LOOP AT it_mard INTO wa_mard.
    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
      EXPORTING
        input         = WA_MARD-MATNR
     IMPORTING
       OUTPUT        = WA_MARD-MATNR
              .

    COLLECT wa_mard INTO it_mard1.
    CLEAR wa_mard.
  ENDLOOP.

  refresh it_mard2[].
  loop at it_mard1 into wa_mard.
  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input         = wa_mard-matnr
   IMPORTING
     OUTPUT        = wa_mard-matnr
            .
    append wa_mard to it_mard2.
    clear:wa_mard.
  endloop.


  LOOP AT it_stbp INTO wa_stbp.
    IF wa_stbp-xtlnr IS INITIAL.
      MOVE : wa_stbp-objnr     TO w_stbp-objnr,
*             wa_stbp-mnglg     TO w_stbp-mnglg,
             wa_stbp-mngko     TO w_stbp-mngko,
*  wa_stbp-mENGE     TO w_stbp-mENGE,
  WA_STBP-MEINS     TO W_STBP-MEINS.

      COLLECT w_stbp INTO i_stbp.
    ENDIF.
    CLEAR : wa_stbp,
            w_stbp.
  ENDLOOP.

  IF NOT it_mard1[] IS INITIAL.
    SELECT matnr
           bwkey
           bwtar
           lbkum
           salk3
           verpr
           FROM mbew
           INTO TABLE it_mbew
           FOR ALL ENTRIES IN it_mard2
           WHERE matnr = it_mard2-matnr  AND
                 bwkey = p_werks.
  ENDIF.

  loop at it_mbew into wa_mbew.
    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
      EXPORTING
        input         = wa_mbew-matnr
     IMPORTING
       OUTPUT        = wa_mbew-matnr
              .
     append wa_mbew to it_mbew1.
     clear:wa_mbew.
  endloop.

  refresh : it_mbew[].
  it_mbew[] = it_mbew1[].

ENDFORM.                    " GET_DATA
*&---------------------------------------------------------------------*
*&      Form  PROCESS_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM process_data .

  LOOP AT i_stbp INTO w_stbp.

    MOVE : w_stbp-objnr+0(18)  TO wa_final-matnr,
*           w_stbp-mnglg        TO wa_final-mnglg,
 w_stbp-mngko        TO wa_final-mngko,
*          w_stbp-menge       TO wa_final-menge,
          w_stbp-meins       to wa_final-meins.


     select single maktx from makt into wa_final-maktx where
                                             matnr eq wa_final-matnr
                                           and spras eq 'EN'.


    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
      EXPORTING
        input         = wa_final-matnr
     IMPORTING
       OUTPUT        = wa_final-matnr
              .



    CLEAR : wa_mard1.
    READ TABLE it_mard1 INTO wa_mard1
                        WITH KEY matnr = wa_final-matnr.
    IF sy-subrc IS INITIAL.
      MOVE : wa_mard1-labst TO wa_final-labst.
      if wa_mard1-labst is INITIAL.
        move space      to wa_final-meins1.
       else.
      move w_stbp-meins       to wa_final-meins1.
      endif.
      CLEAR : wa_mbew.
      READ TABLE it_mbew INTO wa_mbew WITH KEY matnr = wa_mard1-matnr.
      IF sy-subrc = 0.
*        MOVE : "wa_mbew-lbkum TO wa_final-lbkum,
*               wa_mbew-salk3 TO wa_final-salk3.

       wa_final-salk3 =  wa_mard1-labst * wa_mbew-verpr.
       if wa_final-salk3 is INITIAL.
        wa_final-waers = space.
       else.
        wa_final-waers = 'INR'.
       endif.
      ENDIF.
    ENDIF.
*    wa_final-bal =  wa_final-mnglg - wa_final-labst. "- p_qty.
     wa_final-bal =  wa_final-mngko - wa_final-labst. "- p_qty.
    IF wa_final-bal LT 0.
      CLEAR : wa_final-bal.
    ENDIF.

    wa_final-prqty = wa_final-bal.
    APPEND wa_final TO i_final.
    CLEAR : wa_final,
            w_stbp,
            wa_mbew.
  ENDLOOP.
* delete i_final where mnglg lt 0.
ENDFORM.                    " PROCESS_DATA
*&---------------------------------------------------------------------*
*&      Form  BUILD_FIELD_CATALOG
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM build_field_catalog .

  w_fcat-fieldname = 'MATNR'.
  w_fcat-seltext_s = text-001.
  w_fcat-seltext_m = text-001.
  w_fcat-seltext_l = text-001.
  w_fcat-outputlen = 18.
  APPEND w_fcat TO i_fcat.
  CLEAR w_fcat.

   w_fcat-fieldname = 'MAKTX'.
  w_fcat-seltext_s = text-009.
  w_fcat-seltext_m = text-009.
  w_fcat-seltext_l = text-009.
  w_fcat-outputlen = 50.
  APPEND w_fcat TO i_fcat.
  CLEAR w_fcat.

  w_fcat-fieldname = 'MNGKO'.
  w_fcat-seltext_s = text-002.
  w_fcat-seltext_m = text-002.
  w_fcat-seltext_l = text-002.
  w_fcat-outputlen = 30.
  APPEND w_fcat TO i_fcat.
  CLEAR w_fcat.

   w_fcat-fieldname = 'MEINS'.
  w_fcat-seltext_s = text-007.
  w_fcat-seltext_m = text-007.
  w_fcat-seltext_l = text-007.
  w_fcat-outputlen = 5.
  APPEND w_fcat TO i_fcat.
  CLEAR w_fcat.

  w_fcat-fieldname = 'LABST'.
  w_fcat-seltext_s = text-003.
  w_fcat-seltext_m = text-003.
  w_fcat-seltext_l = text-003.
  w_fcat-outputlen = 30.
  APPEND w_fcat TO i_fcat.
  CLEAR w_fcat.

     w_fcat-fieldname = 'MEINS1'.
  w_fcat-seltext_s = text-007.
  w_fcat-seltext_m = text-007.
  w_fcat-seltext_l = text-007.
  w_fcat-outputlen = 5.
  APPEND w_fcat TO i_fcat.
  CLEAR w_fcat.

  w_fcat-fieldname = 'BAL'.
  w_fcat-seltext_s = text-004.
  w_fcat-seltext_m = text-004.
  w_fcat-seltext_l = text-004.
  w_fcat-outputlen = 30.
  APPEND w_fcat TO i_fcat.
  CLEAR w_fcat.


*       w_fcat-fieldname = 'MEINS'.
*  w_fcat-seltext_s = text-007.
*  w_fcat-seltext_m = text-007.
*  w_fcat-seltext_l = text-007.
*  w_fcat-outputlen = 5.
*  APPEND w_fcat TO i_fcat.
*  CLEAR w_fcat.

  w_fcat-fieldname = 'PRQTY'.
  w_fcat-seltext_s = text-005.
  w_fcat-seltext_m = text-005.
  w_fcat-seltext_l = text-005.
  w_fcat-outputlen = 30.
  APPEND w_fcat TO i_fcat.
  CLEAR w_fcat.

*       w_fcat-fieldname = 'MEINS'.
*  w_fcat-seltext_s = text-007.
*  w_fcat-seltext_m = text-007.
*  w_fcat-seltext_l = text-007.
*  w_fcat-outputlen = 5.
*  APPEND w_fcat TO i_fcat.
*  CLEAR w_fcat.

  w_fcat-fieldname = 'SALK3'.
  w_fcat-seltext_s = text-006.
  w_fcat-seltext_m = text-006.
  w_fcat-seltext_l = text-006.
  w_fcat-outputlen = 15.
  APPEND w_fcat TO i_fcat.
  CLEAR w_fcat.

    w_fcat-fieldname = 'WAERS'.
  w_fcat-seltext_s = text-008.
  w_fcat-seltext_m = text-008.
  w_fcat-seltext_l = text-008.
  w_fcat-outputlen = 04.
  APPEND w_fcat TO i_fcat.
  CLEAR w_fcat.

ENDFORM.                    " BUILD_FIELD_CATALOG
*&---------------------------------------------------------------------*
*&      Form  LAYOUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM layout .
  w_layout-colwidth_optimize = 'X'.
ENDFORM.                    "layout
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM display_data .
  IF i_final[] IS NOT INITIAL.
    CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
      EXPORTING
        i_callback_program     = sy-repid
        i_callback_top_of_page = 'TOP_OF_PAGE'
        is_layout              = w_layout
        it_fieldcat            = i_fcat
        i_save                 = 'X'
      TABLES
        t_outtab               = i_final[]
      EXCEPTIONS
        program_error          = 1
        OTHERS                 = 2.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.
  ENDIF.
ENDFORM.                    " DISPLAY_DATA
" LAYOUT
*&---------------------------------------------------------------------*
*&      Form  top_of_page
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM top_of_page.

  DATA: lw_header TYPE slis_listheader,
        lt_header TYPE slis_t_listheader,
        lv_date TYPE char10,
        lv_char TYPE char18,
        lv_string type string.

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
    EXPORTING
      input         = p_matnr
   IMPORTING
     OUTPUT        = p_matnr
            .

   CONCATENATE 'Production Planning Report For Material' '--' p_matnr  into lv_string .
  lw_header-typ  = 'H'.
  lw_header-info = lv_string .
  APPEND lw_header TO lt_header.

  CLEAR lw_header.

  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = lt_header.
ENDFORM.                    "top_of_page
