*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_3001_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0110_3003  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0110_3003 OUTPUT.
*  SET PF-STATUS 'xxxxxxxx'.
*  SET TITLEBAR 'xxx'.
  IF NOT zadvmuth-vbeln IS INITIAL.
    LOOP AT SCREEN.
      IF screen-name = 'ZADVMUTH-ZSHTYP'.
        screen-required = 1.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ENDIF.

  LOOP AT SCREEN.
    IF v_flag EQ c_1.
      IF screen-group1 = 'GP'.
        screen-input = c_one.
        MODIFY SCREEN.
      ENDIF.          "if screen-group1 = 'GP'
    ENDIF.        "IF V_FLAG EQ C_1

    IF screen-name = 'ZADVMUTH-ZPACKS'.
      screen-input = 0.
      screen-active = 0.
      MODIFY SCREEN.
    ENDIF.

    IF zadvmuth1-modeoftr = 'Mail'.
      IF screen-group2 = 'GP2'.
        IF screen-name = 'ZADVMUTH-CODET' OR screen-name = 'ZADVMUTH-ZVESSEL' OR
           screen-name = 'ZADVMUTH-ZSBNO' OR screen-name = 'ZADVMUTH-ZSBDAT' OR
           screen-name = 'ZADVMUTH-ZGRNO' OR screen-name = 'ZADVMUTH-ZGRDAT'.
          screen-input = 1.
          MODIFY SCREEN.
        ELSE.
          CLEAR : zadvmuth-zblno1, zadvmuth-zbldat1, zadvmuth-zblno2, zadvmuth-zbldat2,
          zadvmuth-zblno3, zadvmuth-zbldat4, zadvmuth-zblno1, zadvmuth-zbldat4,
          zadvmuth-zcontno1, zadvmuth-zcontno2, zadvmuth-zcontno3, zadvmuth-zcontno4,
          zadvmuth-zairno, zadvmuth-zairdat, zadvmuth1-zairno1, zadvmuth1-zairdat1,
          zadvmuth-lrno, zadvmuth-lrdt.
          screen-input = 0.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.
    ELSEIF zadvmuth1-modeoftr = 'Truck'.
      IF screen-group2 = 'GP2'.
        IF screen-name = 'ZADVMUTH-LRNO' OR screen-name = 'ZADVMUTH-LRDT'
           OR screen-name = 'ZADVMUTH-ZVESSEL' OR screen-name = 'ZADVMUTH-ZSBNO'
           OR screen-name = 'ZADVMUTH-ZSBDAT' OR screen-name = 'ZADVMUTH-ZGRNO'
           OR screen-name = 'ZADVMUTH-ZGRDAT'.
          screen-input = 1.
          MODIFY SCREEN.
        ELSE.
          CLEAR : zadvmuth-zblno1, zadvmuth-zbldat1, zadvmuth-zblno2, zadvmuth-zbldat2,
          zadvmuth-zblno3, zadvmuth-zbldat4, zadvmuth-zblno1, zadvmuth-zbldat4,
          zadvmuth-zcontno1, zadvmuth-zcontno2, zadvmuth-zcontno3, zadvmuth-zcontno4,
          zadvmuth-zairno, zadvmuth-zairdat, zadvmuth1-zairno1, zadvmuth1-zairdat1.
          screen-input = 0.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.
    ELSEIF zadvmuth1-modeoftr = 'Air'.
      IF screen-group2 = 'GP2'.
        IF screen-name = 'ZADVMUTH-ZAIRNO' OR screen-name = 'ZADVMUTH-ZAIRDAT'
        OR screen-name = 'ZADVMUTH1-ZAIRNO1' OR screen-name = 'ZADVMUTH1-ZAIRDAT1'
        OR screen-name = 'ZADVMUTH-ZVESSEL' OR screen-name = 'ZADVMUTH-ZSBNO'
        OR screen-name = 'ZADVMUTH-ZSBDAT' OR screen-name = 'ZADVMUTH-ZGRNO'
        OR screen-name = 'ZADVMUTH-ZGRDAT'.
          screen-input = 1.
          MODIFY SCREEN.
        ELSE.
          CLEAR : zadvmuth-zblno1, zadvmuth-zbldat1, zadvmuth-zblno2, zadvmuth-zbldat2,
          zadvmuth-zblno3, zadvmuth-zbldat4, zadvmuth-zblno1, zadvmuth-zbldat4,
          zadvmuth-zcontno1, zadvmuth-zcontno2, zadvmuth-zcontno3, zadvmuth-zcontno4,
          zadvmuth-lrno, zadvmuth-lrdt, zadvmuth-codet.
          screen-input = 0.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.
    ELSEIF zadvmuth1-modeoftr = 'Sea'.
      IF screen-group2 = 'GP2'.
        IF screen-name = 'ZADVMUTH-ZAIRNO' OR screen-name = 'ZADVMUTH-ZAIRDAT'
        OR screen-name = 'ZADVMUTH1-ZAIRNO1' OR screen-name = 'ZADVMUTH1-ZAIRDAT1'
        OR screen-name = 'ZADVMUTH-LRNO' OR screen-name = 'ZADVMUTH-LRDT'
        OR screen-name = 'ZADVMUTH-CODET'.
          CLEAR : zadvmuth-lrno, zadvmuth-lrdt, zadvmuth-codet.
          screen-input = 0.
          MODIFY SCREEN.
        ELSE.
          screen-input = 1.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDLOOP.


  IF NOT zadvmuth-zcnf IS INITIAL.
    CLEAR v_zcnf.
    SELECT SINGLE name1
      FROM lfa1
      INTO v_zcnf
     WHERE lifnr = zadvmuth-zcnf.
  ENDIF.

  IF NOT zadvmuth-fwdag IS INITIAL.
    CLEAR v_fwdag.
    SELECT SINGLE name1
      FROM lfa1
      INTO v_fwdag
     WHERE lifnr = zadvmuth-fwdag.
  ENDIF.

  IF t_editor1 IS INITIAL.
