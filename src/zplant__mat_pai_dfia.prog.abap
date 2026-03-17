

*----------------------------------------------------------------------*
***INCLUDE ZPLANT_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3001  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3001 INPUT.
  CASE ok_code.
    WHEN 'CANC'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.
    WHEN 'ENTE'.
      CLEAR ok_code.
      LOOP AT i_plant INTO wa_plant WHERE sel EQ 'X'.
        MOVE v_bukrs TO wa_aplant-bukrs.
        MOVE wa_advh-zapno TO wa_aplant-zapno.
        MOVE wa_plant-werks TO wa_aplant-werks.
        APPEND wa_aplant TO i_aplant.
        CLEAR: wa_aplant,
               wa_plant.
      ENDLOOP.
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
