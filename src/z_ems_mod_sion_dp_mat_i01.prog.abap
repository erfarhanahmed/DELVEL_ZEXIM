*&---------------------------------------------------------------------*
*&  Include           Z_EMS_MOD_SION_I01                               *
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3000 INPUT.
  CASE ok_code.
*    WHEN 'SAVE'.

**---for change mode---------------------*
*      IF sy-tcode EQ 'ZSNCH1'.
*        IF v_del_flag = 1.
*          v_del_flag = 0.
*          DELETE zsioni FROM TABLE i_siondel.
*        ENDIF.
*        UPDATE zsionh FROM wa_sion.
*        MODIFY zsioni FROM TABLE i_sioni.
*        IF sy-subrc IS INITIAL.
*          MESSAGE i014(zemsmsg).
*          CLEAR : wa_sion,
*                  wa_sioni,
*                  i_sioni[],
*                  v_flag.
*        ENDIF.
*        CALL FUNCTION 'DEQUEUE_EZSIONM'
*          EXPORTING
*            mode_zsionh = 'E'
*            mandt       = sy-mandt
*            zsion       = wa_sion-zsion.
*      ENDIF.


*---end of change mode------------------*

    WHEN 'BACK'.
      CALL FUNCTION 'DEQUEUE_EZSIONM'
        EXPORTING
          mode_zsionh = 'E'
          mandt       = sy-mandt
          zsion       = wa_sion-zsion.

      v_flag = 0.
      CLEAR : wa_sion,
              wa_sioni,
              i_sioni[].

      LEAVE TO SCREEN 0.

    WHEN 'CLEAR'.
      CALL FUNCTION 'DEQUEUE_EZSIONM'
        EXPORTING
          mode_zsionh = 'E'
          mandt       = sy-mandt
          zsion       = wa_sion-zsion.

      v_flag = 0.
      CLEAR : wa_sion,
              wa_sioni,
              i_sioni[].


    WHEN 'ENTER'.

        IF v_flag = 0.
          v_flag = 1.
          SELECT SINGLE *
                   FROM zsionh
                   INTO CORRESPONDING FIELDS OF wa_sion
                  WHERE bukrs EQ wa_sion-bukrs
                  AND   zsion EQ wa_sion-zsion.
*--selecting the item details
          IF sy-subrc IS INITIAL.
            CALL FUNCTION 'ENQUEUE_EZSIONM'
              EXPORTING
                mode_zsionh    = 'E'
                mandt          = sy-mandt
                zsion          = wa_sion-zsion
              EXCEPTIONS
                foreign_lock   = 1
                system_failure = 2
                OTHERS         = 3.
            IF sy-subrc <> 0.
              MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                      WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
            ENDIF.

            SELECT *
              FROM zsioni
              INTO TABLE i_sioni
             WHERE bukrs EQ wa_sion-bukrs
             AND   zsion EQ wa_sion-zsion.
          ENDIF.
        ENDIF.

    WHEN OTHERS.
  ENDCASE.

ENDMODULE.                 " USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*&      Module  EXIT_SCREEN  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_screen INPUT.
  CALL FUNCTION 'DEQUEUE_EZSIONM'
    EXPORTING
      mode_zsionh = 'E'
      mandt       = sy-mandt
      zsion       = wa_sion-zsion.
  v_flag = 0.
  CLEAR : wa_sion,
          wa_sioni,
          i_sioni[].

  LEAVE TO SCREEN 0.
ENDMODULE.                 " EXIT_SCREEN  INPUT
*&---------------------------------------------------------------------*
*&      Module  TC_CURSOR_GET  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE tc_cursor_get INPUT.
  GET CURSOR FIELD tc_cursor-field
              LINE tc_cursor-line
              AREA tc_cursor-area.

ENDMODULE.                 " TC_CURSOR_GET  INPUT
*&---------------------------------------------------------------------*
*&      Module  UPDATE_TAB_CONTROL  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_tab_control INPUT.
  SELECT SINGLE zdesc
           INTO wa_sioni-maktx
           FROM zmgrp
          WHERE bukrs EQ wa_sion-bukrs
          AND   matgrp EQ wa_sioni-matgrp.

  DESCRIBE TABLE i_sioni LINES v_tablines1.
  IF v_tablines1 < tabc-current_line.
    MOVE wa_sion-zsion TO wa_sioni-zsion.
    APPEND wa_sioni TO i_sioni.
    CLEAR wa_sioni.
  ELSE.
    MOVE wa_sion-zsion TO wa_sioni-zsion.
    MODIFY i_sioni FROM wa_sioni INDEX tabc-current_line.
    CLEAR wa_sioni.
  ENDIF.


