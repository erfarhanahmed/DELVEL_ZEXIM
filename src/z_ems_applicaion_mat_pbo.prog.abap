*----------------------------------------------------------------------*
***INCLUDE Z_EMS_APPLICAION_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3000 OUTPUT.
  SET PF-STATUS 'ZAPPL'.

  GET PARAMETER ID 'TEMP' FIELD v_tempcode.
*--if application create mode
  IF v_tempcode EQ 'APCR'.
    SET TITLEBAR 'ZAPPL'.
  ENDIF.

*--if application change mode
  IF v_tempcode EQ 'APCH'.
    SET TITLEBAR 'ZAPPL_CH' WITH 'Application Change'.
  ENDIF.

*--if licence receive create mode
  IF v_tempcode EQ 'RVCR'.
    SET TITLEBAR 'ZAPPL_CH' WITH 'Receipt - Create'.
  ENDIF.

*--if licence receive change mode
  IF v_tempcode EQ 'RVCH'.
    SET TITLEBAR 'ZAPPL_CH' WITH 'Receipt - Change'.
  ENDIF.

  IF v_tempcode EQ 'RVDP'.
    SET TITLEBAR 'ZAPPL_CH' WITH 'Receipt - Display'.
  ENDIF.

*--if licence utilization create mode
  IF v_tempcode EQ 'UTCR'.
    SET TITLEBAR 'ZAPPL_CH' WITH 'Utilization'.
  ENDIF.

*--if licence application display mode
  IF v_tempcode EQ 'APDP'.
    SET TITLEBAR 'ZAPPL_CH' WITH  'Application Display'.
  ENDIF.

*--if licence print mode
  IF v_tempcode EQ 'APPT'.
    SET TITLEBAR 'ZAPPL_CH' WITH  'Application Printing'.
  ENDIF.
*--if ADVL redumption create mode
  IF v_tempcode EQ 'RCREAT'.
    SET TITLEBAR 'ZAPPL_CH' WITH  'Advance Licence Redemption Create'.
  ENDIF.

*--if ADVL redumption change mode
  IF v_tempcode EQ 'RCHANG'.
    SET TITLEBAR 'ZAPPL_CH' WITH  'Advance Licence Redemption Change'.
  ENDIF.

*--if ADVL redumption display mode
  IF v_tempcode EQ 'RDISP'.
    SET TITLEBAR 'ZAPPL_CH' WITH  'Advance Licence Redemption Dispay'.
  ENDIF.

*--if DFIA redumption create mode
  IF v_tempcode EQ 'DFRCRE'.
    SET TITLEBAR 'ZAPPL_CH' WITH  'Duty Free Import Authorization Redemption Create'.
  ENDIF.

*--if DFIA redumption change mode
  IF v_tempcode EQ 'DFRCHA'.
    SET TITLEBAR 'ZAPPL_CH' WITH  'Duty Free Import Authorization Redemption Change'.
  ENDIF.

*--if DFIA redumption display mode
  IF v_tempcode EQ 'DFRDIS'.
    SET TITLEBAR 'ZAPPL_CH' WITH  'Duty Free Import Authorization Redemption Dispay'.
  ENDIF.


*--if EPCG redumption create mode
  IF v_tempcode EQ 'ERECR'.
    SET TITLEBAR 'ZAPPL_CH' WITH  'EPCG Licence Redemption Create'.
  ENDIF.

*--if EPCG redumption change mode
  IF v_tempcode EQ 'ERECH'.
    SET TITLEBAR 'ZAPPL_CH' WITH  'EPCG Licence Redemption Change'.
  ENDIF.

*--if EPCG redumption display mode
  IF v_tempcode EQ 'EREDP'.
    SET TITLEBAR 'ZAPPL_CH' WITH  'EPCG Licence Redemption Dispay'.
  ENDIF.

*--if depb sale create mode
  IF v_tempcode EQ 'SALECR'.
    SET TITLEBAR 'ZAPPL_CH' WITH 'DEPB Sale Create'.
  ENDIF.

*--if depb sale Change mode
  IF v_tempcode EQ 'SALECH'.
    SET TITLEBAR 'ZAPPL_CH' WITH 'DEPB Sale Change'.
  ENDIF.

*--if depb sale Display mode
  IF v_tempcode EQ 'SALEDP'.
    SET TITLEBAR 'ZAPPL_CH' WITH 'DEPB Sale Display'.
  ENDIF.

*------------------------------------*
*   DEPB Purchase Statuses           *
*------------------------------------*
*--if depb Purchase create mode
  IF v_tempcode EQ 'DPURCR'.
    SET TITLEBAR 'ZAPPL_CH' WITH 'DEPB Purchase Create'.
  ENDIF.

*--if depb Purchase Change mode
  IF v_tempcode EQ 'DPURCH'.
    SET TITLEBAR 'ZAPPL_CH' WITH 'DEPB Purchase Change'.
  ENDIF.

*--if depb Purchase Display mode
  IF v_tempcode EQ 'DPURDP'.
    SET TITLEBAR 'ZAPPL_CH' WITH 'DEPB Purchase Display'.
  ENDIF.


  LOOP AT SCREEN.
    IF v_tempcode EQ 'RCREAT' OR
       v_tempcode EQ 'RCHANG' OR
       v_tempcode EQ 'RDISP'  OR
       v_tempcode EQ 'SALECR' OR
       v_tempcode EQ 'SALECH' OR
       v_tempcode EQ 'SALEDP' OR
       v_tempcode EQ 'DPURCR' OR
       v_tempcode EQ 'DPURCH' OR
       v_tempcode EQ 'DPURDP' OR
       v_tempcode EQ 'ERECR' OR
       v_tempcode EQ 'ERECH' OR
       v_tempcode EQ 'EREDP' OR
       v_tempcode eq 'DFRCRE' OR
       v_tempcode eq 'DFRCHA' OR
       v_tempcode eq 'DFRDIS'.
      IF screen-name = 'V_LITY'.
        screen-input = '0'.
        screen-active = '0'.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
  ENDLOOP.



ENDMODULE.                 " STATUS_3000  OUTPUT
