*&---------------------------------------------------------------------*
*&  Include           ZMPPDR_F01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Form  MODE_CHANGE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_C_CRMODE  text
*      -->P_WA_DOC  text
*      <--P_LV_MODE  text
*      <--P_WA_DOC  text
*----------------------------------------------------------------------*
FORM mode_change  USING    new_mode LIKE lv_mode
                  wa_current LIKE wa_doc
                  CHANGING old_mode LIKE lv_mode
                  wa_prev LIKE wa_doco.
  DATA : lv_answer,
        flag.
  CLEAR flag.
   IF lv_mode = c_crmode.
  READ TABLE it_pdr INTO wa_pdr WITH KEY = wa_current-date_pdr.
  IF sy-subrc IS INITIAL.

      flag = 'X'.
    ENDIF.
  ENDIF.

  IF old_mode = c_dsmode..
*    PERFORM clear_data.
    old_mode = new_mode.
    IF new_mode = c_crmode.
      CLEAR wa_current.
    ENDIF.

  ELSEIF wa_prev NE wa_current OR
*         it_tcrtscl[] NE it_crtscl[] OR
         it_doc[] NE it_doco[]  .

    IF flag NE 'X'.
      CALL FUNCTION 'POPUP_TO_CONFIRM'
        EXPORTING
          titlebar              = text-tsv
          text_question         = text-sav
          text_button_1         = text-yes
          text_button_2         = text-no1
          display_cancel_button = 'X'
        IMPORTING
          answer                = lv_answer
        EXCEPTIONS
          text_not_found        = 1
          OTHERS                = 2.
      IF sy-subrc <> 0.
*    * Implement suitable error handling here
      ENDIF.
      IF lv_answer = '1'.
        IF new_mode = c_exmode.
          lv_mode = new_mode.
        ENDIF.
        PERFORM save_routine.
*      PERFORM save_routine.
*      IF lv_save_status = 1.
        PERFORM clear_data.

        old_mode = new_mode.
        CLEAR wa_prev.
        wa_prev-date_pdr = lv_date_pdr.
*
      ELSEIF lv_answer = '2'.
        PERFORM clear_data.
        old_mode = new_mode.
        CLEAR wa_prev.

      ENDIF.
      else.
        old_mode = new_mode.
        CLEAR wa_prev.
        wa_prev-date_pdr = lv_date_pdr.
    ENDIF.
  ELSE.
    PERFORM clear_data.
    old_mode = new_mode.
    CLEAR wa_prev.
    wa_prev-date_pdr = lv_date_pdr.
  ENDIF.

  CALL FUNCTION 'DEQUEUE_ALL'.

    IF new_mode = c_crmode.

      CLEAR wa_current.
    ENDIF.


ENDFORM.                    " MODE_CHANGE
*&---------------------------------------------------------------------*
*&      Form  CLEAR_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM clear_data .

  lv_date_pdr = wa_doc-date_pdr.
  CLEAR wa_doc.
  wa_doc-date_pdr =  lv_date_pdr.
  REFRESH it_doc.

ENDFORM.                    " CLEAR_DATA
*&---------------------------------------------------------------------*
*&      Form  FETCH_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fetch_data .

  DATA : lv_date TYPE ztbpdr-date_pdr,
         lv_text3 TYPE string.


  IF wa_doc-date_pdr IS NOT  INITIAL.

    READ TABLE it_pdr INTO wa_pdr WITH KEY date_pdr = wa_doc-date_pdr.
    IF sy-subrc IS INITIAL.
      lv_date = wa_doc-date_pdr.

      PERFORM clear_data.

      SELECT SINGLE *
                 INTO wa_doc
                 FROM ztbpdr
                 WHERE date_pdr = lv_date.


      wa_doco  = wa_doc.

    ENDIF.
  ENDIF.
ENDFORM.                    " FETCH_DATA
*&---------------------------------------------------------------------*
*&      Form  SAVE_ROUTINE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM save_routine .
  DATA :lv_text1  TYPE string,
         lv_text2  TYPE string,
         lv_texti TYPE string,
         lv_textr TYPE string,
          lv_text4 TYPE string.
*  lv_text1 = 'Data Successfully Saved'.
*  lv_text2 = 'Data Successfully Modified'.
*  lv_texti = 'Date should not be empty'.
*  lv_textr = 'Record already exists on this date,Please select some other date'.
*  lv_text4 = 'Doesnt Exists'.

  IF lv_mode = c_crmode.
    IF wa_doc-date_pdr IS NOT INITIAL.
      INSERT ztbpdr FROM wa_doc.
      IF sy-subrc IS INITIAL.
        MESSAGE text-004 TYPE 'S'.
      ENDIF.
      PERFORM clear_data.
    ENDIF.
  ELSE.
    READ TABLE it_pdr INTO wa_pdr WITH KEY date_pdr = wa_doc-date_pdr.
    IF sy-subrc IS INITIAL.
      MODIFY ztbpdr  FROM wa_doc..
      MESSAGE text-005 TYPE 'S'.
*      PERFORM clear_data.

    ENDIF.
  ENDIF.
wa_doco = wa_doc.
ENDFORM.                    " SAVE_ROUTINE
*&---------------------------------------------------------------------*
*&      Module  F4_DATE  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE f4_date INPUT.
  DATA lv_textc  TYPE string.
  lv_textc  = 'No Values Found'.
  CLEAR it_pdr.
  IF lv_mode = c_crmode.
    CALL FUNCTION 'F4_DATE'
      EXPORTING
        date_for_first_month = sy-datum
      IMPORTING
        select_date          = wa_doc-date_pdr.
    IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
  ELSE.
    SELECT date_pdr
       FROM ztbpdr
      INTO TABLE it_pdr.
    IF it_pdr IS NOT INITIAL.
      CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
        EXPORTING
*            DDIC_STRUCTURE         = ' '
          retfield               = 'DATE_PDR'
*            PVALKEY                = ' '
         dynpprog               = sy-cprog
         dynpnr                 = sy-dynnr
         dynprofield            = 'WA_DOC-DATE_PDR'
*            STEPL                  = 0
*            WINDOW_TITLE           =
         value                  = 'X'
         value_org              = 'S'
*            MULTIPLE_CHOICE        = ' '
         display                = 'F'
*            CALLBACK_PROGRAM       = ' '
*            CALLBACK_FORM          = ' '
*            CALLBACK_METHOD        =
*            MARK_TAB               =
*          IMPORTING
*            USER_RESET             =
        TABLES
          value_tab              = it_pdr[]
*            FIELD_TAB              =
*            RETURN_TAB             =
*            DYNPFLD_MAPPING        =
*          EXCEPTIONS
*            PARAMETER_ERROR        = 1
*            NO_VALUES_FOUND        = 2
*            OTHERS                 = 3
                .
      IF sy-subrc <> 0.
* Implement suitable error handling here
      ENDIF.
    ELSE.
      MESSAGE lv_textc TYPE  'S'.

    ENDIF.

  ENDIF.
ENDMODULE.                 " F4_DATE  INPUT
