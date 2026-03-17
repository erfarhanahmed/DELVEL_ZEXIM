*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_3002_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0110_3002  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0110_3002 OUTPUT.
*  SET PF-STATUS 'xxxxxxxx'.
*  SET TITLEBAR 'xxx'.
*LOOP AT SCREEN.
*  IF V_FLAG = C_1.
*  IF SCREEN-GROUP1 = 'GP'.
*    SCREEN-INPUT = C_ONE.
*    MODIFY SCREEN.
*  ENDIF.      "IF SCREEN-GROUP1 = 'GP'
*  ENDIF.    "IF V_FLAG = C_1.
*ENDLOOP.
  DESCRIBE TABLE i_advitm LINES zinvtab-lines.

      "+ BOC added by Rajesh_Rathod on 04.12.2023
    IF ZADVMUTH1-MODBDATE is INITIAL.

     select SINGLE MODBDATE from ZADVMUTH1 INTO ZADVMUTH1-MODBDATE WHERE  vbeln = zadvmuth-vbeln
          and  MODBDATE NE '00000000'.
*                                                                    and    ZLITY = 'DBK'.
        ENDIF.
   "+ EOC added by Rajesh_Rathod on 04.12.2023

ENDMODULE.                 " STATUS_0110_3002  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  MOVE_DATA  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE move_data OUTPUT.
  WRITE wa_advitm-bill_price TO rate_dec5 CURRENCY f_waerk.
  WRITE wa_advitm-bill_value TO value_dec5 CURRENCY f_waerk.
ENDMODULE.                 " MOVE_DATA  OUTPUT
