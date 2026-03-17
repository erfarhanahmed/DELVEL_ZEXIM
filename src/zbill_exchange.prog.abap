*&---------------------------------------------------------------------*
*& Module Pool       ZBILL_EXCHANGE
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*


INCLUDE zbill_exchnew1top                       .    " global Data

* INCLUDE ZBILL_EXCHNEW1O01                       .  " PBO-Modules
* INCLUDE ZBILL_EXCHNEW1I01                       .  " PAI-Modules
* INCLUDE ZBILL_EXCHNEW1F01                       .  " FORM-Routines

*&---------------------------------------------------------------------*
*&      Module  status_0123  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0123 OUTPUT.
  SET PF-STATUS 'ZBOE'.
  SET TITLEBAR 'ZBOE'.

ENDMODULE.                 " status_0123  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  user_command_0123  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0123 INPUT.

  DATA: temp_vbeln TYPE vbeln.
  temp_vbeln = wa_boe-vbeln.
  CLEAR wa_boe.
  wa_boe-vbeln = temp_vbeln.
  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = wa_boe-vbeln
    IMPORTING
      output = wa_boe-vbeln.

  SELECT SINGLE netwr
         FROM zadvmuth
         INTO wa_boe1-netwr
         WHERE vbeln = wa_boe-vbeln.
  SELECT SINGLE vtext
         FROM zadvmuth1
         INTO wa_boe1-vtext
         WHERE vbeln = wa_boe-vbeln.

  SELECT SINGLE *
  FROM zboe
  INTO wa_boe
  WHERE vbeln = wa_boe-vbeln.
  IF sy-subrc NE 0.
    SELECT SINGLE kunnr
                INTO v_kunnr
                FROM vbpa
                WHERE vbeln = wa_boe-vbeln
                AND parvw = 'RE'.
    IF v_kunnr IS NOT INITIAL.
      SELECT SINGLE adrnr
             INTO v_adrnr
             FROM kna1
             WHERE kunnr = v_kunnr.
      IF v_adrnr IS NOT INITIAL.
        SELECT SINGLE * FROM adrc
        INTO c_address
        WHERE addrnumber = v_adrnr.
        IF sy-subrc = 0.
          MOVE : c_address-name1 TO wa_boe-name,
                 c_address-city1 TO wa_boe-city.
          IF c_address-street IS NOT INITIAL.
            MOVE c_address-street TO wa_boe-str.
          ELSEIF c_address-str_suppl1 IS NOT INITIAL.
            MOVE c_address-str_suppl1 TO wa_boe-str.
          ENDIF.
          IF c_address-str_suppl2 IS NOT INITIAL.
            CONCATENATE wa_boe-str ',' c_address-str_suppl2 INTO wa_boe-str.
          ENDIF.
          IF c_address-str_suppl3 IS NOT INITIAL.
            CONCATENATE wa_boe-str ',' c_address-str_suppl3 INTO wa_boe-str.
          ENDIF.
          IF c_address-house_num1 IS NOT INITIAL.
            wa_boe-address = c_address-house_num1.
          ENDIF.
          IF c_address-post_code1 IS NOT INITIAL.
            CONCATENATE wa_boe-city '-' c_address-post_code1 INTO wa_boe-city.
          ENDIF.
          SELECT SINGLE landx FROM t005t INTO wa_boe-landx
                              WHERE land1 = c_address-country
                                AND spras = 'E'.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.
  SELECT *
        FROM zadvmuth
        INTO TABLE i_bill
        WHERE vbeln = wa_boe-vbeln.

*SELECT SINGLE  BUKRS INTO V_BUKRS FROM VBRK
*          WHERE VBELN IN S_VBELN.
  SELECT SINGLE lcno
         INTO v_lcno
         FROM zadvmuth1
         WHERE vbeln EQ wa_boe-vbeln.


****lcno
  SELECT vbeln
         lcno
         FROM zadvmuth1
         INTO TABLE i_zadvmuth1
         FOR ALL ENTRIES IN i_bill
         WHERE vbeln = i_bill-vbeln.


  LOOP AT i_zadvmuth1 INTO wa_zadvmuth1.

*  READ TABLE I_ZADVMUTH1 INTO WA_ZADVMUTH1 WITH KEY VBELN = WA_ZADVMUTH1-VBELN
*                                                     lcno = v_lcno.
    IF wa_zadvmuth1-lcno NE v_lcno.
*   if not sy-subrc is initial.
      MESSAGE 'LC Number is not same in the Billing DOCUMENTS ENTERED' TYPE 'E'.
*     WRITE : 'LC Number is not same in the Billing DOCUMENTS ENTERED'.
    ENDIF.

  ENDLOOP.

