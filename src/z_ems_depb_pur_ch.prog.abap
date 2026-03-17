*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_DEPB_PUR_CH                                 *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE Z_EMS_DEPB_PUR_CH_TOP                   .    " global Data


INCLUDE Z_EMS_DEPB_PUR_CH_3000_PBO.
INCLUDE Z_EMS_DEPB_PUR_CH_3000_PAI.
INCLUDE Z_EMS_DEPB_PUR_CH_3000_POV.


*&---------------------------------------------------------------------*
*--load of program
*&---------------------------------------------------------------------*
LOAD-OF-PROGRAM.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.


GET PARAMETER ID 'COMP' FIELD v_bukrs.
