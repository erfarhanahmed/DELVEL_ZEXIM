*&---------------------------------------------------------------------*
*&  Include           Z_EMS_ADV_IM_DP_DBK_PAI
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
