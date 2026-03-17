LOOP AT i_zadvmuth INTO wa_zadvmuth.
CONCATENATE wa_zadvmuth-vbeln 'N' INTO v_object.

SELECT SINGLE *
FROM stxh
INTO wa_stxh
WHERE tdobject = 'TEXT'
AND    tdname   = v_object
AND tdid   =   'ST'
AND tdspras  = 'E'.
IF sy-subrc = 0.

CALL FUNCTION 'READ_TEXT'
EXPORTING
*   CLIENT                        = SY-MANDT
id                            = 'ST'
language                      = 'E'
name                          = v_object
object                        = 'TEXT'
*   ARCHIVE_HANDLE                = 0
*   LOCAL_CAT                     = ' '
* IMPORTING
*   HEADER                        =
TABLES
lines                         = it_lines
* EXCEPTIONS
*   ID                            = 1
*   LANGUAGE                      = 2
*   NAME                          = 3
*   NOT_FOUND                     = 4
*   OBJECT                        = 5
*   REFERENCE_CHECK               = 6
*   WRONG_ACCESS_TO_ARCHIVE       = 7
*   OTHERS                        = 8
.
IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.

ENDIF.

CONCATENATE wa_zadvmuth-vbeln 'S' INTO v_object1.

SELECT SINGLE *
FROM stxh
INTO wa_stxh
WHERE tdobject = 'TEXT'
AND    tdname   = v_object1
AND tdid   =   'ST'
AND tdspras  = 'E'.
IF sy-subrc = 0.

CALL FUNCTION 'READ_TEXT'
EXPORTING
*   CLIENT                        = SY-MANDT
id                            = 'ST'
language                      = 'E'
name                          = v_object1
object                        = 'TEXT'
*   ARCHIVE_HANDLE                = 0
*   LOCAL_CAT                     = ' '
* IMPORTING
*   HEADER                        =
TABLES
lines                         = it_lines1
* EXCEPTIONS
*   ID                            = 1
*   LANGUAGE                      = 2
*   NAME                          = 3
*   NOT_FOUND                     = 4
*   OBJECT                        = 5
*   REFERENCE_CHECK               = 6
*   WRONG_ACCESS_TO_ARCHIVE       = 7
*   OTHERS                        = 8
.
IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.

ENDIF.

ENDLOOP.




"LONGTEXT

*SELECT * FROM ZMATDESC INTO WA_MATDESC WHERE






















