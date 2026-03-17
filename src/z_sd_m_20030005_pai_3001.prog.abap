*&---------------------------------------------------------------------*
*&  Include           Z_SD_M_20030005_PAI_3001                         *
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3001  INPUT
*&---------------------------------------------------------------------*
MODULE user_command_3001 INPUT.
  DATA : v1_i TYPE i.
  IF editor IS NOT INITIAL.
    CALL METHOD editor->get_text_as_r3table
      IMPORTING
        table = text_tab.
  ENDIF.
  CASE ok_code.
      IF NOT wa_zsdtannxinv-zlifnr IS INITIAL.
        SELECT SINGLE name1
          FROM lfa1
          INTO wa_zsdtannxinv-cha1
         WHERE lifnr = wa_zsdtannxinv-zlifnr.
      ENDIF.

*added by rmg
      IF wa_zsdtannxinv-banka NE ''.
        SELECT SINGLE address1
                      address2
                      address3
                      address4
                      FROM zbank
                      INTO (wa_zsdtannxinv-address1,
                             wa_zsdtannxinv-address2,
                             wa_zsdtannxinv-address3,
                             wa_zsdtannxinv-address4)
                      WHERE banka = wa_zsdtannxinv-banka.
        IF sy-subrc IS NOT INITIAL.
          CLEAR: wa_zsdtannxinv-address1,
                 wa_zsdtannxinv-address2,
                 wa_zsdtannxinv-address3,
                 wa_zsdtannxinv-address4.
        ENDIF.
      ELSE.
        CLEAR: wa_zsdtannxinv-address1,
               wa_zsdtannxinv-address2,
               wa_zsdtannxinv-address3,
               wa_zsdtannxinv-address4.
      ENDIF.



      IF wa_zsdtannxinv-ibanka NE ''.
        SELECT SINGLE address1
                      address2
                      address3
                      address4
                      FROM zbank
                      INTO (wa_zsdtannxinv-iaddress1,
                             wa_zsdtannxinv-iaddress2,
                             wa_zsdtannxinv-iaddress3,
                             wa_zsdtannxinv-iaddress4)
                      WHERE banka = wa_zsdtannxinv-ibanka.
        IF sy-subrc IS NOT INITIAL.
          CLEAR: wa_zsdtannxinv-iaddress1,
                 wa_zsdtannxinv-iaddress2,
                 wa_zsdtannxinv-iaddress3,
                 wa_zsdtannxinv-iaddress4.
        ENDIF.
      ELSE.
        CLEAR: wa_zsdtannxinv-iaddress1,
               wa_zsdtannxinv-iaddress2,
               wa_zsdtannxinv-iaddress3,
               wa_zsdtannxinv-iaddress4.
      ENDIF.

*      if WA_ZSDTANNXINV-DELADD2 = ''.
*        clear WA_ZSDTANNXINV-DELADD2



      CASE ok_code.

        WHEN 'SAVE'.


          SELECT SINGLE revision
                        FROM zsdtannxinv
                        INTO v_revision
                        WHERE vbeln = wa_zsdtannxinv-vbeln.
          IF sy-subrc IS  INITIAL.
***            CALL FUNCTION 'STRING_REVERSE'
***              EXPORTING
***                string          = v_revision
***                lang            = 'E'
***             IMPORTING
***               rstring         = v_revision
****             EXCEPTIONS
****               TOO_SMALL       = 1
****               OTHERS          = 2
***                      .
***            IF sy-subrc <> 0.
**** MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
****         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
***            ENDIF.
            v1_i = v_revision+12(2).
            v1_i = v1_i + 1.
            v_i = v1_i.
          ELSE.
            v_i = 1.
          ENDIF.
          wa_zsdtannxinv-rdate = sy-datum.

          CONCATENATE wa_zsdtannxinv-vbeln '/R' v_i INTO wa_zsdtannxinv-revision.

      ENDCASE.

*      CLEAR v_ind.
*end



*-- to navigate between display & edit and providing lock mechanism
    WHEN 'CONV'.
      CASE v_flag.
        WHEN c_1.
          v_flag = c_4.
          PERFORM z_dequeue_vbeln.

        WHEN c_4.
          v_flag = c_1.
          PERFORM z_enque_vbeln.

        WHEN c_2.
          v_flag = c_3.
          PERFORM z_enque_vbeln.

        WHEN c_3.
          PERFORM z_dequeue_vbeln.
          v_flag = c_2.
      ENDCASE.

