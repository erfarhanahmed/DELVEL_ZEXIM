*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_IM_CR_MAT_3004_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3004  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3004 INPUT.
  CASE ok_code.
    WHEN 'CANCEL'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.
    WHEN 'OK'.
      CLEAR ok_code.
     ZIMTAB-ZTOTAMNT =  zimtab-zcdamt  +
                        zimtab-zcvdamt +
                        zimtab-zedamt  +
                        zimtab-zseccvd +
                        zimtab-zectd  +
                        zimtab-zsectd  +
                        zimtab-zadtam .
      MODIFY i_imtab FROM zimtab transporting zcdamt zcvdamt zedamt
zseccvd zectd zsectd  zadtam ZTOTAMNT
      WHERE zlitno = zimtab-zlitno.
      LEAVE TO SCREEN 0.
*    WHEN 'SAVE'.
*      CLEAR ok_code.
*      MODIFY i_imtab FROM zimtab TRANSPORTING zcvdcash
*                                  WHERE zlitno = zimtab-zlitno.
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_3004  INPUT
*&---------------------------------------------------------------------*
*&      Module  cash_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE cash_chk INPUT.
*--if balance depb value is less than duty value with out cvd
*-- amount than an error message is displayed
  IF zimtab-zcvdcash NE 'X'.
*    IF v_balval GE l_wocvd AND
*           l_balval LT l_wcvd.
*      MESSAGE e037 WITH
*      'Insufficient DPEB Value...CVD Amount Should Be Payed'(013)
*      'By Cash'(007).
*    ENDIF.        "if v_balval lt l_wocvd.
  ENDIF.

ENDMODULE.                 " cash_chk  INPUT
