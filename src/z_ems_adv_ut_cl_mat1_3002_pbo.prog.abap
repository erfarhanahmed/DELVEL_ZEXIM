*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_3002_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0110_3002  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0110_3002 OUTPUT.
*  SET PF-STATUS 'xxxxxxxx'.
*  SET TITLEBAR 'xxx'.
*LOOP AT SCREEN.
*  IF V_FLAG = C_1.
*  IF SCREEN-GROUP1 = 'GP'.
*    SCREEN-INPUT = C_ONE.
*    MODIFY SCREEN.
*  ENDIF.      "IF SCREEN-GROUP1 = 'GP'
*  ENDIF.    "IF V_FLAG = C_1.
*ENDLOOP.
ENDMODULE.                 " STATUS_0110_3002  OUTPUT
