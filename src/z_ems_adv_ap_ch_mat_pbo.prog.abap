*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_AP_CH_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3000 OUTPUT.
  SET PF-STATUS 'Z_EMS_ADV_AP_CH'.
  SET TITLEBAR 'Z_EMS_ADV_AP_CH'.
  IF v_flag = 0.
    SET PF-STATUS 'Z_EMS_ADV_AP_CH' EXCLUDING 'PLANT'.
  ENDIF.      "if v_flag = 0
  DESCRIBE TABLE i_advi LINES advitab-lines.
  IF advitab-lines > c_0.
    IF wa_advh-zwithn = c_space.
      ADD c_1 TO advitab-lines.
    ENDIF.
  ENDIF.

  IF advitab-lines = c_0.
    IF v_flag = c_0.
      SUBTRACT c_1 FROM advitab-lines.
    ENDIF.  "if v_flag = c_0
  ENDIF.    "IF advitab-lines = c_0

  LOOP AT SCREEN.
    IF v_flag = 1.
      IF screen-group1 = 'GP'.
        screen-input = '1'.
        MODIFY SCREEN.
      ENDIF.

*--if with norms than material code field is deactivated
*--else it is activated for input
      IF screen-name = 'WA_ADVH-MATNR'.
        IF wa_advh-zwithn = c_space.
          screen-input = c_one.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.

*--if with out norms than the sion field is deactivated to
*--restrict the users from entering the sion number
      IF screen-name = 'WA_ADVH-ZSION'.
        IF wa_advh-zwithn EQ c_space.
          screen-input = c_zero.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.

*--Once the application number is entered,than the field is deactivated
*--to avoid changes to application number
      IF screen-name = 'WA_ADVH-ZAPNO'.
        screen-input = '0'.
        MODIFY SCREEN.
      ENDIF.

      IF screen-name = 'WA_ADVH-MATGRP'.
        IF wa_advh-zwithn EQ 'X'.
          screen-input = c_zero.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.

*--If Mateiral Group Or SION Number not equal to Initial
    IF wa_advh-zsion NE space OR wa_advh-matgrp NE space.
*--Making Export Quantity Field as Mandatory
      IF screen-name = 'WA_ADVH-FKIMG'.
        screen-required = '1'.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
*--If Export Quantity is not Initial
    IF NOT wa_advh-fkimg IS INITIAL.
*--Making Unit Of Measure Field as Mandatory
      IF screen-name = 'WA_ADVH-ZMEINS'.
        screen-required = '1'.
        MODIFY SCREEN.
      ENDIF.
*--Making Rate/UOM in USD Field as Mandatory
      IF screen-name = 'WA_ADVH-ZRATE'.
        screen-required = '1'.
        MODIFY SCREEN.
      ENDIF.
*--Making Exchange Rate Field as Mandatory
      IF screen-name = 'WA_ADVH-ZERATE'.
        screen-required = '1'.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
*--If Exchange Rate Not equal to Empty Then
*--Making Port Field as Mandatory
    IF NOT wa_advh-zerate IS INITIAL.
      IF screen-name = 'WA_ADVH-ZPORT'.
        screen-required = '1'.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
    ENDIF.
  ENDLOOP.
ENDMODULE.                 " STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  set_cursor  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE set_cursor OUTPUT.
*--cursor is set to the last field that has been entered before
*--Any PAI action
  IF NOT tc_cursor-field IS INITIAL.
    SET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line.
  ENDIF.

ENDMODULE.                 " set_cursor  OUTPUT

*&---------------------------------------------------------------------*
*&      Module  change_tab_attributes  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE change_tab_attributes OUTPUT.
*--If the licence is with norms than the material grp
*--field is disabled for input
  LOOP AT SCREEN.
    IF screen-name = 'WA_ADVI-MATGRP'.
      IF wa_advh-zwithn = c_x.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.

*--If Utilined EQ 'X' Them UOM is Mandatory
    IF WA_ADVI-ZUTIL EQ 'X'.
      IF screen-name = 'WA_ADVI-ZMEINS'.
        screen-required = '1'.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
*--If Utilined EQ 'X' and UOM is not Initial
*--Then Rate/UOM in USD is mandatory
    IF WA_ADVI-ZUTIL EQ 'X' AND WA_ADVI-ZMEINS NE SPACE.
      IF screen-name = 'WA_ADVI-ZRATE'.
        screen-required = '1'.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
  ENDLOOP.

ENDMODULE.                 " change_tab_attributes  OUTPUT
