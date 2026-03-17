*&---------------------------------------------------------------------*
*&  Include           Z_EMS_EPCG_RC_CRE_PAI                            *
*&---------------------------------------------------------------------*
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
ENDMODULE.                 " get_cursor  INPUT
*&---------------------------------------------------------------------*
*&      Module  exit_screen  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_screen INPUT.
  LEAVE TO SCREEN 0.
ENDMODULE.                 " exit_screen  INPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_1000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_1000 INPUT.
  CASE ok_code.
    WHEN 'REFR'.
      CLEAR : ZEPCGH,
              ITAB,
              ITAB[],
              OK_CODE,
              V_CURR,
              V_ZDESC,
              V_LINES,
              V_POSNR,
              V_ZAPNO,
              TC_CURSOR,
              TC_LINES,
              TC_CURSOR_LINE,
              V_CODE.
    WHEN 'BACK'.
      LEAVE TO SCREEN 0.
      CLEAR : ZEPCGH,
              ITAB,
              ITAB[],
              OK_CODE,
              V_CURR,
              V_ZDESC,
              V_LINES,
              V_POSNR,
              V_ZAPNO,
              TC_CURSOR,
              TC_LINES,
              TC_CURSOR_LINE,
              V_CODE.
    WHEN 'ENTER'.
      IF NOT zepcgh-zaLno IS INITIAL.
        IF V_CODE = 0.
          V_CODE = 1.
            SELECT SINGLE *
                     FROM zepcgh
                    WHERE bukrs = V_bukrs
                      AND zaLno = zepcgh-zaLno.

            SELECT *
              FROM zepcgi
              INTO CORRESPONDING FIELDS OF TABLE itab
             WHERE bukrs = V_bukrs
               AND zapno = zepcgh-zapno.
        ENDIF.
      ENDIF.

      IF NOT zepcgh-zport IS INITIAL.
        SELECT SINGLE zdesc
                 FROM ZETPORT
                 INTO v_zdesc
                WHERE zport = zepcgh-zport.
      ENDIF.

      WHEN 'SAVE'.
        MODIFY ZEPCGH.
        IF SY-SUBRC IS INITIAL.
          IF V_FLAG = 'CR'.
            MESSAGE 'Redemption Application Filed' Type 'S'.
            LEAVE TO SCREEN 0.
          ELSEIF V_FLAG = 'CH'.
            MESSAGE 'EPCG Licence Redeemed' Type 'S'.
            LEAVE TO SCREEN 0.
          ENDIF.
          CLEAR : ZEPCGH,
                  ITAB,
                  ITAB[],
                  OK_CODE,
                  V_CURR,
                  V_ZDESC,
                  V_LINES,
                  V_POSNR,
                  V_ZAPNO,
                  TC_CURSOR,
                  TC_LINES,
                  TC_CURSOR_LINE,
                  V_CODE.
        ENDIF.
    ENDCASE.
  ENDMODULE.                 " USER_COMMAND_1000  INPUT
*&---------------------------------------------------------------------*
*&      Module  check_apno  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module check_apno input.
*{   REPLACE        SBDK901589                                        1
*\  IF NOT zepcgh-zapno IS INITIAL.
*  DATA V_ZALNO TYPE ZEPCGH-ZALNO.
*  CLEAR V_ZALNO.
*  IF NOT zepcgh-zaLno IS INITIAL.
*    SELECT SINGLE ZALNO
*             FROM ZEPCGH
*             INTO V_ZALNO
*            WHERE ZALNO = ZEPCGH-ZALNO.
*    IF NOT SY-SUBRC IS INITIAL.
*      MESSAGE E030(ZEMS) WITH ZEPCGH-ZAPNO.
*    ENDIF.
*  ENDIF.

*}   REPLACE
*{   DELETE         SBDK901589                                        2
*\    SELECT SINGLE ZAPNO
*\      FROM ZEPCGH
*\      INTO V_ZAPNO
*\     WHERE ZAPNO = zepcgh-zapno.
*\    IF NOT SY-SUBRC IS INITIAL.
*\      MESSAGE E066(ZEMS) WITH ZEPCGH-ZAPNO.
*\    ENDIF.
*\  ENDIF.
*}   DELETE
endmodule.                 " check_apno  INPUT

*{   INSERT         SBDK901589                                        1
*&---------------------------------------------------------------------*
*&      Module  check_aLno  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module check_aLno input.
  DATA V_ZALNO TYPE ZEPCGH-ZALNO.
  CLEAR V_ZALNO.
  IF NOT zepcgh-zaLno IS INITIAL.
    SELECT SINGLE ZALNO
             FROM ZEPCGH
             INTO V_ZALNO
            WHERE ZALNO = ZEPCGH-ZALNO.
    IF NOT SY-SUBRC IS INITIAL.
      MESSAGE E030(ZEMS) WITH ZEPCGH-ZAPNO.
    ENDIF.
  ENDIF.

endmodule.                 " check_aLno  INPUT

*}   INSERT
