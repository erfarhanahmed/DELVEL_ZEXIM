*&---------------------------------------------------------------------*
*&  Include           Z_EMS_EPCG_RC_CRE_PBO                            *
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_1000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_1000 OUTPUT.
  IF V_FLAG = 'CR'.
    SET PF-STATUS 'Z_EMS_EPCG_DIS'.
    SET TITLEBAR 'Z_EMS_EPCG_DIS_GUI' with 'Create'.
    LOOP AT SCREEN.
      IF SCREEN-NAME = 'ZEPCGH-APRDT'.
        IF NOT zepcgh-zapno IS INITIAL.
          SCREEN-INPUT = 1.
          SCREEN-REQUIRED = 1.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.
      IF SCREEN-NAME = 'ZEPCGH-REDDT'.
        SCREEN-ACTIVE = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.

  ELSEIF V_FLAG = 'CH'.
    SET PF-STATUS 'Z_EMS_EPCG_DIS'.
    SET TITLEBAR 'Z_EMS_EPCG_DIS_GUI' with 'Change'.
    LOOP AT SCREEN.
      IF SCREEN-NAME = 'ZEPCGH-APRDT'.
        SCREEN-INPUT = 0.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'ZEPCGH-REDDT'.
        IF NOT zepcgh-zapno IS INITIAL.
          SCREEN-ACTIVE = 1.
          SCREEN-INPUT = 1.
          SCREEN-REQUIRED = 1.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.
    ENDLOOP.
  ELSEIF V_FLAG = 'DP'.
    SET PF-STATUS 'Z_EMS_EPCG_DIS' EXCLUDING 'SAVE'.
    SET TITLEBAR 'Z_EMS_EPCG_DIS_GUI' with 'Display'.
    LOOP AT SCREEN.
      IF SCREEN-NAME = 'ZEPCGH-APRDT'.
        SCREEN-INPUT = 0.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'ZEPCGH-REDDT'.
        SCREEN-INPUT = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ENDIF.

  LOOP AT screen.
    IF NOT ZEPCGH-ZALNO IS INITIAL.
      IF screen-name = 'ZEPCGH-ZALNO'.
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
