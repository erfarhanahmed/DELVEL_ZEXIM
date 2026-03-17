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


  LOOP AT SCREEN.
    IF v_flag = 1.
*--Once the application number is entered,than the field is deactivated
*--to avoid changes to application number
      IF screen-name = 'WA_ADVH-ZAPNO'.
        screen-input = '0'.
        MODIFY SCREEN.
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
