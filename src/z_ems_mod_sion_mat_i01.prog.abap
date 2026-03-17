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
    WHEN 'SAVE'.
*--for create mode--------------------*
      IF sy-tcode EQ 'ZSNCR1'.
        IF NOT i_sioni[] IS INITIAL.
          MOVE wa_sion-zsion TO wa_sioni-zsion.
          INSERT zsionh FROM wa_sion.
*          INSERT zsioni FROM TABLE i_sioni.
          MODIFY zsioni FROM TABLE i_sioni.
          IF sy-subrc IS INITIAL.
            CLEAR: wa_sion,
                   wa_sioni.
            REFRESH i_sioni.

          ENDIF.
        ELSE.
          MESSAGE e036(zems) WITH 'Enter Input Materials'.
        ENDIF.
      ENDIF.
*----end of create mode-----------------*
      break pmg-abap02.
*---for change mode---------------------*
      IF sy-tcode EQ 'ZSNCH1'.
        IF v_del_flag = 1.
          v_del_flag = 0.
          DELETE zsioni FROM TABLE i_siondel.

*--For Deleting entries from zadvmi(Application Item) table
*--Added On 21/01/2011
*          CLEAR : lv_zapno,wa_zadvmi.
*          SELECT SINGLE zapno
*          FROM zadvmh INTO lv_zapno
*          WHERE bukrs EQ wa_sion-bukrs
*            AND zsion EQ wa_sion-zsion.
*          IF sy-subrc IS INITIAL.
*            LOOP AT i_siondel INTO wa_siondel.
*              SELECT SINGLE *
*              FROM zadvmi INTO wa_zadvmi
*              WHERE bukrs EQ wa_siondel-bukrs
*                AND zapno EQ lv_zapno
*                AND matnr EQ wa_siondel-matnr.
*              IF sy-subrc IS INITIAL.
*                DELETE zadvmi FROM wa_zadvmi.
*              ENDIF.
*              CLEAR : wa_siondel,wa_zadvmi.
*            ENDLOOP.
*          ENDIF.
*--Ended

        ENDIF.
        IF NOT i_sioni[] IS INITIAL.
          UPDATE zsionh FROM wa_sion.
          MODIFY zsioni FROM TABLE i_sioni.

*--For Adding entries to zadvmi(Application Item) table
*--Added On 21/01/2011
*          CLEAR : lv_zapno,wa_zadvmi.
*          SELECT SINGLE *
*          FROM zadvmh INTO wa_zadvmh
*          WHERE bukrs EQ wa_sion-bukrs
*            AND zsion EQ wa_sion-zsion.
*          IF sy-subrc IS INITIAL.
*            LOOP AT i_sioni INTO wa_sioni.
*              SELECT SINGLE *
*              FROM zadvmi INTO wa_zadvmi
*              WHERE bukrs EQ wa_sioni-bukrs
*                AND zapno EQ wa_zadvmh-zapno
*                AND matnr EQ wa_sioni-matnr.
*              IF sy-subrc IS NOT INITIAL.
*                MOVE-CORRESPONDING wa_sioni TO wa_zadvmi.
*                MOVE : wa_zadvmh-zapno TO wa_zadvmi-zapno,
*                       wa_zadvmh-zflno TO wa_zadvmi-zflno.
*                MODIFY zadvmi FROM wa_zadvmi.
*              ENDIF.
*              CLEAR : wa_sioni,wa_zadvmi.
*            ENDLOOP.
*          ENDIF.
*--Ended
          IF sy-subrc IS INITIAL.
            MESSAGE i014(zemsmsg).
            CLEAR : wa_sion,
                    wa_sioni,
                    i_sioni[],
                    v_flag.
          ENDIF.
        ELSE.
          MESSAGE e039(zemsmsg).
        ENDIF.
        CALL FUNCTION 'DEQUEUE_EZSIONM'
          EXPORTING
            mode_zsionh = 'E'
            mandt       = sy-mandt
            zsion       = wa_sion-zsion.
      ENDIF.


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

