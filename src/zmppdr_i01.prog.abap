*&---------------------------------------------------------------------*
*&  Include           ZMPPDR_I01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0200  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0200 INPUT.
  CASE ok_code.

    WHEN 'CREATE'.

      PERFORM mode_change USING c_crmode wa_doc    CHANGING lv_mode wa_doco.
    WHEN 'CHANGE'.

      PERFORM mode_change USING c_chmode wa_doc    CHANGING lv_mode wa_doco.
      if lv_mode = c_dsmode or lv_mode = c_chmode.
      PERFORM fetch_data.
      endif.
    WHEN 'DISPLAY'.

      PERFORM mode_change USING c_dsmode wa_doc    CHANGING lv_mode wa_doco.
      if lv_mode = c_chmode or lv_mode = c_dsmode.
      PERFORM fetch_data.
      endif.

    WHEN 'REFRESH'.
      PERFORM clear_data.

    WHEN 'EXECUTE'.
*      PERFORM clear_existing_data.
      PERFORM fetch_data.

    WHEN 'SAVE'.
      PERFORM save_routine.

    WHEN 'BACK'.
      LEAVE TO SCREEN 0.
    WHEN 'EXIT' OR 'CANCEL'.
      PERFORM mode_change USING c_exmode wa_doc
                            CHANGING lv_mode wa_doco.

      LEAVE TO SCREEN 0.
    WHEN 'CAN'.
      PERFORM clear_data.





  ENDCASE.
ENDMODULE.                 " USER_COMMAND_0200  INPUT
*&---------------------------------------------------------------------*
*&      Module  VALIDATION  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE validation INPUT.
  CLEAR it_pdr.
  SELECT date_pdr
  FROM ztbpdr
 INTO TABLE it_pdr.

  CASE ok_code.
    WHEN 'CHANGE' or 'DISPLAY'.
       IF wa_doc-date_pdr IS INITIAL.
          MESSAGE text-006 TYPE 'E'.
          EXIT.
          ENDIF.
     WHEN 'ENTER'.
       IF LV_MODE = C_CHMODE OR LV_MODE = C_DSMODE.
         PERFORM FETCH_DATA.
         ENDIF.
    WHEN 'SAVE'.
      IF lv_mode = c_crmode.
        IF wa_doc-date_pdr IS INITIAL.
          MESSAGE text-006 TYPE 'E'.
          EXIT.
        ELSE.
          READ TABLE it_pdr INTO wa_pdr WITH KEY date_pdr = wa_doc-date_pdr.
          IF sy-subrc IS INITIAL.
            MESSAGE text-007 TYPE  'E'.
            EXIT.
          ENDIF.
        ENDIF.

      ELSEIF lv_mode = c_chmode .
        READ TABLE it_pdr INTO wa_pdr WITH KEY date_pdr = wa_doc-date_pdr.
        IF sy-subrc IS NOT INITIAL.
          MESSAGE text-008 TYPE  'E'.
          EXIT.
        ENDIF.
        endif.

    WHEN 'EXECUTE'.
        IF lv_mode = c_chmode OR lv_mode = c_dsmode.
          IF wa_doc-date_pdr IS INITIAL.
            MESSAGE text-010 TYPE 'S'..
            EXIT.
          ELSE.
            READ TABLE it_pdr INTO wa_pdr WITH KEY date_pdr = wa_doc-date_pdr.
            IF sy-subrc IS NOT INITIAL.

              MESSAGE text-009 TYPE 'E'.
              EXIT.
            ENDIF.
          ENDIF.
          endif.
      ENDCASE.

*    ENDIF.
  ENDMODULE.                 " VALIDATION  INPUT
