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
    WHEN 'PICK'.
      IF tc_cursor-field = 'WA_ADVRH-ZSION'.
        SET PARAMETER ID 'ZSION' FIELD tc_cursor-value.
        CALL TRANSACTION 'ZSNDP'.
      ENDIF.
*--when select plants button is pressed--*
    WHEN 'PLANT'.
      CLEAR ok_code.
      CALL SCREEN '3001' STARTING AT 20 5 ENDING AT 95 18.
*--when save is pressed
    WHEN 'SAVE'.
      v_question = text-001.
      CLEAR ok_code.
*--function module to get the confirmation whether to
*--update the application or not
      CALL FUNCTION 'POPUP_TO_CONFIRM'
        EXPORTING
          titlebar       = 'Confirmation'
          text_question  = v_question
          text_button_1  = 'Yes'(002)
          text_button_2  = 'No'(003)
          default_button = '1'
          start_column   = 25
          start_row      = 6
          popup_type     = 'ICON_MESSAGE_QUESTION'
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
*--when ever save button is pressed than its corresponding
*--data is filled to the final internal table to insert the values
*--into the database.
        CLEAR : WA_ADVRIFINAL,
                i_advrifinal.
        LOOP AT i_advri INTO wa_advri.
          MOVE-CORRESPONDING wa_advri TO wa_advrifinal.
          MOVE wa_advrh-bukrs TO wa_advrifinal-bukrs.
          MOVE wa_advrh-zalno TO wa_advrifinal-zalno.
          MOVE wa_advrh-zalno TO wa_advrifinal-zalno.
          APPEND wa_advrifinal TO i_advrifinal.
          CLEAR : wa_advrifinal,
                  wa_advri.
        ENDLOOP.

*--if the value of with norms is changed than according its value
*--is changed with sion number
        IF wa_advrh-zwithn = c_space.
          MOVE ' ' TO wa_advrh-zsion.
        ENDIF.    "if wa_advh-zwith = c_space
*--if there r no line items in table control than error message is
*-- is displayed
*--Checking Weather value Addition > 0 Or Not
*--If value Addition > 0 then only Insert Details into DB
        IF wa_advRh-zvaladd GT wa_advRh-zvaladP.
          IF NOT i_advrifinal[] IS INITIAL.
            INSERT zadvmrh FROM wa_advrh.
            IF sy-subrc IS INITIAL.
              INSERT zadvmri FROM TABLE i_advrifinal.
              IF sy-subrc IS INITIAL.
                MESSAGE s013(zems) WITH wa_advrh-zalno.
                v_flag = 0.
                LEAVE TO SCREEN 0.
              ENDIF.
            ENDIF.
          ENDIF.  "IF NOT i_advrifinal[] IS INITIAL.
        ELSE.
*--If value Addition < 0 Displaying the Appropriate Error Message
          MESSAGE s037(zems) WITH 'Value Addition Should Greater'
                          'Than Specified %'.
        ENDIF.    "IF wa_advRh-zvaladd GT 0.
      ENDIF.

*--when enter is pressed
    WHEN 'ENTER'.
      IF NOT wa_advrh-zflno IS INITIAL.
*--when ever file number is entered and pressed enter than
*--data of the correspinding file number is fetched into screen
*--work area and all fields r input enabled except for the file number
      IF v_flag = 0.
        v_flag = 1.
        SELECT SINGLE *
                 FROM zadvmh
                 INTO CORRESPONDING FIELDS OF wa_advrh
                WHERE zflno EQ wa_advrh-zflno
                  AND bukrs EQ v_bukrs.
        IF sy-subrc IS INITIAL.
          SELECT *
            FROM zadvmi
            INTO CORRESPONDING FIELDS OF TABLE i_advri
           WHERE zflno EQ wa_advrh-zflno
             AND bukrs EQ v_bukrs.
****--Added by Rajesh for dynamically changing the material import
****--quantity when sion is selected
***          IF wa_advrh-zwithn EQ 'X'.
***            v_sionflag = c_1.
***          ENDIF.
*--end of Addition.
          SELECT SINGLE zdesc
                   INTO v_zdesc
                   FROM zetport
                  WHERE zport EQ wa_advrh-zport.
        ENDIF.
      ENDIF.


*--If licence date is available than licence validity is calculated
      IF NOT wa_advrh-zlsdt IS INITIAL .

        CALL FUNCTION 'HR_PSD_DATES_ADD_MONTHS'
          EXPORTING
            v_date       = wa_advrh-zlsdt
            v_months     = '24'          " chang from 18 to 24 -Ramesh
          IMPORTING
            e_date       = wa_advrh-zexdat
          EXCEPTIONS
            not_positive = 1
            OTHERS       = 2.
        IF sy-subrc <> 0.
          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                  WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
        ENDIF.
        IF wa_advrh-zlsdt+4(2) = '05'.
          wa_advrh-zexdat(4) = wa_advrh-zexdat(4) - 1.
        ENDIF.

      ENDIF.

