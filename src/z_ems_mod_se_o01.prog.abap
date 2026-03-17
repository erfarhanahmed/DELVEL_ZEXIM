*&---------------------------------------------------------------------*
*&  Include           Z_FMS_LICO01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0100  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0100 OUTPUT.

  IF sy-tcode = 'ZSE01'.
    SET PF-STATUS 'ZFMS' EXCLUDING 'DEL'.
    SET TITLEBAR 'ZFMS'.
  ELSEIF sy-tcode = 'ZSE02'.
    SET PF-STATUS 'ZFMS'.
    SET TITLEBAR 'ZFMSC'.
  ENDIF.

  IF wzfms-datbi IS INITIAL.
    wzfms-datbi = '99991231'.
  ENDIF.
  IF sy-tcode = 'ZSE02'.

    LOOP AT SCREEN.
      IF wzfms-datab IS NOT INITIAL.
        IF screen-name =   'WZFMS-DATAB'.
          screen-input = 0.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.

      IF screen-name = 'WZFMS-FMSR'.
        screen-required = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ENDIF.

ENDMODULE.                 " STATUS_0100  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  SET_CURSOR  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE set_cursor OUTPUT.
  IF NOT tc_cursor-field IS INITIAL.
*  toset the cursor field.
    SET CURSOR FIELD tc_cursor-field
                LINE tc_cursor-line.
  ENDIF.

ENDMODULE.                 " SET_CURSOR  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  MOVE_DATA_TC  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE move_data_tc OUTPUT.
  MOVE-CORRESPONDING : wa_zfms TO ztsem.
ENDMODULE.                 " MOVE_DATA_TC  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  STATUS_0200  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0200 OUTPUT.
  SET PF-STATUS 'ZFMS' EXCLUDING i_code.
  SET TITLEBAR 'ZFMSD'.

ENDMODULE.                 " STATUS_0200  OUTPUT
