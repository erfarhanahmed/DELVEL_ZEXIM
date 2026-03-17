
*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_IM_CR_MAT_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3000 OUTPUT.
  SET PF-STATUS 'Z3000'.
  SET TITLEBAR 'Z3000'.

  IF zadvimh-zgjahr IS INITIAL.
    MOVE sy-datum TO zadvimh-zgjahr.
  ENDIF.

  SELECT MAX( zinboe )
  FROM zadvimh
  INTO zadvimh-zinboe.
  zadvimh-zinboe = zadvimh-zinboe + 1.

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = zadvimh-zinboe
    IMPORTING
      output = zadvimh-zinboe.



  IF NOT zadvimh-vbeln IS INITIAL.
    LOOP AT SCREEN.
      IF screen-name = 'ZADVIMH-ZEXBOE'.
        screen-required = 1.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'ZADVIMH-ZBOEDT'.
        screen-required = 1.
        MODIFY SCREEN.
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
  IF NOT tc_cursor-field IS INITIAL.
    SET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line.
  ENDIF.


ENDMODULE.                 " set_cursor  OUTPUT
