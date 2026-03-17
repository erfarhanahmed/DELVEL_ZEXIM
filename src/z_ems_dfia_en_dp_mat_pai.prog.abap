*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_AP_CH_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3000 INPUT.
  CASE ok_code.
*-- When user press ENTER
    WHEN 'ENTER'.
      CLEAR ok_code.
      IF NOT wa_zadvmrh-zalno IS INITIAL.
*-- when application number is entered and pressed ENTER than all
*--details of that application number are displayed
        IF v_flag = c_0.
          v_flag = c_1.
*-- Checking whether Enhancement is Done already or not
          SELECT SINGLE zapno
            FROM zadveh
            INTO v_apno1
           WHERE zalno = wa_zadvmrh-zalno.
           wa_advh-zapno = v_apno1.

          SELECT SINGLE *
                   FROM zadveh
                   INTO CORRESPONDING FIELDS OF wa_adve
                  WHERE zapno EQ wa_advh-zapno
                    AND bukrs EQ v_bukrs.
            MOVE-CORRESPONDING wa_adve TO wa_advh.
            IF sy-subrc IS INITIAL.
               IF wa_advh-zwithn EQ 'X'.
                  v_sionflag = c_1.
               ENDIF.
*-- Obtaining the Item Data from ZADVMI table
               SELECT *
                 FROM zadvei
                 INTO CORRESPONDING FIELDS OF TABLE i_adei
                WHERE zapno EQ wa_advh-zapno
                  AND bukrs EQ v_bukrs
                  AND zutil EQ 'X'.
               LOOP AT i_adei INTO wa_adei.
                  MOVE-CORRESPONDING wa_adei TO wa_advi.
                  APPEND wa_advi TO i_advi.
                  CLEAR wa_adei.
                  CLEAR wa_advi.
               ENDLOOP.
            REFRESH i_adei.
            ENDIF.
        ENDIF.          "IF v_flag = c_0
      ENDIF.

*-- When user clicks BACK
    WHEN 'BACK'.
      CLEAR : ok_code ,
              v_flag ,
              v_sionflag ,
              v_already,
              v_portdesc,
              wa_zadvmrh-zalno,
              wa_adve,
              wa_advi ,
              wa_advh ,
              wa_sioni,
              wa_plant,
              wa_advi1.
      REFRESH : i_advi,
                i_alno,
                i_apno,
                i_sioni,
                i_plant,
                i_advi1.


*--releasing the lock
      CALL FUNCTION 'DEQUEUE_EYAPNOM'
        EXPORTING
          mode_zadvmh = 'E'
          mandt       = sy-mandt
          bukrs       = wa_advh-bukrs
          zapno       = wa_advh-zapno.

      LEAVE TO SCREEN 0.
*-- When user clicks CLEAR(Refresh) button
    WHEN 'CLEAR'.

      CALL FUNCTION 'DEQUEUE_EYAPNOM'
        EXPORTING
          mode_zadvmh = 'E'
          mandt       = sy-mandt
          bukrs       = wa_advh-bukrs
          zapno       = wa_advh-zapno.
*-- clearing all WorkAreas and Variable.
      CLEAR: ok_code,
             wa_advh,
             wa_advi,
             wa_advit,
             wa_plant,
             wa_advifinal,
             wa_adve,
             wa_maktx,
             wa_meins,
             wa_aplant,
             wa_aplant1,
             wa_sionh,
             wa_sioni,
             v_already,
             v_portdesc,
             wa_zadvmrh,
             v_flag.

      REFRESH : i_apno,
                i_sionh,
                i_sion,
                i_maktx,
                i_aplant,
                i_advi,
                i_aplant1,
                i_advifinal,
                i_meins,
                i_sioni.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.                 " USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*&      Module  exit_screen  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_screen INPUT.
  LEAVE TO SCREEN 0.
ENDMODULE.                 " exit_screen  INPUT
*&---------------------------------------------------------------------*
*&      Module  GET_CURSOR  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE  get_cursor INPUT.
*--to get the cursor position--*
  GET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line
               AREA  tc_cursor-area.


ENDMODULE.                 " GET_CURSOR  INPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_1000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module USER_COMMAND_1000 input.

OK_CODE = SY-UCOMM.
CASE ok_code.
    WHEN 'CLEAR'.
      CALL FUNCTION 'DEQUEUE_EYAPNOM'
        EXPORTING
          mode_zadvmh = 'E'
          mandt       = sy-mandt
          bukrs       = wa_advh-bukrs
          zapno       = wa_advh-zapno.
*-- clearing all WorkAreas and Variable.
      CLEAR: ok_code,
             V_BUKRS.
WHEN 'ENTER'.
CLEAR : ok_code ,
              v_flag ,
              v_sionflag ,
              v_already,
              v_portdesc,
              wa_zadvmrh-zalno,
              wa_advi ,
              wa_advh ,
              wa_sioni,
              wa_plant,
              wa_advi1.
      REFRESH : i_advi,
                i_alno,
                i_apno,
                i_sioni,
                i_plant,
                i_advi1.
      CALL SCREEN 3000.
WHEN 'BACK'.
CLEAR ok_code.
LEAVE TO SCREEN 0.
ENDCASE.

endmodule.                 " USER_COMMAND_1000  INPUT
