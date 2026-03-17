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
  LOOP AT SCREEN.
    IF screen-name = 'ZADVIMH-ZINBOE'(023).
      IF zadvimh-zinboe NE c_space.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
  ENDLOOP.

  IF NOT ZADVIMH-VBELN IS INITIAL.
    LOOP AT SCREEN.
      IF SCREEN-NAME = 'ZADVIMH-ZEXBOE'.
        SCREEN-REQUIRED = 1.
        MODIFY SCREEN.
      ENDIF.
      IF SCREEN-NAME = 'ZADVIMH-ZBOEDT'.
        SCREEN-REQUIRED = 1.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ENDIF.
*break pmg-abap02.
*  ZADVIMH-ZDTSAV = zadvimi-zdtsave.
*break pmg-abap02.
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
