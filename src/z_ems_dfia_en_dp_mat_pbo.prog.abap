*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_AP_CH_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3000 OUTPUT.
  SET PF-STATUS 'Z_EMS_ADV_ENH_DP' .
  SET TITLEBAR 'TITLE' .
  DESCRIBE TABLE i_advi LINES advitab-lines.
  LOOP AT SCREEN.
    IF screen-name = 'WA_ZADVMRH-ZALNO'.
       IF wa_zadvmrh-ZALNO NE space.
          screen-input = '0'.
       ENDIF.
       MODIFY SCREEN.
    ENDIF.
  ENDLOOP.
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
