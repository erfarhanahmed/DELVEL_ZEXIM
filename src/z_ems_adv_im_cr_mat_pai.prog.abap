
*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_IM_CR_MAT_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3000 INPUT.
  CASE ok_code.

*---------------------------------------------------------------*
*--when SAVE button is pressed
*---------------------------------------------------------------*
    WHEN 'SAVE'.
      IF NOT I_IMLIC IS INITIAL.
        COMMIT WORK.
*      PERFORM save_data_3000 ON COMMIT.
        CLEAR : zimlic,
                zadvimtab.

*--refreshing all internal tables
        REFRESH :   i_vbeln,
                    i_advimtab,
                    i_advimi,
                    i_tempadvimi,
                    i_tempadvimi1,
                    i_imlict,
                    i_imlic,
                    i_imtab,
                    i_temp,
                    i_likp,
                    i_lips,
                    i_doc_help,
                    i_doc_help1,
                    i_lichead,
                    i_ekpo,
                    i_depb_help,
                    i_lic.

*--clearing all work areas
        CLEAR :     wa_advimi,
                    wa_imtab,
                    wa_ekpo,
                    wa_vbeln,
                    wa_advmri,
                    wa_temp,
                    wa_lichead,
                    wa_lic,
                    wa_likp,
                    wa_lips,
                    wa_doc_help,
                    wa_doc_help1,
                    wa_imlict,
                    wa_depb_help,
                    wa_imlic,
                    wa_advimtab,
                    wa_tempadvimi,
                    wa_imtabt,
                    wa_imtemp,
                    wa_dfrvi,
                    wa_depbrvi,
                    wa_depbrvh.

*--clearing all work variables
        CLEAR :     ok_code,
                    v_vbeln,
                    v_repid,
                    v_matgrp,
                    v_name1,
                    v_lines,
                    v_qty_flag,
                    v_netpr,
                    v_netwr,
                    v_lando,
                    v_landc,
                    v_dynum,
                    v_ascval,
                    v_totqty,
                    v_inscu,
                    v_frtcu,
                    v_intcu,
                    v_zcd,
                    v_zcvd,
                    v_zsad,
                    v_educess,
                    v_totasc,
                    v_totdtval,
                    v_actdrpd,
                    v_dtunpt,
                    v_cdsave,
                    v_cvdsave,
                    v_sadsave,
                    v_edusave,
                    v_oglval,
                    v_oglcd,
                    v_acesval,
                    v_oglcvd,
                    v_netwr1,
                    v_index,
                    V_TDWEPCG,
                    V_TOTDTVAL,
                    V_WBCD,
                    V_WCVD,
                    V_WECTXM,
                    V_WECCVD,
                    V_WECUST,
                    V_WECCUST,
                    V_WZDDTY,
                    V_TDWEPCG,
                    v_tecess,
                    v_teducess,
                    v_tsad.
        MESSAGE s070(ZEMS) WITH ZADVIMH-ZEXBOE.
        CLEAR : zadvimh.
*        'Licence Attachment Completed Successfully'(014).
      ELSE.
        MESSAGE E036(ZEMS) WITH
          'No Benifit Types Attached'.
      ENDIF.


*---------------------------------------------------------------*
*--when ENTER button is pressed
*---------------------------------------------------------------*
    WHEN 'ENTER'.
*---------------------------------------------------------------*
*--when BACK button pressed
*---------------------------------------------------------------*
    WHEN 'BACK'.

      CLEAR ok_code.
      LEAVE TO SCREEN 0.

*---------------------------------------------------------------*
*--when ITEM DETAILS button is pressed
*---------------------------------------------------------------*
    WHEN 'ITEM'.
      IF i_advimtab IS INITIAL.
        SELECT posnr
               matnr
               arktx
               lfimg
               meins
          INTO CORRESPONDING FIELDS OF TABLE i_advimtab
          FROM lips
         WHERE vbeln EQ zadvimh-vbeln.

