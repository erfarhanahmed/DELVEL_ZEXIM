*----------------------------------------------------------------------*
***INCLUDE Z_EMS_DEPB_AP_CT_3000_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3000 OUTPUT.
  SET PF-STATUS 'Z3000'.
  SET TITLEBAR 'Z3000'.

  DESCRIBE TABLE i_dbtab  LINES depbtab-lines.
  LOOP AT SCREEN.
    IF v_flag = c_one.
      IF screen-name = 'ZDEPBAPH-ZAPNO'.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
  ENDLOOP.

  MOVE 'CLEAR' TO wa_ucomm.
  APPEND wa_ucomm TO i_ucomm.
  IF v_flag = 0.
    SET PF-STATUS 'Z3000' EXCLUDING i_ucomm.
  ENDIF.

  IF zdepbaph-ztrans = 'X'.
    MOVE 'Transferable' TO v_tran.
  ELSE.
    MOVE 'Not Transferable' TO v_tran.
  ENDIF.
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