*-- to get total cif value in inr and usd
      CLEAR: wa_advrh-zcifusd,
             wa_advrh-zcifinr.
      LOOP AT i_advri INTO wa_advrit WHERE zutil EQ 'X'.
        wa_advrh-zcifusd = wa_advrh-zcifusd + wa_advrit-zcifusd.
        wa_advrh-zcifinr = wa_advrh-zcifinr + wa_advrit-zcifinr.
      ENDLOOP.

      wa_advrh-zfobusd = wa_advrh-fkimg * wa_advrh-zrate.
      wa_advrh-zfobinr = wa_advrh-zfobusd * wa_advrh-zerate.

      IF wa_advrh-zfobinr NE ' ' AND
         wa_advrh-zcifinr NE ' '.
        wa_advrh-zvaladd = ( wa_advrh-zfobinr - wa_advrh-zcifinr ) /
        wa_advrh-zcifinr  * 100.
      ENDIF.
    ENDIF.
*--END OF ADDITION----*


*--when back is pressed
    WHEN 'BACK'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.
*--when refresh is pressed
    WHEN 'CLEAR'.
      CLEAR : v_flag,
              C_ONE,
              ok_code,
              wa_advrh,
              wa_advri,
              v_zdesc,
              v_question,
              v_answer,
              wa_advrifinal.

      REFRESH : i_advri,
                i_advrifinal,
                i_zflno.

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
MODULE fileno_chk INPUT.
*--checked whether enter file number is valid or not.if not than
*--an error message is displayed else it is checked whether same
*--file number is already received.if yes than an error message and
*--if no than proceessing is continued
  SELECT SINGLE zflno
           FROM zadvmh
           INTO v_flno
          WHERE zflno EQ wa_advrh-zflno
            AND bukrs EQ v_bukrs.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e012(zems) WITH wa_advrh-zflno.
  ELSE.
    SELECT SINGLE zflno
                  zalno
             FROM zadvmrh
             INTO (v_zflno , v_zalno)
            WHERE zflno EQ wa_advrh-zflno.
    IF sy-subrc IS INITIAL.
      IF NOT v_zalno IS INITIAL.
        MESSAGE s029(zems) WITH v_zalno wa_advrh-zflno.
        LEAVE TO SCREEN 0.
      ENDIF.
    ENDIF.


  ENDIF.

ENDMODULE.                 " FILENO_CHK  INPUT
*&---------------------------------------------------------------------*
*&      Module  SION_CHK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE sion_chk INPUT.
*--checking whether enter material is valid one r not
*--if not than an error message is displayed
  SELECT SINGLE zsion
           FROM zsionh
           INTO v_sion
           WHERE zsion EQ wa_advrh-zsion.

  IF NOT sy-subrc IS INITIAL.
    MESSAGE e008(zems) WITH wa_advrh-zsion.
  ELSE.
    v_sionflag = c_1.
  ENDIF.
ENDMODULE.                 " SION_CHK  INPUT
*&---------------------------------------------------------------------*
*&      Module  UPDATE_ADVRITAB  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_advritab INPUT.

  IF wa_advrh-zwithn EQ c_space.
    SELECT SINGLE zdesc
             INTO wa_advri-maktx
             FROM zmgrp
            WHERE matgrp EQ wa_advri-matgrp.
  ENDIF.
*--if any changes r done to the existing data in table control
*--than it is the corresponding internal table is modified.
*--if any new line item is added to the table control than it is
*--apended to the internal table
  DESCRIBE TABLE i_advri LINES v_tlines.
  IF v_tlines < advritab-current_line.


    IF wa_advrh-zwithn = c_x.

      IF NOT i_advri[] IS INITIAL.
        wa_advri-zcifusd = wa_advri-fkimg * wa_advri-zrate.
        wa_advri-zcifinr = wa_advri-zcifusd * wa_advri-zerate.
        MOVE wa_advrh-zerate TO wa_advri-zerate.
        MOVE wa_advrh-zcurr  TO wa_advri-zcurr.
        APPEND wa_advri TO i_advri.
        CLEAR wa_advri.
      ENDIF.      "IF NOT i_advri[] IS INITIAL.


    ELSE.    "IF wa_advrh-zwithn = 'X'

      wa_advri-zcifusd = wa_advri-fkimg * wa_advri-zrate.
      wa_advri-zcifinr = wa_advri-zcifusd * wa_advri-zerate.
      MOVE wa_advrh-zerate TO wa_advri-zerate.
      MOVE wa_advrh-zcurr  TO wa_advri-zcurr.
      APPEND wa_advri TO i_advri.
      CLEAR wa_advri.

    ENDIF.        "IF wa_advrh-zwithn = 'X'

  ELSE.           "IF v_tlines < advitab-current_line

    IF wa_advrh-zwithn = c_x.

      READ TABLE i_sioni INTO wa_sioni WITH KEY
                              matgrp = wa_advri-matgrp.

      IF sy-subrc IS INITIAL.
        wa_advri-fkimg = wa_advrh-fkimg * wa_sioni-fkimg.
      ENDIF.      "IF sy-subrc IS INITIAL.

    ENDIF.        "IF wa_advh-zwithn = 'X'

    wa_advri-zcifusd = wa_advri-fkimg * wa_advri-zrate.
    wa_advri-zcifinr = wa_advri-zcifusd * wa_advri-zerate.
