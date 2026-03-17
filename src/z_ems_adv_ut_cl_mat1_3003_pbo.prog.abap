*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_3003_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0110_3003  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0110_3003 OUTPUT.
*  SET PF-STATUS 'xxxxxxxx'.
*  SET TITLEBAR 'xxx'.
*  LOOP AT SCREEN.
*    IF v_flag EQ c_1.
*      IF screen-group1 = 'GP'.
*        screen-input = c_one.
*        MODIFY SCREEN.
*      ENDIF.          "if screen-group1 = 'GP'
*    ENDIF.        "IF V_FLAG EQ C_1
*  ENDLOOP.
ENDMODULE.                 " STATUS_0110_3003  OUTPUT
