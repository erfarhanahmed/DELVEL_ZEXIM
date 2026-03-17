*&---------------------------------------------------------------------*
*&  Include           Z_SD_M_20030005_PAI_3002                         *
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3002  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3002 INPUT.

  IF t_editor2 IS NOT INITIAL.
    CALL METHOD t_editor2->get_text_as_r3table
      IMPORTING
        table = text_tab2.
  ENDIF.
  IF t_editor1 IS NOT INITIAL.
    CALL METHOD t_editor1->get_text_as_r3table
      IMPORTING
        table = text_tab1.
  ENDIF.
  IF NOT wa_zsdtannxinv-zlifnr1 IS INITIAL.
    IF v_lname IS INITIAL.
      SELECT SINGLE name1
                    adrnr
        FROM lfa1
        INTO (v_lname, v_adrnr2)
       WHERE lifnr = wa_zsdtannxinv-zlifnr1.


      IF NOT v_adrnr2 IS INITIAL.
        SELECT SINGLE str_suppl1
               street
               city1
               city2
               post_code1
          FROM adrc
          INTO wa_address
         WHERE addrnumber = v_adrnr2.


        MOVE wa_address-str_suppl1 TO wa_zsdtannxinv-chamberaddr11.
        MOVE wa_address-street     TO wa_zsdtannxinv-chamberaddr12.
        CONCATENATE wa_address-city1
                    wa_address-city2
                    INTO wa_zsdtannxinv-chamberaddr13 SEPARATED BY ','.
        MOVE wa_address-post_code1 TO wa_zsdtannxinv-chamberaddr14.
      ENDIF.
    ENDIF.
  ENDIF.

  CASE ok_code.
    WHEN 'ENTE'.
*  move lfa1-lifnr to wa_zsdtannxinv-lifnr.
*    select single adrnr
*             from lfa1
*             into v_adrnr1
*            where lifnr = wa_zsdtannxinv-lifnr.
      SELECT SINGLE adrnr
               FROM lfa1
               INTO v_adrnr1
              WHERE lifnr = wa_zsdtannxinv-zlifnr1.

      IF sy-subrc IS INITIAL AND
         wa_zsdtannxinv-zlifnr1 IS NOT INITIAL.
        SELECT SINGLE name1
                      street
                      str_suppl1
                      city1
                      post_code1
                 FROM adrc
                 INTO CORRESPONDING FIELDS OF wa_adrc2
                 WHERE addrnumber = v_adrnr1.
        v_lname = wa_adrc2-name1.
        wa_zsdtannxinv-chamberaddr11 = wa_adrc2-name1.
*WA_ZSDTANNXINV-CHAMBERADDR12 = wa_adrc2-str_suppl1.
        wa_zsdtannxinv-chamberaddr12 = wa_adrc2-street.
        wa_zsdtannxinv-chamberaddr13 = wa_adrc2-city1.
        wa_zsdtannxinv-chamberaddr14 = wa_adrc2-post_code1.

      ELSE.
        CLEAR : v_lname,
                wa_zsdtannxinv-chamberaddr11,
*WA_ZSDTANNXINV-CHAMBERADDR12 = wa_adrc2-str_suppl1.
                wa_zsdtannxinv-chamberaddr12,
                wa_zsdtannxinv-chamberaddr13,
                wa_zsdtannxinv-chamberaddr14.

      ENDIF.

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
      IF rad1 = 'X' .
        wa_zsdtannxinv-zpsel = 'D'.
      ELSEIF rad2 = 'X'.
        wa_zsdtannxinv-zpsel = 'C'.
      ENDIF.
      REFRESH i_mytable2.
      REFRESH i_lines2.
      CLEAR wa_lines2.
      CLEAR wa_mytable2.
      CLEAR wa_thead.
      CLEAR v_nokind.
*---to save the long text
      CALL METHOD t_editor2->get_text_as_r3table
        IMPORTING
          table = i_mytable2.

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
      CALL METHOD t_editor1->get_text_as_r3table
        IMPORTING
          table = i_mytable2.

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
********* Added to Save other tab details ********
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
**************************************************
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
        REFRESH:text_tab.
      ENDIF.
      MESSAGE i004(zsdmc).
      LEAVE TO TRANSACTION 'ZSAFI'.
*-- to navigate preshipment details screen
    WHEN 'BACK'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.

*-- to leave the transaction
    WHEN 'EXIT' OR 'CANCEL'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.

*-- to navigate preshipment details screen
    WHEN 'SHIP'.
      CALL SCREEN 3001.
  ENDCASE.
ENDMODULE.                 " USER_COMMAND_3002  INPUT
*&---------------------------------------------------------------------*
*&      Module  EXPORTER_DETAILS  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exporter_details INPUT.

ENDMODULE.                 " EXPORTER_DETAILS  INPUT