*    MOVE wa_advh-zerate TO wa_advi-zerate.
    MOVE wa_advrh-zcurr  TO wa_advri-zcurr.
    MODIFY i_advri FROM wa_advri INDEX advritab-current_line.
    CLEAR wa_advri.

  ENDIF.      "v_tlines < advitab-current_line

ENDMODULE.                 " UPDATE_ADVRITAB  INPUT
*&---------------------------------------------------------------------*
*&      Module  material_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE material_chk INPUT.
*--checking whether entered material is maintained in EMS Material
*--master or not, if not message is displayed, if yes than checked
*--whether it is assigned a material group or not..if not than an error
*--message is displayed
  IF NOT wa_advrh-matgrp IS INITIAL.
    SELECT SINGLE matgrp
                  zdesc
             INTO (v_matgrp, v_maktx)
             FROM zmgrp
            WHERE matgrp EQ wa_advrh-matgrp.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037(zems) WITH wa_advrh-matgrp
                         'Is Invalid Material Group'.
    ELSE.

      v_matflag = 1.
    ENDIF.
  ENDIF.

ENDMODULE.                 " material_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  get_cursor  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_cursor INPUT.
*--to get the cursor position--*
  GET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line
               AREA  tc_cursor-area
               VALUE tc_cursor-value.

ENDMODULE.                 " get_cursor  INPUT
*&---------------------------------------------------------------------*
*&      Module  licence_date_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE licence_date_chk INPUT.
  IF NOT wa_advrh-zlsdt IS INITIAL.
    IF wa_advrh-zlsdt < wa_advrh-zfldt.
      MESSAGE e036(zems) WITH
        'Licence Date Cannot Be Prior to File Date'.
    elseif wa_advrh-zlsdt GT SY-DATUM.
      MESSAGE e036(zems) WITH
        'Licence Date Cannot Be Future Date'.
    ENDIF.    "if wa_advrh-zfldt > wa_advrh-zlsdt.
  ENDIF.    "if not wa_advrh-zlsdt is initial.


ENDMODULE.                 " licence_date_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  PORT_DESC  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE port_desc INPUT.

  SELECT SINGLE zdesc
           INTO v_zdesc
           FROM zetport
          WHERE zport EQ wa_advrh-zport.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037(zems) WITH
    'Please Enter a Valid Port'.
  ENDIF.
ENDMODULE.                 " PORT_DESC  INPUT
*&---------------------------------------------------------------------*
*&      Module  licence_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE licence_chk INPUT.
  SELECT SINGLE zalno
           FROM zadvmrh
           INTO v_zalno
          WHERE zalno EQ wa_advrh-zalno.
  IF sy-subrc IS INITIAL.
    MESSAGE e037(zems) WITH
    'Licence No.Already Exists'.
  ENDIF.

ENDMODULE.                 " licence_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  qty_chg  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE qty_chg INPUT.
  SELECT *
    FROM zsioni
    INTO TABLE i_sioni
   WHERE zsion = wa_advrh-zsion.

ENDMODULE.                 " qty_chg  INPUT
*&---------------------------------------------------------------------*
*&      Module  user_command_3001  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module user_command_3001 input.
  CASE ok_code.
    WHEN 'CANC'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.
    WHEN 'ENTE'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.
  ENDCASE.
endmodule.                 " user_command_3001  INPUT
*&---------------------------------------------------------------------*
*&      Module  CHECK_DDDATE  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module CHECK_DDDATE input.
  IF NOT WA_ADVRH-ZDDAT IS INITIAL.
    IF NOT WA_ADVRH-ZDATE IS INITIAL.
      IF WA_ADVRH-ZDDAT < WA_ADVRH-ZDATE.
        MESSAGE E037(ZEMS) WITH
        'DD date should not be Before Application Date'.
      ENDIF.
    ENDIF.
  ENDIF.
endmodule.                 " CHECK_DDDATE  INPUT
