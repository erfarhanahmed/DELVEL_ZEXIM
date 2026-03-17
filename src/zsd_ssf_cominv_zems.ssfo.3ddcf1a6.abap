
IF sy-tabix = 1.
  flag9 = 'X'.

ENDIF.
DATA : v_name TYPE thead-tdname,
           lang TYPE thead-tdspras ,
           lw_stxh  TYPE stxh,
           i1_tline TYPE TABLE OF tline WITH HEADER LINE,
           v1 TYPE string,
           v2 TYPE string,
           v3 TYPE string.
*           v4 TYPE string
*added on 17.04.2015*
v_cnt = v_cnt + 1.
*ended of 17.04.2015*

CLEAR : lw_stxh.
SELECT SINGLE *
         FROM stxh
         INTO lw_stxh
        WHERE tdobject EQ 'TEXT'
         AND  tdname   EQ v_di
         AND  tdid     EQ 'ST'
         AND  tdspras  EQ sy-langu.
IF sy-subrc IS INITIAL.
CALL FUNCTION 'READ_TEXT'
  EXPORTING
   CLIENT                        = SY-MANDT
    id                            = 'ST'
    language                      = 'E'
    NAME                          = V_DI
    OBJECT                        = 'TEXT'
*   ARCHIVE_HANDLE                = 0
*   LOCAL_CAT                     = ' '
* IMPORTING
*   HEADER                        =
*   OLD_LINE_COUNTER              =
  TABLES
    lines                         = IT_LINE[]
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
* Implement suitable error handling here
ENDIF.

LOOP AT IT_LINE INTO WA_LINE.
        IF sy-tabix = 1.
          v1 = WA_LINE-tdline.
        ELSEIF sy-tabix = 2.
          v2 = WA_LINE-tdline.
        ELSEIF sy-tabix = 3.
          v3 = WA_LINE-tdline.
        ENDIF.
      ENDLOOP.
       CONCATENATE v1 v2 v3 INTO V_INVTEXT SEPARATED BY ' '.
ENDIF.
*
*
*





