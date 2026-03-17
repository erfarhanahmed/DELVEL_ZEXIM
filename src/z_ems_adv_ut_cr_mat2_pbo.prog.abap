*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT2_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3000  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3000 OUTPUT.
  SET PF-STATUS 'Z_EMS_ADV_UT_CR_MAT1'.
  SET TITLEBAR 'Z_EMS_ADV_UT_CR_MAT1'.
  LOOP AT SCREEN.
    IF v_flag = c_1.
      IF screen-name = 'ZADVMUTH-VBELN'.
        screen-input = c_zero.
        MODIFY SCREEN.
      ENDIF.      "IF SCREEN-NAME = 'ZADVMUTH-VBELN'
      IF screen-name = 'ZADVMUTH-STCEG' AND
         zadvmuth-stceg IS INITIAL.
        screen-active = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.      "IF V_FLAG = C_1

*--if the licence type is other than ADVL than attach licence
*--tab is hidden

    IF zadvmuth-zlity NE 'ADVL'.
      IF zadvmuth-zlity NE 'AAVL'.
        IF zadvmuth-zlity NE 'DFIA'.
          IF screen-name = 'ZTABSTRIP_TAB6'.
            screen-invisible = c_one.
            MODIFY SCREEN.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.
    IF zadvmuth-zlity NE 'DBK'.
      IF zadvmuth-zlity NE 'RODT'.       " +BOC Added BY Rajesh_Rathod 13.09.2023
        IF screen-name = 'ZTABSTRIP_TAB7'.
          screen-invisible = c_one.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.
    ENDIF.


  ENDLOOP.




ENDMODULE.                 " STATUS_3000  OUTPUT

*&SPWIZARD: OUTPUT MODULE FOR TS 'ZTABSTRIP'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: SETS ACTIVE TAB
MODULE ztabstrip_active_tab_set OUTPUT.
  ztabstrip-activetab = g_ztabstrip-pressed_tab.
  CASE g_ztabstrip-pressed_tab.
    WHEN c_ztabstrip-tab1.
      g_ztabstrip-subscreen = '3001'.
    WHEN c_ztabstrip-tab2.
      g_ztabstrip-subscreen = '3002'.
    WHEN c_ztabstrip-tab3.
      g_ztabstrip-subscreen = '3003'.
    WHEN c_ztabstrip-tab4.
      g_ztabstrip-subscreen = '3004'.
    WHEN c_ztabstrip-tab5.
      g_ztabstrip-subscreen = '3005'.
    WHEN c_ztabstrip-tab6.
      g_ztabstrip-subscreen = '3006'.
    WHEN c_ztabstrip-tab7.
      g_ztabstrip-subscreen = '3011'.
    WHEN c_ztabstrip-tab8.
      g_ztabstrip-subscreen = '3007'.

    WHEN OTHERS.
*&SPWIZARD:      DO NOTHING
  ENDCASE.
**  To Read the Standard Text entered earlier
  IF no_zsafi IS NOT INITIAL.

    IF i_mytable[] IS INITIAL.

      PERFORM read_text.

      REFRESH i_mytable.
      REFRESH i_lines.
      CLEAR wa_lines.
      CLEAR wa_mytable.

      wa_thead-tdid       = 'ST'.
      wa_thead-tdspras    = 'E'.
      wa_thead-tdobject   = 'TEXT'.
      wa_thead-tdname     = gl_temp_vbeln.

*--to check whether the standard text is present
*-- r not
      SELECT SINGLE tdname
               FROM stxh
               INTO v_tdname
              WHERE tdname EQ gl_temp_vbeln
                AND tdobject EQ 'TEXT'
                AND tdid EQ 'ST'
                AND tdspras EQ 'EN'.

