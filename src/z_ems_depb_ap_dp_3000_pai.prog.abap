*----------------------------------------------------------------------*
***INCLUDE Z_EMS_DEPB_AP_CT_3000_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3000 INPUT.
  CASE ok_code.

*----------------------------------------------------------------------*
*--back
*----------------------------------------------------------------------*
    WHEN 'BACK'.
      CLEAR ok_code.
      v_flag = c_0.
*--releasing the lock
      CALL FUNCTION 'DEQUEUE_EYDAPNO'
        EXPORTING
          mode_zdepbaph = 'E'
          mandt         = sy-mandt
          zapno         = zdepbaph-zapno.

      LEAVE TO SCREEN 0.


*----------------------------------------------------------------------*
*--enter
*----------------------------------------------------------------------*
    WHEN 'ENTER'.

      IF v_flag = c_0.
        v_flag = c_1.
        SELECT SINGLE *
                 FROM zdepbaph
                 INTO zdepbaph
                WHERE zapno EQ zdepbaph-zapno
                  and bukrs eq v_bukrs.
        IF sy-subrc IS INITIAL.

          SELECT *
            FROM zdepbapi
            INTO CORRESPONDING FIELDS OF TABLE i_dbtab
           WHERE zapno EQ zdepbaph-zapno
             and bukrs eq v_bukrs.

          SELECT SINGLE zdesc
                   INTO zetport-zdesc
                   FROM zetport
                  WHERE zport EQ zdepbaph-zport.

          DESCRIBE TABLE i_dbtab LINES v_tlines.
*--seting the lock
          CALL FUNCTION 'ENQUEUE_EYDAPNO'
            EXPORTING
              mode_zdepbaph  = 'E'
              mandt          = sy-mandt
              zapno          = zdepbaph-zapno
            EXCEPTIONS
              foreign_lock   = 1
              system_failure = 2
              OTHERS         = 3.
          IF sy-subrc <> 0.
            MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                    WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
          ENDIF.

        ENDIF.
      ENDIF.

*--for port description
      CLEAR: zdepbaph-zfobusd,
             zdepbaph-zdpent.
*--calculating total fob in usd and entitlement

      LOOP AT i_dbtab INTO wa_dbtab.
        zdepbaph-zfobusd = zdepbaph-zfobusd + wa_dbtab-zfobinr.
        zdepbaph-zdpent = zdepbaph-zdpent + wa_dbtab-zdpent.
      ENDLOOP.


*----------------------------------------------------------------------*
*--clear
*----------------------------------------------------------------------*

    WHEN 'CLEAR'.
*--releasing the lock
      CALL FUNCTION 'DEQUEUE_EYDAPNO'
        EXPORTING
          mode_zdepbaph = 'E'
          mandt         = sy-mandt
          zapno         = zdepbaph-zapno.

*--clearing work areas and internal table and any variables
      CLEAR : zdepbaph,
              zdepbapi,
              v_flag,
              zetport-zdesc.
      REFRESH : i_dbtab.


  ENDCASE.

ENDMODULE.                 " USER_COMMAND_3000  INPUT

*&---------------------------------------------------------------------*
*&      Module  EXIT_COMMAND  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_command INPUT.
*--releasing the lock
  CALL FUNCTION 'DEQUEUE_EYDAPNO'
    EXPORTING
      mode_zdepbaph = 'E'
      mandt         = sy-mandt
      zapno         = zdepbaph-zapno.

  LEAVE TO SCREEN 0.

ENDMODULE.                 " EXIT_COMMAND  INPUT
*&---------------------------------------------------------------------*
*&      Module  GET_CURSOR  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_cursor INPUT.
*--to get the cursor position--*
  GET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line
               AREA  tc_cursor-area.

ENDMODULE.                 " GET_CURSOR  INPUT
*&---------------------------------------------------------------------*
*&      Module  application_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE application_chk INPUT.
    SELECT SINGLE zapno
             INTO zdepbaph-zapno
             FROM zdepbaph
            WHERE zapno EQ zdepbaph-zapno.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037 WITH zdepbaph-zapno
      'Application Does Not Exists'.
    ENDIF.
ENDMODULE.                 " application_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  get_port_desc  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_port_desc INPUT.
  SELECT SINGLE zdesc
           FROM zetport
           INTO zetport-zdesc
          WHERE zport EQ zdepbaph-zport.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdepbaph-zport
    'Please Enter a Valid Port'.
  ENDIF.

ENDMODULE.                 " get_port_desc  INPUT
