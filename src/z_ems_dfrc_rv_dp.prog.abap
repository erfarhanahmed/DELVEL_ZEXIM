*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_DFRC_RV_DP                                  *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE Z_EMS_DFRC_RV_DP_TOP.
INCLUDE Z_EMS_DFRC_RV_DP_PBO.
INCLUDE Z_EMS_DFRC_RV_DP_PAI.

*&---------------------------------------------------------------------*
*--load of program event
*&---------------------------------------------------------------------*
LOAD-OF-PROGRAM.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.
  GET PARAMETER ID 'COMP' FIELD v_bukrs.
