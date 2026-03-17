*----------------------------------------------------------------------*
***INCLUDE Z_EMS_DFRC_AP_CT_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3000 OUTPUT.
  SET PF-STATUS 'Z3000'.
  SET TITLEBAR 'Z3000'.

  DESCRIBE TABLE i_dfaphi LINES zextab-lines.
  DESCRIBE TABLE i_dfapi  LINES zimtab-lines.
  LOOP AT SCREEN.
    IF v_flag = c_1.
      IF screen-group1 = 'GP'.
        screen-input = c_one.
        MODIFY SCREEN.
      ENDIF.

      IF screen-name = 'ZDFAPH-ZFLNO' OR
          screen-name = 'ZDFAPH-ZFLDT'.
        screen-required = c_one.
        MODIFY SCREEN.
      ENDIF.

      IF SCREEN-NAME = 'ZDFAPH-ZAPNO'.
        SCREEN-INPUT = C_ZERO.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
  ENDLOOP.

ENDMODULE.                 " STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  SET_CURSOR  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE set_cursor OUTPUT.

  IF NOT tc_cursor-field IS INITIAL.
    SET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line.
  ENDIF.

ENDMODULE.                 " SET_CURSOR  OUTPUT
