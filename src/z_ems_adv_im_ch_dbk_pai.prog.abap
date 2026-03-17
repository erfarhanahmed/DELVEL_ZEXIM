*&---------------------------------------------------------------------*
*&  Include           Z_EMS_ADV_IM_CH_DBK_PAI
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
  CASE ok_code.
    WHEN 'BACK'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.
    WHEN 'SAVE'.
      PERFORM save_data.
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*&      Module  EXIT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit INPUT.

  CASE ok_code.

    WHEN 'EXIT'.
      CLEAR ok_code.
      CALL FUNCTION 'POPUP_TO_CONFIRM'
        EXPORTING
          titlebar       = 'Confirm'(020)
          text_question  = 'Do you really want to exit'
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
        LEAVE TO SCREEN 0.
        CLEAR v_answer.
      ENDIF.

    WHEN 'CANCEL'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.

  ENDCASE.

ENDMODULE.                 " EXIT  INPUT
*&---------------------------------------------------------------------*
*&      Module  GET_DETAILS  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_details INPUT.

  IF NOT zadvddb-vbeln IS INITIAL.

    SELECT SINGLE *
           FROM zadvddb
           INTO zadvddb
           WHERE vbeln = zadvddb-vbeln.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE 'Document does not exist' TYPE 'E'.
    ENDIF.

  ENDIF.

ENDMODULE.                 " GET_DETAILS  INPUT
*&---------------------------------------------------------------------*
*&      Form  SAVE_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM save_data .

  CALL FUNCTION 'POPUP_TO_CONFIRM'
    EXPORTING
      titlebar       = 'Confirm'(020)
      text_question  = 'Do you really want to save'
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
  IF v_answer = 1.
    MODIFY zadvddb.
    IF sy-subrc IS INITIAL.
      MESSAGE 'Record saved successfully' TYPE 'S'.
      LEAVE TO SCREEN 0.
    ENDIF.
    CLEAR v_answer.
  ENDIF.


ENDFORM.                    " SAVE_DATA
*&---------------------------------------------------------------------*
*&      Module  CHECK_AMOUNT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_amount INPUT.

  IF NOT zadvddb-zdbkamt IS INITIAL
  AND NOT zadvddb-zexrate IS INITIAL .
    zadvddb-zdbkamtl = zadvddb-zdbkamt  * zadvddb-zexrate.
  ELSE.
    CLEAR : zadvddb-zexrate, zadvddb-zdbkamtl, zadvddb-zvalbck.
  ENDIF.
  IF NOT zadvddb-zdbkamtl IS INITIAL
  AND NOT zadvddb-zdback IS INITIAL.
    zadvddb-zvalbck =  ( zadvddb-zdbkamtl * zadvddb-zdback ) / 100.
  ENDIF.

ENDMODULE.                 " CHECK_AMOUNT  INPUT
*&---------------------------------------------------------------------*
*&      Module  GET_AMOUNT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_amount INPUT.

  IF NOT zadvddb-zdbkamt IS INITIAL
  AND  NOT zadvddb-zexrate IS INITIAL.
    zadvddb-zdbkamtl = zadvddb-zdbkamt  * zadvddb-zexrate.
  ELSE.
    CLEAR zadvddb-zdbkamtl.
  ENDIF.
  IF NOT zadvddb-zdbkamtl IS INITIAL
  AND NOT zadvddb-zdback IS INITIAL.
    zadvddb-zvalbck =  ( zadvddb-zdbkamtl * zadvddb-zdback ) / 100.
  ENDIF.

ENDMODULE.                 " GET_AMOUNT  INPUT
*&---------------------------------------------------------------------*
*&      Module  GET_VALUE  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_value INPUT.

  IF NOT zadvddb-zdbkamtl IS INITIAL
  AND NOT zadvddb-zdback IS INITIAL.
    zadvddb-zvalbck =  ( zadvddb-zdbkamtl * zadvddb-zdback ) / 100.
  ELSE.
    CLEAR zadvddb-zvalbck.
  ENDIF.

ENDMODULE.                 " GET_VALUE  INPUT
