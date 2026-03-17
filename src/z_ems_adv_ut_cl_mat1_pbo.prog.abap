*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3000 OUTPUT.
  SET PF-STATUS 'Z_EMS_ADV_UT_CR_MAT1'.
  SET TITLEBAR 'Z_EMS_ADV_UT_CR_MAT1'.
  LOOP AT SCREEN.
    IF v_flag = c_1.
      IF screen-name = 'ZADVMUTH-VBELN'.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.      "IF SCREEN-NAME = 'ZADVMUTH-VBELN'
      IF screen-name = 'ZADVMUTH-EXCL'.
        screen-input = c_one.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'ZADVMUTH-CLDT'.
        screen-input = c_one.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.      "IF V_FLAG = C_1

*--if the licence type is other than ADVL than attach licence
*--tab is hidden
    IF zadvmuth-zlity NE 'ADVL'.
      IF screen-name = 'ZTABSTRIP_TAB6'.
        screen-invisible = c_one.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
    IF zadvmuth-zlity NE 'DBK'.
      IF screen-name = 'ZTABSTRIP_TAB7'.
        screen-invisible = c_one.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
  ENDLOOP.

ENDMODULE.                 " STATUS_3000  OUTPUT

*&SPWIZARD: OUTPUT MODULE FOR TS 'ZTABSTRIP'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: SETS ACTIVE TAB
MODULE ztabstrip_active_tab_set OUTPUT.
  ztabstrip-activetab = g_ztabstrip-pressed_tab.
  CASE g_ztabstrip-pressed_tab.
    WHEN c_ztabstrip-tab1.
      g_ztabstrip-subscreen = '3001'.
    WHEN c_ztabstrip-tab2.
      g_ztabstrip-subscreen = '3002'.
    WHEN c_ztabstrip-tab3.
      g_ztabstrip-subscreen = '3003'.
    WHEN c_ztabstrip-tab4.
      g_ztabstrip-subscreen = '3004'.
    WHEN c_ztabstrip-tab5.
      g_ztabstrip-subscreen = '3005'.
    WHEN c_ztabstrip-tab6.
      g_ztabstrip-subscreen = '3006'.
    WHEN c_ztabstrip-tab7.
      g_ztabstrip-subscreen = '3011'.
    WHEN OTHERS.
*&SPWIZARD:      DO NOTHING
  ENDCASE.
ENDMODULE.                    "ZTABSTRIP_ACTIVE_TAB_SET OUTPUT
*&---------------------------------------------------------------------*
*&      Module  set_cursor  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE set_cursor OUTPUT.
  IF NOT tc_cursor-field IS INITIAL.
    SET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line.
  ENDIF.

ENDMODULE.                 " set_cursor  OUTPUT
