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
  ENDLOOP.

  LOOP AT SCREEN.

*{   INSERT         &$&$&$&$                                          1
* commented by rmg
*}   INSERT
*    IF SCREEN-NAME = 'ZADVMUTH-ZBRCDT'.
*      SCREEN-REQUIRED = 1.
*      MODIFY SCREEN.
*    ENDIF.
*{   INSERT         &$&$&$&$                                          2
* end of comment
*}   INSERT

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

*  LOOP AT SCREEN.
*    IF screen-group3 = 'GP3'.
*      screen-input = 0.
*      MODIFY SCREEN.
*    ENDIF.
*  ENDLOOP.

ENDMODULE.                 " STATUS_0110_3004  OUTPUT
