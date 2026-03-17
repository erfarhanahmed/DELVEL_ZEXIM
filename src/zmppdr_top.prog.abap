*&---------------------------------------------------------------------*
*& Include ZMPPDR_TOP                                        Module Pool      ZMPPPDR
*&
*&---------------------------------------------------------------------*

PROGRAM ZMPPPDR.
*---------------------------------------------------------------------*
* Types Declaration
*---------------------------------------------------------------------*
TYPES :  tt_ucomm  TYPE TABLE OF sy-ucomm,
         BEGIN OF ty_pdr,
           date_pdr type ztbpdr-date_pdr,
           end of ty_pdr.
*---------------------------------------------------------------------*
* CONSTANTS Declaration
*---------------------------------------------------------------------*
CONSTANTS : c_crmode TYPE char2  VALUE 'CR',
            c_chmode TYPE char2  VALUE 'CH',
            c_dsmode TYPE char2  VALUE 'DS',
            c_exmode TYPE char2  VALUE 'EX'.
data lv_mode type char2.

*---------------------------------------------------------------------*
* Internal Table Declaration
*--------------------------------------------------------------------*
DATA : it_fcode  TYPE   tt_ucomm,
       it_doc type TABLE OF ztbpdr,
       it_doco type TABLE OF ztbpdr,
       it_pdr type TABLE OF ty_pdr.
*---------------------------------------------------------------------*
* Work Area Declaration
*---------------------------------------------------------------------*
DATA : wa_fcode  TYPE   sy-ucomm,
       wa_doc type ztbpdr,
       wa_doco type ztbpdr,
       wa_pdr type ty_pdr.
************************************************************************
*               Data Declarations                                      *
************************************************************************
DATA : v_repid      TYPE  sy-repid VALUE 'Z_MPP_LCNLC',
       ok_code      TYPE sy-ucomm,
       v_dynnr      TYPE  sy-dynnr,
       lv_save_status    TYPE  n LENGTH 1,
       lv_date_pdr type ztbpdr-date_pdr..
