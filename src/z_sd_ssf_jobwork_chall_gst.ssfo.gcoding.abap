
READ TABLE it_final INTO wa_final INDEX 1.
CLEAR:v_CHLN_INV,v_budat.
SELECT SINGLE chln_inv budat FROM j_1ig_subcon  INTO (v_CHLN_INV,v_budat) WHERE bukrs = wa_final-bukrs
                                                     AND  mblnr = wa_final-mblnr
                                                     AND  mjahr = wa_final-mjahr.
CLEAR:v_ZTPNAM,v_ZOTHER,v_ZVEHNO,v_ZDCDATE,v_ZLRNUM.
SELECT SINGLE ztpnam zother zlrnum zvehno zdcdate FROM zmigohd INTO (v_ZTPNAM,v_ZOTHER,v_ZLRNUM,v_ZVEHNO,v_ZDCDATE)
WHERE mblnr = wa_final-mblnr  AND  mjahr = wa_final-mjahr.
CLEAR:v_BKTXT.
SELECT SINGLE bktxt FROM mkpf INTO v_BKTXT WHERE mblnr = wa_final-mblnr
                                               AND  mjahr = wa_final-mjahr.
v_pan =  wa_final-bgstin+2(10).

CLEAR : lv_id,lv_obj,lv_lang,lv_name.
lv_id = '0002'.
lv_obj = 'VBBK'.
lv_lang = sy-langu.
lv_name = v_CHLN_INV.
*
CALL FUNCTION 'READ_TEXT'
  EXPORTING
    client                  = sy-mandt
    id                      = lv_id
    language                = lv_lang
    name                    = lv_name
    object                  = lv_obj
*   ARCHIVE_HANDLE          = 0
*   LOCAL_CAT               = ' '
* IMPORTING
*   HEADER                  =
*   OLD_LINE_COUNTER        =
  TABLES
    lines                   = lt_tab
  EXCEPTIONS
    id                      = 1
    language                = 2
    name                    = 3
    not_found               = 4
    object                  = 5
    reference_check         = 6
    wrong_access_to_archive = 7
    OTHERS                  = 8.
IF sy-subrc <> 0.
* Implement suitable error handling here
ENDIF.

*BREAK-POINT.
CLEAR : lv_Var.
LOOP AT lt_tab INTO ls_tab.
*  IF ls_tab-tdline IS NOT INITIAL.
    CONCATENATE lv_var-text ls_tab-tdline INTO lv_Var-text
    SEPARATED BY space.
*  ENDIF.
  CLEAR : ls_tab.
ENDLOOP.

*BREAK-POINT.
CLEAR : lv_id2,lv_obj2.
lv_obj2 = 'VBBK'.
lv_id2 = '0001'.
CALL FUNCTION 'READ_TEXT'
  EXPORTING
    client                  = sy-mandt
    id                      = lv_id2
    language                = lv_lang
    name                    = lv_name
    object                  = lv_obj2
*   ARCHIVE_HANDLE          = 0
*   LOCAL_CAT               = ' '
* IMPORTING
*   HEADER                  =
*   OLD_LINE_COUNTER        =
  TABLES
    lines                   = lt_tab2
  EXCEPTIONS
    id                      = 1
    language                = 2
    name                    = 3
    not_found               = 4
    object                  = 5
    reference_check         = 6
    wrong_access_to_archive = 7
    OTHERS                  = 8.
IF sy-subrc <> 0.
* Implement suitable error handling here
ENDIF.

CLEAR : lv_Var2.
LOOP AT lt_tab2 INTO ls_tab2.
*  IF ls_tab-tdline IS NOT INITIAL.
    CONCATENATE lv_var2-text ls_tab2-tdline INTO lv_Var2-text
    SEPARATED BY space.
*  ENDIF.
  CLEAR : ls_tab2.
ENDLOOP.

SELECT SINGLE * from ZMIHTEXT INTO wa_migo_TXT WHERE
                           mblnr = wa_final-mblnr
                       and mjahr = wa_final-mjahr.
