*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_DFRC_AP_CT                                  *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE Z_EMS_DFRC_AP_DP_TOP.
*INCLUDE Z_EMS_DFRC_AP_CH_TOP.
INCLUDE Z_EMS_DFRC_AP_DP_PBO.
*INCLUDE Z_EMS_DFRC_AP_CH_PBO.
INCLUDE Z_EMS_DFRC_AP_DP_PAI.
*INCLUDE Z_EMS_DFRC_AP_CH_PAI.
INCLUDE Z_EMS_DFRC_AP_DP_POV.
*INCLUDE Z_EMS_DFRC_AP_CH_POV.


*&---------------------------------------------------------------------*
*--load of program event
*&---------------------------------------------------------------------*
LOAD-OF-PROGRAM.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.
  GET PARAMETER ID 'COMP' FIELD v_bukrs.
