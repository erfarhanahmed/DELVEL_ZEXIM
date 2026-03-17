*&---------------------------------------------------------------------*
*&  Include           ZMPPDR_O01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0200  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0200 OUTPUT.
    REFRESH: it_fcode.
  SELECT ucomm
    FROM ZTBMODE
    INTO TABLE it_fcode
   WHERE tcode = sy-tcode
     AND emode = lv_mode.
  IF sy-subrc IS NOT INITIAL.
    SELECT ucomm
    FROM ZTBMODE
    INTO TABLE it_fcode
   WHERE emode = lv_mode
     AND tcode = ''.
  ENDIF.


   IF lv_mode = c_dsmode .

    wa_fcode = 'SAVE'. APPEND wa_fcode TO it_fcode.
    wa_fcode = 'DISPLAY' .APPEND wa_fcode TO it_fcode.
    endif.

    IF lv_mode = c_crmode .

    wa_fcode = 'EXECUTE'. APPEND wa_fcode TO it_fcode.
    wa_fcode = 'CREATE' .APPEND wa_fcode TO it_fcode.
    endif.
      IF lv_mode = c_chmode .


    wa_fcode = 'CHANGE' .APPEND wa_fcode TO it_fcode.
    endif.


  SET PF-STATUS 'ZSTATUS' EXCLUDING it_fcode.
*  SET TITLEBAR 'xxx'.
  CASE lv_mode.
    WHEN c_crmode.
      SET TITLEBAR 'PDR'  WITH text-001 .
    WHEN c_chmode.
      SET TITLEBAR 'PDR' WITH text-002.
    WHEN c_dsmode.
      SET TITLEBAR 'PDR' WITH text-003.
  ENDCASE.
ENDMODULE.                 " STATUS_0200  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  MODIFY_SCR_ATTR  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE modify_scr_attr OUTPUT.
  IF LV_MODE = C_CHMODE.
IF WA_DOC-DATE_PDR IS NOT INITIAL.
    LOOP AT SCREEN.
      IF screen-group2 = c_chmode.
        screen-input = 1.
      ELSE.
        screen-input = 0.
      ENDIF.
      MODIFY SCREEN.
    ENDLOOP.
  ELSE.
    IF lv_mode = c_chmode.
      LOOP AT SCREEN.
        IF screen-name =  'WA_DOC-DATE_PDR'.
        ELSE.
          screen-input = 0.
        ENDIF.
        MODIFY SCREEN.
      ENDLOOP.
    ENDIF.

  ENDIF.
  ENDIF.



  IF lv_mode = c_dsmode.
    LOOP AT SCREEN.
      IF screen-group4 = c_dsmode.
        screen-input = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ENDIF.
ENDMODULE.                 " MODIFY_SCR_ATTR  OUTPUT
