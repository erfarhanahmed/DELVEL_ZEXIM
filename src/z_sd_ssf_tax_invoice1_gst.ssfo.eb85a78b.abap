DATA: wa_stxh   TYPE stxh,
      it_lines  TYPE TABLE OF tline,
      wa_lines  TYPE tline.

SELECT SINGLE *
FROM stxh
INTO wa_stxh
WHERE tdobject = 'VBBK'
AND tdname   = w_header-vbeln
AND tdid     = '0007'
AND tdspras  = sy-langu.

CHECK sy-subrc EQ 0.

CALL FUNCTION 'READ_TEXT'
EXPORTING
  ID                            = wa_stxh-tdid
  LANGUAGE                      = sy-langu
  name                          = wa_stxh-tdname
  object                        = wa_stxh-tdobject
TABLES
  LINES                         = it_lines
EXCEPTIONS
  ID                            = 1
  LANGUAGE                      = 2
  name                          = 3
  not_found                     = 4
  object                        = 5
  reference_check               = 6
  wrong_access_to_archive       = 7
  OTHERS                        = 8.
IF sy-subrc EQ 0.
  LOOP AT it_lines INTO wa_lines.
    CONCATENATE v_remark wa_lines-tdline
    INTO v_remark SEPARATED BY space.
  ENDLOOP.
ENDIF.












