*-- to save the data in zsdtannxinv table.
    WHEN 'SAVE'.
      REFRESH: text_tab,
      i_lines.

      CLEAR wa_text_tab.
      IF editor IS NOT INITIAL.
        CALL METHOD editor->get_text_as_r3table
          IMPORTING
            table = text_tab.
      ENDIF.
      wa_thead-tdid       = 'ST'.
      wa_thead-tdspras    = 'E'.
      wa_thead-tdobject   = 'TEXT'.
      wa_thead-tdname     = wa_zsdtannxinv-vbeln.

      LOOP AT text_tab INTO wa_text_tab.
        wa_lines-tdline = wa_text_tab.
        APPEND wa_lines TO i_lines.
      ENDLOOP.

      CALL FUNCTION 'SAVE_TEXT'
        EXPORTING
          client          = sy-mandt
          header          = wa_thead
          insert          = ''
          savemode_direct = ''
        TABLES
          lines           = i_lines
        EXCEPTIONS
          id              = 1
          language        = 2
          name            = 3
          object          = 4
          OTHERS          = 5.

      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.                     " IF sy-subrc <> 0.

      CLEAR: text_tab,
      wa_text_tab.
**** Added to Save other tab text editors

      REFRESH i_mytable2.
      REFRESH i_lines2.
      CLEAR wa_lines2.
      CLEAR wa_mytable2.
      CLEAR wa_thead.
      CLEAR v_nokind.
*---to save the long text
      IF t_editor2 IS NOT INITIAL.
        CALL METHOD t_editor2->get_text_as_r3table
          IMPORTING
            table = i_mytable2.
      ENDIF.
*                      CONCATENATE zadvmuth-vbeln 'N' INTO v_nokind.
      CONCATENATE wa_zsdtannxinv-vbeln 'S' INTO v_nokind.
      wa_thead-tdid       = 'ST'.
      wa_thead-tdspras    = 'E'.
      wa_thead-tdobject   = 'TEXT'.
      wa_thead-tdname     = v_nokind.

      LOOP AT i_mytable2 INTO wa_mytable2.
*        CONCATENATE wa_mytable2 '#' INTO wa_mytable2.
        wa_lines2-tdline = wa_mytable2.
        APPEND wa_lines2 TO i_lines2.
      ENDLOOP.

      CALL FUNCTION 'SAVE_TEXT'
        EXPORTING
          client          = sy-mandt
          header          = wa_thead
          insert          = ''
          savemode_direct = ''
        TABLES
          lines           = i_lines2
        EXCEPTIONS
          id              = 1
          language        = 2
          name            = 3
          object          = 4
          OTHERS          = 5.

      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER
sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.
      REFRESH i_mytable2.
      REFRESH i_lines2.
      CLEAR wa_lines2.
      CLEAR wa_mytable2.
      CLEAR wa_thead.
      CLEAR v_nokind.
*---to save the long text
      IF t_editor1 IS NOT INITIAL.
        CALL METHOD t_editor1->get_text_as_r3table
          IMPORTING
            table = i_mytable2.
      ENDIF.
*                      CONCATENATE zadvmuth-vbeln 'N' INTO v_nokind.
      CONCATENATE wa_zsdtannxinv-vbeln 'P' INTO v_nokind.
      wa_thead-tdid       = 'ST'.
      wa_thead-tdspras    = 'E'.
      wa_thead-tdobject   = 'TEXT'.
      wa_thead-tdname     = v_nokind.

      LOOP AT i_mytable2 INTO wa_mytable2.
*        CONCATENATE wa_mytable2 '#' INTO wa_mytable2.
        wa_lines2-tdline = wa_mytable2.
        APPEND wa_lines2 TO i_lines2.
      ENDLOOP.

      CALL FUNCTION 'SAVE_TEXT'
        EXPORTING
          client          = sy-mandt
          header          = wa_thead
          insert          = ''
          savemode_direct = ''
        TABLES
          lines           = i_lines2
        EXCEPTIONS
          id              = 1
          language        = 2
          name            = 3
          object          = 4
          OTHERS          = 5.

      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER
sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.


******************************************
*-------end of save text
************code added by Radhika on 30.11.2007

*---to save the long text

