*&---------------------------------------------------------------------*
*& Report  Z_SD_R_EPCG_AVAILBAL
*&
*&---------------------------------------------------------------------*
REPORT  z_sd_r_epcg_availbal.
*---Declaration of Tables

TYPE-POOLS:
   slis.
TABLES :
  zepcgh,
  mkpf.
*---Declaration of Types
TYPES:
  BEGIN OF t_final,
      srno   TYPE znum6,
      vbeln  TYPE vbeln,
      fkdat  TYPE fkdat,
      exnum  TYPE exnum,
      exdat  TYPE exdat,
      zareno TYPE zareno,
      kwert  TYPE kwert,
      balval TYPE kwert,
  END OF t_final,

  BEGIN OF t_help,
      zalno  TYPE zalno,
      zlsdt  TYPE zlsdt,
  END OF t_help,

  BEGIN OF t_j1iexchdr,
      exnum  TYPE exnum,
      exdat  TYPE exdat,
      rdoc   TYPE char10,
   END OF t_j1iexchdr,

  BEGIN OF t_konv,
      knumv  TYPE knumv,
      kwert  TYPE kwert,
  END OF t_konv,

  BEGIN OF t_zepcgh,
      vbeln  TYPE vbeln,
      zalno  TYPE zalno,
  END OF t_zepcgh,

  BEGIN OF t_vbrk,
     vbeln   TYPE vbeln,
     posnr   TYPE posnr,
     fkdat   TYPE fkdat,
     zareno  TYPE zareno,
     knumv   TYPE knumv,
     kurrf   TYPE kurrf,
  END OF t_vbrk.

*---Declaration of Internal Tables
DATA: i_help      TYPE TABLE OF t_help             WITH HEADER LINE,
      i_j1iexchdr TYPE TABLE OF t_j1iexchdr        WITH HEADER LINE,
      i_konv      TYPE TABLE OF t_konv             WITH HEADER LINE,
      i_tkonv     TYPE TABLE OF t_konv             WITH HEADER LINE,
      i_final     TYPE TABLE OF t_final            WITH HEADER LINE,
      i_zepcgh    TYPE TABLE OF t_zepcgh           WITH HEADER LINE,
      i_vbrk      TYPE TABLE OF t_vbrk             WITH HEADER LINE,
      fcat        TYPE TABLE OF slis_fieldcat_alv  WITH HEADER LINE,
      it_events   TYPE slis_t_event ,
      wa_events   LIKE LINE OF it_events,
      wa          TYPE zepcgmain.




*---Selection screen
SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-001.
PARAMETERS :    p_bukrs  TYPE  t001-bukrs DEFAULT 1000 OBLIGATORY,
                p_epcgno TYPE  zepcgmain-zalno  OBLIGATORY,
                p_budat  TYPE mkpf-budat        OBLIGATORY.
SELECTION-SCREEN END OF BLOCK blk.


AT SELECTION-SCREEN ON  VALUE-REQUEST FOR p_epcgno.
  PERFORM epcgno_f4 .

*---Selection-screen Validations
AT SELECTION-SCREEN ON BLOCK blk.
  PERFORM validations.
*---LOAD-OF-PROGRAM.
LOAD-OF-PROGRAM.
  PERFORM get_licence_nos.
*---START-OF-SELECTION
START-OF-SELECTION.
  PERFORM select_data.
  PERFORM process_data.
  PERFORM print_data.
*&---------------------------------------------------------------------*
*&      Form  EPCGNO_F4
*&---------------------------------------------------------------------*
FORM epcgno_f4 .

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield     = 'ZALNO'
      dynpprog     = sy-repid
      dynpnr       = sy-dynnr
      dynprofield  = 'P_EPCGNO'
      window_title = text-010
      value_org    = 'S'
    TABLES
      value_tab    = i_help[].

ENDFORM.                                                    " EPCGNO_F4

