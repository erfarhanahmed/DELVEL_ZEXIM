*&---------------------------------------------------------------------*
*&  Include           Z_EMS_EPCG_RC_CRE_PBO                            *
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_1000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_1000 OUTPUT.
  SET PF-STATUS 'Z_EMS_EPCG_DIS'.
  SET TITLEBAR 'Z_EMS_EPCG_DIS_GUI'.

  LOOP AT screen.
    IF screen-name = 'ZEPCGH-ZAPNO'.
      IF NOT zepcgh-zapno IS INITIAL.
        SCREEN-INPUT = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
  ENDLOOP.
*--setting table lines--*
  DESCRIBE TABLE itab LINES tc-lines.
  IF tc-lines > 0.
    tc-lines = tc-lines + 1.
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
