*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_3005_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0110_3005  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0110_3005 OUTPUT.
*  SET PF-STATUS 'xxxxxxxx'.
*  SET TITLEBAR 'xxx'.

*  IF NOT zadvmuth-vbeln IS INITIAL.
*    LOOP AT SCREEN.
*      IF screen-name = 'ZADVMUTH-ZLITY'.
*        screen-required = 1.
*        MODIFY SCREEN.
*      ENDIF.
*    ENDLOOP.
*  ENDIF.

*  LOOP AT SCREEN.
*    IF v_flag EQ c_1.
*      IF screen-group1 = 'GP'.
*        screen-input = c_one.
*        MODIFY SCREEN.
*      ENDIF.          "if screen-group1 = 'GP'
*    ENDIF.        "IF V_FLAG EQ C_1
*    IF screen-name = 'ZADVMUTH-ZMARKS'.
*      screen-input = 0.
*      screen-active = 0.
*      MODIFY SCREEN.
*    ENDIF.
*  ENDLOOP.

  IF t_uptxt_container  IS INITIAL.
*   create control container
    CREATE OBJECT t_uptxt_container
      EXPORTING
        container_name              = 'UPRTXT'
      EXCEPTIONS
        cntl_error                  = 1
        cntl_system_error           = 2
        create_error                = 3
        lifetime_error              = 4
        lifetime_dynpro_dynpro_link = 5.
    IF sy-subrc IS INITIAL.
      CREATE OBJECT t_upper_txt
        EXPORTING
*          max_number_chars       =
*          style                  = 0
          wordwrap_mode = cl_gui_textedit=>wordwrap_at_fixed_position
          wordwrap_to_linebreak_mode = cl_gui_textedit=>true
          parent                 = t_uptxt_container
*          lifetime               =
*          name                   =
.
    ENDIF.
  ENDIF.

  IF t_editor IS INITIAL.
*   create control container
    CREATE OBJECT t_editor_container
      EXPORTING
        container_name              = 'LONGTEXT'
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
    CREATE OBJECT t_editor
      EXPORTING
        parent                     = t_editor_container
        wordwrap_mode              = cl_gui_textedit=>wordwrap_at_fixed_position
        wordwrap_position          = 256
        wordwrap_to_linebreak_mode = cl_gui_textedit=>true.

  ENDIF.                                       " IF t_editor IS INITIAL.


  IF t_di_container  IS INITIAL.
*   create control container
    CREATE OBJECT t_di_container
      EXPORTING
        container_name              = 'DITXT'
      EXCEPTIONS
        cntl_error                  = 1
        cntl_system_error           = 2
        create_error                = 3
        lifetime_error              = 4
        lifetime_dynpro_dynpro_link = 5.
    IF sy-subrc IS INITIAL.
      CREATE OBJECT t_di_txt
        EXPORTING
          wordwrap_mode              = cl_gui_textedit=>wordwrap_at_fixed_position
          wordwrap_to_linebreak_mode = cl_gui_textedit=>true
          parent                     = t_di_container.
    ENDIF.
  ENDIF.




*--END :  FOR LONG TEXT
** This IF Condition is Added by Ramchander Rao.K on 27.10.2010
  IF no_zsafi IS INITIAL.
    CLEAR i_mytable.
    REFRESH i_mytable.
  ENDIF.
** End of IF condition
  CLEAR wa_mytable.
  CLEAR i_lines.
  REFRESH i_lines.
  CLEAR wa_lines.


  IF no_zsafi IS NOT INITIAL.
    v_flag = c_0.
  ENDIF.
  IF v_flag = 0.
    IF t_editor IS NOT INITIAL.
      CALL METHOD t_editor->set_text_as_r3table
        EXPORTING
          table = i_mytable.
    ENDIF.
  ENDIF.
  CLEAR wa_mytable.
  CLEAR i_lines.
  REFRESH i_lines.
  CLEAR wa_lines.


  IF v_flag = 0.
    IF t_editor IS NOT INITIAL.
      CALL METHOD t_editor->set_text_as_r3table
        EXPORTING
          table = i_mytable.
    ENDIF.
    IF t_upper_txt IS NOT INITIAL.
      CALL METHOD t_upper_txt->set_text_as_r3table
        EXPORTING
          table = i_uptable.
    ENDIF.
    IF t_di_txt IS NOT INITIAL.
      CALL METHOD t_di_txt->set_text_as_r3table
        EXPORTING
          table = i_ditable.
    ENDIF.
    IF t_editor IS NOT INITIAL.
      CALL METHOD t_editor->set_readonly_mode
        EXPORTING
          readonly_mode          = 0
        EXCEPTIONS
          error_cntl_call_method = 1
          invalid_parameter      = 2
          OTHERS                 = 3.
    ENDIF.
  ELSE.
    IF t_editor IS NOT INITIAL.
      CALL METHOD t_editor->set_readonly_mode
        EXPORTING
          readonly_mode          = 1
        EXCEPTIONS
          error_cntl_call_method = 1
          invalid_parameter      = 2
          OTHERS                 = 3.
    ENDIF.
  ENDIF.

*** Added On 18.01.2011
v_flag = c_1.
*** Ended.

** UPto Here
ENDMODULE.                 " STATUS_0110_3005  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  set_attributes  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE set_attributes OUTPUT.
*  CASE ok_code.
*    WHEN 'CHEPCG'.
** make list box as required
*
*      LOOP AT SCREEN .
*        IF screen-name = 'ZEPCGH-ZALNO'.
*          IF  v_chk_epcg IS NOT INITIAL.
*            screen-required = 1.
*          ELSE.
*            screen-required = 0.
*            CLEAR zepcgh-zalno.
*          ENDIF.
*          MODIFY SCREEN.
*        ENDIF.
*      ENDLOOP.
** fill list box with EPCG Licences
*
*      IF v_chk_epcg IS NOT INITIAL.
*        SELECT zalno FROM zepcgh INTO (v_value-text).
*          v_value-key  = v_value-text.
*
*          APPEND v_value TO v_list.
*        ENDSELECT.
*      ENDIF.
*      CALL FUNCTION 'VRM_SET_VALUES'
*        EXPORTING
*          id     = v_name
*          values = v_list.
*      FREE v_list.
*  ENDCASE.

  CASE ok_code.
    WHEN 'CHEPCG'.
* make list box as required

      LOOP AT SCREEN .
        IF screen-name = 'W_ZEPCGATI-ZALNO'.
          IF  v_chk_epcg IS NOT INITIAL.
            screen-required = 1.
          ELSE.
            screen-required = 0.
            CLEAR w_zepcgati-zalno.
          ENDIF.
          MODIFY SCREEN.
        ENDIF.
      ENDLOOP.
* fill list box with EPCG Licences

      IF v_chk_epcg IS NOT INITIAL.
        SELECT zalno FROM zepcgh INTO (v_value-text).
          v_value-key  = v_value-text.

          APPEND v_value TO v_list.
        ENDSELECT.
      ENDIF.
      CALL FUNCTION 'VRM_SET_VALUES'
        EXPORTING
          id     = v_name
          values = v_list.
      FREE v_list.
  ENDCASE.

  v_change_of_benfit_type = zadvmuth-zlity.


ENDMODULE.                 " set_attributes  OUTPUT
