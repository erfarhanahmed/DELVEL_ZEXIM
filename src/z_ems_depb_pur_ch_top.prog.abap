*&---------------------------------------------------------------------*
*& Include Z_EMS_DEPB_PUR_CH_TOP                             Module poo*
*&                                                                     *
*&---------------------------------------------------------------------*

PROGRAM  Z_EMS_DEPB_PUR_CH  MESSAGE-ID ZEMS.

*&---------------------------------------------------------------------*
*--declaration of types
*&---------------------------------------------------------------------*

TYPES :  BEGIN OF t_alno,
            zalno    TYPE    zdepbrvh-zalno,
            zlsdt    TYPE    zdepbrvh-zlsdt,
            zexdat   TYPE    zdepbrvh-zexdat,
            zfobrv   TYPE    zdepbrvh-zfobrv,
          END OF t_alno.


*&---------------------------------------------------------------------*
*--declaration of internal tables
*&---------------------------------------------------------------------*
DATA :   i_alno       TYPE    TABLE OF t_alno.


*&---------------------------------------------------------------------*
*--declaration of work areas
*&---------------------------------------------------------------------*
DATA :  wa_alno       TYPE    t_alno.


*&---------------------------------------------------------------------*
*--declaration of work variables
*&---------------------------------------------------------------------*
DATA    :   v_repid      TYPE    sy-repid,
            v_dynum      TYPE    sy-dynnr,
            v_bukrs      TYPE    vbrk-bukrs,
            ok_code      TYPE    sy-ucomm,
            v_lsdt       TYPE    dats,
            v_flag       TYPE    i.

tables zdepbrvh.
