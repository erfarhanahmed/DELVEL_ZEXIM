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
  IF wa_head-fkart NE 'ZF8E'.
    SELECT SINGLE vgbel FROM vbrp
                        INTO v_vgbel1
                        WHERE vbeln = zadvmuth-vbeln.

    IF NOT v_vgbel1 IS INITIAL.
      SELECT SINGLE vbeln FROM vbfa
        INTO lv_vbfa_vbeln
        WHERE vbelv = v_vgbel1
        AND   vbtyp_n = 'U'. " Proforma Invoice
    ENDIF.

    IF NOT lv_vbfa_vbeln IS INITIAL.
      IF ok_code NE 'DEL'.
        SELECT * FROM zadvmuti INTO TABLE i_advmuti WHERE vbeln = lv_vbfa_vbeln.
      ENDIF.
    ENDIF.
  ENDIF.

  DESCRIBE TABLE i_advmuti LINES advmutitab-lines.
  IF advmutitab-lines EQ c_0.
    advmutitab-lines = advmutitab-lines - c_1.
  ENDIF.
*--if licence type is other than the advance licence type
*--attach button is deactivated
  IF zadvmuth-zlity NE 'ADVL'.
    IF zadvmuth-zlity NE 'AAVL'.
      IF zadvmuth-zlity NE 'DFIA'.
        LOOP AT SCREEN.
          IF screen-name = 'ATTACH'.
            screen-input = c_zero.
            MODIFY SCREEN.
          ENDIF.
        ENDLOOP.
      ENDIF.
    ENDIF.
  ENDIF.
  check_quantity = zadvmuth-fkimg.
ENDMODULE.                 " STATUS_0110_3006  OUTPUT
