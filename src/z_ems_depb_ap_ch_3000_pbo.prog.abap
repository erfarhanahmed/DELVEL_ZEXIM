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
  IF depbtab-lines >  c_0.
    depbtab-lines = depbtab-lines + c_1.
  ELSE.
    depbtab-lines = depbtab-lines - c_1.
  ENDIF.
  LOOP AT SCREEN.
    IF v_flag = c_1.
      IF screen-group1 = 'GP'.
        screen-input = c_one.
        MODIFY SCREEN.
      ENDIF.

      IF screen-name = 'ZDEPBAPH-ZAPNO'.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.

  ENDLOOP.
*--setting pf status
  MOVE 'CUT' TO wa_ucomm.
  APPEND wa_ucomm TO i_ucomm.
  MOVE 'CLEAR' TO wa_ucomm.
  APPEND wa_ucomm TO i_ucomm.

  IF v_flag = 0.
    SET PF-STATUS 'Z3000' EXCLUDING i_ucomm.
  ENDIF.

  IF zdepbaph-ztrans = 'X'.
    MOVE 'Transferrable' TO v_tran.
  ELSE.
    MOVE 'Not Transferrable' TO v_tran.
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
*&---------------------------------------------------------------------*
*&      Module  update_tab_control  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_tab_control OUTPUT.
*--to change the attributes of table control
*--if the document exists in the database than
*--it is grayes
*----------to be done---------------*
    LOOP AT SCREEN.
      IF v_flag = c_1.
        IF NOT zdbtab-vbeln IS INITIAL.
          IF screen-name = 'ZDBTAB-VBELN'.
            screen-input = c_0.
            IF depbtab-current_line LE v_tlines.
              MODIFY SCREEN.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDLOOP.
ENDMODULE.                 " update_tab_control  OUTPUT
