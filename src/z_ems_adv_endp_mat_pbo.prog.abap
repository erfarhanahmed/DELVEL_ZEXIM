*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_AP_CH_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3000 OUTPUT.
  SET PF-STATUS 'Z_EMS_ADV_ENH_CR' .
  SET TITLEBAR 'TITLE' .
  IF v_flag = 0.
    SET PF-STATUS 'Z_EMS_ADV_ENH_CR' .
  ENDIF.      "if v_flag = 0
  DESCRIBE TABLE i_advi LINES advitab-lines.

  IF advitab-lines = c_0.
    IF v_flag = c_0.
      SUBTRACT c_1 FROM advitab-lines.
    ENDIF.  "if v_flag = c_0
  ENDIF.    "IF advitab-lines = c_0

  IF NOT WA_ZADVMRH-ZALNO IS INITIAL.
     LOOP AT SCREEN.
        IF screen-name EQ 'WA_ZADVMRH-ZALNO'.
           screen-input = 0.
           modify screen.
        ENDIF.
     ENDLOOP.
  ENDIF.

ENDMODULE.                 " STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  set_cursor  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE set_cursor OUTPUT.
*--cursor is set to the last field that has been entered before
*--Any PAI action
  IF NOT tc_cursor-field IS INITIAL.
    SET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line.
  ENDIF.

ENDMODULE.                 " set_cursor  OUTPUT
