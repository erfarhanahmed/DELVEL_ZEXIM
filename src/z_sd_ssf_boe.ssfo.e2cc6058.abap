*break pmg-bp.

DATA:lc_adrnr TYPE t001-adrnr.

SELECT SINGLE adrnr FROM t001 INTO lc_adrnr
             WHERE bukrs = wa_zadvmuth-bukrs.

SELECT SINGLE * FROM adrc INTO wa_adrc
        WHERE addrnumber = lc_adrnr.

CLEAR  v_country.
SELECT SINGLE landx FROM t005t
  INTO v_country
  WHERE spras = sy-langu
   AND  land1 = wa_adrc-country.

*select single * from zadvmuth into wa_zadvmuth_vbeln where vbeln =
*p_vbeln.
DATA:  BEGIN OF li_aitem OCCURS 0,
        vbeln TYPE zadvitm-vbeln,
        matnr TYPE zadvitm-matnr,
       END OF li_aitem,

       BEGIN OF li_hst OCCURS 0,
         matnr   TYPE zhmts-matnr,
         htscode TYPE zhmts-htscode,
       END OF li_hst.

SELECT vbeln
       matnr
       INTO TABLE li_aitem
       FROM zadvitm
       WHERE vbeln = p_vbeln.
IF sy-subrc IS INITIAL.
  SELECT matnr
         htscode
         INTO TABLE li_hst
         FROM zhmts
         FOR ALL ENTRIES IN li_aitem
         WHERE matnr = li_aitem-matnr.
  IF sy-subrc IS INITIAL.
    LOOP AT li_aitem .
      READ TABLE li_hst WITH KEY matnr = li_aitem-matnr.
      IF sy-subrc IS INITIAL.
        CONCATENATE v_hstxt li_hst-htscode
                    INTO v_hstxt SEPARATED BY ', ' .
      ENDIF.
    ENDLOOP.
    SHIFT v_hstxt LEFT DELETING LEADING ', '.
    CONDENSE v_hstxt.
  ENDIF. " select..   li_hst

ENDIF. " select..   li_aitem

*break pmg-abap02.
SELECT SINGLE * FROM zhmts INTO wa_zhmts
  WHERE matnr = v_matnr.
* if  wa_zadvmuth-matnr is not initial.
*
**          conversion exit for getting matnr as required
*
*          call function 'CONVERSION_EXIT_MATN1_INPUT'
*            exporting
*              input         =  wa_zadvmuth-matnr
*           importing
*             output        = v_matnr
*                    .
*
*          endif.


SELECT vbelv
       posnv
       FROM vbfa
       INTO (v_salesorder,
             v_salesitem )
UP TO 1 ROWS
WHERE vbeln    = p_vbeln
AND   vbtyp_v  = 'C'.
ENDSELECT.

DATA:lv_tdname TYPE stxh-tdname.

CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
  EXPORTING
    input  = v_salesorder
  IMPORTING
    output = v_salesorder.


CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
  EXPORTING
    input  = v_salesitem
  IMPORTING
    output = v_salesitem.

CONCATENATE v_salesorder v_salesitem INTO lv_tdname.
CONDENSE lv_tdname NO-GAPS.

*tables:stxh.

SELECT SINGLE * FROM stxh INTO wa_stxh
                          WHERE tdid   = 'Z005'
                          AND tdobject = 'VBBP'
                          AND tdname   = lv_tdname
                          AND tdspras  = sy-langu.

IF sy-subrc IS INITIAL.

  CALL FUNCTION 'READ_TEXT'
    EXPORTING
      id       = wa_stxh-tdid
      language = wa_stxh-tdspras
      name     = wa_stxh-tdname
      object   = wa_stxh-tdobject
    TABLES
      lines    = lines.

ENDIF.



*













