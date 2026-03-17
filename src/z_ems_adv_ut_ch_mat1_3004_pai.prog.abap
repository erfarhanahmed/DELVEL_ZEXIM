*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_3004_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0110  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0110 INPUT.

ENDMODULE.                 " USER_COMMAND_0110  INPUT

*&---------------------------------------------------------------------*
*&      Module  CHECK_TOTAL  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_total INPUT.
  DATA : total TYPE zadvmuth-netwr.
  CLEAR total.
  total = zadvmuth-zbinv + zadvmuth-zbinv2 +
          zadvmuth-zbinv3 + zadvmuth-zbinv4.
  IF total GT zadvmuth-netwr.
    MESSAGE 'Amount is Greater than Invoice Amount' TYPE 'E'.
  ENDIF.
ENDMODULE.                 " CHECK_TOTAL  INPUT

*&---------------------------------------------------------------------*
*&      Module  modify_attributes  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE modify_attributes INPUT.
  MODIFY i_brcdet FROM zsbrcdet INDEX tc_brc-current_line.
ENDMODULE.                 " modify_attributes  INPUT
