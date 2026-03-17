*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_ADV_AP_CH                                   *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE Z_EMS_DFIA_EN_CH_MAT_TOP.
*INCLUDE Z_EMS_ADV_EN_CH_MAT_TOP.
*INCLUDE Z_EMS_ADV_EN_CR_MAT_TOP.
*INCLUDE Z_EMS_ADV_AP_CH_MAT_TOP.


INCLUDE Z_EMS_DFIA_EN_CH_MAT_PBO.
*INCLUDE Z_EMS_ADV_EN_CH_MAT_PBO.
*INCLUDE Z_EMS_ADV_EN_CR_MAT_PBO.
*INCLUDE Z_EMS_ADV_AP_CH_MAT_PBO.

INCLUDE Z_EMS_DFIA_EN_CH_MAT_PAI.
*INCLUDE Z_EMS_ADV_EN_CH_MAT_PAI.
*INCLUDE Z_EMS_ADV_EN_CR_MAT_PAI.
*INCLUDE Z_EMS_ADV_AP_CH_MAT_PAI.

INCLUDE Z_EMS_DFIA_EN_CH_MAT_POV.
*INCLUDE Z_EMS_ADV_EN_CH_MAT_POV.
*INCLUDE Z_EMS_ADV_EN_CR_MAT_POV.
*INCLUDE Z_EMS_ADV_AP_CH_MAT_POV.
*--LOAD OF PROGRAM--*
LOAD-OF-PROGRAM.
   CLEAR v_bukrs.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.
  GET PARAMETER ID 'COMP' FIELD v_bukrs.

INCLUDE Z_EMS_DFIA_EN_CH_MAT_3001_PBO.
*INCLUDE Z_EMS_ADV_EN_CH_MAT_3001_PBO.
*INCLUDE Z_EMS_ADV_EN_CR_MAT_3001_PBO.
*INCLUDE Z_EMS_ADV_AP_CH_MAT_3001_PBO.

INCLUDE Z_EMS_DFIA_EN_CH_MAT_3001_PAI.
*INCLUDE Z_EMS_ADV_EN_CH_MAT_3001_PAI.
*INCLUDE Z_EMS_ADV_EN_CR_MAT_3001_PAI.
*INCLUDE Z_EMS_ADV_AP_CH_MAT_3001_PAI.

INCLUDE Z_EMS_DFIA_ENH_CH_MAT_1000_PBO.
*INCLUDE Z_EMS_ADV_ENH_CH_MAT_1000_PBO.
*INCLUDE Z_EMS_ADV_ENH_CR_MAT_1000_PBO.

INCLUDE Z_EMS_DFIA_ENH_CH_MAT_1000_PAI.
*INCLUDE Z_EMS_ADV_ENH_CH_MAT_1000_PAI.
*INCLUDE Z_EMS_ADV_ENH_CR_MAT_1000_PAI.
