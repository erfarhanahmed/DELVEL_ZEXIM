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
  IF NOT ZEPCGH-ZAPNO IS INITIAL.
    LOOP AT SCREEN.
      IF SCREEN-GROUP1 = 'GP'.
        SCREEN-REQUIRED = 1.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ENDIF.

*--Incrementing the application number--*
  IF ZEPCGH-ZAPNO IS INITIAL.
*--Obtaining the Maxium Application Number from Database
    SELECT MAX( zapno )
      INTO v_appno
      FROM ZEPCGH.
*--For the first Application the Application number will be 5000
    IF v_appno = 0.
      MOVE '5000' TO v_appno.
    ENDIF.
*--Inceimenting the Application Number
    v_appno = v_appno + 1.
    MOVE v_appno TO ZEPCGH-ZAPNO.

  ENDIF.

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