*--for create mode---------------*
      IF sy-tcode EQ 'ZSNCR1'.
*        SELECT SINGLE zdesc
*                 INTO wa_sion-maktx
*                 FROM zmgrp
*                WHERE matgrp EQ wa_sion-matgrp.
      ENDIF.
*---end of create mode

*--for change mode---------------------*
      IF sy-tcode EQ 'ZSNCH1'.
        IF v_flag = 0.
          v_flag = 1.
          SELECT SINGLE *
                   FROM zsionh
                   INTO CORRESPONDING FIELDS OF wa_sion
                  WHERE zsion EQ wa_sion-zsion.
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
             WHERE zsion EQ wa_sion-zsion AND
                   bukrs EQ wa_sion-bukrs.

            LOOP AT i_sioni INTO wa_sioni.
              SELECT SINGLE matgrp
                     INTO wa_sioni-matgrp
                     FROM zmmast
                    WHERE bukrs = wa_sioni-bukrs
                      AND matnr EQ wa_sioni-matnr.
              IF sy-subrc IS INITIAL.
                MODIFY i_sioni FROM wa_sioni TRANSPORTING matgrp.
              ENDIF.
            ENDLOOP.

          ENDIF.
        ENDIF.
      ENDIF.

*--end of create mode--------------------*
    WHEN 'DEL'.

*---For create mode----------------------*
      IF sy-tcode EQ 'ZSNCR1'.
        LOOP AT i_sioni WHERE sel EQ 'X'.
          DELETE i_sioni.
        ENDLOOP.
      ENDIF.
*--end of create mode--------------------*

*--for change mode-----------------------*
      IF sy-tcode EQ 'ZSNCH1'.
        v_del_flag = 1.
        LOOP AT i_sioni WHERE sel EQ 'X'.
          MOVE-CORRESPONDING i_sioni TO wa_siondel.
          APPEND wa_siondel TO i_siondel.
          CLEAR wa_siondel.
          DELETE i_sioni.
        ENDLOOP.
      ENDIF.
*--end of change mode--------------------*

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
*  SELECT SINGLE zdesc
*           INTO wa_sioni-maktx
*           FROM zmgrp
*          WHERE matgrp EQ wa_sioni-matgrp.

  DESCRIBE TABLE i_sioni LINES v_tablines1.
  IF v_tablines1 < tabc-current_line.
    wa_sioni-zitem = tabc-current_line * 10.
    MOVE wa_sion-zsion TO wa_sioni-zsion.
    MOVE wa_sion-bukrs TO wa_sioni-bukrs.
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
            WHERE zsion EQ wa_sion-zsion.

    IF sy-subrc IS INITIAL.
*      MESSAGE e028(zemsmsg) WITH wa_sion-zsion.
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
          WHERE bukrs = wa_sion-bukrs
            AND matgrp EQ wa_sioni-matgrp.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e036(zems) WITH
    'Mat.Group not Allowed for this Company Code'.
*    MESSAGE e032(zems) WITH wa_sioni-matgrp.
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
  IF wa_sion-matgrp IS NOT INITIAL.
    SELECT SINGLE *
             INTO zmgrp
             FROM zmgrp
            WHERE bukrs = wa_sion-bukrs
              AND matgrp EQ wa_sion-matgrp.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e036(zems) WITH
      'Material Group not maintained for this Company Code'.
    ELSE.
      wa_sioni-maktx = zmgrp-zdesc.
    ENDIF.
  ENDIF.
