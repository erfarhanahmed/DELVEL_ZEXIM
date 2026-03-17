*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_DEPB_AP_CT                                  *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE Z_EMS_DEPB_SALE_TOP.
*INCLUDE Z_EMS_DEPB_RV_DP_TOP.
*INCLUDE Z_EMS_DEPB_RV_CH_TOP.
INCLUDE Z_EMS_DEPB_SALE_3000_PBO.
*INCLUDE Z_EMS_DEPB_RV_DP_3000_PBO.
*INCLUDE Z_EMS_DEPB_RV_CH_3000_PBO.
INCLUDE Z_EMS_DEPB_SALE_3000_PAI.
*INCLUDE Z_EMS_DEPB_RV_DP_3000_PAI.
*INCLUDE Z_EMS_DEPB_RV_CH_3000_PAI.
INCLUDE Z_EMS_DEPB_SALE_3000_POV.
*INCLUDE Z_EMS_DEPB_RV_DP_3000_POV.
*INCLUDE Z_EMS_DEPB_RV_CH_3000_POV.

*&---------------------------------------------------------------------*
*--load of program
*&---------------------------------------------------------------------*
LOAD-OF-PROGRAM.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.


GET PARAMETER ID 'COMP' FIELD v_bukrs.

*{   INSERT         O24K900354                                        1

*INCLUDE Z_EMS_DEPB_SALE_3000_PBO.
*}   INSERT

*{   INSERT         O24K900354                                        2

*INCLUDE Z_EMS_DEPB_SALE_3000_POV.
*}   INSERT
