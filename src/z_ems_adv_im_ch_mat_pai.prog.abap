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
      COMMIT WORK.

*      PERFORM save_data_3000 ON COMMIT.
      CLEAR : zadvimh,
              zadvimh,
              zimlic,
              zadvimtab.

*--refreshing all internal tables
      REFRESH :   i_zinboe,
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
                  v_zacsval.
      MESSAGE s037 WITH
      'Updated Successfully'(026).



*---------------------------------------------------------------*
*--when ENTER button is pressed
*---------------------------------------------------------------*
    WHEN 'ENTER'.


*---------------------------------------------------------------*
*--when BACK button pressed
*---------------------------------------------------------------*
    WHEN 'BACK'.

      CLEAR ok_code.
      break pmg-abap02.
      LEAVE TO SCREEN 0.

*---------------------------------------------------------------*
*--when ITEM DETAILS button is pressed
*---------------------------------------------------------------*
    WHEN 'ITEM'.
      CLEAR ok_code.
      REFRESH : i_advimtab.
      LOOP AT i_advimi INTO wa_advimi.
        MOVE-CORRESPONDING wa_advimi TO zadvimtab.
        APPEND zadvimtab TO i_advimtab.
        CLEAR : wa_advimi,
                zadvimtab.
      ENDLOOP.
      IF NOT i_advimtab IS INITIAL.
        CALL SCREEN 3001.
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
      REFRESH :   i_zinboe,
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
                  v_index.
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
                  v_tdwepcg,
                  v_totdtval,
                  v_wbcd,
                  v_wcvd,
                  v_wectxm,
                  v_weccvd,
                  v_wecust,
                  v_weccust,
                  v_wzddty,
                  v_tdwepcg,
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
  UPDATE zadvimh.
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
*&---------------------------------------------------------------------*
*&      Module  boe_check  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE boe_check INPUT.

*--checking the import header details for the BOE Number entered
  SELECT SINGLE *
           FROM zadvimh
           INTO zadvimh
          WHERE zinboe EQ zadvimh-zinboe.

*--if the entered BOE Number does not exist than an error message is
*displayed
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037 WITH zadvimh-zinboe
    'Is Invalid Internal BOE Number'.
  ELSE.
    SELECT SINGLE knumv FROM ekko
                        INTO lv_knumv
                        WHERE ebeln  =  zadvimh-ebeln.
    IF sy-subrc IS INITIAL.
      SELECT * FROM konv INTO TABLE lt_konv
                         WHERE knumv = lv_knumv.
    ENDIF.
    SELECT *
      FROM zadvimi
      INTO TABLE i_advimi
     WHERE zinboe EQ zadvimh-zinboe
       AND vbeln EQ zadvimh-vbeln.

    IF sy-subrc IS INITIAL.
      SELECT *
        FROM zimlic
        INTO TABLE i_imlic
       WHERE zinboe EQ zadvimh-zinboe.
    ENDIF.
  ENDIF.      "IF NOT sy-subrc IS INITIAL.

*  LOOP AT lt_konv WHERE kschl = 'JCDB'
*                     OR kschl = 'JEDB'
*                     OR kschl = 'JSDB'.
*    zadvimh-zacpd = zadvimh-zacpd + lt_konv-kwert.
*  ENDLOOP.
  MOVE zadvimh-zacpd TO v_actdrpd.
ENDMODULE.                 " boe_check  INPUT