ENDMODULE.                 " matnr_chek  INPUT
*&---------------------------------------------------------------------*
*&      Module  MATGRPH_CHK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE matgrph_chk INPUT.
*  IF NOT wa_sion-matgrp IS INITIAL.
*    SELECT SINGLE matgrp
*             INTO v_matgrph
*             FROM zmgrp
*            WHERE bukrs = wa_sion-bukrs
*              AND matgrp EQ wa_sion-matgrp.
*    IF NOT sy-subrc IS INITIAL.
*      MESSAGE e036(zems) WITH
*      'Mat.Group not Allowed for this Company Code'.
*    ELSE.
*      CLEAR v_matgrph.
*      SELECT SINGLE matgrp
*               FROM zsionh
*               INTO v_matgrph
*              WHERE matgrp EQ wa_sion-matgrp.
*      IF sy-subrc IS INITIAL.
*        MESSAGE e037(zems) WITH
*        'Sion Already Exists With Material Group'
*        wa_sion-matgrp.
*      ENDIF.
*    ENDIF.
*  ENDIF.
  IF wa_sion-matgrp IS NOT INITIAL.
    SELECT SINGLE *
             INTO zmgrp
             FROM zmgrp
            WHERE bukrs = wa_sion-bukrs
              AND matgrp EQ wa_sion-matgrp.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e036(zems) WITH
      'Material Group not maintained for this Company Code'.
    ELSE.
      wa_sion-maktx = zmgrp-zdesc.
      wa_sioni-maktx = zmgrp-zdesc.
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
           FROM t001
           INTO v_bukrs
          WHERE bukrs = wa_sion-bukrs.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e036(zems) WITH 'Not a Valid Company Code'.
  ENDIF.
ENDMODULE.                 " bukrs_chk  INPUT

*{   INSERT         APDK901097                                        1
*&---------------------------------------------------------------------*
*&      Module  CHECK_MATNR  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_matnr INPUT.
  TABLES : zsionh.
  IF sy-tcode = 'ZSNCR1'.
    IF NOT wa_sion-matnr IS INITIAL.
      SELECT SINGLE * FROM zsionh
        INTO zsionh
        WHERE bukrs = wa_sion-bukrs
        AND   zsion  = wa_sion-zsion
        AND   matnr = wa_sion-matnr.
      IF sy-subrc = 0.
        MESSAGE 'Sion Number is already created for this Material' TYPE 'E'.
      ENDIF.
    ENDIF.
    CALL FUNCTION 'CONVERSION_EXIT_MATN1_INPUT'
      EXPORTING
        input        = wa_sion-matnr
      IMPORTING
        output       = wa_sion-matnr
      EXCEPTIONS
        length_error = 1
        OTHERS       = 2.

    SELECT SINGLE *
             INTO zmmast
             FROM zmmast
            WHERE bukrs = wa_sion-bukrs
              AND matnr EQ wa_sion-matnr.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e036(zems) WITH
      'Material not maintained for this Company Code'.
    ELSE.
      wa_sion-matgrp = zmmast-matgrp.
      wa_sioni-matgrp = zmmast-matgrp.
      wa_sion-maktx = zmmast-maktx.
      wa_sioni-maktx = zmmast-maktx.
*      CLEAR v_matgrph.
*      SELECT SINGLE matgrp
*               FROM zsionh
*               INTO v_matgrph
*              WHERE matgrp EQ wa_sion-matgrp.
*      IF sy-subrc IS INITIAL.
*        MESSAGE e037(zems) WITH
*        'Sion Already Exists With Material Group'
*        wa_sion-matgrp.
*      ENDIF.
    ENDIF.
  ENDIF.
ENDMODULE.                 " CHECK_MATNR  INPUT

*}   INSERT
*&---------------------------------------------------------------------*
*&      Module  CHECK_MATNR1  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_matnr1 INPUT.
  IF NOT wa_sioni-matnr IS INITIAL.
    CALL FUNCTION 'CONVERSION_EXIT_MATN1_INPUT'
      EXPORTING
        input        = wa_sioni-matnr
      IMPORTING
        output       = wa_sioni-matnr
      EXCEPTIONS
        length_error = 1
        OTHERS       = 2.

    SELECT SINGLE *
             INTO zmmast
             FROM zmmast
            WHERE bukrs = wa_sion-bukrs
              AND matnr EQ wa_sioni-matnr.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e036(zems) WITH
      'Material not maintained for this Company Code'.
    ELSE.
      wa_sioni-maktx  = zmmast-maktx.
      wa_sioni-matgrp = zmmast-matgrp.
    ENDIF.
  ENDIF.
ENDMODULE.                 " CHECK_MATNR1  INPUT
