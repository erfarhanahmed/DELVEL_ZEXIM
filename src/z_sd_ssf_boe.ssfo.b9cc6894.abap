MOVE: s_ort01 TO v_ort01,
      s_date  TO v_pdate.

SELECT SINGLE * FROM zadvmuth
                INTO wa_zadvmuth
                WHERE vbeln = p_vbeln.

SELECT SINGLE ltx FROM t247 INTO v_month
WHERE spras = sy-langu
AND   mnr   = v_pdate+4(2).

CONCATENATE v_pdate+6(2) v_month v_pdate+0(4)
INTO v_pdate1 SEPARATED BY space.

select single * from zadvmuth1
                into wa_zadvmuth1
                where vbeln = p_vbeln.

*data:lc_adrnr type t001-adrnr.
*
*clear lc_adrnr.
*
*select single * from zadvmuth
*         into wa_zadvmuth
*        where vbeln = p_vbeln.
*
*select single adrnr from t001 into lc_adrnr
*             where bukrs = wa_zadvmuth-bukrs.
*
*select single * from adrc
*         into wa_adrc
*        where addrnumber = lc_adrnr.
*

SELECT SINGLE netwr FROM zadvmuth
                    INTO v_netwr
                    WHERE vbeln = p_vbeln.

CONCATENATE p_vbeln v_char INTO v_tdname.

*tables:stxh.
DATA: wa_stxh TYPE stxh.

SELECT SINGLE * FROM stxh INTO wa_stxh
                          WHERE tdid   = 'ST'
                          AND tdobject = 'TEXT'
                          AND tdname   = v_tdname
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






SELECT SINGLE * FROM vbrk INTO wa_vbrk WHERE
                 vbeln = p_vbeln.