*--reading the long text entered in the editor
      DATA v_line_length TYPE i.
      IF sy-subrc IS INITIAL.
        CALL FUNCTION 'READ_TEXT'
          EXPORTING
            client   = sy-mandt
            id       = wa_thead-tdid
            language = wa_thead-tdspras
            name     = wa_thead-tdname
            object   = wa_thead-tdobject
          TABLES
            lines    = i_lines.
      ENDIF.

*          DELETE i_lines WHERE tdline = '#'.
      LOOP AT i_lines INTO wa_lines.
        wa_mytable = wa_lines-tdline.
*           to truncate last character(#) which was added when save
        v_line_length = strlen( wa_mytable ).
*            v_line_length = v_line_length - 1.
        IF v_line_length > 0.
          wa_mytable = wa_mytable+0(v_line_length).
        ENDIF.
        CLEAR v_line_length.
*           end of truncation
        APPEND wa_mytable TO i_mytable.
      ENDLOOP.


      REFRESH i_mytable1.
      REFRESH i_lines1.
      CLEAR wa_lines1.
      CLEAR wa_mytable1.
      CLEAR v_markno.
      CLEAR v_line_length.

      CONCATENATE gl_temp_vbeln 'S' INTO v_markno.
      wa_thead-tdid       = 'ST'.
      wa_thead-tdspras    = 'E'.
      wa_thead-tdobject   = 'TEXT'.
      wa_thead-tdname     = v_markno.

*--to check whether the standard text is present
*-- r not
      SELECT SINGLE tdname
               FROM stxh
               INTO v_tdname
              WHERE tdname EQ v_markno
                AND tdobject EQ 'TEXT'
                AND tdid EQ 'ST'
                AND tdspras EQ 'EN'.

*--reading the long text entered in the editor
*          data v_line_length type i.
      IF sy-subrc IS INITIAL.
        CALL FUNCTION 'READ_TEXT'
          EXPORTING
            client   = sy-mandt
            id       = wa_thead-tdid
            language = wa_thead-tdspras
            name     = wa_thead-tdname
            object   = wa_thead-tdobject
          TABLES
            lines    = i_lines1.
      ENDIF.

      DELETE i_lines1 WHERE tdline = '#'.
      LOOP AT i_lines1 INTO wa_lines1.
        wa_mytable1 = wa_lines1-tdline.
*           to truncate last character(#) which was added when save
        v_line_length = strlen( wa_mytable1 ).
        v_line_length = v_line_length - 1.
        IF v_line_length > 0.
          wa_mytable1 = wa_mytable1+0(v_line_length).
        ENDIF.
        CLEAR v_line_length.
*           end of truncation
        APPEND wa_mytable1 TO i_mytable1.
      ENDLOOP.

      REFRESH i_mytable2.
      REFRESH i_lines2.
      CLEAR wa_lines2.
      CLEAR wa_mytable2.
      CLEAR v_nokind.
      CLEAR v_line_length.

      CONCATENATE gl_temp_vbeln 'N' INTO v_nokind.
      wa_thead-tdid       = 'ST'.
      wa_thead-tdspras    = 'E'.
      wa_thead-tdobject   = 'TEXT'.
      wa_thead-tdname     = v_nokind.

*--to check whether the standard text is present
*-- r not
      SELECT SINGLE tdname
               FROM stxh
               INTO v_tdname
              WHERE tdname EQ v_nokind
                AND tdobject EQ 'TEXT'
                AND tdid EQ 'ST'
                AND tdspras EQ 'EN'.

*--reading the long text entered in the editor
*          data v_line_length type i.
      IF sy-subrc IS INITIAL.
        CALL FUNCTION 'READ_TEXT'
          EXPORTING
            client   = sy-mandt
            id       = wa_thead-tdid
            language = wa_thead-tdspras
            name     = wa_thead-tdname
            object   = wa_thead-tdobject
          TABLES
            lines    = i_lines2.
      ENDIF.

      DELETE i_lines2 WHERE tdline = '#'.
      LOOP AT i_lines2 INTO wa_lines2.
        wa_mytable2 = wa_lines2-tdline.
*           to truncate last character(#) which was added when save
        v_line_length = strlen( wa_mytable2 ).
        v_line_length = v_line_length - 1.
        IF v_line_length > 0.
          wa_mytable2 = wa_mytable2+0(v_line_length).
        ENDIF.
        CLEAR v_line_length.
*           end of truncation
        APPEND wa_mytable2 TO i_mytable2.
      ENDLOOP.

    ENDIF.
*      ENDIF.

  ENDIF.


ENDMODULE.                    "ZTABSTRIP_ACTIVE_TAB_SET OUTPUT

FORM read_text .

  IF i_uptable[] IS INITIAL.

    REFRESH i_uptable.
    REFRESH i_uplines.
    CLEAR wa_lines.
    CLEAR wa_mytable.
    BREAK obtdev1.
    wa_thead-tdid       = 'ST'.
    wa_thead-tdspras    = 'E'.
    wa_thead-tdobject   = 'TEXT'.
    CONCATENATE gl_temp_vbeln 'U' INTO wa_thead-tdname.

*--to check whether the standard text is present
*-- r not
    SELECT SINGLE tdname
             FROM stxh
             INTO v_tdname
            WHERE tdname EQ wa_thead-tdname
              AND tdobject EQ 'TEXT'
              AND tdid EQ 'ST'
              AND tdspras EQ 'EN'.

*--reading the long text entered in the editor
    DATA v_line_length TYPE i.
    IF sy-subrc IS INITIAL.
      CALL FUNCTION 'READ_TEXT'
        EXPORTING
          client   = sy-mandt
          id       = wa_thead-tdid
          language = wa_thead-tdspras
          name     = wa_thead-tdname
          object   = wa_thead-tdobject
        TABLES
          lines    = i_uplines.
    ENDIF.

*  DELETE i_uplines WHERE tdline = '#'.
    LOOP AT i_uplines INTO wa_lines.
      wa_mytable = wa_lines-tdline.
*           to truncate last character(#) which was added when save
      v_line_length = strlen( wa_mytable ).
*    v_line_length = v_line_length - 1.
      IF v_line_length > 0.
        wa_mytable = wa_mytable+0(v_line_length).
      ENDIF.
      CLEAR v_line_length.
*           end of truncation
      APPEND wa_mytable TO i_uptable.
    ENDLOOP.

  ENDIF.

  IF i_ditable[] IS INITIAL.

    REFRESH i_ditable.
    REFRESH i_dilines.
    CLEAR wa_lines.
    CLEAR wa_ditable.
    wa_thead-tdid       = 'ST'.
    wa_thead-tdspras    = 'E'.
    wa_thead-tdobject   = 'TEXT'.
    CONCATENATE gl_temp_vbeln 'D' INTO wa_thead-tdname.

*--to check whether the standard text is present
*-- r not
    SELECT SINGLE tdname
             FROM stxh
             INTO v_tdname
            WHERE tdname EQ wa_thead-tdname
              AND tdobject EQ 'TEXT'
              AND tdid EQ 'ST'
              AND tdspras EQ 'EN'.

*--reading the long text entered in the editor
    CLEAR v_line_length .
    IF sy-subrc IS INITIAL.
      CALL FUNCTION 'READ_TEXT'
        EXPORTING
          client   = sy-mandt
          id       = wa_thead-tdid
          language = wa_thead-tdspras
          name     = wa_thead-tdname
          object   = wa_thead-tdobject
        TABLES
          lines    = i_dilines.
    ENDIF.

*  DELETE i_uplines WHERE tdline = '#'.
    LOOP AT i_dilines INTO wa_lines.
      wa_ditable = wa_lines-tdline.
*           to truncate last character(#) which was added when save
      v_line_length = strlen( wa_ditable ).
*    v_line_length = v_line_length - 1.
      IF v_line_length > 0.
        wa_ditable = wa_ditable+0(v_line_length).
      ENDIF.
      CLEAR v_line_length.
*           end of truncation
      APPEND wa_ditable TO i_ditable.
    ENDLOOP.

  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*&      Module  set_cursor  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE set_cursor OUTPUT.
*SOC BY SS ON DATED 26-03-21
  TYPES:BEGIN OF ts_belnr_dbkr,
          belnr TYPE bseg-belnr,
        END OF ts_belnr_dbkr,

        BEGIN OF ts_bschl_dbkr,
          bschl TYPE bseg-bschl,
        END OF ts_bschl_dbkr.

  DATA :it_belnr_dbkr TYPE STANDARD TABLE OF ts_belnr_dbkr,
        it_bschl_dbkr TYPE STANDARD TABLE OF ts_bschl_dbkr,
        v_vbeln_dbkr  TYPE vbrk-vbeln.

  REFRESH: it_belnr_dbkr,it_bschl_dbkr.
  CLEAR:v_vbeln_dbkr.

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = zadvmuth-vbeln
    IMPORTING
      output = v_vbeln_dbkr.

  IF v_vbeln_dbkr IS NOT INITIAL.
    SELECT belnr
      FROM bkpf
      INTO TABLE it_belnr_dbkr
      WHERE xblnr = v_vbeln_dbkr.
    IF sy-subrc = 0.
      SELECT bschl
             FROM bseg
             INTO TABLE it_bschl_dbkr
             FOR ALL ENTRIES IN it_belnr_dbkr
             WHERE belnr = it_belnr_dbkr-belnr
             AND   bschl = '50'
             AND ( hkont = '0024540100' OR
                   hkont = '0024540110' OR
                   hkont = '0024540111' OR
                   hkont = '0024540112' OR
                   hkont = '0024540150' OR            "+ BOC added By Rajesh_Rathod on 26.09.23
                   hkont = '0032010151'  ).           "+ BOC added By Rajesh_Rathod on 26.09.23
      IF sy-subrc NE 0.
        CLEAR:it_bschl_dbkr.
      ENDIF.
    ENDIF.

    LOOP AT SCREEN.
      IF screen-name = 'DBK_RECEIVVED' AND it_bschl_dbkr IS NOT INITIAL.
        screen-input = 0.
      ENDIF.
      MODIFY SCREEN.
    ENDLOOP.
  ENDIF.
*EOC BY SS ON DATED 26-03-21


  IF NOT tc_cursor-field IS INITIAL.
    IF tc_cursor-field = 'MUL' OR
       tc_cursor-field = 'SIN'.
      SET CURSOR FIELD 'ZADVMUTH-ZBEX'.
    ELSE.
      SET CURSOR FIELD tc_cursor-field
                 LINE  tc_cursor-line.
    ENDIF.
  ENDIF.


ENDMODULE.                 " set_cursor  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  STATUS_3007  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3007 OUTPUT.
*  SET PF-STATUS 'xxxxxxxx'.
*  SET TITLEBAR 'xxx'.
  fl_chk = 'X'.
ENDMODULE.                 " STATUS_3007  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  MODIFY_SCREEN  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE modify_screen OUTPUT.
*SOC BY SS ON DATED 26-03-21
  TYPES:BEGIN OF ts_belnr_ptac,
          belnr TYPE bseg-belnr,
        END OF ts_belnr_ptac,

        BEGIN OF ts_bschl_ptac,
          bschl TYPE bseg-bschl,
        END OF ts_bschl_ptac.

  DATA :it_belnr_ptac TYPE STANDARD TABLE OF ts_belnr_ptac,
        it_bschl_ptac TYPE STANDARD TABLE OF ts_bschl_ptac,
        v_vbeln_ptac  TYPE vbrk-vbeln.

  DATA lv_edbka(25) TYPE c.    "+BOC added by Rajesh_Rathod 13/09/2023
  DATA lv_scra1(25) TYPE c.    "+BOC added by Rajesh_Rathod 13/09/2023
  DATA lv_scra2(25) TYPE c.    "+BOC added by Rajesh_Rathod 13/09/2023
  DATA lv_scra3(25) TYPE c.    "+BOC added by Rajesh_Rathod 13/09/2023
  DATA lv_bdbk1(25) TYPE c.    "+BOC added by Rajesh_Rathod 13/09/2023
  DATA lv_bdbk2(25) TYPE c.    "+BOC added by Rajesh_Rathod 13/09/2023
  DATA lv_bdbk3(25) TYPE c.    "+BOC added by Rajesh_Rathod 13/09/2023
  DATA lv_dbksb(25) TYPE c.    "+BOC added by Rajesh_Rathod 13/09/2023

  REFRESH: it_belnr_ptac,it_bschl_ptac.
  CLEAR:v_vbeln_ptac.

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = zadvmuth-vbeln
    IMPORTING
      output = v_vbeln_ptac.

  IF v_vbeln_ptac IS NOT INITIAL.
    SELECT belnr
      FROM bkpf
      INTO TABLE it_belnr_ptac
      WHERE xblnr = v_vbeln_ptac.
    IF sy-subrc = 0.
      SELECT bschl
             FROM bseg
             INTO TABLE it_bschl_ptac
             FOR ALL ENTRIES IN it_belnr_ptac
             WHERE belnr = it_belnr_ptac-belnr
             AND   bschl = '40'
             AND ( hkont = '0024540100' OR
                   hkont = '0024540110' OR
                   hkont = '0024540111' OR
                   hkont = '0024540112' OR
                   hkont = '0024540150' OR            "+ BOC added By Rajesh_Rathod on 26.09.23
                   hkont = '0032010151'  ).           "+ BOC added By Rajesh_Rathod on 26.09.23).

      IF sy-subrc NE 0.
        REFRESH :it_bschl_ptac.
      ENDIF.
    ENDIF.

    LOOP AT SCREEN.
      IF screen-name = 'POST_TO_ACCOUNTING' AND it_bschl_ptac IS NOT INITIAL.
        screen-input = 0.
      ENDIF.
      MODIFY SCREEN.

      "+BOC added by Rajesh_Rathod 13/09/2023

      IF zadvmuth-zlity = 'DBK'.
        lv_EDBKA = 'Eligible DBK Amount'.
        lv_scra1 = 'DKB.Scroll Amount 1'.
        lv_scra2 = 'DKB.Scroll_Amount_2'.
        lv_scra3 = 'DKB.Scroll_Amount_3'.
        lv_bdbk1 = 'Balance DBK Amount 1'.
        lv_bdbk2 = 'Balance DBK Amount 2'.
        lv_bdbk3 = 'Balance DBK Amount 3'.
        lv_dbksb = 'DBK_Amount_Asper_SB'.

      ELSEIF zadvmuth-zlity = 'RODT'.
        lv_EDBKA = 'Eligible RODTEP Amount'.
        lv_scra1 = 'RODTEP.Scroll Amount 1'.
        lv_scra2 = 'RODTEP.Scroll_Amount_2'.
        lv_scra3 = 'RODTEP.Scroll_Amount_3'.
        lv_bdbk1 = 'Balance RODTEP Amount 1'.
        lv_bdbk2 = 'Balance RODTEP Amount 2'.
        lv_bdbk3 = 'Balance RODTEP Amount 3'.
        lv_dbksb = 'RODTEP_Amount_Asper_SB'.
      ENDIF.


      "+EOC added by Rajesh_Rathod 13/09/2023

    ENDLOOP.
  ENDIF.
*EOC BY SS ON DATED 26-03-21
ENDMODULE.                 " MODIFY_SCREEN  OUTPUT
