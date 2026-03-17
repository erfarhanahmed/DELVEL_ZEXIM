*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_ADV_RV_CR                                   *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE Z_EMS_DFIA_REVAL_CH_TOP.
*INCLUDE Z_EMS_ADV_REVAL_CH_TOP.
*INCLUDE Z_EMS_ADV_REVAL_CR_TOP.
*INCLUDE Z_EMS_ADV_RV_CR_MAT_TOP.

INCLUDE Z_EMS_DFIA_REVAL_CH_PBO.
*INCLUDE Z_EMS_ADV_REVAL_CH_PBO.
*INCLUDE Z_EMS_ADV_REVAL_CR_PBO.
*INCLUDE Z_EMS_ADV_RV_CR_MAT_PBO.

INCLUDE Z_EMS_DFIA_REVAL_CH_PAI.
*INCLUDE Z_EMS_ADV_REVAL_CH_PAI.
*INCLUDE Z_EMS_ADV_REVAL_CR_PAI.
*INCLUDE Z_EMS_ADV_RV_CR_MAT_PAI.

INCLUDE Z_EMS_DFIA_REVAL_CH_POV.
*INCLUDE Z_EMS_ADV_REVAL_CH_POV.
*INCLUDE Z_EMS_ADV_REVAL_CR_POV.
*INCLUDE Z_EMS_ADV_RV_CR_MAT_POV.

*--load of program event--*
LOAD-OF-PROGRAM.
  CLEAR v_bukrs.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.

  GET PARAMETER ID 'COMP' FIELD v_bukrs.

*&---------------------------------------------------------------------*
*&      Module  STATUS_1000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module STATUS_1000 output.
SET PF-STATUS 'ZDFIARC'.
SET TITLEBAR 'Z_EMS_DFIA_RV_CR'.
endmodule.                 " STATUS_1000  OUTPUT

*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_1000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module USER_COMMAND_1000 input.
OK_CODE = SY-UCOMM.

CASE SY-UCOMM.

WHEN 'ENTER'.
  CLEAR OK_CODE.
  clear wa_advri.
      CLEAR WA_ADVRH.
      refresh i_advri.
      CLEAR WA_ADLR.
      CLEAR WA_ADLR1.
      CLEAR V_REV2.
      CLEAR V_ZDESC.
      CLEAR V_ITEM.
      CLEAR V_ITEM1.
      CLEAR v_znomo.
      CLEAR v_znomo1.
  CALL SCREEN 3000.

WHEN 'BACK'.
CLEAR ok_code.
LEAVE TO SCREEN 0.
ENDCASE.
endmodule.                 " USER_COMMAND_1000  INPUT
