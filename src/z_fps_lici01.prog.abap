*&---------------------------------------------------------------------*
*&  Include           Z_FPS_LICI01
*&---------------------------------------------------------------------*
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
      IF sy-tcode = 'ZFPS02'.
        IF NOT wzFPS-datab IS INITIAL.
          SELECT *
          FROM zFPS
          INTO wa_zFPS
          WHERE datab LT wzFPS-datab
          ORDER BY datab ASCENDING.
          ENDSELECT.
          IF sy-subrc IS INITIAL.
            UPDATE zFPS
            SET datbi = wzFPS-datbi
            WHERE  datab = wa_zFPS-datab.
          ENDIF.
          DELETE FROM zFPS WHERE
                  datab = wzFPS-datab.
          IF sy-subrc IS INITIAL.
            MESSAGE s005(zFPS).
          ENDIF.
          LEAVE TO TRANSACTION sy-tcode.
        ENDIF.
      ENDIF.
  ENDCASE.



ENDMODULE.                 " USER_COMMAND_0100  INPUT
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
*&      Module  VALIDATE_ENTRIES  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE validate_entries INPUT.
IF sy-tcode = 'ZFPSL01'.
    SELECT SINGLE *
    FROM zFPS
    INTO wa_zFPS
    WHERE datab EQ wzFPS-datab.
    IF sy-subrc IS INITIAL.
      MESSAGE e001(zFPS).
    ENDIF.
  ELSEIF sy-tcode = 'ZFPSL02'.
    SELECT *
    FROM zFPS
    INTO wa_zFPS
    UP TO 1 ROWS
    WHERE datab GE wzFPS-datab
    ORDER BY datab ASCENDING.
    ENDSELECT.
    IF sy-subrc IS INITIAL.
      wzFPS = wa_zFPS.
    ELSE.
      MESSAGE e002(zFPS).
    ENDIF.
  ELSEIF sy-tcode = 'ZFPSL03'.
    SELECT *
    FROM zFPS
    INTO wa_zFPS
    UP TO 1 ROWS
    WHERE datab GE wzFPS-datab
    ORDER BY datab ASCENDING.
    ENDSELECT.
    IF sy-subrc IS INITIAL.
      wzFPS = wa_zFPS.
    ELSE.
      MESSAGE e002(zFPS).
    ENDIF.
  ENDIF.

ENDMODULE.                 " VALIDATE_ENTRIES  INPUT
*&---------------------------------------------------------------------*
*&      Form  SAVE_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM save_data .
   IF NOT wzFPS-datab IS INITIAL
  AND wzFPS-FPSr IS NOT  INITIAL.
    IF sy-tcode = 'ZFPSL01'.
      SELECT *
      FROM zFPS
       INTO wa_zFPS
      UP TO 1 ROWS
      ORDER BY datab DESCENDING.
      ENDSELECT.
      IF sy-subrc IS INITIAL.
        IF  wzFPS-datab GE wa_zFPS-datab.
          MOVE wzFPS-datab TO v_validfrom.
          v_validfrom = v_validfrom - 1.
          UPDATE zFPS
          SET datbi = v_validfrom
          WHERE FPSln = 'FPS'
          AND datab = wa_zFPS-datab.

          wzFPS-FPSln = 'FPS'.
          MOVE v_validto TO wzFPS-datbi.
          MOVE sy-uname TO wzFPS-ernam.
          MOVE sy-datum TO wzFPS-erdat.
          MODIFY zFPS FROM wzFPS.
          IF sy-subrc IS INITIAL.
            MESSAGE s004(zFPS).
          ENDIF.
        ELSE.
          SELECT *
           FROM zFPS
            INTO wa_zFPS1
           UP TO 1 ROWS
           WHERE datab LE wzFPS-datab
           ORDER BY datab DESCENDING.
          ENDSELECT.
        ENDIF.
        MOVE wzFPS-datab TO v_validfrom.
        v_validfrom = v_validfrom - 1.
        UPDATE zFPS
        SET datbi = v_validfrom
        WHERE FPSln = 'FPS'
        AND datab = wa_zFPS1-datab.
        wzFPS-FPSln = 'FPS'.
        MOVE sy-uname TO wzFPS-ernam.
        MOVE sy-datum TO wzFPS-erdat.
        SELECT *
            FROM zFPS
             INTO wa_zFPS1
            UP TO 1 ROWS
            WHERE datab GT wzFPS-datab.
        ENDSELECT.
        IF sy-subrc IS INITIAL.
          wzFPS-datbi = wa_zFPS1-datab.
          wzFPS-datbi = wzFPS-datbi - 1.
          MODIFY zFPS FROM wzFPS.
        ENDIF.
      ELSE.
        MOVE v_validto TO wzFPS-datbi.
        MOVE sy-uname TO wzFPS-ernam.
        MOVE sy-datum TO wzFPS-erdat.
        wzFPS-FPSln = 'FPS'.
        MODIFY zFPS FROM wzFPS.
        IF sy-subrc IS INITIAL.
          MESSAGE s004(zFPS).
        ENDIF.
      ENDIF.
    ELSEIF sy-tcode = 'ZFPSL02'.
      UPDATE zFPS
          SET FPSr = wzFPS-FPSr
          WHERE datab = wzFPS-datab
          AND datbi = wzFPS-datbi.
      IF sy-subrc IS INITIAL.
        MESSAGE s003(zFPS).
      ENDIF.

    ENDIF.

  ENDIF.
  LEAVE TO TRANSACTION sy-tcode.

ENDFORM.                    " SAVE_DATA
