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
    WHEN 'CANC'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.
    WHEN 'ENTE'.
      CLEAR ok_code.
*--the selected plants are dumped into another internal table
      LOOP AT i_plant INTO wa_plant WHERE sel1 EQ 'X'.
        MOVE sy-mandt TO wa_aplant1-mandt.
        MOVE v_bukrs TO wa_aplant1-bukrs.
        MOVE wa_advh-zapno TO wa_aplant1-zapno.
        MOVE wa_plant-werks TO wa_aplant1-werks.
        APPEND wa_aplant1 TO i_aplant1.
        CLEAR: wa_aplant1,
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
*&---------------------------------------------------------------------*
*&      Module  import_material_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE import_material_chk INPUT.
  DESCRIBE TABLE i_advi LINES v_tlines1.
  IF v_tlines1 < advitab-current_line.
    IF NOT i_advi[] IS INITIAL.
      READ TABLE i_advi INTO wa_advi WITH
                                 KEY matnr = wa_advi-matnr.
      IF sy-subrc IS INITIAL.
        MESSAGE e004(zems) WITH wa_advi-matnr.
      ENDIF.
    ENDIF.
  ELSE.
    READ TABLE i_advi INTO wa_advi2 INDEX
                            advitab-current_line.
    IF wa_advi-matnr NE wa_advi2-matnr.
      READ TABLE i_advi INTO wa_advi WITH KEY
                                  matnr = wa_advi-matnr.
      IF sy-subrc IS INITIAL.
        MESSAGE e004(zems) WITH wa_advi-matnr.
      ENDIF.
    ENDIF.

  ENDIF.

ENDMODULE.                 " import_material_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  filedate_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE filedate_chk INPUT.
*  IF NOT wa_advh-zfldt IS INITIAL.
*    IF wa_advh-zfldt LT wa_advh-zdate.
*      MESSAGE e036(zems) WITH
*            'File Date Prior to Application Date is Not Allowed'.
*    ENDIF.
*  ENDIF.
ENDMODULE.                 " filedate_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  qty_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE qty_chk INPUT.
  SELECT *
    FROM zsioni
    INTO TABLE i_sioni
   WHERE zsion = wa_advh-zsion.


ENDMODULE.                 " qty_chk  INPUT
