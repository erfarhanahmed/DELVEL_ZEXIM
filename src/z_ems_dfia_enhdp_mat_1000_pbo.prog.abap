*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_ENH_CR_MAT_1000_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_1000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_1000 OUTPUT.
  SET PF-STATUS 'Z_EMS_ADV_ENH_CR' EXCLUDING 'PLANT'.
*  SET PF-STATUS 'xxxxxxxx'.
  SET TITLEBAR 'TITLE'.

ENDMODULE.                 " STATUS_1000  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  LOOP_SCREEN_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE loop_screen_3000 OUTPUT.
*--If the Application is with SION then Hyding the field Approved
*--Quantity
  LOOP AT advitab-cols INTO wa.
    IF wa-screen-name = 'WA_ADVI-ZAPQTY'.
      IF wa_advh-zwithn EQ 'X'.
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
ENDMODULE.                 " LOOP_SCREEN_3000  OUTPUT
