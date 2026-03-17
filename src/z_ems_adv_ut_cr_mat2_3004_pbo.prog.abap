*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_3004_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0110_3004  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0110_3004 OUTPUT.
*  SET PF-STATUS 'xxxxxxxx'.
*  SET TITLEBAR 'xxx'.

  LOOP AT SCREEN.
    IF v_flag EQ c_1.
      IF screen-group1 = 'GP'.
        screen-input = c_one.
        MODIFY SCREEN.
      ENDIF.          "if screen-group1 = 'GP'
    ENDIF.        "IF V_FLAG EQ C_1
*--If document currency is other than USD then this field must be
*--displayed Else hyding
    IF wa_head-waerk EQ 'USD'.
      IF screen-name = 'ZADVMUTH-ZBFOBUSD'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'V_USD'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'ZADVMUTH-USEXRT'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
    ELSE.
      IF screen-name = 'ZADVMUTH-USEXRT'.
        screen-input = 1.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
* commented by rammahesh
*    IF SCREEN-NAME = 'ZADVMUTH-ZBRCDT'.
*      SCREEN-REQUIRED = 1.
*      MODIFY SCREEN.
*    ENDIF.
* end of comment
  ENDLOOP.

  LOOP AT SCREEN.
    IF sin = 'X'.
      IF screen-group2 = 'GP2'.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
    ELSEIF mul = 'X'.
      IF screen-group2 = 'GP2'.
        screen-active = 1.
        screen-input = 1.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
  ENDLOOP.

  LOOP AT SCREEN.
    IF screen-group3 = 'GP3'.
      screen-input = 0.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.

  IF i_brcdet IS INITIAL.
    DATA item(3) TYPE n VALUE IS INITIAL.
    IF NOT zadvmuth-vbeln IS INITIAL.
      SELECT vbeln
             buzei
             wrbtr
             dmbtr
             budat
             bldat
        FROM bsid
        INTO CORRESPONDING FIELDS OF TABLE i_brcdet
       WHERE vbeln = zadvmuth-vbeln
         AND blart = 'DA'.

      IF NOT i_brcdet IS INITIAL.
        LOOP AT i_brcdet INTO zsbrcdet.
          IF wa_head-waerk = 'USDN'.
            zsbrcdet-wrbtr = zsbrcdet-wrbtr / 1000.
          ENDIF.
          zsbrcdet-exrt = zsbrcdet-dmbtr / zsbrcdet-wrbtr.
          zsbrcdet-buzei = item + 10.
          MODIFY i_brcdet FROM zsbrcdet INDEX sy-tabix.
          CLEAR zsbrcdet.
        ENDLOOP.
      ENDIF.
    ENDIF.
  ENDIF.
  DESCRIBE TABLE i_brcdet LINES tc_brc-lines.
  v_bankl1 = zadvmuth-bankl .
  zadvmuth-banka = zadvmuth1-znbname.
ENDMODULE.                 " STATUS_0110_3004  OUTPUT