*   create control container
    CREATE OBJECT t_editor_container1
      EXPORTING
        container_name              = 'LONGTEXT1'
      EXCEPTIONS
        cntl_error                  = 1
        cntl_system_error           = 2
        create_error                = 3
        lifetime_error              = 4
        lifetime_dynpro_dynpro_link = 5.
    IF sy-subrc NE 0.
    ENDIF.                                          "  IF sy-subrc NE 0.

*   create calls constructor, which initializes, creats and links
*   TextEdit Control
    CREATE OBJECT t_editor1
      EXPORTING
        parent                     = t_editor_container1
        wordwrap_mode              = cl_gui_textedit=>wordwrap_at_fixed_position
        wordwrap_position          = 10
        wordwrap_to_linebreak_mode = cl_gui_textedit=>true.

  ENDIF.                                       " IF t_editor IS INITIAL.
*--END :  FOR LONG TEXT
  IF t_editor2 IS INITIAL.
*   create control container
    CREATE OBJECT t_editor_container2
      EXPORTING
        container_name              = 'LONGTEXT2'
      EXCEPTIONS
        cntl_error                  = 1
        cntl_system_error           = 2
        create_error                = 3
        lifetime_error              = 4
        lifetime_dynpro_dynpro_link = 5.
    IF sy-subrc NE 0.
    ENDIF.                                          "  IF sy-subrc NE 0.

*   create calls constructor, which initializes, creats and links
*   TextEdit Control
    CREATE OBJECT t_editor2
      EXPORTING
        parent                     = t_editor_container2
        wordwrap_mode              = cl_gui_textedit=>wordwrap_at_fixed_position
        wordwrap_position          = 10
        wordwrap_to_linebreak_mode = cl_gui_textedit=>true.

  ENDIF.                                       " IF t_editor IS INITIAL.

  CLEAR i_mytable1.
  REFRESH i_mytable1.
  CLEAR wa_mytable1.
  CLEAR i_lines1.
  REFRESH i_lines1.
  CLEAR wa_lines1.
  CLEAR i_mytable2.
  REFRESH i_mytable2.
  CLEAR wa_mytable2.
  CLEAR i_lines2.
  REFRESH i_lines2.
  CLEAR wa_lines2.

  IF v_flag = c_0.
    IF t_editor1 IS NOT INITIAL.
      CALL METHOD t_editor1->set_text_as_r3table
        EXPORTING
          table = i_mytable1.

      CALL METHOD t_editor1->set_readonly_mode
        EXPORTING
          readonly_mode          = 1
        EXCEPTIONS
          error_cntl_call_method = 1
          invalid_parameter      = 2
          OTHERS                 = 3.
    ENDIF.
    IF t_editor2 IS NOT INITIAL.
      CALL METHOD t_editor2->set_text_as_r3table
        EXPORTING
          table = i_mytable2.

      CALL METHOD t_editor2->set_readonly_mode
        EXPORTING
          readonly_mode          = 1
        EXCEPTIONS
          error_cntl_call_method = 1
          invalid_parameter      = 2
          OTHERS                 = 3.
    ENDIF.
  ELSE.
    IF t_editor1 IS NOT INITIAL.
      CALL METHOD t_editor1->set_readonly_mode
        EXPORTING
          readonly_mode          = 0
        EXCEPTIONS
          error_cntl_call_method = 1
          invalid_parameter      = 2
          OTHERS                 = 3.
    ENDIF.
    IF t_editor2 IS NOT INITIAL.
      CALL METHOD t_editor2->set_readonly_mode
        EXPORTING
          readonly_mode          = 0
        EXCEPTIONS
          error_cntl_call_method = 1
          invalid_parameter      = 2
          OTHERS                 = 3.
    ENDIF.
  ENDIF.

ENDMODULE.                 " STATUS_0110_3003  OUTPUT
