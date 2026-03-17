*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_IM_CR_MAT_3002_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3002  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3002 OUTPUT.
  SET PF-STATUS 'Z3002'.
  SET TITLEBAR 'Z3002'.
  SET TITLEBAR 'Z3002' WITH zadvimi-posnr.

  v_netwr = ( zadvimi-netwr * zadvimi-kurrf ) +
            ( zadvimi-zintamt * zadvimi-zinsex ) +
              zadvimi-zinsamt + zadvimi-zfrtamt.

*  zadvimi-zldchg = ( v_netwr / 100 ).    " Commented By Srikanth
  IF landper  IS NOT INITIAL.
    zadvimi-zldchg = ( v_netwr * landper ) / 100.
  ENDIF.

  zadvimi-zacsval = ( zadvimi-netwr * zadvimi-kurrf )
                    + zadvimi-zmschg
                    + zadvimi-zldchg
                    + zadvimi-zfrtamt
                    + zadvimi-zinsamt.
* Added By Srikanth
*  CLEAR : zadvimi-zacpd.
*  LOOP AT lt_konv WHERE kposn = zadvimi-posnr.
*    IF lt_konv-kschl = 'JCDB'
*       OR lt_konv-kschl = 'JEDB'
*       OR lt_konv-kschl = 'JSDB'.
*      zadvimi-zacpd = zadvimi-zacpd + lt_konv-kwert.
*    ENDIF.
*  ENDLOOP.
**********************
  LOOP AT SCREEN.
    IF screen-name = 'ZADVIMI-ZFREX'.
      screen-active = 0.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.


  CLEAR : v_totasc,
*          v_totdtval,
          v_actdrpd,
          zadvimh-zdtval,
          v_depbcr.
  IF NOT i_advimi IS INITIAL.
    LOOP AT i_advimi INTO wa_advimi.

      v_totasc = v_totasc + wa_advimi-zacsval.
***      v_totdtval = v_totdtval + wa_advimi-zdtsave.
      v_actdrpd = v_actdrpd + wa_advimi-zacpd.
      v_depbcr = v_depbcr + wa_advimi-zdecrd.
      CLEAR wa_advimi.
    ENDLOOP.
***    MOVE v_totdtval TO zadvimh-zdtsav.
*    MOVE v_actdrpd TO zadvimh-zacpd.       " Commented By Srikanth
    MOVE v_depbcr TO zadvimh-zdecrd.
    zadvimh-zdtval = zadvimh-zdtsav + zadvimh-zacpd + zadvimh-zdecrd.
    CLEAR v_actdrpd.
    LOOP AT i_imtab INTO zimtab.
      IF zimtab-zlity = 'EPCG'.
        CLEAR :     v_wbcd,
                    v_wcvd,
                    v_wectxm,
                    v_weccvd,
                    v_weccust,
                    v_wzddty,
                    v_tdwepcg.

*--basic customs duty
*        v_wbcd = ( v_totasc * v_zcd ) / 100.
*--CVD Amount
*
*        v_wcvd = ( ( v_totasc + v_wbcd ) * v_zcvd ) / 100.
*--Ecess
*--Ecess on CVD
*
*        v_weccvd = ( ( v_wcvd + v_wectxm ) * v_educess ) / 100.
*
*--SEcess on CVD
*
*        v_wseccvd  =  ( (  v_wcvd ) * v_zseccvd ) / 100.
*
*--Ecess on customs
*--Ecess on Total Duties
*
*        v_wectd = ( (  v_wbcd +  v_wcvd +  v_weccvd
*                         +  v_wseccvd  ) * v_zectd ) / 100.
*
*--SEcess on Total Duties
*        v_wsectd = ( (  v_wbcd +  v_wcvd +  v_weccvd
*                              +  v_wseccvd  ) * v_zsectd ) / 100.
*
*
*--additional duty amount
*
*        v_wzddty  = ( ( v_totasc +
*                        v_wbcd +
*                        v_wcvd +
*                        v_weccvd +
*                        v_wseccvd +
*                         v_wectd  +
*                         v_wsectd ) * v_zaddty ) / 100.


*--TOTAL DUTY W/O EPCG
        v_tdwepcg =   v_tdwepcg +  zimtab-ZTOTAMNT.
*        zadvimi-zdtsave = V_TDWEPCG - ZADVIMI-ZACPD.     " Commented By Srikanth
        v_actdrpd = v_actdrpd +  zadvimi-zacpd.
        v_totdtval = v_totdtval + zadvimi-zdtsave.
      ELSEIF zimtab-zlity = 'EPC'.
        v_zacsval = v_totasc.
        zadvimh-zdtsav = v_zacsval.
      ENDIF.

    ENDLOOP.
  ENDIF.        "if not i_advimtab is initial

ENDMODULE.                 " STATUS_3002  OUTPUT
