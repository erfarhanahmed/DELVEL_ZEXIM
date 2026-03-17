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
    IF v_flag = c_1.
        IF screen-name = 'ZDEPBRVH-ZALNO'.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.
* added by Ramesh on 5/1/05 initial status of V_TRAN is changed to
* Invisible
      IF screen-name = 'V_TRAN' and
         ZDEPBRVH-ZALNO IS NOT INITIAL.
        screen-invisible = 0.
        MODIFY SCREEN.
      ENDIF.
* end of addition -
    ENDIF.

  ENDLOOP.
  IF zdepbrvh-ztrans = 'X'.
    MOVE 'Transferable' TO v_tran.
  ELSE.
    MOVE 'Not Transferable' TO v_tran.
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
