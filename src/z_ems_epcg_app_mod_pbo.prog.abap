*&---------------------------------------------------------------------*
*&  Include           Z_EMS_EPCG_RC_CRE_PBO                            *
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_1000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_1000 OUTPUT.
  SET PF-STATUS 'Z_EMS_EPCG_MOD'.
  SET TITLEBAR 'Z_EMS_EPCG_MOD_GUI'.

  LOOP AT screen.
    IF NOT zepcgh-zapno IS INITIAL.
      IF screen-name = 'ZEPCGH-ZAPNO'.
        SCREEN-INPUT = 0.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-GROUP2 = 'GP2'.
        SCREEN-INPUT = 1.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
  ENDLOOP.

  IF NOT ZEPCGH-ZAPNO IS INITIAL.
    LOOP AT SCREEN.
      IF SCREEN-GROUP1 = 'GP'.
        SCREEN-REQUIRED = 1.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ENDIF.
*--setting table lines--*
  DESCRIBE TABLE itab LINES tc-lines.
  IF tc-lines > 0.
    tc-lines = tc-lines + 1.
  ELSE.
    tc-lines = 1.
  ENDIF.
ENDMODULE.                 " STATUS_1000  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  SET_CURSOR  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module SET_CURSOR output.
  IF NOT tc_cursor-field IS INITIAL.
    SET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line.
  ENDIF.

 if ZEPCGH-EAMOUNT is not initial.
        MOVE 'INR' TO v_curr.
 endif.

endmodule.                 " SET_CURSOR  OUTPUT

*&---------------------------------------------------------------------*
*&      Module  UPDATE_STATUS  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module UPDATE_STATUS output.
  LOOP AT SCREEN.
    IF NOT ITAB-MAKTX IS INITIAL.
      IF SCREEN-GROUP1 = 'GP2'.
        SCREEN-REQUIRED = 1.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
  ENDLOOP.
endmodule.                 " UPDATE_STATUS  OUTPUT
