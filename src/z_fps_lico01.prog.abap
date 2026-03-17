*&---------------------------------------------------------------------*
*&  Include           Z_FPS_LICO01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0100  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
*  SET PF-STATUS 'xxxxxxxx'.
*  SET TITLEBAR 'xxx'.

  IF sy-tcode = 'ZFPSL01'.
    SET PF-STATUS 'ZFMS' EXCLUDING 'DEL'.
    SET TITLEBAR 'ZFMS'.
  ELSEIF sy-tcode = 'ZFPSL02'.
    SET PF-STATUS 'ZFMS'.
    SET TITLEBAR 'ZFMSC'.
  ELSEIF sy-tcode = 'ZFPSL03'.
    SET PF-STATUS 'ZFMS' EXCLUDING 'SAVE'.
    SET TITLEBAR 'ZFMSD'.
  ENDIF.
  IF wzFPS-datbi IS INITIAL.
    wzFPS-datbi = '99991231'.
  ENDIF.
  IF sy-tcode = 'ZFPSL02'.
    IF wzFPS-datab IS NOT INITIAL.
      LOOP AT SCREEN.
        IF screen-name =   'WZFPS-DATAB'.
          screen-input = 0.
        ENDIF.
        MODIFY SCREEN.
      ENDLOOP.
    ENDIF.
  ELSEIF sy-tcode = 'ZFPSL03'.
    LOOP AT SCREEN.
      IF screen-name =   'WZFPS-FPSR'.
        screen-input = 0.
      ENDIF.
      MODIFY SCREEN.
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