*--Getting the line item details from attachment table
*--if any line items of the shipping notification
*--are already attached with licences
*--than those line items are not displayed
        SELECT vbeln
               posnr
               zrqty
          FROM zadvimi
          INTO TABLE i_tempadvimi1
         WHERE vbeln EQ zadvimh-vbeln.

        SORT i_tempadvimi1 BY vbeln posnr.
        IF sy-subrc IS INITIAL.
          LOOP AT i_tempadvimi1 INTO wa_tempadvimi.
            COLLECT wa_tempadvimi INTO i_tempadvimi.
            CLEAR wa_tempadvimi.
          ENDLOOP.
        ENDIF.        "IF sy-subrc IS INITIAL.

      ENDIF.          "IF i_advimtab IS INITIAL.

*--moving the contents line items into another final internal table
      LOOP AT i_advimtab INTO wa_advimtab.

        READ TABLE i_tempadvimi INTO wa_tempadvimi WITH KEY
                                            posnr = wa_advimtab-posnr.
        IF sy-subrc IS INITIAL.
          IF wa_advimtab-lfimg EQ wa_tempadvimi-zrqty.
            DELETE i_advimtab.
            CONTINUE.
          ELSE.
*--added on 18.08.2004
            READ TABLE i_advimi INTO wa_advimi WITH KEY
                                          posnr = wa_advimtab-posnr.
            IF NOT sy-subrc IS INITIAL.
              MOVE-CORRESPONDING wa_advimtab TO wa_advimi.
              MOVE wa_advimtab-meins TO wa_advimi-rmeins.
*          MOVE wa_advimtab-lfimg TO wa_advimi-zrqty.
              wa_advimi-zrqty = wa_advimtab-lfimg - wa_tempadvimi-zrqty.
              MOVE zadvimh-vbeln TO wa_advimi-vbeln.
              MOVE zadvimh-zinboe TO wa_advimi-zinboe.
              APPEND wa_advimi TO i_advimi.
            ENDIF.

            IF wa_advimtab-zrqty IS INITIAL.
              MOVE wa_advimtab-lfimg TO wa_advimtab-zrqty.
              MODIFY i_advimtab FROM wa_advimtab INDEX sy-tabix.
            ENDIF.

*      ENDIF.            "IF sy-subrc IS INITIAL.
            CLEAR : wa_advimtab,
                    wa_advimi.
*--end of addition
          ENDIF.   "IF wa_advimtab-lfimg EQ wa_tempadvimi-zrqty.
        ELSE.

          READ TABLE i_advimi INTO wa_advimi WITH KEY
                                        posnr = wa_advimtab-posnr.
          IF NOT sy-subrc IS INITIAL.
            MOVE-CORRESPONDING wa_advimtab TO wa_advimi.
            MOVE wa_advimtab-meins TO wa_advimi-rmeins.
            MOVE wa_advimtab-lfimg TO wa_advimi-zrqty.
            MOVE zadvimh-vbeln TO wa_advimi-vbeln.
            MOVE zadvimh-zinboe TO wa_advimi-zinboe.
            APPEND wa_advimi TO i_advimi.
          ENDIF.

          IF wa_advimtab-zrqty IS INITIAL.
            MOVE wa_advimtab-lfimg TO wa_advimtab-zrqty.
            MODIFY i_advimtab FROM wa_advimtab INDEX sy-tabix.
          ENDIF.

        ENDIF.            "IF sy-subrc IS INITIAL.
        CLEAR : wa_advimtab,
                wa_advimi.
      ENDLOOP.

      SORT i_advimtab BY posnr.
      SORT i_advimi BY posnr.
      IF NOT i_advimtab IS INITIAL.
        CALL SCREEN 3001.
      ELSE.
        MESSAGE s037 WITH
        'Licence Already Attached to All Items of'(015)
        zadvimh-vbeln.
      ENDIF.

