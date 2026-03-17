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
*    zadvmuti-netwr = zadvmuti-fkimg * v_kbetr.
    zadvmuti-netwr = ( ( zadvmuth-netwr / zadvmuth-fkimg )
                         * zadvmuti-fkimg ).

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
  IF check_quantity GE zadvmuti-fkimg.
*  check_quantity = check_quantity + zadvmuti-fkimg.
    check_quantity = check_quantity - zadvmuti-fkimg.
  ELSE.
    MESSAGE 'Total License Quantity Should Not Exceed Invoice Quantity' TYPE 'E'.
  ENDIF.
*  if check_quantity gt zadvmuth-fkimg.
*    Message 'Total License Quantity Should Not Exceed Invoice Quantity' Type 'E'.
*  endif.
*
  DESCRIBE TABLE i_advmuti LINES v_tablines2.
  IF v_tablines2 < advmutitab-current_line.
    READ TABLE i_licences INTO wa_licences WITH KEY
                                  zflno = zadvmuti-zflno.
    IF sy-subrc IS INITIAL.
*      v_dqty = wa_licences-afkimg * 2.
**--Changes done by ramesh on 22.4.2005
*      v_dqty = v_dqty - ( wa_licences-afkimg - wa_licences-bfkimg ).
**--end of changes
      IF zadvmuti-fkimg GT wa_licences-bfkimg.
*      AND zadvmuti-fkimg LE v_dqty.
        MESSAGE e037(zems) WITH 'Quantity More Than Allowed'
                                ' Licence Quantity'.
*      ELSEIF zadvmuti-fkimg GT v_dqty.
*        MESSAGE e037(zems) WITH 'Greater than Double the'
*        'Balance licence Quantity Not Allowed'.
      ENDIF.    "if wa_advmuti-fkimg gt wa_licences-bfkimg
    ENDIF.
  ELSE.
    READ TABLE i_licences INTO wa_licences WITH KEY
                                zflno = zadvmuti-zflno.
    IF sy-subrc IS INITIAL.
*      v_dqty = wa_licences-afkimg * 2.
**--Changes done by ramesh on 22.4.2005
*      v_dqty = v_dqty - ( wa_licences-afkimg - wa_licences-bfkimg ).
**--end of changes

      IF zadvmuti-fkimg GT wa_licences-bfkimg.
*      AND         zadvmuti-fkimg LE v_dqty.
        MESSAGE e037(zems) WITH 'Quantity More Than Allowed'
                                ' Licence Quantity'.
*      ELSEIF zadvmuti-fkimg GT v_dqty.
*        MESSAGE e037(zems) WITH 'Greater than Double the'
*        'Balance licence Quantity Not Allowed'.
      ENDIF.    "if wa_advmuti-fkimg gt wa_licences-bfkimg
    ENDIF.

  ENDIF.
ENDMODULE.                 " quantity_chk  INPUT
