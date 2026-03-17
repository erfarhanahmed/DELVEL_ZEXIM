*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_AP_CH_3001_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3001  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3001 OUTPUT.
  SET PF-STATUS 'ZPLANT'.
  SET TITLEBAR  'ZPLANT'.
  SELECT *
    FROM zplant
    INTO TABLE i_plant
    where bukrs = v_bukrs.

  LOOP AT i_aplant INTO wa_aplant.
    READ TABLE i_plant INTO wa_plant WITH KEY
                            werks = wa_aplant-werks.
    IF sy-subrc IS INITIAL.
      MOVE 'X' TO wa_plant-sel1.
      MODIFY i_plant FROM wa_plant INDEX sy-tabix.
    ENDIF.
  ENDLOOP.
  DESCRIBE TABLE i_plant LINES planttab-lines.

ENDMODULE.                 " STATUS_3001  OUTPUT
