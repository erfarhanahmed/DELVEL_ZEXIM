*&---------------------------------------------------------------------*
*&  Include           Z_EMS_ADV_IM_CR_DBK_PAI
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
*&      Module  CHECK_DOCUMENT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_document INPUT.

*--checking whether enter Delivery Document number is a valid
*--a valid inbound delivery document number or not
  SELECT SINGLE vbeln
           INTO v_vbeln
           FROM likp
          WHERE vbeln EQ zadvddb-vbeln
            AND lfart EQ 'EL'.

  IF NOT sy-subrc IS INITIAL.
    MESSAGE 'Is Not A Valid Inbound Delivery Document' TYPE 'E'.
*    WITH zadvimh-vbeln
*    'Is Not A Valid Inbound Delivery Document'(016).
  ELSE.

*-- if inbound delivery document number, than its corresponding
*--purchase order number is selected
    SELECT SINGLE vgbel
      INTO zadvddb-ebeln
      FROM lips
     WHERE vbeln EQ zadvddb-vbeln.
    IF NOT zadvddb-ebeln IS INITIAL.
      SELECT SINGLE rbkp~belnr
             rbkp~bldat
             INTO (zadvddb-zvbeln, zadvddb-zinvdt)
             FROM rbkp AS rbkp
             INNER JOIN rseg AS rseg
             ON rbkp~belnr = rseg~belnr
             WHERE rseg~ebeln = zadvddb-ebeln.

      SELECT SINGLE lfimg
                    meins
                    ntgew
                    arktx
                    FROM lips
                    INTO (zadvddb-zqty,
                          zadvddb-zuom,
                          zadvddb-zntgew,
                          zadvddb-zdesc)
                    WHERE vbeln = zadvddb-vbeln.
    ENDIF.
  ENDIF.          "if not sy-subrc is initial


ENDMODULE.                 " CHECK_DOCUMENT  INPUT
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
*&---------------------------------------------------------------------*
*&      Module  CHECK_AMOUNT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_amount INPUT.
  IF NOT zadvddb-zdbkamt IS INITIAL
  AND NOT zadvddb-zexrate IS INITIAL.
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
      IF v_answer = C_ONE.
        LEAVE TO SCREEN 0.
        CLEAR v_answer.
      ENDIF.

    WHEN 'CANCEL'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.

  ENDCASE.

ENDMODULE.                 " EXIT  INPUT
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

    INSERT zadvddb.
    IF sy-subrc IS INITIAL.
      MESSAGE 'Record saved successfully' TYPE 'S'.
    ENDIF.
    CLEAR v_answer.
  ENDIF.

ENDFORM.                    " SAVE_DATA
