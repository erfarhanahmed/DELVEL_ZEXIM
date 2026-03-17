*&---------------------------------------------------------------------*
*& Report  ZBANK_FRM                                                   *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  zbank_frm                               .
TABLES : zadvuth,
         zadvuti,
         vbrk.

*--declaration of types
*--for f4 help
TYPES : BEGIN OF t_vbeln_help,
          vbeln          TYPE        zadvmuth-vbeln,
          fkdat          TYPE        zadvmuth-fkdat,
          zbrcno         TYPE        zadvmuth-zbrcno,
        END OF t_vbeln_help.

*--declaration of internal tables--*
DATA : i_bank            TYPE   TABLE OF zadvmuth,
       i_vbeln_help      TYPE   TABLE OF t_vbeln_help.

*--declaration of work area--*
DATA : wa_bank   TYPE   zadvmuth.

*--declaration of work variables--*
DATA : v_vbeln           TYPE      vbrk-vbeln,
       v_brcno           TYPE      zadvmuth-zbrcno,
       v_repid           TYPE      sy-repid,
       v_dynnr           TYPE      sy-dynnr,
       v_form            TYPE      tdsfname VALUE 'ZFM_BRC',   "   'ZBANK_FRM_M',
*'ZBANK_FRM',
       v_fmname          TYPE      rs38l_fnam,
       v_bukrs           TYPE      zadvmuth-bukrs,
       v_werks           TYPE      vbrp-werks,
       v_zcode           TYPE      zprofile-zcode.


SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-t01.
*SELECT-OPTIONS :  s_vbeln FOR vbrk-vbeln NO-EXTENSION NO INTERVALS.
parameters : s_vbeln type vbrk-vbeln,
             place   type char80,
*As the new Requirement came for License on 12.03.2011 by Prakash J
             licnse type char50.
*As the new Requirement came for License on 12.03.2011 by Prakash J
SELECTION-SCREEN END OF BLOCK blk.

LOAD-OF-PROGRAM.
  CLEAR : wa_bank.
  REFRESH : i_bank.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynnr.

AT SELECTION-SCREEN ON s_vbeln.
  PERFORM validate_document.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR s_vbeln.
  PERFORM document_help.

START-OF-SELECTION.
  PERFORM get_data.

END-OF-SELECTION.
  PERFORM display_form.


*&---------------------------------------------------------------------*
*&      Form  validate_document
*&---------------------------------------------------------------------*
FORM validate_document .
  SELECT vbeln
    INTO v_vbeln
    FROM vbrk
      UP TO 1 ROWS
   WHERE vbeln EQ s_vbeln.
  ENDSELECT.

  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037(zems) WITH
      'Not A Valid Billing Document'(005).
  ELSE.
    SELECT vbeln
           zbrcno
      INTO (v_vbeln,
            v_brcno)
      FROM zadvmuth
        UP TO 1 ROWS
     WHERE vbeln EQ s_vbeln.
    ENDSELECT.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037(zems) WITH
        'Licence Not Yet Attahced to this Billing Document'(006).
    ELSE.
      IF v_brcno IS INITIAL.
        MESSAGE e037(zems) WITH
        'BRC Not Yet Received for this Invoice'(007).
      ENDIF.
    ENDIF.
  ENDIF.
ENDFORM.                    " validate_document


*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*
FORM get_data .
  SELECT *
    FROM zadvmuth
    INTO TABLE i_bank
   WHERE vbeln eq s_vbeln.
ENDFORM.                    " GET_DATA

*&---------------------------------------------------------------------*
*&      Form  DISPLAY_FORM
*&---------------------------------------------------------------------*
FORM display_form .
  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname           = v_form
    IMPORTING
      fm_name            = v_fmname
    EXCEPTIONS
      no_form            = 1
      no_function_module = 2
      OTHERS             = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
* added
CALL FUNCTION v_fmname
  EXPORTING
*   ARCHIVE_INDEX              =
*   ARCHIVE_INDEX_TAB          =
*   ARCHIVE_PARAMETERS         =
*   CONTROL_PARAMETERS         =
*   MAIL_APPL_OBJ              =
*   MAIL_RECIPIENT             =
*   MAIL_SENDER                =
*   OUTPUT_OPTIONS             =
*   USER_SETTINGS              = 'X'
*    v_werks                    = v_werks
*    v_zcode                    = v_zcode
*    v_bukrs                    = v_bukrs
     vbeln                     = s_vbeln
     place                     = place
     licnse                    = licnse
* IMPORTING
*   DOCUMENT_OUTPUT_INFO       =
*   JOB_OUTPUT_INFO            =
*   JOB_OUTPUT_OPTIONS         =
*  tables
*    i_final                    = i_bank
* EXCEPTIONS
*   FORMATTING_ERROR           = 1
*   INTERNAL_ERROR             = 2
*   SEND_ERROR                 = 3
*   USER_CANCELED              = 4
*   OTHERS                     = 5
          .
IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.

*  CALL FUNCTION v_fmname
*    TABLES
*      i_final          = i_bank
*    EXCEPTIONS
*      formatting_error = 1
*      internal_error   = 2
*      send_error       = 3
*      user_canceled    = 4
*      OTHERS           = 5.
*  IF sy-subrc <> 0.
*    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
*  ENDIF.


ENDFORM.                    " DISPLAY_FORM
*&---------------------------------------------------------------------*
*&      Form  document_help
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM document_help .
  SELECT vbeln
         fkdat
         zbrcno
    INTO TABLE i_vbeln_help
    FROM zadvmuth
   WHERE zbrcno NE ' '.


  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'VBELN'(001)
      dynpprog        = v_repid
      dynpnr          = v_dynnr
      dynprofield     = 'S_VBELN-LOW'(002)
      window_title    = 'Invoice Numbers'(003)
      value_org       = 'S'(004)
    TABLES
      value_tab       = i_vbeln_help
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " document_help