*&---------------------------------------------------------------------*
*&      Form  validations
*&---------------------------------------------------------------------*
FORM validations .

  IF p_epcgno IS NOT INITIAL.
    SELECT SINGLE * FROM zepcgh WHERE zalno EQ p_epcgno.
    IF sy-subrc IS NOT INITIAL.
      MESSAGE 'Please Enter A Valid EPCG No , Take F4 Help' TYPE 'E'.
    ELSE.
      SELECT SINGLE * FROM zepcgmain INTO wa WHERE bukrs = p_bukrs
                                             AND   zalno = p_epcgno.
      IF sy-subrc IS NOT INITIAL.
        MESSAGE 'Please  Maintain EPCG Opening Balance in TX ZEPCGMAIN'
TYPE 'E'.
      ENDIF.
    ENDIF.
  ENDIF.

ENDFORM.                    " validations

*&---------------------------------------------------------------------*
*&      Form  GET_LICENCE_NOS
*&---------------------------------------------------------------------*
FORM get_licence_nos .

  SELECT zalno
         zlsdt
    FROM zepcgh
    INTO TABLE i_help
    WHERE zalno <> space.

ENDFORM.                    " GET_LICENCE_NOS

*&---------------------------------------------------------------------*
*&      Form  SELECT_DATA
*&---------------------------------------------------------------------*
FORM select_data .

  SELECT DISTINCT
         a~vbeln
         b~posnr
         a~fkdat
         zareno
         knumv
         kurrf
         FROM vbrk AS a INNER JOIN vbrp AS b
         ON a~vbeln EQ b~vbeln
         INNER JOIN zadvmuth AS c
         ON a~vbeln EQ c~vbeln
         INNER JOIN zepcgat AS d
         ON b~vbeln EQ d~vbeln
         INTO TABLE i_vbrk
         WHERE fbuda   GE wa-pdate
         AND   fbuda   LE p_budat
         AND   a~bukrs EQ p_bukrs
         AND   sfakn   EQ space
         AND   c~zalno   EQ p_epcgno.

  SORT i_vbrk BY vbeln.


  IF NOT i_vbrk[] IS INITIAL.
    SELECT exnum
           exdat
           rdoc
           FROM   j_1iexchdr
           INTO TABLE i_j1iexchdr
           FOR ALL ENTRIES IN i_vbrk
           WHERE bukrs     EQ p_bukrs
           AND   rdoc      EQ i_vbrk-vbeln.

    IF sy-subrc IS INITIAL.
      SELECT knumv
             kwert
             FROM konv INTO TABLE i_konv
             FOR ALL ENTRIES IN i_vbrk
             WHERE knumv EQ i_vbrk-knumv
             AND   kposn EQ i_vbrk-posnr
             AND   kschl EQ 'ZEXV'.

      LOOP AT i_konv.
        MOVE :i_konv-knumv TO i_tkonv-knumv,
              i_konv-kwert TO i_tkonv-kwert.

        COLLECT i_tkonv.
        CLEAR :
           i_konv,
           i_tkonv.
      ENDLOOP.
    ENDIF.
  ENDIF.

ENDFORM.                    " SELECT_DATA

*&---------------------------------------------------------------------*
*&      Form  process_data
*&---------------------------------------------------------------------*
FORM process_data .
  DATA : v_temp TYPE dmbtr.

  i_final-balval = wa-dmbtr.
  i_final-vbeln  = 'OP BALANCE'.

  APPEND i_final.
  CLEAR  i_final.

  MOVE wa-dmbtr  TO v_temp.

  DELETE ADJACENT DUPLICATES FROM i_vbrk COMPARING vbeln.

  LOOP AT i_vbrk.

    MOVE  sy-tabix TO i_final-srno.

    MOVE-CORRESPONDING i_vbrk TO i_final.

    READ TABLE i_j1iexchdr WITH KEY rdoc = i_vbrk-vbeln.

    IF sy-subrc IS INITIAL.
      MOVE-CORRESPONDING i_j1iexchdr TO i_final.
    ENDIF.

    READ TABLE i_tkonv WITH KEY knumv = i_vbrk-knumv.

    IF sy-subrc IS INITIAL.
      i_final-kwert = i_tkonv-kwert * i_vbrk-kurrf.
    ENDIF.

    i_final-balval = v_temp - i_final-kwert.
    v_temp         = v_temp - i_final-kwert.

    APPEND i_final.

    CLEAR :
      i_vbrk,
      i_tkonv,
      i_j1iexchdr,
      i_final.
  ENDLOOP.
