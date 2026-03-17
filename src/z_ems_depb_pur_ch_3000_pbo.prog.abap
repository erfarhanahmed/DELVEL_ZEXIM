*----------------------------------------------------------------------*
***INCLUDE Z_EMS_DEPB_PUR_CH_3000_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module STATUS_3000 output.
  SET PF-STATUS 'Z3000'.
  SET TITLEBAR 'Z3000'.
IF NOT zdepbrvh-zalno IS INITIAL.
  LOOP AT SCREEN.
    IF SCREEN-GROUP1 = 'GP'.
      SCREEN-REQUIRED = 1.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.
ENDIF.
endmodule.                 " STATUS_3000  OUTPUT
