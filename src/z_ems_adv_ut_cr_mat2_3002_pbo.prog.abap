*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_3001_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  status_0110_3002  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0110_3002 OUTPUT.
**  SET PF-STATUS 'xxxxxxxx'.
**  SET TITLEBAR 'xxx'.
  LOOP AT SCREEN.
    IF v_flag = c_1.
      IF screen-group1 = 'GP'.
        screen-input = c_one.
        MODIFY SCREEN.
      ENDIF.      "IF SCREEN-GROUP1 = 'GP'
    ENDIF.    "IF V_FLAG = C_1.
  ENDLOOP.
  IF NOT zadvmuth-length IS INITIAL.
    IF NOT zadvmuth-width IS INITIAL.
      IF NOT zadvmuth-height IS INITIAL.
        IF NOT zadvmuth-volum IS INITIAL.
          zadvmuth-cbm = zadvmuth-length *
                         zadvmuth-width  *
                         zadvmuth-height *
                         zadvmuth-volum.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.
  IF NOT zadvmuth-cbm IS INITIAL.
    zadvmuth-volwtin = zadvmuth-cbm / 366.
    zadvmuth-volwtcm = zadvmuth-cbm / 6000.
  ENDIF.

  DESCRIBE TABLE i_advitm LINES zinvtab-lines.

  "+ BOC added by Rajesh_Rathod on 30.11.2023

  select SINGLE MODBDATE from ZADVMUTH1 INTO ZADVMUTH1-MODBDATE WHERE vbeln = zadvmuth-vbeln.

      "+ EOC added by Rajesh_Rathod on 30.11.2023

ENDMODULE.                 " status_0110_3002  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  CALC_TOT  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE calc_tot OUTPUT.

    data : v_del TYPE likp-vbeln,
           t1 TYPE ZDELI-ZFPGW,
           t2 TYPE ZDELI-ZFPGW,
           t3 TYPE ZDELI-ZFPGW,
           t4 TYPE ZDELI-ZFPGW.

  CLEAR: wa_advitm.
*         zadvmuth-ntgew,
*         zadvmuth-brgew,
*         zadvmuth-nntgew,
*         zadvmuth-rtgew,
*         zadvmuth-volum.
  DATA : v_ntw TYPE zadvmuth-ntgew,
         v_brw TYPE zadvmuth-brgew,
         v_nntw TYPE zadvmuth-nntgew,
         v_rtw  TYPE zadvmuth-rtgew,
         v_volum TYPE zadvmuth-volum,
         v_voleh TYPE zadvmuth-voleh.

  CLEAR : v_ntw, v_brw, v_nntw, v_rtw, v_volum, v_voleh.

********************************************added on 04.02.2014

if ZADVMUTH-NTGEW is INITIAL.
 SELECT SINGLE vgbel FROM vbrp INTO v_vgbel WHERE vbeln = zadvmuth-vbeln.

   SELECT sum( ZTW )
          sum( ZNW )
          sum( ZFPGW )

     INTO (t1, t2 , t3 ) FROM zdeli WHERE vbeln = v_vgbel.

ZADVMUTH-NTGEW = t2 . "" net weight
ZADVMUTH-BRGEW = t3. "" gross weight

t4 = t3 - t2.
ZADVMUTH-NNTGEW = t4. "" tare weight
endif.

*****************************************end added


*** Commented On 17/01/2011. Manual entries required.
*  break pmg-abap02.
*  LOOP AT i_advitm INTO wa_advitm.
*    v_ntw =  v_ntw + wa_advitm-ntgew.
*    v_brw =  v_brw + wa_advitm-brgew.
*    v_nntw = v_nntw + wa_advitm-tarwt.
*    v_rtw = v_rtw + wa_advitm-rtgew.
*    v_volum = v_volum + wa_advitm-volum.
**    v_voleh = v_voleh + wa_advitm-voleh.
*    CLEAR: wa_advitm.
*  ENDLOOP.
*** Ended.

  IF v_ntw IS NOT INITIAL.
    zadvmuth-ntgew = v_ntw.
  ENDIF.
  IF v_brw IS NOT INITIAL.
    zadvmuth-brgew = v_brw.
  ENDIF.
  IF v_nntw IS NOT INITIAL.
    zadvmuth-nntgew = v_nntw.
  ENDIF.
  IF v_rtw IS NOT INITIAL.
    zadvmuth-rtgew = v_rtw.
  ENDIF.
  IF v_volum IS NOT INITIAL.
    zadvmuth-volum = v_volum.
  ENDIF.
  IF v_voleh IS NOT INITIAL.
    zadvmuth-voleh = v_voleh.
  ENDIF.

*--commented to avoid negetive qty calculation

  IF NOT zadvmuth-brgew IS INITIAL.
*    zadvmuth-nntgew = zadvmuth-brgew - zadvmuth-ntgew.
  ENDIF.

ENDMODULE.                 " CALC_TOT  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  MOVE_DATA  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE move_data OUTPUT.
  WRITE wa_advitm-bill_price TO rate_dec5 CURRENCY f_waerk.
  WRITE wa_advitm-bill_value TO value_dec5 CURRENCY f_waerk.
ENDMODULE.                 " MOVE_DATA  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  MOVE_DATA1  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE move_data1 OUTPUT.
  READ TABLE it_fin WITH KEY matnr = wa_advitm-matnr.
  IF sy-subrc IS INITIAL.
    MOVE : it_fin-bill_value TO wa_advitm-bill_value.
    wa_advitm-bill_price = it_fin-bill_value / it_fin-fkimg.
    MODIFY i_advitm FROM wa_advitm INDEX zinvtab-current_line.
  ENDIF.

********************added on 04.02.2014

*    READ TABLE it_fin WITH KEY matnr = wa_advitm-matnr.
*BREAK pmg-bp.
*  loop at it_fin INTO wa_fin .
*  IF sy-subrc IS INITIAL.
*    MOVE : it_fin-bill_value TO wa_advitm-bill_value.
*    wa_advitm-bill_price = it_fin-bill_value / it_fin-fkimg.
*    MODIFY i_advitm FROM wa_advitm INDEX zinvtab-current_line.
*  ENDIF.
*  ENDLOOP.
ENDMODULE.                 " MOVE_DATA1  OUTPUT