*---------------------------------------------------------------*
*--when REFRESH button pressed
*---------------------------------------------------------------*
    WHEN 'REFRESH'.
      CLEAR : zadvimh,
              zadvimh,
              zimlic,
              zadvimtab.

*--refreshing all internal tables
      REFRESH :   i_vbeln,
                  i_advimtab,
                  i_advimi,
                  i_tempadvimi,
                  i_tempadvimi1,
                  i_imlict,
                  i_imlic,
                  i_imtab,
                  i_temp,
                  i_likp,
                  i_lips,
                  i_doc_help,
                  i_doc_help1,
                  i_lichead,
                  i_ekpo,
                  i_depb_help,
                  i_lic.

*--clearing all work areas
      CLEAR :     wa_advimi,
                  wa_imtab,
                  wa_ekpo,
                  wa_vbeln,
                  wa_advmri,
                  wa_temp,
                  wa_lichead,
                  wa_lic,
                  wa_likp,
                  wa_lips,
                  wa_doc_help,
                  wa_doc_help1,
                  wa_imlict,
                  wa_depb_help,
                  wa_imlic,
                  wa_advimtab,
                  wa_tempadvimi,
                  wa_imtabt,
                  wa_imtemp,
                  wa_dfrvi,
                  wa_depbrvi,
                  wa_depbrvh.

*--clearing all work variables
      CLEAR :     ok_code,
                  v_vbeln,
                  v_repid,
                  v_matgrp,
                  v_name1,
                  v_lines,
                  v_qty_flag,
                  v_netpr,
                  v_netwr,
                  v_lando,
                  v_landc,
                  v_dynum,
                  v_ascval,
                  v_totqty,
                  v_inscu,
                  v_frtcu,
                  v_intcu,
                  v_zcd,
                  v_zcvd,
                  v_zsad,
                  v_educess,
                  v_totasc,
                  v_totdtval,
                  v_actdrpd,
                  v_dtunpt,
                  v_cdsave,
                  v_cvdsave,
                  v_sadsave,
                  v_edusave,
                  v_oglval,
                  v_oglcd,
                  v_acesval,
                  v_oglcvd,
                  v_netwr1,
                  v_index,
                  V_ZACSVAL.

*--clearing all work variables
        CLEAR :     ok_code,
                    v_vbeln,
                    v_repid,
                    v_matgrp,
                    v_name1,
                    v_lines,
                    v_qty_flag,
                    v_netpr,
                    v_netwr,
                    v_lando,
                    v_landc,
                    v_dynum,
                    v_ascval,
                    v_totqty,
                    v_inscu,
                    v_frtcu,
                    v_intcu,
                    v_zcd,
                    v_zcvd,
                    v_zsad,
                    v_educess,
                    v_totasc,
                    v_totdtval,
                    v_actdrpd,
                    v_dtunpt,
                    v_cdsave,
                    v_cvdsave,
                    v_sadsave,
                    v_edusave,
                    v_oglval,
                    v_oglcd,
                    v_acesval,
                    v_oglcvd,
                    v_netwr1,
                    v_index,
                    V_TDWEPCG,
                    V_TOTDTVAL,
                    V_WBCD,
                    V_WCVD,
                    V_WECTXM,
                    V_WECCVD,
                    V_WECUST,
                    V_WECCUST,
                    V_WZDDTY,
                    V_TDWEPCG,
                    v_tecess,
                    v_teducess,
                    v_tsad.
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*&      Module  EXIT_COMMAND  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_command INPUT.
  CASE ok_code.

    WHEN 'EXIT'.
      CLEAR ok_code.
      CALL FUNCTION 'POPUP_TO_CONFIRM'
        EXPORTING
          titlebar       = 'Confirm'(020)
          text_question  = text-019
          text_button_1  = 'Yes'(021)
          text_button_2  = 'No'(022)
        IMPORTING
          answer         = v_answer
        EXCEPTIONS
          text_not_found = 1
          OTHERS         = 2.
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.
      IF v_answer = c_one.
        LEAVE TO SCREEN c_zero.
      ENDIF.

    WHEN 'CANCEL'.
      CLEAR ok_code.
      LEAVE TO SCREEN c_zero.

  ENDCASE.

