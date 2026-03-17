*&---------------------------------------------------------------------*
*& Include Z_EMS_DEPB_PUR_DP_TOP                             Module poo*
*&                                                                     *
*&---------------------------------------------------------------------*

PROGRAM  Z_EMS_DEPB_PUR_DP  MESSAGE-ID ZEMS.

TYPES :  BEGIN OF t_alno,
            zalno    TYPE    zdepbrvh-zalno,
            zlsdt    TYPE    zdepbrvh-zlsdt,
            zexdat   TYPE    zdepbrvh-zexdat,
            zfobrv   TYPE    zdepbrvh-zfobrv,
          END OF t_alno.

data ok_code type sy-ucomm.
tables zdepbrvh.


Data:  i_alno       TYPE    TABLE OF t_alno,
       wa_alno      TYPE    t_alno.


data:  v_bukrs      TYPE    vbrk-bukrs,
       v_repid      TYPE    sy-repid,
       v_dynum      TYPE    sy-dynnr.
