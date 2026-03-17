*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_IM_CR_MAT_3001_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3001  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3001 OUTPUT.
  SET PF-STATUS 'Z3001'.
  SET TITLEBAR 'Z3001'.
  DESCRIBE TABLE i_advimtab LINES shiptab-lines.
***    V_WBCD   = ( V_TOTASC * V_ZCD ) / 100.
***    V_WCVD   = ( ( V_TOTASC + V_WBCD ) * V_ZCVD ) / 100.
***    V_WECTXM = ( ( V_TOTASC + V_WBCD ) * V_ZCTM ) / 100.
***    V_WECCVD = ( ( V_WCVD + V_WECTXM )   * V_ZSAD ) / 100.
***    V_WECUST =
***    ( ( V_WBCD + V_WCVD + V_WECTXM + V_WECCVD ) * V_EDUCESS ) / 100.
***    V_TDWEPCG = V_WBCD + V_WCVD + V_WECTXM + V_WECCVD + V_WECUST.
  CLEAR : v_totasc,
*          v_totdtval,
*          v_actdrpd,
          zadvimh-zdtval,
          v_depbcr,
*          zadvimh-zacpd,
          zadvimh-zdecrd.
clear v_actdrpd.
    LOOP AT i_advimi INTO wa_advimi.
      v_totasc = v_totasc + wa_advimi-zacsval.
***      v_totdtval = v_totdtval + wa_advimi-zdtsave.
      v_actdrpd = v_actdrpd + wa_advimi-zacpd.
      v_depbcr = v_depbcr + wa_advimi-zdecrd.
      CLEAR wa_advimi.
    ENDLOOP.
*prakash
    break pmg-abap02.
    if  v_totdtval is initial.
   MOVE zadvimh-zdtsav TO v_totdtval .
   endif.
   break pmg-abap02.
    MOVE v_actdrpd TO zadvimh-zacpd.
    MOVE v_depbcr TO zadvimh-zdecrd.
    IF zimtab-zlity = 'EPCG'.
      V_TOTDTVAL = V_TDWEPCG - V_ACTDRPD.
    ELSE.
    ENDIF.
break pmg-abap02.
*    ZADVIMH-ZDTSAV = V_TOTDTVAL.


ENDMODULE.                 " STATUS_3001  OUTPUT