*      IF v_tflag1 EQ c_0.
*        v_tflag1 = c_1.
*
*        CALL METHOD t_editor1->get_text_as_r3table
*          IMPORTING
*            table = i_mytable1.
*
**                      CONCATENATE zadvmuth-vbeln 'S' INTO v_markno.
*        CONCATENATE wa_zsdtannxinv-vbeln 'P' INTO v_markno.
*        wa_thead-tdid       = 'ST'.
*        wa_thead-tdspras    = 'E'.
*        wa_thead-tdobject   = 'TEXT'.
*        wa_thead-tdname     = v_markno.
*
*        LOOP AT i_mytable1 INTO wa_mytable1.
*          CONCATENATE wa_mytable1 '#' INTO wa_mytable1.
*          wa_lines1-tdline = wa_mytable1.
*          APPEND wa_lines1 TO i_lines1.
*        ENDLOOP.
*
*        CALL FUNCTION 'SAVE_TEXT'
*          EXPORTING
*            client          = sy-mandt
*            header          = wa_thead
*            insert          = ''
*            savemode_direct = ''
*          TABLES
*            lines           = i_lines1
*          EXCEPTIONS
*            id              = 1
*            language        = 2
*            name            = 3
*            object          = 4
*            OTHERS          = 5.
*
*        IF sy-subrc <> 0.
*          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER
*sy-msgno
*            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
*        ENDIF.                     " IF sy-subrc <> 0.
*
*        REFRESH i_mytable2.
*        REFRESH i_lines2.
*        CLEAR wa_lines2.
*        CLEAR wa_mytable2.
*        CLEAR wa_thead.
*        CLEAR v_nokind.
**---to save the long text
*        CALL METHOD t_editor2->get_text_as_r3table
*          IMPORTING
*            table = i_mytable2.
*
**                      CONCATENATE zadvmuth-vbeln 'N' INTO v_nokind.
*        CONCATENATE wa_zsdtannxinv-vbeln 'S' INTO v_nokind.
*        wa_thead-tdid       = 'ST'.
*        wa_thead-tdspras    = 'E'.
*        wa_thead-tdobject   = 'TEXT'.
*        wa_thead-tdname     = v_nokind.
*
*        LOOP AT i_mytable2 INTO wa_mytable2.
*          CONCATENATE wa_mytable2 '#' INTO wa_mytable2.
*          wa_lines2-tdline = wa_mytable2.
*          APPEND wa_lines2 TO i_lines2.
*        ENDLOOP.
*
*        CALL FUNCTION 'SAVE_TEXT'
*          EXPORTING
*            client          = sy-mandt
*            header          = wa_thead
*            insert          = ''
*            savemode_direct = ''
*          TABLES
*            lines           = i_lines2
*          EXCEPTIONS
*            id              = 1
*            language        = 2
*            name            = 3
*            object          = 4
*            OTHERS          = 5.
*
*        IF sy-subrc <> 0.
*          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER
*sy-msgno
*            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
*        ENDIF.                     " IF sy-subrc <> 0.
*
*      ENDIF.

      PERFORM clear_data.

      CLEAR v_flag.
      MESSAGE s022(zems) WITH zadvmuth-vbeln.


*********end of code***********

      IF rad1 = 'X' .
        wa_zsdtannxinv-zpsel = 'D'.
      ELSEIF rad2 = 'X'.
        wa_zsdtannxinv-zpsel = 'C'.
      ENDIF.

      IF prnt_up = 'X'.
        wa_zsdtannxinv-printup = 'X'.
      ELSEIF dn_up = 'X'.
        wa_zsdtannxinv-printup = ' '.
      ENDIF.

      wa_zsafipreship-vbeln = wa_zsdtannxinv-vbeln.
      MODIFY zsafipreship FROM wa_zsafipreship.
      MODIFY zsdtannxinv FROM wa_zsdtannxinv.
      MODIFY zsafii FROM TABLE itab.
      IF sy-subrc EQ 0.
        CLEAR : wa_zsdtannxinv,
                wa_zsafipreship,
                itab[],
                itab,
                zsafii,
                wa_vbrk,
                wa_thead,
                wa_vbrp,
                wa_adrc1,
                wa_adrc2,
                wa_adrc,
                v_flag,
                v_name1,
                v_text,
                v_baanr,
                v_tname,
                v_kunnr,
                v_adrnr,
                v_adrnr1,
                v_butxt,
                v_ntgew,
                v_brgew,
                rad1,
                rad2.
        CLEAR ok_code.
        CLEAR : text_tab1[], text_tab2[].
        CLEAR : t_editor1, t_editor2.
        REFRESH:text_tab.
        MESSAGE i004(zsdmc).
        LEAVE TO TRANSACTION 'ZSAFI'.
      ENDIF.