ENDFORM.                    " process_data
*&---------------------------------------------------------------------*
*&      Form  print_data
*&---------------------------------------------------------------------*
FORM print_data .
  CLEAR fcat.
  fcat-col_pos    = 1.
  fcat-seltext_s  = text-002.
  fcat-fieldname  = 'SRNO'.
  fcat-outputlen  = 20.
  APPEND fcat.


  CLEAR fcat.
  fcat-col_pos    = 1.
  fcat-seltext_s  = text-003.
  fcat-fieldname  = 'VBELN'.
  fcat-outputlen  = 40.
  APPEND fcat.

  CLEAR fcat.
  fcat-col_pos    = 2.
  fcat-seltext_s  = text-004.
  fcat-fieldname  = 'FKDAT'.
  fcat-outputlen  = 20.
  APPEND fcat.

  CLEAR fcat.
  fcat-col_pos    = 3.
  fcat-seltext_s  = text-005.
  fcat-fieldname  = 'EXNUM'.
  fcat-outputlen  = 25.
  APPEND fcat.

  CLEAR fcat.
  fcat-col_pos    = 4.
  fcat-seltext_s  = text-006.
  fcat-fieldname  = 'EXDAT'.
  fcat-outputlen  = 30.
  APPEND fcat.

  CLEAR fcat.
  fcat-col_pos    = 4.
  fcat-seltext_s  = text-007.
  fcat-fieldname  = 'ZARENO'.
  fcat-outputlen  = 30.
  APPEND fcat.



  CLEAR fcat.
  fcat-col_pos    = 4.
  fcat-seltext_s  = text-008.
  fcat-fieldname  = 'KWERT'.
  fcat-outputlen  = 30.
  APPEND fcat.



  CLEAR fcat.
  fcat-col_pos    = 4.
  fcat-seltext_s  = text-009.
  fcat-fieldname  = 'BALVAL'.
  fcat-outputlen  = 30.
  APPEND fcat.



  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
    IMPORTING
      et_events = it_events.

  IF sy-subrc <> 0.
  ENDIF.

  READ TABLE it_events INTO wa_events WITH KEY name = 'TOP_OF_PAGE'.
  IF sy-subrc EQ 0.
    wa_events-form = 'TOPOFPAGE'.
    MODIFY it_events FROM wa_events INDEX sy-tabix.
  ENDIF.


  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      i_callback_program = sy-repid
      it_fieldcat        = fcat[]
      it_events          = it_events
      i_default          = 'X'
      i_save             = 'A'
    TABLES
      t_outtab           = i_final[].
ENDFORM.                    "print_data
*&---------------------------------------------------------------------*
*&      Form  topofpage
*&---------------------------------------------------------------------*
FORM topofpage .
  DATA:
    ls_line   TYPE  slis_listheader,
    it_header TYPE  slis_t_listheader,
    v_temp    TYPE  string.


  CONCATENATE  'AVAILABLE EPCG AMOUNT FOR LICENCE NO ' p_epcgno  INTO
v_temp SEPARATED BY space.

  ls_line-typ  = 'A'.
  ls_line-info = v_temp.

  APPEND ls_line TO it_header .

  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      i_logo             = 'ENJOYSAP_LOGO'
      it_list_commentary = it_header[].

ENDFORM.                    "TOPOFPAGE
