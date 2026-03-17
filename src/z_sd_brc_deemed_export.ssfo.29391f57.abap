
*SHIFT wa_zadvmuth-matnr LEFT DELETING LEADING '0'.


SELECT SINGLE *
  FROM zadvmuth1
  INTO wa_zadvmuth1
  WHERE vbeln = wa_zadvmuth-vbeln.


SELECT SINGLE *
  FROM zadvmuti
  INTO wa_zadvmuti
  WHERE vbeln = wa_zadvmuth-vbeln.



DATA : lv_aubel TYPE vbrp-aubel,
       lv_aupos TYPE vbrp-aupos,
       lv_tdname TYPE stxh-tdname,
       wa_stxh TYPE stxh,
       i_lines TYPE TABLE OF tline WITH HEADER LINE.


CLEAR : lv_aubel,lv_aupos,lv_tdname,wa_stxh.",v_desc1,v_desc1,lv_text.
REFRESH : i_lines.

SELECT SINGLE aubel aupos
FROM vbrp INTO (lv_aubel,lv_aupos)
WHERE vbeln EQ wa_zadvmuth-vbeln.

CONCATENATE lv_aubel lv_aupos INTO lv_tdname.

SELECT SINGLE *
FROM stxh INTO wa_stxh
WHERE tdobject = 'VBBP'
  AND tdname   = lv_tdname
  AND tdid     = 'ZD01'
  AND tdspras  = 'EN'.
IF sy-subrc IS INITIAL.
  CALL FUNCTION 'READ_TEXT'
    EXPORTING
      client                        = sy-mandt
      id                            = wa_stxh-tdid
      language                      = wa_stxh-tdspras
      name                          = wa_stxh-tdname
      object                        = wa_stxh-tdobject
*   ARCHIVE_HANDLE                = 0
*   LOCAL_CAT                     = ' '
* IMPORTING
*   HEADER                        =
    TABLES
      lines                         = i_lines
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
  IF sy-subrc = 0.
    LOOP AT i_lines.
     CONCATENATE v_desc1 i_lines-tdline INTO v_desc1 SEPARATED BY space.
    ENDLOOP.
  ENDIF.
ELSE.

*  SELECT SINGLE desc1 desc2
*  FROM ysd_prod_desc
*    INTO (v_desc1,v_desc2)
*    WHERE matnr = wa_zadvmuth-matnr.

ENDIF.


CLEAR : wa_stxh.
REFRESH : i_lines.

SELECT SINGLE *
FROM stxh INTO wa_stxh
WHERE tdobject = 'TEXT'
  AND tdname   = wa_zadvmuth1-bradd
  AND tdid     = 'ST'
  AND tdspras  = 'EN'.
IF sy-subrc IS INITIAL.
  CALL FUNCTION 'READ_TEXT'
    EXPORTING
      client                        = sy-mandt
      id                            = wa_stxh-tdid
      language                      = wa_stxh-tdspras
      name                          = wa_stxh-tdname
      object                        = wa_stxh-tdobject
*   ARCHIVE_HANDLE                = 0
*   LOCAL_CAT                     = ' '
* IMPORTING
*   HEADER                        =
    TABLES
      lines                         = i_lines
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
  IF sy-subrc = 0.
    LOOP AT i_lines.
     CONCATENATE lv_text i_lines-tdline INTO lv_text SEPARATED BY space.
    ENDLOOP.
  ENDIF.
ENDIF.







