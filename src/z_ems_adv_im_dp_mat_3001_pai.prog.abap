*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_IM_CR_MAT_3001_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3001  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3001 INPUT.
  CASE ok_code.
*----------------------------------------------------------------------*
*--when BACK button is pressed
*----------------------------------------------------------------------*

    WHEN 'BACK'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.

*----------------------------------------------------------------------*
*--when MORE button is pressed
*----------------------------------------------------------------------*

    WHEN 'MORE'.
      CLEAR ok_code.
      READ TABLE i_advimi  INTO zadvimi INDEX tc_cursor-line.

      IF sy-subrc IS INITIAL.
*--selecting the currency key for that purchase order
        SELECT SINGLE waers
                 FROM ekko
                 INTO zadvimi-waers
                WHERE ebeln EQ zadvimh-ebeln.

*--selecting the rate for that line item from purchase order
*--line item table
        SELECT SINGLE netpr
                 FROM ekpo
                 INTO v_netpr
                WHERE ebeln  EQ zadvimh-ebeln
                  AND ebelp EQ zadvimi-posnr.

*--calculating the net value
        v_intcu = zadvimi-waers.
*        zadvimi-netwr = zadvimi-zrqty * v_netpr.

        CLEAR v_netwr.

        SELECT SINGLE zcd
              zcvd
              zsad
              zeducess
              zsetd
              zetd
              zsecvd
              zaddty
              zecess
              zecd
              zctm
              zecoc
         INTO (v_zcd,
               v_zcvd,
               v_zsad,
               v_educess,
               v_zsectd,
               v_zectd,
               v_zseccvd,
               v_zaddty,
               v_zecess,
               v_zecd,
               v_zctm,
               v_zecoc)
         FROM  zmmast
        WHERE matnr EQ zadvimi-matnr.

        CALL SCREEN 3002.
      ENDIF.

*----------------------------------------------------------------------*
*--when CUT button is pressed
*----------------------------------------------------------------------*

    WHEN 'CUT'.
      CLEAR ok_code.
      LOOP AT i_advimtab INTO wa_advimtab WHERE sel = 'X'.
        READ TABLE i_advimi INTO wa_advimi WITH KEY
                                  posnr = wa_advimtab-posnr.
        IF sy-subrc IS INITIAL.
          DELETE i_advimi INDEX sy-tabix.
          CLEAR wa_advimi.
        ENDIF.
        DELETE i_advimtab.
        CLEAR wa_advimtab.
      ENDLOOP.



  ENDCASE.

ENDMODULE.                 " USER_COMMAND_3001  INPUT
*&---------------------------------------------------------------------*
*&      Module  UPDATE_ADVIMTAB  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_advimtab INPUT.
*--modifying the table control
  MODIFY i_advimtab FROM zadvimtab INDEX shiptab-current_line.
ENDMODULE.                 " UPDATE_ADVIMTAB  INPUT