*-- to navigate the initial screen of the transcation
    WHEN 'BACK'.
*      CLEAR ok_code.
* performing unlock on invoice no of table zsdtannxinv.
      PERFORM z_dequeue_vbeln.
      PERFORM unlock_saleorder.
      CLEAR : text_tab1[], text_tab2[].
      CLEAR : t_editor1, t_editor2.
      LEAVE TO SCREEN 0.
*-- to leave the transaction
    WHEN 'EXIT' OR 'CANCEL'.
      CLEAR ok_code.
      PERFORM unlock_saleorder.
      CLEAR : text_tab1[], text_tab2[].
      CLEAR : t_editor1, t_editor2.
      LEAVE TO SCREEN 0.
*-- to navigate the LC details screen
    WHEN 'LCNO'.
      CALL SCREEN 3002.
  ENDCASE.
ENDMODULE.                 " USER_COMMAND_3001  INPUT
*&---------------------------------------------------------------------*
*&      Module  MODIFY_TAB  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE modify_tab INPUT.
  itab-value = itab-rate * itab-fkimg.
  MODIFY itab INDEX zsafii-current_line.
ENDMODULE.                 " MODIFY_TAB  INPUT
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
*&      Form  clear_data
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*

FORM clear_data.
  CLEAR: zadvmuth,
         zadvmuth1.



  CLEAR wa_mytable.
  CLEAR i_mytable.
  REFRESH i_mytable.
  CLEAR wa_mytable1.
  CLEAR i_mytable1.
  REFRESH i_mytable1.
  CLEAR wa_mytable2.
  CLEAR i_mytable2.
  REFRESH i_mytable2.
  CLEAR v_flag.

  CLEAR :
          v_tflag1,
          v_markno,
          v_zcnf.


  CLEAR wa_mytable.
  CLEAR i_mytable.
  REFRESH i_mytable.
  CLEAR wa_mytable1.
  CLEAR i_mytable1.
  REFRESH i_mytable1.
  CLEAR v_flag.
ENDFORM.                    "CLEAR_DATA
*&---------------------------------------------------------------------*
*&      Module  HELP_BANKA  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE help_banka INPUT.

  SELECT DISTINCT banka
                  FROM zbank
                  INTO TABLE i_bank
                  WHERE ind NE 'I'.


  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
*   DDIC_STRUCTURE         = ' '
      retfield               = 'BANKA'
*   PVALKEY                = ' '
     dynpprog               = sy-repid
     dynpnr                 = sy-dynnr
     dynprofield            = 'WA_ZSDTANNXINV-BANKA'
*   STEPL                  = 0
*   WINDOW_TITLE           =
*   VALUE                  = ' '
   value_org              = 'S'
*   MULTIPLE_CHOICE        = ' '
*   DISPLAY                = ' '
*   CALLBACK_PROGRAM       = ' '
*   CALLBACK_FORM          = ' '
*   MARK_TAB               =
* IMPORTING
*   USER_RESET             =
    TABLES
      value_tab              = i_bank
*   FIELD_TAB              =
*   RETURN_TAB             =
*   DYNPFLD_MAPPING        =
   EXCEPTIONS
     parameter_error        = 1
     no_values_found        = 2
     OTHERS                 = 3
            .
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.


ENDMODULE.                 " HELP_BANKA  INPUT
*&---------------------------------------------------------------------*
*&      Module  HELP_IBANKA  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE help_ibanka INPUT.

  SELECT DISTINCT banka
                  FROM zbank
                  INTO TABLE i_bank1
                  WHERE ind EQ 'I'.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
*   DDIC_STRUCTURE         = ' '
      retfield               = 'IBANKA'
*   PVALKEY                = ' '
     dynpprog               = sy-repid
     dynpnr                 = sy-dynnr
     dynprofield            = 'WA_ZSDTANNXINV-IBANKA'
*   STEPL                  = 0
*   WINDOW_TITLE           =
*   VALUE                  = ' '
   value_org              = 'S'
