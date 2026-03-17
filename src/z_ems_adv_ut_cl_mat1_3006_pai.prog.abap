*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_3006_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  advmutitab-update  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE advmutitab-update INPUT.
  DESCRIBE TABLE i_advmuti LINES v_tlines.
  IF v_tlines < advmutitab-current_line.
  ELSE.
    zadvmuti-vbeln = zadvmuth-vbeln.
    zadvmuti-netwr = zadvmuti-fkimg * v_kbetr.
    MODIFY i_advmuti FROM zadvmuti INDEX advmutitab-current_line.
    CLEAR zadvmuti.
  ENDIF.

ENDMODULE.                 " advmutitab-update  INPUT
*&---------------------------------------------------------------------*
*&      Module  quantity_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE quantity_chk INPUT.
  DESCRIBE TABLE i_advmuti LINES v_tablines2.
  IF v_tablines2 < advmutitab-current_line.
    READ TABLE i_licences INTO wa_licences WITH KEY
                                  zflno = zadvmuti-zflno.
    IF sy-subrc IS INITIAL.
      v_dqty = wa_licences-afkimg * 2.
      IF zadvmuti-fkimg GT wa_licences-bfkimg AND
         zadvmuti-fkimg LT v_dqty.
        MESSAGE w037(zems) WITH 'Quantity More Than Allowed'
                                ' Licence Quantity'.
      ELSEIF zadvmuti-fkimg GT v_dqty.
        MESSAGE e037(zems) WITH 'Greater than Double the'
        'licence Quantity Not Allowed'.
      ENDIF.    "if wa_advmuti-fkimg gt wa_licences-bfkimg
    ENDIF.
  ELSE.
    READ TABLE i_licences INTO wa_licences WITH KEY
                                zflno = zadvmuti-zflno.
    IF sy-subrc IS INITIAL.
      v_dqty = wa_licences-afkimg * 2.
      IF zadvmuti-fkimg GT wa_licences-bfkimg AND
         zadvmuti-fkimg LT v_dqty.
        MESSAGE w037(zems) WITH 'Quantity More Than Allowed'
                                ' Licence Quantity'.
      ELSEIF zadvmuti-fkimg GT v_dqty.
        MESSAGE e037(zems) WITH 'Greater than Double the'
        'licence Quantity Not Allowed'.
      ENDIF.    "if wa_advmuti-fkimg gt wa_licences-bfkimg
    ENDIF.

  ENDIF.
ENDMODULE.                 " quantity_chk  INPUT
