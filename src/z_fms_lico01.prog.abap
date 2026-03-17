*&---------------------------------------------------------------------*
*&  Include           Z_FMS_LICO01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0100  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0100 OUTPUT.

  IF sy-tcode = 'ZFMS01'.
    SET PF-STATUS 'ZFMS' EXCLUDING 'DEL'.
    SET TITLEBAR 'ZFMS'.
  ELSEIF sy-tcode = 'ZFMS02'.
    SET PF-STATUS 'ZFMS'.
    SET TITLEBAR 'ZFMSC'.
  ELSEIF sy-tcode = 'ZFMS03'.
    SET PF-STATUS 'ZFMS' EXCLUDING 'SAVE'.
    SET TITLEBAR 'ZFMSD'.
  ENDIF.
  IF wzfms-datbi IS INITIAL.
    wzfms-datbi = '99991231'.
  ENDIF.
  IF sy-tcode = 'ZFMS02'.
    IF wzfms-datab IS NOT INITIAL.
      LOOP AT SCREEN.
        IF screen-name =   'WZFMS-DATAB'.
          screen-input = 0.
        ENDIF.
        MODIFY SCREEN.
      ENDLOOP.
    ENDIF.
  ELSEIF sy-tcode = 'ZFMS03'.
    LOOP AT SCREEN.
      IF screen-name =   'WZFMS-FMSR'.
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
