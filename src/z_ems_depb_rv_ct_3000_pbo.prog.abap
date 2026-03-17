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

* added by Ramesh on 5/1/05 initial status of V_TRAN is changed to
* Invisible i.e set to 1
      IF screen-name = 'V_TRAN' and
         ZDEPBRVH-ZALNO IS NOT INITIAL.
        screen-invisible = 0.
        MODIFY SCREEN.
      ENDIF.
* end of addition -



      IF screen-group1 = 'GP'.
        screen-input = c_one.
        screen-required = c_one.
        MODIFY SCREEN.
      ENDIF.

      IF screen-name = 'ZDEPBRVH-ZFLNO'.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.

  ENDLOOP.
  IF zdepbrvh-ztrans = 'X'.
    MOVE 'Transferrable' TO v_tran.
  ELSE.
    MOVE 'Not Transferrable' TO v_tran.
  ENDIF.
*--setting pf status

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
*    LOOP AT SCREEN.
*      IF v_flag = c_1.
*        IF NOT zdbtab-vbeln IS INITIAL.
*          IF screen-name = 'ZDBTAB-VBELN'.
*            screen-input = c_0.
*            IF depbtab-current_line LE v_tlines.
*              MODIFY SCREEN.
*            ENDIF.
*          ENDIF.
*        ENDIF.
*      ENDIF.
*    ENDLOOP.
ENDMODULE.                 " update_tab_control  OUTPUT
