*&---------------------------------------------------------------------*
*&  Include           Z_SD_M_20030005_PBO_3002                         *
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3002  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3002 OUTPUT.
  MOVE lfa1-lifnr TO wa_zsdtannxinv-lifnr.
  SET PF-STATUS 'SCR3002'.
  SET TITLEBAR '3002'.
  LOOP AT SCREEN .
    IF v_flag = c_1 OR v_flag = c_3.           "1 = change , 2 = display
      IF screen-name    = 'WA_ZSDTANNXINV-VBELN'
         OR screen-name = 'WA_VBRK-FKDAT'
         OR screen-name = 'WA_VBRK-NETWR'
         OR screen-name = 'WA_VBRK-WAERK'
         OR screen-name = 'WA_VBRK-KUNRG'.
        screen-input    = 0.
        screen-output   = 1.
        screen-active   = 1.
      ENDIF.
      MODIFY SCREEN.
    ENDIF.

    IF v_flag = c_2 OR v_flag = c_4.
      screen-input    = 0.
      screen-output   = 1.
      screen-active   = 1.
    ENDIF.
    MODIFY SCREEN.
  ENDLOOP.
  MOVE wa_vbrk-lcnum TO wa_zsdtannxinv-fdnum.

  IF wa_zsdtannxinv-gsptxt IS INITIAL.
    IF wa_vbrk-bukrs = '1000'.
      wa_zsdtannxinv-gsptxt = 'TC:00025/TIP DT:05.11.1992 VALIDITY UP TO:31.03.2006'.
    ELSEIF wa_vbrk-bukrs = '2000'.
      wa_zsdtannxinv-gsptxt = ' '.
    ELSEIF wa_vbrk-bukrs = '3000'.
      wa_zsdtannxinv-gsptxt = 'TC:03007/TIP DT:05.11.1992 VALIDITY UP TO:31.03.2006'.
    ELSEIF wa_vbrk-bukrs = '4000'.
      wa_zsdtannxinv-gsptxt = 'TC:00029/TIP DT:05.11.1992 VALIDITY UP TO:31.03.2006'.
    ENDIF.
  ENDIF.

  IF NOT wa_zsdtannxinv-fdnum IS INITIAL.
    DATA : v_cadnr TYPE akkb-cadnr,
           v_country TYPE t005t-landx.

    DATA : BEGIN OF wa_bkadd,
             name1      TYPE adrc-name1,
             str_suppl1 TYPE adrc-str_suppl1,
             street     TYPE adrc-street,
             city1      TYPE adrc-city1,
             country    TYPE adrc-country,
             post_code1 TYPE adrc-post_code1,
           END OF wa_bkadd.

    SELECT SINGLE cadnr
             FROM akkb
             INTO v_cadnr
            WHERE lcnum = wa_zsdtannxinv-fdnum
              AND bafkt = 'O'.
    SELECT SINGLE name1
                  str_suppl1
                  street
                  city1
                  country
                  post_code1
             FROM adrc
             INTO wa_bkadd
            WHERE addrnumber = v_cadnr.

    SELECT SINGLE landx
      FROM t005t
      INTO v_country
     WHERE land1 = wa_bkadd-country
       AND spras = 'E'.
  ENDIF.
**********************************************************
**** For Getting the Exporter Name default from the
**** Proforma details tab and the field is Print In
  IF wa_zsdtannxinv-printinfo = 'FZE'.
    wa_zsdtannxinv-manufacturename = 'Sharda International FZE'.
  ELSEIF wa_zsdtannxinv-printinfo = 'SI'.
    wa_zsdtannxinv-manufacturename = 'Sharda International'.
  ELSEIF wa_zsdtannxinv-printinfo = 'BE'.
    wa_zsdtannxinv-manufacturename = 'BUBNA ENTERPRISES'.
  ELSEIF wa_zsdtannxinv-printinfo = 'SW'.
    wa_zsdtannxinv-manufacturename = 'Sharda Worldwide Exports Pvt.Ltd.'.
  ENDIF.
  IF NOT wa_zsdtannxinv-manufacturename IS INITIAL.
    IF wa_zsdtannxinv-manufacturename = 'Sharda International FZE'.
      v_bukrs1 = '2000'.
    ELSE.
      v_bukrs1 = '1000'.
    ENDIF.

    SELECT SINGLE address2 city1 city2 pin FROM
           zprofile INTO (v_address2, v_city1, v_city2,
           v_pin) WHERE bukrs = v_bukrs1.
    IF sy-subrc IS INITIAL.
      CONDENSE v_city1.
      CONCATENATE v_city1 '-' v_pin INTO v_city1.
      IF v_tflag IS INITIAL.
        v_tflag = 'X'.
        wa_zsdtannxinv-factoryaddr11 = v_address2.
        wa_zsdtannxinv-factoryaddr12 = v_city1.
        wa_zsdtannxinv-factoryaddr13 = v_city2.
      ENDIF.
    ENDIF.
  ENDIF.
  CLEAR : v_address2, v_city1, v_city2, v_pin.
