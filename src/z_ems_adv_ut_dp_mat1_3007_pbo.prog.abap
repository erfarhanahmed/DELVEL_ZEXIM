*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_DP_MAT1_3007_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3007  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3007 OUTPUT.
*  SET PF-STATUS 'xxxxxxxx'.
*  SET TITLEBAR 'xxx'.
  IF zvbak IS INITIAL.
    SELECT SINGLE *
      FROM zvbak
      WHERE vbeln = zadvmuth-vbeln.
  ENDIF.
ENDMODULE.                 " STATUS_3007  OUTPUT
