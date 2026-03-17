*&---------------------------------------------------------------------*
*& Report  Z_EMS_FILE_DUELIST
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  z_ems_license_duelist.

TYPE-POOLS : slis.

TABLES : zadvmh.

DATA : BEGIN OF it_final OCCURS 0,
         bukrs  LIKE zadvmh-bukrs,
         zlity  LIKE zadvmh-zlity,
         zapno  LIKE zadvmh-zapno,
         zdate  LIKE zadvmh-zdate,
         zflno  LIKE zadvmh-zflno,
         zfldt  LIKE zadvmh-zfldt,
       END OF it_final.

DATA : BEGIN OF it_final2 OCCURS 0,
         bukrs  LIKE zadvmh-bukrs,
         zapno  LIKE zadvmh-zapno,
         zdate  LIKE zadvmh-zdate,
         zflno  LIKE zadvmh-zflno,
         zfldt  LIKE zadvmh-zfldt,
       END OF it_final2.

DATA : BEGIN OF it_final3 OCCURS 0,
         bukrs  LIKE zadvmh-bukrs,
         zapno  LIKE zadvmh-zapno,
         zdate  LIKE zadvmh-zdate,
         zflno  LIKE zadvmh-zflno,
         zfldt  LIKE zadvmh-zfldt,
       END OF it_final3.

DATA : it_zadvmrh  TYPE TABLE OF zadvmrh  WITH HEADER LINE,
       it_zdepbrvh TYPE TABLE OF zdepbrvh WITH HEADER LINE,
       it_zepcgh   TYPE TABLE OF zepcgh   WITH HEADER LINE.

DATA : v_repid TYPE sy-repid,
       v_index TYPE sy-tabix.

*--> Internal table declaration for alv
DATA: fcat TYPE TABLE OF slis_fieldcat_alv WITH NON-UNIQUE DEFAULT KEY
      WITH HEADER LINE ,

      i_fcat TYPE TABLE OF slis_fieldcat_alv WITH NON-UNIQUE DEFAULT
       KEY WITH HEADER LINE ,

      fs_layo TYPE slis_layout_alv,

      i_event TYPE TABLE OF slis_alv_event WITH NON-UNIQUE DEFAULT KEY
      WITH HEADER LINE ,

      fheader TYPE TABLE OF slis_listheader WITH NON-UNIQUE DEFAULT KEY
      WITH HEADER LINE.

DATA : wa_fcat LIKE LINE OF fcat.

START-OF-SELECTION.

  SELECT bukrs
         zlity
         zapno
         zdate
         zflno
         zfldt
    FROM zadvmh
    INTO TABLE it_final.

  SELECT * FROM zadvmrh INTO TABLE it_zadvmrh.

  LOOP AT it_final.
    v_index = sy-tabix.
    READ TABLE it_zadvmrh WITH KEY zflno = it_final-zflno.
    IF sy-subrc IS NOT INITIAL.
      DELETE it_final INDEX v_index.
    ENDIF.
  ENDLOOP.

  SELECT bukrs
         zapno
         zdate
         zflno
         zfldt
    FROM zdepbaph
    INTO TABLE it_final2.

  SELECT * FROM zdepbrvh INTO TABLE it_zdepbrvh.

  LOOP AT it_final2.
    v_index = sy-tabix.
    READ TABLE it_zdepbrvh WITH KEY zflno = it_final2-zflno.
    IF sy-subrc IS NOT INITIAL.
      DELETE it_final2 INDEX v_index.
    ENDIF.
  ENDLOOP.

  SELECT bukrs
         zapno
         zdate
         zflno
         zfldt
    FROM zepcgh
    INTO TABLE it_final3.

  SELECT * FROM zepcgh INTO TABLE it_zepcgh.

  LOOP AT it_final3.
    v_index = sy-tabix.
    READ TABLE it_zepcgh WITH KEY zflno = it_final3-zflno.
    IF sy-subrc IS NOT INITIAL.
      DELETE it_final3 INDEX v_index.
    ENDIF.
  ENDLOOP.

  LOOP AT it_final2.
    MOVE-CORRESPONDING it_final2 TO it_final.
    it_final-zlity = 'DEPB'.
    APPEND it_final.
    CLEAR it_final.
  ENDLOOP.

  LOOP AT it_final2.
    MOVE-CORRESPONDING it_final3 TO it_final.
    it_final-zlity = 'EPCG'.
    APPEND it_final.
    CLEAR it_final.
  ENDLOOP.
  CLEAR fcat[].
  v_repid = sy-repid.
  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
    EXPORTING
      i_program_name         = v_repid
      i_internal_tabname     = 'IT_FINAL'
      i_inclname             = v_repid
    CHANGING
      ct_fieldcat            = fcat[]
    EXCEPTIONS
      inconsistent_interface = 1
      program_error          = 2
      OTHERS                 = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

  READ TABLE fcat INTO wa_fcat WITH KEY fieldname = 'ZAPNO'.
  IF sy-subrc IS INITIAL.
    wa_fcat-col_pos = 1.
    wa_fcat-seltext_s = text-001.      "Material
    wa_fcat-seltext_m = text-001.
    wa_fcat-seltext_l = text-001.
    wa_fcat-outputlen = 14.
    MODIFY fcat FROM wa_fcat INDEX sy-tabix.
    CLEAR wa_fcat.
  ENDIF.

*--> Building Events Table
  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
    EXPORTING
      i_list_type = 0
    IMPORTING
      et_events   = i_event[].

*-->Read table for event for top-of-page
  READ TABLE i_event WITH KEY name = 'TOP_OF_PAGE'.
  IF sy-subrc = 0.
    i_event-form = 'TOP_OF_PAGE'.
    MODIFY i_event INDEX sy-tabix.
    CLEAR i_event.
  ENDIF.

*-->conacatenate with header
  fheader-typ = 'H'.
  fheader-info = 'License Due List'.
  APPEND fheader TO fheader.

  IF fcat[] IS NOT INITIAL.
    CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
     EXPORTING
       i_callback_program                = 'Z_EMS_LICENSE_DUELIST'
       it_fieldcat                       = fcat[]
       i_default                         = 'X'
       i_save                            = 'X'
       it_events                         = i_event[]
      TABLES
       t_outtab                          = it_final
* EXCEPTIONS
*   PROGRAM_ERROR                     = 1
*   OTHERS                            = 2
              .
    IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
  ENDIF.

*-->form for top-of-page.
*&---------------------------------------------------------------------*
*&      Form  top_of_page
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM top_of_page.
  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = fheader[].
ENDFORM.                    "top_of_page
