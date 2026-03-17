
*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_IM_CR_MAT_3004_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3004  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3004 OUTPUT.
  SET PF-STATUS 'Z3004'.
  SET TITLEBAR 'Z3004'.

  IF zimtab-zlity NE 'DEPB'.
    SET PF-STATUS 'Z3004' EXCLUDING 'SAVE'.
  ENDIF.

  LOOP AT SCREEN.
    IF screen-name = 'ZIMTAB-ZSADAMT'.
      screen-input = c_zero.
      screen-active = c_zero.
      MODIFY SCREEN.
    ENDIF.

    IF zimtab-zlity NE 'DEPB'.
      IF screen-name = 'ZIMTAB-ZCVDCASH'.
        screen-input = c_zero.
        screen-active = c_zero.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.

    IF zimtab-zlity NE 'DFCE' AND  zimtab-zlity NE 'EPCG' AND
       zimtab-zlity NE 'DEPB' AND   zimtab-zlity NE 'ADVL'
       AND   zimtab-zlity NE 'FMS'.
      IF screen-name = 'ZIMTAB-ZADTAM'.
        screen-input = c_zero.
        screen-active = c_zero.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.

  ENDLOOP.

  CLEAR : tx_zcdamt,
          tx_zcvdamt,
          tx_zedamt.
  IF zimtab-zlity NE 'EPCG'.
    tx_zcdamt  = 'Customs Duty Amt'.
    tx_zcvdamt = 'CVD Amount'.
    tx_zedamt  = 'Ed.Cess Amount'.
    tx_zectd   = 'ECess on Total Duties'.
    tx_zseccvd = 'SECess on CVD'.
    tx_zsectd  = 'SECess on Total Duties'.
  ELSEIF zimtab-zlity EQ 'EPCG'.
    tx_zcdamt  = 'EPCG Basic Customs'.
    tx_zcvdamt = 'EPCG Cess On Tex.Mech'.
    tx_zedamt  = 'Ecess on Customs'.
    tx_zectd   = 'ECess on Total Duties'.
    tx_zseccvd = 'SECess on CVD'.
    tx_zsectd  = 'SECess on Total Duties'.
  ENDIF.
  zimtab-ztotamnt = zimtab-zcdamt  +
                    zimtab-zcvdamt +
                    zimtab-zedamt  +
                    zimtab-zseccvd +
                    zimtab-zectd   +
                    zimtab-zsectd  +
                    zimtab-zadtam  .

ENDMODULE.                 " STATUS_3004  OUTPUT
