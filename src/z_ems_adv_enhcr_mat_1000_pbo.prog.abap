*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_ENH_CR_MAT_1000_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_1000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module STATUS_1000 output.
SET PF-STATUS 'Z_EMS_ADV_ENH_CR' EXCLUDING 'PLANT'.
*  SET PF-STATUS 'xxxxxxxx'.
  SET TITLEBAR 'TITLE'.

endmodule.                 " STATUS_1000  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  LOOP_SCREEN_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module LOOP_SCREEN_3000 output.
IF v_already = 1.
    LOOP AT SCREEN.
        screen-input = 0.
        modify screen.
    ENDLOOP.
ELSE.
    LOOP AT SCREEN.
        IF SCREEN-NAME = 'WA_ADVI-MATGRP'.
           SCREEN-INPUT = 0.
           MODIFY SCREEN.
        ENDIF.
        IF screen-name = 'WA_ADVI-MAKTX'.
          screen-input = '0'.
          MODIFY SCREEN.
        ENDIF.
        IF screen-name = 'WA_ADVI-ZUTIL'.
          screen-input = '0'.
          MODIFY SCREEN.
        ENDIF.
        IF screen-name = 'WA_ADVI-ZMEINS'.
          screen-input = '0'.
          MODIFY SCREEN.
        ENDIF.
    ENDLOOP.
ENDIF.

*--If the Application is with SION then Hyding the field Approved
*--Quantity
  LOOP AT advitab-cols INTO wa.
    IF wa-screen-name = 'WA_ADVI-ZAPQTY'.
      IF WA_ADVH-ZWITHN EQ 'X'.
        wa-invisible = 'X'.
        MODIFY advitab-cols FROM wa.
        CLEAR wa.
      ELSE.
        wa-invisible = ' '.
        MODIFY advitab-cols FROM wa.
        CLEAR wa.
      ENDIF.
    ENDIF.
  ENDLOOP.

endmodule.                 " LOOP_SCREEN_3000  OUTPUT