ENDMODULE.                 " UPDATE_TAB_CONTROL  INPUT
*&---------------------------------------------------------------------*
*&      Module  sion_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE sion_chk INPUT.
*--For create mode
  IF sy-tcode EQ 'ZSNCR1'.
    SELECT SINGLE zsion
             FROM zsionh
             INTO v_zsion
            WHERE bukrs EQ wa_sion-bukrs
            AND   zsion EQ wa_sion-zsion.

    IF sy-subrc IS INITIAL.
      MESSAGE e028(zemsmsg) WITH wa_sion-zsion.
    ENDIF.
  ENDIF.

ENDMODULE.                 " sion_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  item_chek  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE item_chek INPUT.
  DESCRIBE TABLE i_sioni LINES v_tablines2.
  IF v_tablines2 < tabc-current_line.
    IF NOT i_sioni[] IS INITIAL.
      READ TABLE i_sioni INTO wa_sioni WITH KEY
                                  zitem = wa_sioni-zitem.
      IF sy-subrc IS INITIAL.
        MESSAGE e029(zemsmsg) WITH wa_sioni-zitem.
      ENDIF.
    ENDIF.
  ELSE.
    READ TABLE i_sioni INTO  wa_sionitemp
                         INDEX tabc-current_line.

    IF wa_sioni-zitem NE wa_sionitemp-zitem.

      READ TABLE i_sioni INTO wa_sioni WITH KEY
                                zitem = wa_sioni-zitem.
      IF sy-subrc IS INITIAL.
        MESSAGE e029(zemsmsg) WITH wa_sioni-zitem.
      ENDIF.
    ENDIF.
  ENDIF.

ENDMODULE.                 " item_chek  INPUT
*&---------------------------------------------------------------------*
*&      Module  matnr_chek  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE matgrp_chek INPUT.
  SELECT SINGLE matgrp
           FROM zmgrp
           INTO v_matgrpi
          WHERE  bukrs EQ wa_sion-bukrs
          AND    matgrp EQ wa_sioni-matgrp.

  IF NOT sy-subrc IS INITIAL.
    MESSAGE e032(zems) WITH wa_sioni-matgrp.
  ENDIF.
  IF v_tablines2 < tabc-current_line.
    IF NOT i_sioni[] IS INITIAL.
      READ TABLE i_sioni INTO wa_sioni WITH KEY
                                  matgrp = wa_sioni-matgrp.
      IF sy-subrc IS INITIAL.
        MESSAGE e033(zems) WITH wa_sioni-matgrp.
      ENDIF.
    ENDIF.
  ELSE.
    READ TABLE i_sioni INTO  wa_sionitemp
                         INDEX tabc-current_line.

    IF wa_sioni-matgrp NE wa_sionitemp-matgrp.

      READ TABLE i_sioni INTO wa_sioni WITH KEY
                                matgrp = wa_sioni-matgrp.
      IF sy-subrc IS INITIAL.
        MESSAGE e033(zems) WITH wa_sioni-matgrp.
      ENDIF.
    ENDIF.
  ENDIF.

ENDMODULE.                 " matnr_chek  INPUT
*&---------------------------------------------------------------------*
*&      Module  MATGRPH_CHK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE matgrph_chk INPUT.
  IF NOT wa_sion-matgrp IS INITIAL.
    SELECT SINGLE matgrp
             INTO v_matgrph
             FROM zmgrp
            WHERE bukrs EQ wa_sion-bukrs
            AND   matgrp EQ wa_sion-matgrp.

    IF NOT sy-subrc IS INITIAL.
      MESSAGE e036(zems) WITH
'This Material Group is not Allowed for this Company Code'.
    ELSE.
      CLEAR v_matgrph.
      SELECT SINGLE matgrp
               FROM zsionh
               INTO v_matgrph
              WHERE bukrs EQ wa_sion-bukrs
              AND   matgrp EQ wa_sion-matgrp.
      IF sy-subrc IS INITIAL.
        MESSAGE e037(zems) WITH
        'Sion Already Exists With Material Group'
        wa_sion-matgrp.
      ENDIF.
    ENDIF.
  ENDIF.
ENDMODULE.                 " MATGRPH_CHK  INPUT
*&---------------------------------------------------------------------*
*&      Module  bukrs_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE bukrs_chk INPUT.
    SELECT SINGLE bukrs
             FROM zsionh
             INTO v_bukrs
            WHERE bukrs EQ wa_sion-bukrs.

    IF sy-subrc IS not INITIAL.
      MESSAGE e028(zemsmsg) WITH wa_sion-bukrs.
    ENDIF.

ENDMODULE.                 " bukrs_chk  INPUT