ENDMODULE.                 " user_command_0123  INPUT
*&---------------------------------------------------------------------*
*&      Module  check  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check INPUT.
  IF wa_boe-check1 = 'X'.
    IF wa_boe-check2 = 'X'
    OR wa_boe-check3 = 'X'
    OR wa_boe-check4 = 'X'.
      MESSAGE 'You cannot select multiple split' TYPE 'E'.
    ENDIF.
  ELSEIF wa_boe-check2 = 'X'.
    IF wa_boe-check1 = 'X'
    OR wa_boe-check3 = 'X'
    OR wa_boe-check4 = 'X'.
      MESSAGE 'You cannot select multiple split' TYPE 'E'.
    ENDIF.
  ELSEIF wa_boe-check3 = 'X'.
    IF wa_boe-check1 = 'X'
      OR wa_boe-check2 = 'X'
      OR wa_boe-check4 = 'X'.
      MESSAGE 'You cannot select multiple split' TYPE 'E'.
    ENDIF.
  ELSEIF wa_boe-check4 = 'X'.
    IF wa_boe-check1 = 'X'
      OR wa_boe-check2 = 'X'
      OR wa_boe-check3 = 'X'.
      MESSAGE 'You cannot select multiple split' TYPE 'E'.
    ENDIF.
  ENDIF.

ENDMODULE.                 " check  INPUT
*&---------------------------------------------------------------------*
*&      Module  handle_ok_code  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE handle_ok_code INPUT.
  CASE ok_code.
    WHEN 'EXEC'.
      IF wa_boe-vbeln IS NOT INITIAL.
        IF wa_boe-check1 = 'X'.
          MOVE: wa_boe-val1 TO tp_val1,
                wa_boe-ptrm1 TO tp_ptrm1,
                wa_boe-split1 TO split.
        ENDIF.
        IF wa_boe-check2 = 'X'.
          MOVE: wa_boe-val2 TO tp_val1,
                wa_boe-ptrm2 TO tp_ptrm1,
                wa_boe-split2 TO split.
        ENDIF.
        IF wa_boe-check3 = 'X'.
          MOVE: wa_boe-val3 TO tp_val1,
                wa_boe-ptrm3 TO tp_ptrm1,
                wa_boe-split3 TO split.
        ENDIF.
        IF wa_boe-check4 = 'X'.
          MOVE: wa_boe-val4 TO tp_val1,
                wa_boe-ptrm4 TO tp_ptrm1,
                wa_boe-split4 TO split.
        ENDIF.

*        IF wa_boe-check1 = 'X'
*        OR wa_boe-check2 = 'X'
*        OR wa_boe-check3 = 'X'
*        OR wa_boe-check4 = 'X'.
        MODIFY zboe FROM wa_boe.
        IF sy-subrc NE 0.
          INSERT zboe FROM wa_boe.
        ENDIF.
*        ENDIF.

        CLEAR: wa_boe-check1,wa_boe-check2,wa_boe-check3,wa_boe-check4.
        TRANSLATE wa_boe-landx TO UPPER CASE.

*      IF sy-tcode = 'ZBOE1'.
        CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
          EXPORTING
            formname                 = v_form
*   VARIANT                  = ' '
*   DIRECT_CALL              = ' '
         IMPORTING
           fm_name                  = v_fmname
           EXCEPTIONS
           no_form                  = 1
           no_function_module       = 2
           OTHERS                   = 3 .

        CALL FUNCTION v_fmname
        EXPORTING
*   ARCHIVE_INDEX              =
*   ARCHIVE_INDEX_TAB          =
*   ARCHIVE_PARAMETERS         =
*   CONTROL_PARAMETERS         =
*   MAIL_APPL_OBJ              =
*   MAIL_RECIPIENT             =
*   MAIL_SENDER                =
*   OUTPUT_OPTIONS             =
*   USER_SETTINGS              = 'X'
          v_bukrs                    = v_bukrs
          v_vbeln                    = wa_boe-vbeln
          v_ducn                     = wa_boe-ducn
          v_name                     = wa_boe-name
          v_add                      = wa_boe-address
          v_st                       = wa_boe-str
          v_city                     = wa_boe-city
          v_val                      = tp_val1
          v_ptrm                     = tp_ptrm1
          split                      = split
          v_country                  = wa_boe-landx
        TABLES
          i_bill                     = i_bill
       EXCEPTIONS
         formatting_error           = 1
         internal_error             = 2
         send_error                 = 3
         user_canceled              = 4
         OTHERS                     = 5
                .
      ENDIF.
  ENDCASE.
  CLEAR: tp_val1,
         tp_ptrm1,
         split.

ENDMODULE.                 " handle_ok_code  INPUT
*&---------------------------------------------------------------------*
*&      Module  exit  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit INPUT.
  CASE ok_code.
    WHEN 'BACK'.
      LEAVE TO SCREEN 0.
    WHEN 'EXIT'.
      LEAVE TO SCREEN 0.
    WHEN 'CANC'.
      CLEAR wa_boe.
  ENDCASE.
ENDMODULE.                 " exit  INPUT
