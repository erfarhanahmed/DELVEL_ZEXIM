*--HSN number
*break pmg-pm02.
BREAK embio-dvp.
CLEAR t_hsn.
CALL FUNCTION 'J_1IG_GET_HSN_SAC'
  EXPORTING
    im_matnr   = w_item-matnr
    im_werks   = w_item-werks
  IMPORTING
    ex_hsn_sac = t_hsn.

*Insert begin Gurpreet 25.07.2017
***  v_hsn = t_hsn+0(4).
  v_hsn = t_hsn+0(8).
*Insert end Gurpreet 25.07.2017

SELECT SINGLE maktx FROM makt INTO v_maktx WHERE
                        matnr = w_item-matnr AND
                        spras = 'EN'.

CONCATENATE w_item-matnr w_item-vkorg w_item-vtweg INTO v_string5
.

v_matnr = w_item-matnr.

*SELECT SINGLE * FROM stxh INTO wa_stxh
*              WHERE tdobject = 'MATERIAL'
*                AND tdname   = w_item-matnr
*                AND tdid     = 'GRUN'
*                AND tdspras  = 'E'.


SELECT  vbeln, posnr from vbrp into TABLE  @DATA(it_vbrp)
  WHERE vbeln = @im_inv_num .
  data: tdname TYPE stxh-tdname.
  CLEAR:tdname.
  SELECT SINGLE fkart FROM vbrk INTO @data(lv_fkart) WHERE
    vbeln = @im_inv_num.

*LOOP AT it_vbrp INTO data(wa_vbrp).

refresh :  it_lines[].
 if lv_fkart = 'ZF10' or lv_fkart = 'ZF20' .
   refresh :  it_lines[].
 tdname = |{ w_item-vbeln }| && |{ w_item-posnr_bill }|.
SELECT SINGLE * FROM stxh INTO wa_stxh
 WHERE tdobject = 'VBBP'
AND tdname   = tdname
     AND tdid     = '0001'
                AND tdspras  = 'E'.
IF sy-subrc IS INITIAL.
 CALL FUNCTION 'READ_TEXT'
    EXPORTING
*     CLIENT                        = SY-MANDT
      id                            = '0001'
      language                      = 'E'
      name                          = tdname
      object                        = 'VBBP'
*     ARCHIVE_HANDLE                = 0
*     LOCAL_CAT                     = ' '
*   IMPORTING
*     HEADER                        =
    TABLES
      lines                         = it_lines[]
*   EXCEPTIONS
*     ID                            = 1
*     LANGUAGE                      = 2
*     NAME                          = 3
*     NOT_FOUND                     = 4
*     OBJECT                        = 5
*     REFERENCE_CHECK               = 6
*     WRONG_ACCESS_TO_ARCHIVE       = 7
*     OTHERS                        = 8
            .
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.
  endif.
  ELSE.
    SELECT SINGLE * FROM stxh INTO wa_stxh
              WHERE tdobject = 'MATERIAL'
                AND tdname   = w_item-matnr
                AND tdid     = 'GRUN'
                AND tdspras  = 'E'.
if wa_stxh is NOT INITIAL.
  CALL FUNCTION 'READ_TEXT'
    EXPORTING
*     CLIENT                        = SY-MANDT
      id                            = 'GRUN'
      language                      = 'E'
      name                          = v_matnr
      object                        = 'MATERIAL'
*     ARCHIVE_HANDLE                = 0
*     LOCAL_CAT                     = ' '
*   IMPORTING
*     HEADER                        =
    TABLES
      lines                         = it_lines[]
*   EXCEPTIONS
*     ID                            = 1
*     LANGUAGE                      = 2
*     NAME                          = 3
*     NOT_FOUND                     = 4
*     OBJECT                        = 5
*     REFERENCE_CHECK               = 6
*     WRONG_ACCESS_TO_ARCHIVE       = 7
*     OTHERS                        = 8
            .
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.
  endif.
    ENDIF.


  DELETE it_lines WHERE tdline IS INITIAL.

  LOOP AT it_lines INTO wa_lines.
*
*replace all OCCURRENCES OF '<(>&<)>' in wa_lines-tdline
*                               with '&'.
    IF sy-tabix = 1.
      v_text = wa_lines-tdline.
    ELSE.
      CONCATENATE v_text wa_lines-tdline INTO v_text.
    ENDIF.
CLEAR: wa_lines.
  ENDLOOP.

  w_item-item_text = v_text.
  CLEAR: v_text.
*  ENDLOOP.
*ENDIF.

**IF v_text IS INITIAL.
**  clear : wa_stxh.
**  SELECT SINGLE * FROM stxh INTO wa_stxh
**                WHERE tdobject = 'MVKE'
**                  AND tdname   = v_string5
**                  AND tdid     = '0001'
**                  AND tdspras  = 'E'.
**v_matnr1 = v_string5.
**  IF sy-subrc IS INITIAL.
**
**    CALL FUNCTION 'READ_TEXT'
**      EXPORTING
***     CLIENT                        = SY-MANDT
**        id                            = '0001'
**        language                      = 'E'
**        name                          = v_matnr1
**        object                        = 'MVKE'
***     ARCHIVE_HANDLE                = 0
***     LOCAL_CAT                     = ' '
***   IMPORTING
***     HEADER                        =
**      TABLES
**        lines                         = it_lines[]
***   EXCEPTIONS
***     ID                            = 1
***     LANGUAGE                      = 2
***     NAME                          = 3
***     NOT_FOUND                     = 4
***     OBJECT                        = 5
***     REFERENCE_CHECK               = 6
***     WRONG_ACCESS_TO_ARCHIVE       = 7
***     OTHERS                        = 8
**              .
**    IF sy-subrc <> 0.
*** Implement suitable error handling here
**    ENDIF.
**
**    DELETE it_lines WHERE tdline IS INITIAL.
**
**    LOOP AT it_lines INTO wa_lines.
***
***replace all OCCURRENCES OF '<(>&<)>' in wa_lines-tdline
***                               with '&'.
**      IF sy-tabix = 1.
**        v_text = wa_lines-tdline.
**      ELSE.
**        CONCATENATE v_text wa_lines-tdline INTO v_text.
**      ENDIF.
***
**    ENDLOOP.
**  ENDIF.
**ENDIF.
BREAK pmg-pm02.
CLEAR v_com.
IF v_zzpcopeia IS NOT INITIAL.
  v_com = ','.
ELSE.
  CLEAR v_com.
ENDIF.

*CLEAR v_com1.
*IF v_text IS NOT INITIAL.
*  v_com1 = ','.
*ELSE.
*  CLEAR v_com1.
*ENDIF.

IF w_item-tax_val IS INITIAL.
  w_item-tax_val = w_item-kwert.
ENDIF.

IF w_item-fkart = 'ZF23'.
  v_zf23 = 'X'.
ELSE.
  v_zf23 = ' '.
ENDIF.







