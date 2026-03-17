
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
*--TO GET THE EXCHANGE RATE FROM MASTER
        IF NOT zadvimi-waers IS INITIAL.
          IF zadvimi-kurrf IS INITIAL.
            CLEAR : it_exch,
                    wa_exch.
            SELECT vfrdt
                   exleo
              FROM zexmast
              INTO TABLE it_exch
             WHERE curr = zadvimi-waers
               AND vfrdt LE sy-datum.

            IF sy-subrc IS INITIAL.
              IF NOT it_exch IS INITIAL.
                SORT it_exch BY vfrdt DESCENDING.
                READ TABLE it_exch INTO wa_exch INDEX 1.
                MOVE wa_exch-exleo TO zadvimi-kurrf.
              ENDIF.
            ELSE.
*--TO GET EXCHANGE RATE FROM STANDARD SAP
              CLEAR : it_exch,
                      wa_exch.
              DATA v_date1(10).
              DATA v_fin(8) TYPE c.
              DATA v_apdt TYPE sy-datum.

              MOVE sy-datum TO v_apdt.
              SELECT gdatu
                     ukurs
                FROM tcurr
                INTO TABLE it_exch_t
               WHERE kurst = 'M'
                 AND fcurr = zadvimi-waers
                 AND tcurr = 'INR'.
*                   AND GDATU EQ V_DATE.

              LOOP AT it_exch_t INTO wa_exch_t.
                CALL FUNCTION 'CONVERSION_EXIT_INVDT_OUTPUT'
                  EXPORTING
                    input  = wa_exch_t-gdatu
                  IMPORTING
                    output = v_date1.

                CONCATENATE v_date1+6(4) v_date1+3(2) v_date1+0(2)
                INTO v_fin.
                MOVE v_fin TO wa_exch-vfrdt.
                MOVE wa_exch_t-ukurs TO wa_exch-exleo.
                APPEND wa_exch TO it_exch.
                CLEAR wa_exch.
              ENDLOOP.

              IF NOT it_exch IS INITIAL.
                DELETE it_exch WHERE vfrdt GT v_apdt.
                SORT it_exch BY vfrdt DESCENDING.
                READ TABLE it_exch INTO wa_exch INDEX 1.
                MOVE wa_exch-exleo TO zadvimi-kurrf.
              ENDIF.
            ENDIF.
          ENDIF.
        ENDIF.

*--selecting the rate for that line item from purchase order
*--line item table
        SELECT SINGLE netpr
                 FROM ekpo
                 INTO v_netpr
                WHERE ebeln  EQ zadvimh-ebeln
                  AND ebelp EQ zadvimi-posnr.

*--calculating the net value
        v_intcu = zadvimi-waers.
        zadvimi-netwr = zadvimi-zrqty * v_netpr.
        MOVE sy-datum TO zadvimi-zdocdt.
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
*&---------------------------------------------------------------------*
*&      Module  save_data_3001  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE save_data_3001 INPUT.
  PERFORM save_data_3001 ON COMMIT.
ENDMODULE.                 " save_data_3001  INPUT
*&---------------------------------------------------------------------*
*&      Form  save_data_3001
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM save_data_3001 .
  LOOP AT i_advimi INTO wa_advimi.
    READ TABLE i_imlic INTO wa_imlic WITH KEY
                                          vbeln = wa_advimi-vbeln
                                          posnr = wa_advimi-posnr.
    IF NOT sy-subrc IS INITIAL.
      DELETE i_advimi.
    ENDIF.
  ENDLOOP.
  INSERT zadvimi FROM TABLE i_advimi.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE a037 WITH
    'Process Failed....Try Again With Correct Values'(017).
  ENDIF.


ENDFORM.                    " save_data_3001
