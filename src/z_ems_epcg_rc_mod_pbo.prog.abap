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
*{   INSERT         SBDK901589                                        1
  IF NOT ZEPCGH-ZALNO IS INITIAL.
    LOOP AT SCREEN.
      IF SCREEN-NAME = 'ZEPCGH-ZALNO'.
        SCREEN-INPUT = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ENDIF.

  IF NOT ZEPCGH-ZALNO IS INITIAL.
    LOOP AT SCREEN.
      IF SCREEN-NAME = 'ZEPCGH-ZALNO'.
        SCREEN-INPUT = 0.
        MODIFY SCREEN.
      ENDIF.

      IF SCREEN-GROUP2 = 'GP3'.
        SCREEN-INPUT = 1.
        MODIFY SCREEN.
      ENDIF.

      IF SCREEN-GROUP1 = 'GP'.
        SCREEN-INPUT = 1.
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
*{   DELETE         SBDK901589                                        2
*\  LOOP AT SCREEN.
*\    IF SCREEN-GROUP1 = 'GP2'.
*\      SCREEN-REQUIRED = 1.
*\      MODIFY SCREEN.
*\    ENDIF.
*\  ENDLOOP.
*}   DELETE
*{   INSERT         SBDK901589                                        1
  LOOP AT SCREEN.
    IF NOT ITAB-MAKTX IS INITIAL.
      IF SCREEN-GROUP1 = 'GP2'.
        SCREEN-INPUT = 1.
        SCREEN-REQUIRED = 1.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
  ENDLOOP.
*}   INSERT
endmodule.                 " UPDATE_STATUS  OUTPUT
