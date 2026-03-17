*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_AP_CH_3001_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3001  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3001 INPUT.
  CASE ok_code.
    WHEN 'ENTE'.
      CLEAR ok_code.
**--the selected plants are dumped into another internal table
*      LOOP AT i_plant INTO wa_plant WHERE sel1 EQ 'X'.
*        MOVE sy-mandt TO wa_aplant1-mandt.
*        MOVE v_bukrs TO wa_aplant1-bukrs.
*        MOVE wa_advh-zapno TO wa_aplant1-zapno.
*        MOVE wa_plant-werks TO wa_aplant1-werks.
*        APPEND wa_aplant1 TO i_aplant1.
*        CLEAR: wa_aplant1,
*               wa_plant.
*      ENDLOOP.

      LEAVE TO SCREEN 0.
  ENDCASE.


ENDMODULE.                 " USER_COMMAND_3001  INPUT
*&---------------------------------------------------------------------*
*&      Module  update_planttab  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_planttab INPUT.
  MODIFY i_plant FROM wa_plant INDEX planttab-current_line.
ENDMODULE.                 " update_planttab  INPUT
*&---------------------------------------------------------------------*
*&      Module  import_material_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
