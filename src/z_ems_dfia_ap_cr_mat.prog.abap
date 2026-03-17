*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_ADV_AP_CR                                   *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE Z_EMS_DFIA_AP_CR_MAT_TOP.
*INCLUDE Z_EMS_ADV_AP_CR_MAT_TOP.

INCLUDE Z_EMS_DFIA_AP_CR_MAT_PBO.
*INCLUDE Z_EMS_ADV_AP_CR_MAT_PBO.

INCLUDE Z_EMS_DFIA_AP_CR_MAT_PAI.
*INCLUDE Z_EMS_ADV_AP_CR_MAT_PAI.

INCLUDE ZPLANT_MAT_PBO_DFIA.
*INCLUDE ZPLANT_MAT_PBO.

INCLUDE ZPLANT__MAT_PAI_DFIA.
*INCLUDE ZPLANT__MAT_PAI.

INCLUDE Z_EMS_DFIA_AP_CR_MAT_POV.
*INCLUDE Z_EMS_ADV_AP_CR_MAT_POV.



*--load of program event--*
LOAD-OF-PROGRAM.
  CLEAR v_bukrs.

  GET PARAMETER ID 'COMP' FIELD v_bukrs.

*{   INSERT         O24K900354                                        1

*INCLUDE ZPLANT_MAT_PBO.
*}   INSERT

*{   INSERT         O24K900354                                        2

*INCLUDE ZPLANT__MAT_PAI.
*}   INSERT
