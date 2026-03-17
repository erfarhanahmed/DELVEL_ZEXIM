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
