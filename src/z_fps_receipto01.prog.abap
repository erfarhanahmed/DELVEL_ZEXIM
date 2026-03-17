*&---------------------------------------------------------------------*
*&  Include           Z_FpS_RECEIPTO01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0100  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
  SET PF-STATUS 'ZFPSR'.
  SET TITLEBAR 'ZFPSR01'.

  DESCRIBE TABLE i_dbtab  LINES depbtab-lines.
  IF depbtab-lines >  c_0.
    depbtab-lines = depbtab-lines + c_1.
  ELSE.
    depbtab-lines = depbtab-lines - c_1.
  ENDIF.
  LOOP AT SCREEN.
    IF v_flag = c_1.

* initial status of V_TRAN is changed to
* Invisible i.e set to 1
      IF screen-name = 'V_TRAN' AND
         zdepbrvh-zalno IS NOT INITIAL.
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


ENDMODULE.                 " STATUS_0100  OUTPUT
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
*&      Module  STATUS_0200  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0200 OUTPUT.
  SET PF-STATUS 'ZFPSR'.
  SET TITLEBAR 'ZFPSR02'.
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
    IF zdepbrvh-ztrans = 'X'.
    MOVE 'Transferable' TO v_tran.
  ELSE.
    MOVE 'Not Transferable' TO v_tran.
  ENDIF.

*--setting pf status

ENDMODULE.                 " STATUS_0200  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  STATUS_0300  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0300 OUTPUT.
   SET PF-STATUS 'ZFPSR'.
  SET TITLEBAR 'ZFPSR03'.
  DESCRIBE TABLE i_dbtab  LINES depbtab2-lines.

  LOOP AT SCREEN.
    IF v_flag = c_1.
      IF screen-name = 'ZDEPBRVH-ZALNO'.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.
*  initial status of V_TRAN is changed to
* Invisible
      IF screen-name = 'V_TRAN' AND
         zdepbrvh-zalno IS NOT INITIAL.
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

ENDMODULE.                 " STATUS_0300  OUTPUT
