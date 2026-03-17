
*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_ADV_IM_CR_MAT                               *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE Z_EMS_ADV_IM_CH_MAT_TOP.

INCLUDE Z_EMS_ADV_IM_CH_MAT_PBO.

INCLUDE Z_EMS_ADV_IM_CH_MAT_PAI.

INCLUDE Z_EMS_ADV_IM_CH_MAT_POV.

INCLUDE Z_EMS_ADV_IM_CH_MAT_3001_PBO.

INCLUDE Z_EMS_ADV_IM_CH_MAT_3001_PAI.

INCLUDE Z_EMS_ADV_IM_CH_MAT_3002_PBO.

INCLUDE Z_EMS_ADV_IM_CH_MAT_3002_PAI.

INCLUDE Z_EMS_ADV_IM_CH_MAT_3003_PBO.

INCLUDE Z_EMS_ADV_IM_CH_MAT_3003_PAI.

INCLUDE Z_EMS_ADV_IM_CH_MAT_3003_POV.

INCLUDE Z_EMS_ADV_IM_CH_MAT_3004_PBO.

INCLUDE Z_EMS_ADV_IM_CH_MAT_3004_PAI.

*----------------------------------------------------------------------*
*--load of program event
*----------------------------------------------------------------------*

LOAD-OF-PROGRAM.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.