*   MULTIPLE_CHOICE        = ' '
*   DISPLAY                = ' '
*   CALLBACK_PROGRAM       = ' '
*   CALLBACK_FORM          = ' '
*   MARK_TAB               =
* IMPORTING
*   USER_RESET             =
    TABLES
      value_tab              = i_bank1
*   FIELD_TAB              =
*   RETURN_TAB             =
*   DYNPFLD_MAPPING        =
   EXCEPTIONS
     parameter_error        = 1
     no_values_found        = 2
     OTHERS                 = 3
            .
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.



ENDMODULE.                 " HELP_IBANKA  INPUT
*&---------------------------------------------------------------------*
*&      Module  HELP_EXPORTER  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE help_exporter INPUT.


*  REFRESH : it_zprofile.
*  it_zprofile-burks = 'FZE'.
*  it_zprofile-butxt = 'Sharda International FZE'.
*  APPEND it_zprofile.
*  CLEAR it_zprofile.
*  it_zprofile-burks = 'SW'.
*  it_zprofile-butxt = 'Sharda Worldwide Exports Pvt.Ltd.'.
*  APPEND it_zprofile.
*  CLEAR it_zprofile.
*  it_zprofile-burks = 'BE'.
*  it_zprofile-butxt = 'BUBNA ENTERPRISES'.
*  APPEND it_zprofile.
*  CLEAR it_zprofile.
*  it_zprofile-burks = 'SI'.
*  it_zprofile-butxt = 'Sharda International'.
*  APPEND it_zprofile.
*  CLEAR it_zprofile.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'BUTXT'
      dynpprog        = sy-repid
      dynpnr          = sy-dynnr
      dynprofield     = 'WA_ZSDTANNXINV-MANUFACTURENAME'
      value_org       = 'S'
    TABLES
      value_tab       = it_t001
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.

    CLEAR : it_zprofile[].
  ENDIF.

ENDMODULE.                 " HELP_EXPORTER  INPUT
*&---------------------------------------------------------------------*
*&      Module  HELP_PRINTINFO  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE help_printinfo INPUT.

*  CLEAR : it_zprofile[].
*
*  REFRESH : it_zprofile.
*  it_zprofile-burks = 'FZE'.
*  it_zprofile-butxt = 'Sharda International FZE'.
*  APPEND it_zprofile.
*  CLEAR it_zprofile.
*  it_zprofile-burks = 'SW'.
*  it_zprofile-butxt = 'Sharda Worldwide Exports Pvt.Ltd.'.
*  APPEND it_zprofile.
*  CLEAR it_zprofile.
*  it_zprofile-burks = 'BE'.
*  it_zprofile-butxt = 'BUBNA ENTERPRISES'.
*  APPEND it_zprofile.
*  CLEAR it_zprofile.
*  it_zprofile-burks = 'SI'.
*  it_zprofile-butxt = 'Sharda International'.
*  APPEND it_zprofile.
*  CLEAR it_zprofile.
*
*  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
*    EXPORTING
*      retfield        = 'BURKS'
*      dynpprog        = sy-repid
*      dynpnr          = sy-dynnr
*      dynprofield     = 'WA_ZSDTANNXINV-PRINTINFO'
*      value_org       = 'S'
*    TABLES
*      value_tab       = it_zprofile
*    EXCEPTIONS
*      parameter_error = 1
*      no_values_found = 2
*      OTHERS          = 3.
*  IF sy-subrc <> 0.
*    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
*  ENDIF.
*  CLEAR : it_zprofile[].

ENDMODULE.                 " HELP_PRINTINFO  INPUT
*&---------------------------------------------------------------------*
*&      Module  CHECK_WT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_wt INPUT.
  IF itab-grwt IS NOT INITIAL AND itab-netwt IS INITIAL.
    MESSAGE 'Enter Net Weight' TYPE 'E'.
  ENDIF.
  IF itab-grwt IS INITIAL AND itab-netwt IS NOT INITIAL.
    MESSAGE 'Enter Gross Weight' TYPE 'E'.
  ENDIF.
  IF itab-grwt IS NOT INITIAL AND itab-netwt IS NOT INITIAL.
    IF ( itab-grwt GE itab-netwt ).
      itab-tarewt = itab-grwt - itab-netwt.
    ELSE.
      MESSAGE 'Gross Weight is lesser than Net Weight' TYPE 'E'.
    ENDIF.
  ENDIF.

ENDMODULE.                 " CHECK_WT  INPUT
