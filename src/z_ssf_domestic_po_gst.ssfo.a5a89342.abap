*break pmg-abap02.

DATA : it_lines  TYPE TABLE OF tline,
       wa_lines  TYPE tline,
       wa_stxh   TYPE stxh,
       v_name(70)  TYPE c.

v_name = wa_head-ebeln.

SELECT SINGLE * FROM stxh
                INTO wa_stxh
               WHERE tdname = v_name
                 AND      tdid = 'F02'
                 AND   tdspras = 'E'
                 AND  tdobject = 'EKKO'.

IF sy-subrc IS INITIAL.
  CALL FUNCTION 'READ_TEXT'
    EXPORTING
      id       = 'F02'
      language = 'E'
      name     = v_name
      object   = 'EKKO'
    TABLES
      lines    = it_lines[].
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

  DELETE it_lines WHERE tdline IS INITIAL.

  LOOP AT it_lines INTO wa_lines.

    REPLACE ALL OCCURRENCES OF '<(>&<)>' IN wa_lines-tdline
                                   WITH '&'.
    IF sy-tabix = 1.
      v_text = wa_lines-tdline.
    ELSEif sy-tabix = 2. .
      v_htext2 = wa_lines-tdline.
      ELSEif sy-tabix = 3.
          v_htext3 = wa_lines-tdline.
*      CONCATENATE v_text wa_lines-tdline INTO v_text.
    ENDIF.

  ENDLOOP.
ENDIF.




