ENDMODULE.                 " EXIT_COMMAND  INPUT
*&---------------------------------------------------------------------*
*&      Module  get_cursor  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_cursor INPUT.
*--to get the cursor position--*
  GET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line
               AREA  tc_cursor-area.
  CLEAR : v_acpd,
          v_acpd1.

ENDMODULE.                 " get_cursor  INPUT
*&---------------------------------------------------------------------*
*&      Module  check_document  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_document INPUT.
*--checking whether enter Delivery Document number is a valid
*--a valid inbound delivery document number or not
CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
  EXPORTING
    INPUT         = zadvimh-vbeln
 IMPORTING
   OUTPUT        = zadvimh-vbeln
          .

  SELECT SINGLE vbeln
           INTO v_vbeln
           FROM likp
          WHERE vbeln EQ zadvimh-vbeln
            AND lfart EQ 'EL'.

  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037 WITH zadvimh-vbeln
    'Is Not A Valid Inbound Delivery Document'(016).
  ELSE.

*-- if inbound delivery document number, than its corresponding
*--purchase order number is selected
    SELECT vgbel
      INTO zadvimh-ebeln
      FROM lips
        UP TO 1 ROWS
     WHERE vbeln EQ zadvimh-vbeln.
    ENDSELECT.

    SELECT AEDAT
      INTO zadvimh-ZPODT
      FROM EKKO
        UP TO 1 ROWS
     WHERE EBeln EQ zadvimh-ebeln.
    ENDSELECT.

    SELECT LFDAT
     INTO zadvimh-ZIDDT
     FROM SHP_IDX_GDRC
        UP TO 1 ROWS
     WHERE vbeln EQ zadvimh-vbeln.
    ENDSELECT.
  ENDIF.          "if not sy-subrc is initial

ENDMODULE.                 " check_document  INPUT
*&---------------------------------------------------------------------*
*&      Module  get_name  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_name INPUT.
  IF NOT zadvimh-zchcode IS INITIAL.
    SELECT SINGLE name1
             FROM lfa1
             INTO v_name1
            WHERE lifnr EQ zadvimh-zchcode
              AND spras EQ 'EN'.
  ENDIF.

ENDMODULE.                 " get_name  INPUT
*&---------------------------------------------------------------------*
*&      Module  origin_country_name_get  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE origin_country_name_get INPUT.
  IF NOT zadvimh-zorigin IS INITIAL.
    SELECT SINGLE landx
             FROM t005t
             INTO v_lando
            WHERE land1 EQ zadvimh-zorigin
              AND spras EQ 'EN'.
  ENDIF.

ENDMODULE.                 " origin_country_name_get  INPUT
*&---------------------------------------------------------------------*
*&      Module  consign_country_name_get  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE consign_country_name_get INPUT.
  IF NOT zadvimh-zconct IS INITIAL.
    SELECT SINGLE landx
             FROM t005t
             INTO v_landc
            WHERE land1 EQ zadvimh-zconct
              AND spras EQ 'EN'.
  ENDIF.

ENDMODULE.                 " consign_country_name_get  INPUT
*&---------------------------------------------------------------------*
*&      Form  save_data_3000
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM save_data_3000 .
  MOVE sy-datum TO zadvimh-zdocdt.
  INSERT zadvimh.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE a037 WITH
    'Process Failed....Try Again With Correct Values'(017).
  ENDIF.

ENDFORM.                    " save_data_3000
*&---------------------------------------------------------------------*
*&      Module  save_data_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE save_data_3000 INPUT.
  PERFORM save_data_3000 ON COMMIT.

ENDMODULE.                 " save_data_3000  INPUT
