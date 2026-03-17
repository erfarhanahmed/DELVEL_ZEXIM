
*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_IM_CR_MAT_3002_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3002  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3002 INPUT.
  CASE ok_code.


*----------------------------------------------------------------------*
*--when BACK button is pressed
*----------------------------------------------------------------------*

    WHEN 'BACK'.
      CLEAR ok_code.

*--the particular line item in the internal table is modified
*--with values entered in screen.
      READ TABLE i_advimi INTO wa_advimi WITH KEY
                                      posnr = zadvimi-posnr.
      IF sy-subrc IS INITIAL.
        MOVE-CORRESPONDING zadvimi TO wa_advimi.
        MOVE-CORRESPONDING zadvimi TO zadvimtab.
        MODIFY i_advimi FROM wa_advimi INDEX sy-tabix.
        MODIFY i_advimtab FROM zadvimtab INDEX sy-tabix.
        CLEAR : wa_advimi,
                zadvimi,
                zadvimtab.
      ENDIF.


      LEAVE TO SCREEN 0.
*----------------------------------------------------------------------*
*--when ALL button is pressed
*----------------------------------------------------------------------*

    WHEN 'ALL'.
      CLEAR ok_code.
      REFRESH : i_imtab.
      CLEAR : zimtab.

      IF zadvimi-kurrf IS INITIAL.
        tc_cursor-field = 'ZADVIMI-KURRF'.
        MESSAGE s037(zems) WITH
            'Please Enter Exchange Rate'(001).
      ELSE.
        IF NOT zadvimi-zintamt IS INITIAL AND
               zadvimi-zinsex IS INITIAL.
          tc_cursor-field = 'ZADVIMI-ZINSEX'.
          MESSAGE s037(zems) WITH
              'Please Enter Exchange Rate'(001).

        ELSE.

*--the particular line item in the internal table is modified
*--with values entered in screen.
          READ TABLE i_advimi INTO wa_advimi WITH KEY
                                          posnr = zadvimi-posnr.
          IF sy-subrc IS INITIAL.
            MOVE-CORRESPONDING zadvimi TO wa_advimi.
            MOVE-CORRESPONDING zadvimi TO zadvimtab.
            MODIFY i_advimi FROM wa_advimi INDEX sy-tabix.
            MODIFY i_advimtab FROM zadvimtab INDEX sy-tabix.
            CLEAR : wa_advimi,
                    zadvimtab.
          ENDIF.


          LOOP AT i_imlic INTO wa_imlic WHERE
                                        vbeln EQ zadvimh-vbeln AND
                                        posnr EQ zadvimi-posnr.

            IF wa_imlic-zlity = 'ADVL'.
              SELECT zapno
                     zdate
                FROM zadvmrh
                INTO CORRESPONDING FIELDS OF zimtab
                  UP TO 1 ROWS
                WHERE zalno EQ wa_imlic-zalno.
              ENDSELECT.
            ENDIF.

            MOVE-CORRESPONDING wa_imlic TO zimtab.
            APPEND zimtab TO i_imtab.
            CLEAR : wa_imlic,
                    zimtab.

          ENDLOOP.

          CALL SCREEN 3003.
        ENDIF.     "IF zadvimi-zinsex IS INITIAL.
      ENDIF.    "IF zadvimi-kurrf IS INITIAL
*----------------------------------------------------------------------*
*--when ENTER is pressed
*----------------------------------------------------------------------*

    WHEN 'ENTER'.
      CLEAR v_ascval.
      v_netwr = ( zadvimi-netwr * zadvimi-kurrf ) +
                ( zadvimi-zintamt * zadvimi-zinsex ) +
                  zadvimi-zinsamt + zadvimi-zfrtamt.

*      zadvimi-zldchg = ( v_netwr / 100 ).
      zadvimi-zldchg = ( v_netwr * landper ) / 100.
      zadvimi-zacsval = ( zadvimi-netwr * zadvimi-kurrf )
                        + zadvimi-zmschg
                        + zadvimi-zldchg
                        + zadvimi-zfrtamt
                        + zadvimi-zinsamt.
      CLEAR v_ascval.
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_3002  INPUT
*&---------------------------------------------------------------------*
*&      Module  save_data_3002  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE save_data_3002 INPUT.
  PERFORM save_data_3002 ON COMMIT.
ENDMODULE.                 " save_data_3002  INPUT
*&---------------------------------------------------------------------*
*&      Form  save_data_3002
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM save_data_3002 .
  LOOP AT i_advimi INTO wa_advimi.
    READ TABLE i_imlic INTO wa_imlic WITH KEY
                                          vbeln = wa_advimi-vbeln
                                          posnr = wa_advimi-posnr.
    IF NOT sy-subrc IS INITIAL.
      DELETE i_advimi.
    ENDIF.
  ENDLOOP.

  MODIFY zadvimi FROM TABLE i_advimi.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE a037 WITH
    'Process Failed....Try Again With Correct Values'(017).
  ENDIF.

ENDFORM.                    " save_data_3002

*&---------------------------------------------------------------------*
*&      Module  receive_qty_check  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE receive_qty_check INPUT.
*--local variable--*
  DATA : l_balqty  TYPE  zadvimi-lfimg.
  CLEAR : l_balqty.
  READ TABLE i_advimi INTO wa_advimi WITH KEY posnr = zadvimi-posnr.
  IF sy-subrc IS INITIAL.
    READ TABLE i_tempadvimi INTO wa_tempadvimi WITH KEY
                                            vbeln = zadvimi-vbeln
                                            posnr = zadvimi-posnr.
    IF sy-subrc IS INITIAL.
      l_balqty = wa_advimi-lfimg - wa_tempadvimi-zrqty.
    ELSE.
      l_balqty = wa_advimi-lfimg.
    ENDIF.
*    IF zadvimi-zrqty GT wa_advimi-lfimg.
    IF zadvimi-zrqty GT l_balqty.

      CLEAR wa_advimi.
      MESSAGE e037 WITH
      'Received Quantity More than Shipping Quantity'(002).
    ELSE.
      zadvimi-netwr = zadvimi-zrqty * v_netpr.
    ENDIF.
  ENDIF.

ENDMODULE.                 " receive_qty_check  INPUT
*&---------------------------------------------------------------------*
*&      Module  check_amount  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_amount INPUT.
  CLEAR v_netwr1.
  v_netwr1 = zadvimi-zrqty * v_netpr.
  IF zadvimi-netwr GT v_netwr1.
    MESSAGE e037 WITH
     'Net Amount Cannot Exceed Material Cost'(003).
  ELSE.
    zadvimi-zintamt = v_netwr1 - zadvimi-netwr.
  ENDIF.


ENDMODULE.                 " check_amount  INPUT
*&---------------------------------------------------------------------*
*&      Module  add_insamt  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE add_insamt INPUT.
  v_netwr = v_netwr + zadvimi-zinsamt.
ENDMODULE.                 " add_insamt  INPUT
*&---------------------------------------------------------------------*
*&      Module  add_freight  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE add_freight INPUT.
  v_netwr = v_netwr + zadvimi-zfrtamt.
ENDMODULE.                 " add_freight  INPUT
