*&---------------------------------------------------------------------*
*&  Include           Z_FMS_LICI01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  TC_CURSOR_GET  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE tc_cursor_get INPUT.
  GET CURSOR FIELD tc_cursor-field
                    LINE tc_cursor-line.

ENDMODULE.                 " TC_CURSOR_GET  INPUT
*&---------------------------------------------------------------------*
*&      Module  MOVE_TC_IFMS  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE move_tc_ifms INPUT.

ENDMODULE.                 " MOVE_TC_IFMS  INPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.

  CASE ok_code.
    WHEN 'SAVE'.
      CLEAR ok_code.
      PERFORM save_data.
    WHEN 'BACK'.
      CLEAR ok_code.
      LEAVE PROGRAM.
    WHEN 'EXIT'.
      CLEAR ok_code.
      LEAVE PROGRAM.
    WHEN 'CANCEL'.
      CLEAR ok_code.
      LEAVE PROGRAM.
    WHEN 'DEL'.
      IF sy-tcode = 'ZSE02'.
        IF NOT wzfms-datab IS INITIAL.
          SELECT *
              FROM ztsem
              INTO wa_zfms
            WHERE datab LT wzfms-datab
            ORDER BY datab ASCENDING.
          ENDSELECT.
          IF sy-subrc IS INITIAL.
            UPDATE ztsem SET datbi = wzfms-datbi
                       WHERE datab = wa_zfms-datab.
          ENDIF.
          DELETE FROM ztsem WHERE
                  datab = wzfms-datab.
          IF sy-subrc IS INITIAL.
            MESSAGE s005(zfms).
          ENDIF.
          LEAVE TO TRANSACTION sy-tcode.
        ENDIF.
      ENDIF.
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*&      Module  VALIDATE_ENTRIES  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE validate_entries INPUT.
  IF sy-tcode = 'ZSE01'.
    SELECT SINGLE *
      FROM ztsem
      INTO wa_zfms
    WHERE datab EQ wzfms-datab.
    IF sy-subrc IS INITIAL.
      MESSAGE e001(zfms).
    ENDIF.
  ELSEIF sy-tcode = 'ZSE02'.
    SELECT *
        FROM ztsem
        INTO wa_zfms
        UP TO 1 ROWS
      WHERE datab GE wzfms-datab
      ORDER BY datab ASCENDING.
    ENDSELECT.
    IF sy-subrc IS INITIAL.
      wzfms = wa_zfms.
    ELSE.
      MESSAGE e002(zfms).
    ENDIF.
  ELSEIF sy-tcode = 'ZSE03'.
    SELECT *
        FROM ztsem
        INTO wa_zfms
        UP TO 1 ROWS
      WHERE datab GE wzfms-datab
      ORDER BY datab ASCENDING.
    ENDSELECT.
    IF sy-subrc IS INITIAL.
      wzfms = wa_zfms.
    ELSE.
      MESSAGE e002(zfms).
    ENDIF.
  ENDIF.


ENDMODULE.                 " VALIDATE_ENTRIES  INPUT
*&---------------------------------------------------------------------*
*&      Module  F4HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE f4help INPUT.
  v_repid     =  sy-cprog.
  v_dynnr  =   sy-dynnr.
  SELECT * FROM ztsem
     INTO TABLE i_f4zfms.
*
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'DATAB'
      dynpprog        = v_repid
      dynpnr          = v_dynnr
      dynprofield     = 'I_F4ZFMS-DATAB'
      value_org       = 'S'
    TABLES
      value_tab       = i_f4zfms[]
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.

  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDMODULE.                 " F4HELP  INPUT
*&---------------------------------------------------------------------*
*&      Module  EXIT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit INPUT.
  CASE ok_code.
    WHEN 'BACK'.
      CLEAR ok_code.
      LEAVE PROGRAM.
    WHEN 'EXIT'.
      CLEAR ok_code.
      LEAVE PROGRAM.
    WHEN 'CANCEL'.
      CLEAR ok_code.
      LEAVE PROGRAM.
  ENDCASE.
ENDMODULE.                 " EXIT  INPUT
*&---------------------------------------------------------------------*
*&      Module  LEAVE_SCREEN  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE leave_screen INPUT.
  LEAVE TO SCREEN 0.
ENDMODULE.                 " LEAVE_SCREEN  INPUT
