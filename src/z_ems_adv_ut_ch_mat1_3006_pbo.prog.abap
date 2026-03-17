*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_3006_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0110_3006  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0110_3006 OUTPUT.
*  SET PF-STATUS 'xxxxxxxx'.
*  SET TITLEBAR 'xxx'.
  break pmg-abap02.

  IF wa_head-fkart NE 'ZF8E'.

  SELECT SINGLE vgbel FROM vbrp
                      INTO v_vgbel
                      WHERE vbeln = zadvmuth-vbeln.

  IF NOT v_vgbel IS INITIAL.
    SELECT SINGLE vbeln FROM vbfa
      INTO lv_vbfa_vbeln
      WHERE vbelv = v_vgbel
      AND   vbtyp_n = 'U'. " Proforma Invoice
  ENDIF.

  IF NOT lv_vbfa_vbeln IS INITIAL.
    IF ok_code NE 'DEL'.
      SELECT * FROM zadvmuti INTO TABLE i_advmuti WHERE vbeln = lv_vbfa_vbeln.
    ENDIF.
  ENDIF.
endif.
  DESCRIBE TABLE i_advmuti LINES advmutitab-lines.
  IF advmutitab-lines EQ c_0.
    advmutitab-lines = advmutitab-lines - c_1.
  ENDIF.
ENDMODULE.                 " STATUS_0110_3006  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  advmutitab-update  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE advmutitab-update OUTPUT.
  DESCRIBE TABLE i_advmuti LINES v_tlines.
  IF v_tlines < advmutitab-current_line.
  ELSE.
    zadvmuti-vbeln = zadvmuth-vbeln.
    zadvmuti-netwr = zadvmuti-fkimg * v_kbetr.
    MODIFY i_advmuti FROM zadvmuti INDEX advmutitab-current_line.
  ENDIF.


ENDMODULE.                 " advmutitab-update  OUTPUT
