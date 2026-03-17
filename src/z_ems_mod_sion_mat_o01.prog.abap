*&---------------------------------------------------------------------*
*&  Include           Z_EMS_MOD_SION_O01                               *
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3000 OUTPUT.
  SET PF-STATUS 'ZSION_CR'.
  SET TITLEBAR 'ZSION'.
  DESCRIBE TABLE i_sioni LINES tabc-lines.
*---for create mode------------*
  IF sy-tcode EQ 'ZSNCR1'.
    IF tabc-lines > 0.
      tabc-lines = tabc-lines + 1.
    ENDIF.

    SET PF-STATUS 'ZSION_CR' EXCLUDING 'CLEAR'.
  ENDIF.



*--for change mode-------------*
  IF sy-tcode EQ 'ZSNCH1'.
    SET TITLEBAR 'ZSIONCH'.
    IF tabc-lines = 0.
      tabc-lines = tabc-lines - 1.
    ELSE.
      tabc-lines = tabc-lines + 1.
    ENDIF.
    LOOP AT SCREEN.
** Added by Ramchander Rao.K on 26.10.2010
*      IF sy-tcode = 'ZSNCH1'.
*        IF screen-name = 'WA_SION-MATNR'.
*          screen-input = 0.
*          MODIFY SCREEN.
*        ENDIF.
*      ENDIF.
      IF screen-name = 'WA_SION-ZSION'.
        IF v_flag = 1.
          screen-input = '0'.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.
      CASE screen-group1.
        WHEN 'GP'.
          IF v_flag = 0.
            screen-input = '0'.
            MODIFY SCREEN.
          ENDIF.
      ENDCASE.
    ENDLOOP.
  ENDIF.
*--End of change mode------------*
ENDMODULE.                 " STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  TC_CURSOR_SET  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE tc_cursor_set OUTPUT.
  IF NOT tc_cursor-field IS INITIAL.
    SET CURSOR FIELD tc_cursor-field
                LINE tc_cursor-line.
  ENDIF.
ENDMODULE.                 " TC_CURSOR_SET  OUTPUT
