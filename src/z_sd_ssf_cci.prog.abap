*&---------------------------------------------------------------------*
*& Report  Z_SD_SSF_CCI
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  Z_SD_SSF_CCI.

TABLES : zadvmuth.

DATA: BEGIN OF it_zadvmuth OCCURS 0.
        INCLUDE STRUCTURE zadvmuth.
DATA: END  OF it_zadvmuth .

DATA: wa_zadvmuth TYPE zadvmuth.

DATA wa TYPE zadvmuth.
DATA fname TYPE rs38l_fnam.
DATA v_vbeln TYPE zadvmuth-vbeln.


PARAMETERS : p_vbeln LIKE zadvmuth-vbeln.

START-OF-SELECTION.

  v_vbeln = p_vbeln.

  SELECT *
    FROM zadvmuth
    INTO CORRESPONDING FIELDS OF TABLE it_zadvmuth
   WHERE vbeln EQ p_vbeln .

  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname                 = 'Z_SD_SSF_CCI7'
*   VARIANT                  = ' '
*   DIRECT_CALL              = ' '
    IMPORTING
      fm_name                  = fname
   EXCEPTIONS
     no_form                  = 1
     no_function_module       = 2
     OTHERS                   = 3
            .
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

  CALL FUNCTION fname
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
      wa                        = wa
     v_vbeln                   = v_vbeln
* IMPORTING
*   DOCUMENT_OUTPUT_INFO       =
*   JOB_OUTPUT_INFO            =
*   JOB_OUTPUT_OPTIONS         =
    TABLES
      i_zadvmuth                 = it_zadvmuth
   EXCEPTIONS
     formatting_error           = 1
     internal_error             = 2
     send_error                 = 3
     user_canceled              = 4
     OTHERS                     = 5
            .
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
