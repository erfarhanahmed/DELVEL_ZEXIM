*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_DEPB_PUR_DP                                 *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE Z_EMS_DEPB_PUR_DP_TOP   .    " global Data


INCLUDE Z_EMS_DEPB_PUR_DP_3000_PBO.

INCLUDE Z_EMS_DEPB_PUR_DP_3000_PAI.


*&---------------------------------------------------------------------*
*--load of program
*&---------------------------------------------------------------------*
LOAD-OF-PROGRAM.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.


GET PARAMETER ID 'COMP' FIELD v_bukrs.
