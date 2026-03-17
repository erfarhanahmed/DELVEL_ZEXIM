*&---------------------------------------------------------------------*
*&  Include           Z_EMS_EPCG_RC_CRE_PBO                            *
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_1000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_1000 OUTPUT.
  SET PF-STATUS 'Z_EMS_EPCG_CRE'.
  SET TITLEBAR 'Z_EMS_EPCG_CRE_GUI'.
*{   REPLACE        SBDK901281                                        2
*\  IF NOT ZEPCGH-ZAPNO IS INITIAL.
  IF NOT ZEPCGH-ZFLNO IS INITIAL.
*}   REPLACE
    LOOP AT SCREEN.
      IF SCREEN-GROUP1 = 'GP'.
*{   INSERT         SBDK901281                                        3
        SCREEN-INPUT = 1.
*}   INSERT
*{   DELETE         SBDK901281                                        4
*\        SCREEN-REQUIRED = 1.
*}   DELETE
        MODIFY SCREEN.
      ENDIF.
*{   INSERT         SBDK901281                                        6
      IF SCREEN-NAME = 'ZEPCGH-ZFLNO'.
        SCREEN-INPUT = 0.
        MODIFY SCREEN.
      ENDIF.
*}   INSERT
    ENDLOOP.
*{   INSERT         SBDK901281                                        5
    LOOP AT SCREEN.
      IF SCREEN-NAME = 'ZEPCGH-ZALNO'.
        SCREEN-REQUIRED = 1.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'ZEPCGH-ZLSDT'.
        SCREEN-REQUIRED = 1.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'ZEPCGH-EAMOUNT'.
        SCREEN-REQUIRED = 1.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
*}   INSERT
  ENDIF.
*--setting table lines--*
  DESCRIBE TABLE itab LINES tc-lines.
  IF tc-lines > 0.
    tc-lines = tc-lines + 1.
*{   INSERT         SBDK901281                                        7
  ELSE.
    TC-LINES = 1.
*}   INSERT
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
endmodule.                 " SET_CURSOR  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  UPDATE_STATUS  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module UPDATE_STATUS output.
*{   DELETE         SBDK901281                                        3
*\  LOOP AT SCREEN.
*}   DELETE
*{   INSERT         SBDK901281                                        1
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
*{   DELETE         SBDK901281                                        2
*\    IF SCREEN-GROUP1 = 'GP2'.
*\      SCREEN-REQUIRED = 1.
*\      MODIFY SCREEN.
*\    ENDIF.
*\  ENDLOOP.
*}   DELETE
endmodule.                 " UPDATE_STATUS  OUTPUT
