*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_ADV_RV_CR                                   *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE Z_EMS_DFIA_RV_CR_MAT_TOP.
*INCLUDE Z_EMS_ADV_RV_CR_MAT_TOP.

INCLUDE Z_EMS_DFIA_RV_CR_MAT_PBO.
*INCLUDE Z_EMS_ADV_RV_CR_MAT_PBO.

INCLUDE Z_EMS_DFIA_RV_CR_MAT_PAI.
*INCLUDE Z_EMS_ADV_RV_CR_MAT_PAI.

INCLUDE Z_EMS_DFIA_RV_CR_MAT_POV.
*INCLUDE Z_EMS_ADV_RV_CR_MAT_POV.

*--load of program event--*
LOAD-OF-PROGRAM.
  CLEAR v_bukrs.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.

  GET PARAMETER ID 'COMP' FIELD v_bukrs.

  select bukrs
         werks
         name1
    from zplant
  into table i_temp
  where bukrs = v_bukrs.