**********************************************************
  IF wa_zsdtannxinv-lcbnkaddr11 IS INITIAL.
    MOVE wa_bkadd-name1 TO wa_zsdtannxinv-lcbnkaddr11.
    MOVE wa_bkadd-str_suppl1 TO wa_zsdtannxinv-lcbnkaddr12.
    CONCATENATE wa_bkadd-street
                wa_bkadd-city1
           INTO wa_zsdtannxinv-lcbnkaddr13 SEPARATED BY ','.
    CONCATENATE v_country
                wa_bkadd-post_code1
           INTO wa_zsdtannxinv-lcbnkaddr14 SEPARATED BY ' - '.
  ENDIF.
  MOVE wa_vbrk-kurrf TO wa_zsdtannxinv-kurrf.
************** For New Text Editor ****************
************ The Name for Lower text is Billing Document
************ Number with 'S' and for marks and No is
************ Billing Document Number with 'P'
*-------Text Editor
  IF v_proforma IS INITIAL.
    v_tname  = wa_zsdtannxinv-vbeln.
  ELSE.
    v_tname = v_proforma.
  ENDIF.
  IF text_tab2[] IS INITIAL.
    CONCATENATE v_tname 'S' INTO v_tname.
    REFRESH it_text.
    SELECT SINGLE *
         FROM stxh
         WHERE tdobject = 'TEXT'
           AND    tdname   = v_tname
        AND tdid   =   'ST'
       AND tdspras  = 'E'.

    IF sy-subrc = 0.

      CALL FUNCTION 'READ_TEXT'
        EXPORTING
         client                        = sy-mandt
          id                            = 'ST'
          language                      = 'E'
          name                          = v_tname
          object                        = 'TEXT'
*   ARCHIVE_HANDLE                = 0
*   LOCAL_CAT                     = ' '
* IMPORTING
*   HEADER                        =
        TABLES
          lines                         = it_text
       EXCEPTIONS
         id                            = 1
         language                      = 2
         name                          = 3
         not_found                     = 4
         object                        = 5
         reference_check               = 6
         wrong_access_to_archive       = 7
         OTHERS                        = 8
                .
*IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*ENDIF.
      CLEAR : text_tab2[], wa_text_tab2.
      LOOP AT it_text INTO wa_text.
        wa_text_tab2 = wa_text.
        APPEND wa_text_tab2 TO text_tab2.
      ENDLOOP.
    ENDIF.
  ENDIF.
  IF init1 IS INITIAL.
    init1 = 'X'.
    CREATE OBJECT: t_editor_container2 EXPORTING container_name = 'TEXTEDIT2',
                   t_editor2   EXPORTING parent = t_editor_container2
                   wordwrap_mode =
                cl_gui_textedit=>wordwrap_at_fixed_position
             wordwrap_position = 256
             wordwrap_to_linebreak_mode = cl_gui_textedit=>true.
  ENDIF.
  IF t_editor2 IS NOT INITIAL.
    CALL METHOD t_editor2->set_text_as_r3table
      EXPORTING
        table = text_tab2.
  ENDIF.
*-------Text Editor
  IF v_proforma IS INITIAL.
    v_tname  = wa_zsdtannxinv-vbeln.
  ELSE.
    v_tname = v_proforma.
  ENDIF.
  IF text_tab1[] IS INITIAL.
    CONCATENATE v_tname 'P' INTO v_tname.
    REFRESH it_text.
    SELECT SINGLE *
         FROM stxh
         WHERE tdobject = 'TEXT'
           AND    tdname   = v_tname
        AND tdid   =   'ST'
       AND tdspras  = 'E'.

    IF sy-subrc = 0.

      CALL FUNCTION 'READ_TEXT'
        EXPORTING
         client                        = sy-mandt
          id                            = 'ST'
          language                      = 'E'
          name                          = v_tname
          object                        = 'TEXT'
*   ARCHIVE_HANDLE                = 0
*   LOCAL_CAT                     = ' '
* IMPORTING
*   HEADER                        =
        TABLES
          lines                         = it_text
       EXCEPTIONS
         id                            = 1
         language                      = 2
         name                          = 3
         not_found                     = 4
         object                        = 5
         reference_check               = 6
         wrong_access_to_archive       = 7
         OTHERS                        = 8
                .
*IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*ENDIF.
      CLEAR : text_tab1[], wa_text_tab1.
      LOOP AT it_text INTO wa_text.
        wa_text_tab1 = wa_text.
        APPEND wa_text_tab1 TO text_tab1.
      ENDLOOP.
    ENDIF.
  ENDIF.
  IF init2 IS INITIAL.
    init2 = 'X'.
    CREATE OBJECT: t_editor_container1 EXPORTING container_name = 'LONGTEXT1',
                   t_editor1   EXPORTING parent = t_editor_container1
                   wordwrap_mode =
                cl_gui_textedit=>wordwrap_at_fixed_position
                wordwrap_position = 256
             wordwrap_to_linebreak_mode = cl_gui_textedit=>true.
  ENDIF.
  IF t_editor1 IS NOT INITIAL.
    CALL METHOD t_editor1->set_text_as_r3table
      EXPORTING
        table = text_tab1.
  ENDIF.
ENDMODULE.                 " STATUS_3002  OUTPUT
