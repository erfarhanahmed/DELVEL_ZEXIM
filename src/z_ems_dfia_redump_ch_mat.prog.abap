*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_ADV_RV_CR                                   *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE Z_EMS_DFIA_REDUMP_CH_MAT_TOP.
*INCLUDE Z_EMS_ADV_REDUMP_CH_MAT_TOP.

INCLUDE Z_EMS_DFIA_REDUMP_CH_MAT_PBO.
*INCLUDE Z_EMS_ADV_REDUMP_CH_MAT_PBO.

INCLUDE Z_EMS_DFIA_REDUMP_CH_MAT_PAI.
*INCLUDE Z_EMS_ADV_REDUMP_CH_MAT_PAI.

INCLUDE Z_EMS_DFIA_REDUMP_CH_MAT_POV.
*INCLUDE Z_EMS_ADV_REDUMP_CH_MAT_POV.

*--load of program event--*
LOAD-OF-PROGRAM.
  CLEAR v_bukrs.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.

  GET PARAMETER ID 'COMP' FIELD v_bukrs.
