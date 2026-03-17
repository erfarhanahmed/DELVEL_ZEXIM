*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_DFRC_RV_CH                                  *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE Z_EMS_DFRC_RV_CH_TOP.
INCLUDE Z_EMS_DFRC_RV_CH_PBO.
INCLUDE Z_EMS_DFRC_RV_CH_PAI.

*&---------------------------------------------------------------------*
*--load of program event
*&---------------------------------------------------------------------*
LOAD-OF-PROGRAM.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.
  GET PARAMETER ID 'COMP' FIELD v_bukrs.
