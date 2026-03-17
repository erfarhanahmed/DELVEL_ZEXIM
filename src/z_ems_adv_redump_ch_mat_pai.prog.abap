*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_RV_CR_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3000 INPUT.
  CASE ok_code.
*--when enter is pressed
    WHEN 'ENTER'.
*--initialy when is licence number is entered than
*--all fields are selected from database
      IF v_flag = 0.
        v_flag = 1.
        SELECT SINGLE *
                 FROM zadvmrh
                 INTO CORRESPONDING FIELDS OF wa_advrh
                WHERE zalno EQ wa_advrh-zalno
                  AND bukrs EQ v_bukrs.
        IF sy-subrc IS INITIAL.
          IF wa_advrh-ztype = 'E'.
            MOVE wa_advrh-fkimg   TO v_enhfkimg.
            MOVE wa_advrh-zfobusd TO v_enhfobusd.
            MOVE wa_advrh-zcifusd TO v_enhcifusd.
            CLEAR : wa_advrh-fkimg,
                    wa_advrh-zrate,
                    wa_advrh-zfobusd,
                    wa_advrh-zerate,
                    wa_advrh-zfobinr,
                    wa_advrh-zcifusd,
                    wa_advrh-zfobinr,
                    wa_advrh-zcifinr.

            MOVE : wa_advrh-zofkimg  TO wa_advrh-fkimg,
                   wa_advrh-zorate   TO wa_advrh-zrate,
                   wa_advrh-zoerate  TO wa_advrh-zerate,
                   wa_advrh-zofobusd TO wa_advrh-zfobusd,
                   wa_advrh-zofobinr TO wa_advrh-zfobinr,
                   wa_advrh-zocifusd TO wa_advrh-zcifusd,
                   wa_advrh-zocifinr TO wa_advrh-zcifinr.
          ENDIF.
          SELECT *
            FROM zadvmri
            INTO TABLE i_advri
           WHERE zalno EQ wa_advrh-zalno
             AND bukrs EQ v_bukrs.
          IF sy-subrc IS INITIAL.
            LOOP AT i_advri INTO wa_advri.
              IF wa_advrh-ztype = 'E'.
                MOVE wa_advri-fkimg   TO v_enhimpqty.
                MOVE wa_advri-zcifusd TO v_enhimpcifusd.
                CLEAR : wa_advri-fkimg,
                        wa_advri-zrate,
                        wa_advri-zerate,
                        wa_advri-zcifusd,
                        wa_advri-zcifinr.

                MOVE : wa_advri-zofkimg  TO wa_advri-fkimg,
                       wa_advri-zorate   TO wa_advri-zrate,
                       wa_advri-zoerate  TO wa_advri-zerate,
                       wa_advri-zocifusd TO wa_advri-zcifusd,
                       wa_advri-zocifinr TO wa_advri-zcifinr.
                MOVE : v_enhimpqty       TO wa_advri-Zofkimg,
                       v_enhimpcifusd    TO wa_advri-zocifusd.
                MODIFY i_advri FROM wa_advri.

              ENDIF.

            ENDLOOP.
          ENDIF.

          SELECT SINGLE zdesc
                   INTO v_zdesc
                   FROM zetport
                  WHERE zport EQ wa_advrh-zport.

          SELECT *
            FROM zadlr
            INTO CORRESPONDING FIELDS OF TABLE i_adlr
           WHERE zalno = wa_advrh-zalno.
          IF sy-subrc IS INITIAL.
            LOOP AT i_adlr INTO wa_adlr.
              IF sy-tabix EQ 1.
                MOVE-CORRESPONDING wa_adlr TO wa_adlr1.
                CLEAR wa_adlr.
              ENDIF.
            ENDLOOP.
          ENDIF.
        ENDIF.
      ENDIF.

*--when back is pressed
    WHEN 'BACK'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.
*--when refresh is pressed
    WHEN 'CLEAR'.
      CLEAR : v_flag,
              ok_code,
              wa_advrh,
              wa_advri,
              wa_adlr,
              wa_adlr1,
              v_zdesc,
              v_item1,
              v_znomo1,
              v_enhfkimg,
              v_enhfobusd,
              v_enhcifusd,
              v_enhimpqty,
              v_enhimpcifusd,
              wa_advrifinal.

      REFRESH : i_advri,
                i_adlr,
                i_advrifinal.

*--when save button is pressed.
    WHEN 'SAVE'.
      UPDATE zadvmrh FROM wa_advrh.
      IF sy-subrc IS INITIAL.
        MESSAGE s037(zems) WITH
        'Licence Updated Successfully'.
      ENDIF.
      CLEAR : v_flag,
              ok_code,
              wa_advrh,
              wa_advri,
              wa_adlr,
              wa_adlr1,
              v_zdesc,
              v_item1,
              v_znomo1,
              v_enhfkimg,
              v_enhfobusd,
              v_enhcifusd,
              v_enhimpqty,
              v_enhimpcifusd,
              wa_advrifinal.

      REFRESH : i_advri,
                i_adlr,
                i_advrifinal.


  ENDCASE.

ENDMODULE.                 " USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*&      Module  EXIT_SCREEN  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_screen INPUT.
  LEAVE TO SCREEN 0.
ENDMODULE.                 " EXIT_SCREEN  INPUT
*&---------------------------------------------------------------------*
*&      Module  FILENO_CHK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE licno_chk INPUT.
  SELECT SINGLE zalno
           FROM zadvmrh
           INTO v_alno
          WHERE zalno EQ wa_advrh-zalno
            AND bukrs EQ v_bukrs.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e030(zems) WITH wa_advrh-zalno.
  ENDIF.

ENDMODULE.                 " FILENO_CHK  INPUT
*&---------------------------------------------------------------------*
*&      Module  ex_datecal  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE ex_datecal INPUT.
**--If licence date is available than licence validity is calculated
*  IF NOT wa_advrh-zlsdt IS INITIAL .
**            MOVE wa_advh-zlipd TO v_months.
*    CALL FUNCTION 'HR_PSD_DATES_ADD_MONTHS'
*      EXPORTING
*        v_date       = wa_advrh-zlsdt
*        v_months     = '18'
*      IMPORTING
*        e_date       = wa_advrh-zexdat
*      EXCEPTIONS
*        not_positive = 1
*        OTHERS       = 2.
*    IF sy-subrc <> 0.
*      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
*    ENDIF.
*  ENDIF.

ENDMODULE.                 " ex_datecal  INPUT
*&---------------------------------------------------------------------*
*&      Module  sion_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE sion_chk INPUT.
*  SELECT SINGLE zsion
*           FROM zetsionh
*           INTO v_sion
*           WHERE zsion EQ wa_advrh-zsion.
*
*  IF NOT sy-subrc IS INITIAL.
*    MESSAGE e008(zems) WITH wa_advrh-zsion.
*  ELSE.
*    v_sionflag = c_1.
*  ENDIF.
ENDMODULE.                 " sion_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  material_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
