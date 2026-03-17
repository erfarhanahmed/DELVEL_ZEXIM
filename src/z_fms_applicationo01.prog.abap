*&---------------------------------------------------------------------*
*&  Include           Z_FMS_APPLICATIONO01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0100  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
  SET PF-STATUS 'ZFMSA'.
  SET TITLEBAR 'ZFMSA01'.
*--Incrementing the application number--*
  IF zdepbaph-zapno IS INITIAL.
*{   REPLACE        UCDK901854                                        1
*\    SELECT MAX( zapno )
*\      INTO v_appno
*\      FROM zdepbaph
*\    where zlity = 'FMS'.
    SELECT MAX( zapno )
      INTO v_appno
      FROM zdepbaph
    WHERE zlity = 'FMS'.
*}   REPLACE
    IF v_appno = 0.
*{   REPLACE        UCDK901854                                        2
*\      MOVE '9000' TO v_appno.
      MOVE '9000' TO v_appno.
*}   REPLACE
    ENDIF.
    v_appno = v_appno + 1.
    MOVE v_appno TO zdepbaph-zapno.

  ENDIF.


  DESCRIBE TABLE i_dbtab  LINES depbtab-lines.
  IF depbtab-lines >  0.
    depbtab-lines = depbtab-lines + 1.
  ENDIF.

  IF zdepbaph-ztrans = 'X'.
    MOVE 'Transferrable' TO v_tran.
  ELSE.
    MOVE 'Not Transferrable' TO v_tran.
  ENDIF.

  LOOP AT SCREEN.
*--Making Port Number Field Mandatory
    IF screen-name = 'ZDEPBAPH-ZPORT'.
      screen-required = 1.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.

ENDMODULE.                 " STATUS_0100  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  CHANGE_ATTR  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE change_attrib OUTPUT.

  IF NOT zdepbaph-zfee IS INITIAL.
    IF NOT zdepbaph-zddno IS INITIAL.
      IF NOT zdepbaph-zddat IS INITIAL.
        IF NOT zdepbaph-zport IS INITIAL.
          LOOP AT SCREEN.
            IF NOT zdbtab-vbeln IS INITIAL.
              IF screen-name = 'ZDBTAB-KURRF'.
                screen-required = 1.
                MODIFY SCREEN.
              ENDIF.
            ENDIF.
          ENDLOOP.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.


ENDMODULE.                 " change_attrib  OUTPUT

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
  SET PF-STATUS 'ZFMSA'.
  SET TITLEBAR 'ZFMSA02'.
  DESCRIBE TABLE i_dbtab  LINES depbtab1-lines.
  IF depbtab1-lines >  c_0.
    depbtab1-lines = depbtab1-lines + c_1.
  ELSE.
    depbtab1-lines = depbtab1-lines - c_1.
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

  IF zdepbaph-ztrans = 'X'.
    MOVE 'Transferrable' TO v_tran.
  ELSE.
    MOVE 'Not Transferrable' TO v_tran.
  ENDIF.


ENDMODULE.                 " STATUS_0200  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  CHANGE_ATTR_CH  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0300  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0300 OUTPUT.
  SET PF-STATUS 'ZFMSA' EXCLUDING 'SAVE'.
  SET TITLEBAR 'ZFMSA03'.

  DESCRIBE TABLE i_dbtab  LINES depbtab2-lines.
  LOOP AT SCREEN.
    IF v_flag = c_one.
      IF screen-name = 'ZDEPBAPH-ZAPNO'.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
  ENDLOOP.
  IF zdepbaph-ztrans = 'X'.
    MOVE 'Transferrable' TO v_tran.
  ELSE.
    MOVE 'Not Transferrable' TO v_tran.
  ENDIF.



ENDMODULE.                 " STATUS_0300  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  UPDATE_TAB_CONTROL_CH  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_tab_control_ch OUTPUT.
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

ENDMODULE.                 " UPDATE_TAB_CONTROL_CH  OUTPUT
