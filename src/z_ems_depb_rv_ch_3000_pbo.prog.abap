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

* allow only authorized user to change Tranfer Status.
* wa_user-uname is set to YES or NO and checked accordingly
  IF v_flag = c_0.
    SELECT SINGLE usrid FROM zdepbadm
                      INTO wa_user-usrid
                      WHERE usrid = sy-uname.
    IF sy-subrc <> c_0.
      wa_user-uname = c_no.
    ELSE.
      wa_user-uname = c_yes.
    ENDIF.
  ENDIF.

  LOOP AT SCREEN.
    IF v_flag = c_1.


* Enable transferable field when it is NO ( i.e Equal to INITIAL )
* and only when user is authorized ( i.e wa_user-uname = YES )
      IF c_yes CO wa_user-uname.

        IF zdepbrvh-ztrans IS NOT INITIAL AND   "yes
         v_trans_sel = 0.                     " initial case

          IF screen-name = 'ZDEPBRVH-ZTRANS'.
            screen-input = 0.                "dont activate
            MODIFY SCREEN.
          ENDIF.
        ELSE.
          IF screen-name = 'ZDEPBRVH-ZTRANS'.
            screen-input = 1.                "activate
            MODIFY SCREEN.
          ENDIF.
        ENDIF.

        IF v_trans_sel = 1 AND
           zdepbrvh-ztrans IS NOT INITIAL.  "when yes selected

          IF screen-name = 'ZDEPBRVH-ZSCHDATE'.
            screen-input = 1.
            screen-required = 1.
            MODIFY SCREEN.
          ENDIF.
        ELSEIF v_trans_sel = 1 AND
                zdepbrvh-ztrans IS INITIAL. " When no selected
          IF screen-name = 'ZDEPBRVH-ZSCHDATE'.
            screen-input = 0.
            screen-required = 0.
            MODIFY SCREEN.
            CLEAR zdepbrvh-zschdate.
          ENDIF.



        ENDIF.

        IF screen-group1 = 'GP'.
          screen-input = c_one.
          MODIFY SCREEN.
        ENDIF.

        IF screen-name = 'ZDEPBRVH-ZALNO'.
          screen-input = c_zero.
          MODIFY SCREEN.
        ENDIF.
      ELSE.   " IF 'YES' CO wa_user-uname.
        IF screen-name = 'ZDEPBRVH-ZTRANS'.
          screen-input = 0.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.  " IF 'YES' CO wa_user-uname.

    ELSE.   "  IF v_flag = c_1.

      IF screen-name = 'ZDEPBRVH-ZTRANS'.
        screen-input = 0.
        MODIFY SCREEN.
      ENDIF.

    ENDIF. "  IF v_flag = c_1.

  ENDLOOP.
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
**  LOOP AT SCREEN.
**    IF NOT zdbtab-vbeln IS INITIAL.
**      IF v_flag = c_1.
**        IF c_yes CO wa_user-uname.
**          IF screen-group1 = 'GP'.
**            screen-input = c_one.
**            MODIFY SCREEN.
**          ENDIF.
**        ENDIF.
**      ENDIF.
**    ENDIF.
**  ENDLOOP.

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
