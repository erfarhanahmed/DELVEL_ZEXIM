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
*--END :  FOR LONG TEXT
  IF v_flag = 0.
    REFRESH i_mytable.
    CALL METHOD t_editor->set_text_as_r3table
      EXPORTING
        table = i_mytable.

  ENDIF.
  CLEAR wa_mytable.
  CLEAR i_lines.
  REFRESH i_lines.
  CLEAR wa_lines.

*--To set the editor in read mode only-----*
  CALL METHOD t_editor->set_readonly_mode
    EXPORTING
      readonly_mode          = 1
    EXCEPTIONS
      error_cntl_call_method = 1
      invalid_parameter      = 2
      OTHERS                 = 3.



*---setting the text into the editor--*
  CALL METHOD t_editor->set_text_as_r3table
    EXPORTING
      table = i_mytable.


ENDMODULE.                 " STATUS_0110_3005  OUTPUT
