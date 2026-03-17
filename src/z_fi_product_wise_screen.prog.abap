*----------------------------------------------------------------------*
***INCLUDE Z_FI_PRODUCT_WISE_SCREEN.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0100  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
  SET PF-STATUS 'STATUS_100'.
  SET TITLEBAR 'TITLE_100'.
ENDMODULE.                 " STATUS_0100  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
  CASE sy-ucomm.
    WHEN 'TAB1'.
      tabstrip-activetab = 'TAB1'.
    WHEN 'TAB2'.
      tabstrip-activetab = 'TAB2'.
    WHEN 'TAB3'.
      tabstrip-activetab = 'TAB3'.
    WHEN 'TAB4'.
      tabstrip-activetab = 'TAB4'.
    WHEN '&F03' OR '&F12' OR '&F15'.
      LEAVE PROGRAM.
  ENDCASE.
ENDMODULE.                 " USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*&      Module  ZTABSTRIP_ACTIVE_TAB_SET  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE ztabstrip_active_tab_set OUTPUT.
  tabstrip-activetab = wa_tabstrip-pressed_tab.
  CASE wa_tabstrip-pressed_tab.
    WHEN 'TAB1'.
      wa_tabstrip-subscreen = '0101'.
    WHEN 'TAB2'.
      wa_tabstrip-subscreen = '0102'.
    WHEN 'TAB3'.
      wa_tabstrip-subscreen = '0103'.
    WHEN 'TAB4'.
      wa_tabstrip-subscreen = '0104'.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.                 " ZTABSTRIP_ACTIVE_TAB_SET  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  ZTABSTRIP_ACTIVE_TAB_GET  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE ztabstrip_active_tab_get INPUT.
  CASE sy-ucomm.
    WHEN 'TAB1'.
      wa_tabstrip-pressed_tab = 'TAB1'.
    WHEN 'TAB2'.
      wa_tabstrip-pressed_tab = 'TAB2'.
    WHEN 'TAB3'.
      wa_tabstrip-pressed_tab = 'TAB3'.
    WHEN 'TAB4'.
      wa_tabstrip-pressed_tab = 'TAB4'.
    WHEN OTHERS.
*&SPWIZARD:      DO NOTHING
  ENDCASE.
ENDMODULE.                 " ZTABSTRIP_ACTIVE_TAB_GET  INPUT
