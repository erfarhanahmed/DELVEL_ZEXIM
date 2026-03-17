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
    WHEN 'SAVE'.
*--Calculating the Profit/Loss Details
      IF NOT zdepbrvh-zfobso IS INITIAL.
        IF NOT zdepbrvh-zfobri IS INITIAL.
          zdepbrvh-zprlo = zdepbrvh-zfobri - zdepbrvh-zfobso.
        ENDIF.
      ENDIF.
      UPDATE zdepbrvh SET zsold = 'X'
                          buyer = zdepbrvh-buyer
                          zfobso = zdepbrvh-zfobso
                          zfobri = zdepbrvh-zfobri
                          zprlo  = zdepbrvh-zprlo
                          zchkno = zdepbrvh-zchkno
                          zchkdt = zdepbrvh-zchkdt
                    WHERE zalno = zdepbrvh-zalno.
      IF sy-subrc IS INITIAL.
        MESSAGE s059(zems) WITH zdepbrvh-zalno.
        CLEAR : zdepbrvh,
                zdepbrvi,
                v_flag,
                v_name1,
                v_utilized,
                v_totsale,
                wa_zimlic,
                zetport-zdesc.
        REFRESH : i_dbtab,
                  i_zimlic,
                  i_depbrvi.
      ENDIF.

*----------------------------------------------------------------------*
*--back
*----------------------------------------------------------------------*
    WHEN 'BACK'.
      CLEAR ok_code.
      v_flag = c_0.
      CLEAR : v_name1,
              v_utilized,
              v_totsale,
              wa_zimlic.

*--releasing the lock
      CALL FUNCTION 'DEQUEUE_EYDAPNO'
        EXPORTING
          mode_zdepbaph = 'E'
          mandt         = sy-mandt
          zapno         = zdepbrvh-zapno.

      LEAVE TO SCREEN 0.


*----------------------------------------------------------------------*
*--enter
*----------------------------------------------------------------------*
    WHEN 'ENTER'.
      IF v_flag = c_0.
        v_flag = c_1.

        SELECT SINGLE *
                 FROM zdepbrvh
                 INTO CORRESPONDING FIELDS OF zdepbrvh
                WHERE zalno EQ zdepbrvh-zalno
                  AND bukrs EQ v_bukrs.

        IF sy-subrc IS INITIAL.
          SELECT *
            FROM zdepbrvi
            INTO CORRESPONDING FIELDS OF TABLE i_dbtab
           WHERE zflno EQ zdepbrvh-zflno.
**
          SELECT SINGLE zdesc
                   INTO zetport-zdesc
                   FROM zetport
                  WHERE zport EQ zdepbrvh-zport.

*          DESCRIBE TABLE i_dbtab LINES v_tlines.
**--seting the lock
          CALL FUNCTION 'ENQUEUE_EYDAPNO'
            EXPORTING
              mode_zdepbaph  = 'E'
              mandt          = sy-mandt
              zapno          = zdepbrvh-zapno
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
*--Calculating the Profit/Loss Details
      IF NOT zdepbrvh-zfobso IS INITIAL.
        IF NOT zdepbrvh-zfobri IS INITIAL.

          zdepbrvh-zprlo =
          ZDEPBRVH-ZFOBRI - ( zdepbrvh-zfobso + ZDEPBRVH-STAX ).

*          zdepbrvh-zprlo = zdepbrvh-zfobri - zdepbrvh-zfobso -
*                           zdepbrvh-stax.
        ENDIF.
      ENDIF.

      IF NOT zdepbrvh-buyer IS INITIAL.
        SELECT SINGLE name1
                 FROM kna1
                 INTO v_name1
                 WHERE kunnr = zdepbrvh-buyer.
      ENDIF.

      IF NOT zdepbrvh-zalno IS INITIAL.
        SELECT *
          FROM zimlic
          INTO CORRESPONDING FIELDS OF TABLE i_zimlic
         WHERE zalno = zdepbrvh-zalno.
        IF NOT i_zimlic IS INITIAL.
          CLEAR v_utilized.
          LOOP AT i_zimlic INTO wa_zimlic.
            IF wa_zimlic-zcvdcash NE 'X'.
              v_utilized = v_utilized +
                           wa_zimlic-zcdamt +
                           wa_zimlic-zcvdamt +
                           wa_zimlic-zedamt.
            ELSE.
              v_utilized = v_utilized +
                           wa_zimlic-zcdamt +
                           wa_zimlic-zedamt.
            ENDIF.
          ENDLOOP.
        ENDIF.
      ENDIF.
*
      CLEAR: zdepbrvh-zfobusd,
             zdepbrvh-zdpent.
*--calculating total fob in usd and entitlement
      LOOP AT i_dbtab INTO wa_dbtab.
        zdepbrvh-zfobusd = zdepbrvh-zfobusd + wa_dbtab-zfobinr.
        zdepbrvh-zdpent = zdepbrvh-zdpent + wa_dbtab-zdpent.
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
          zapno         = zdepbrvh-zapno.

*--clearing work areas and internal table and any variables
      CLEAR : zdepbrvh,
              zdepbrvi,
              v_flag,
              v_name1,
              zetport-zdesc.
      REFRESH : i_dbtab,
                i_depbrvi.

  ENDCASE.

ENDMODULE.                 " USER_COMMAND_3000  INPUT

*&---------------------------------------------------------------------*
*&      Module  EXIT_COMMAND  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_command INPUT.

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
*&      Module  LICENCE_CHK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE licence_chk INPUT.
  SELECT SINGLE zalno
           FROM zdepbrvh
           INTO zdepbrvh-zalno
          WHERE zalno EQ zdepbrvh-zalno.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdepbrvh-zalno
    'Invalid Licence Number'.
  ENDIF.
ENDMODULE.                 " LICENCE_CHK  INPUT
*&---------------------------------------------------------------------*
*&      Module  zfobso_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE zfobso_chk INPUT.
  IF NOT zdepbrvh-zfobso IS INITIAL.
    IF v_utilized IS INITIAL.
      IF zdepbrvh-zfobso GT zdepbrvh-zfobrv.
        MESSAGE e057(zems).
      ENDIF.
    ELSE.
      v_totsale = v_utilized + zdepbrvh-zfobso.
      IF v_totsale GT zdepbrvh-zfobrv.
        MESSAGE e060(zems) WITH v_utilized.
      ENDIF.
    ENDIF.
  ENDIF.
ENDMODULE.                 " zfobso_chk  INPUT
