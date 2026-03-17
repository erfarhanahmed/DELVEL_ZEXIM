BREAK PMG-ABAP02.

MOVE: S_ORT01 TO V_ORT01,
      S_DATE  TO V_PDATE.

SELECT SINGLE * FROM zadvmuth
                INTO wa_zadvmuth
                WHERE vbeln = p_vbeln.

SELECT SINGLE LTX FROM T247 INTO V_MONTH
WHERE SPRAS = SY-LANGU
AND   MNR   = v_pdate+4(2).

CONCATENATE v_pdate+6(2) V_MONTH v_pdate+0(4)
into v_Pdate1 separated by space.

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



concatenate P_VBELN V_CHAR into v_tdname.


*tables:stxh.
DATA: WA_STXH TYPE STXH.

select single * from stxh INTO WA_STXH
                          Where tdid   = 'ST'
                          and tdobject = 'TEXT'
                          and tdname   = v_tdname
                          and tdspras  = sy-langu.

if sy-subrc is initial.

  call function 'READ_TEXT'
    exporting
      id       = WA_stxh-tdid
      language = WA_stxh-tdspras
      name     = WA_stxh-tdname
      object   = WA_stxh-tdobject
    tables
      lines    = lines.

endif.






SELECT SINGLE * FROM vbrk INTO wa_vbrk WHERE
                 vbeln = p_vbeln.




