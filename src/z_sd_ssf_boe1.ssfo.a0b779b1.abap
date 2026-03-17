
**
*data:lc_adrnr type KNA1-adrnr.
*
*clear lc_adrnr.
break pmg-abap02.
SELECT SINGLE fdnum FROM zadvmuth1
                    INTO v_fdnum
                    WHERE vbeln = p_vbeln.
IF v_fdnum IS NOT INITIAL.
  SELECT SINGLE * FROM zadvmuth
                 INTO wa_zadvmuth
                 WHERE vbeln = p_vbeln.
ELSE.
  SELECT SINGLE kunnr FROM vbpa
                      INTO v_kunnr
                      WHERE vbeln = p_vbeln
                      AND parvw = 'AG'.

  SELECT SINGLE adrnr FROM kna1
                      INTO v_adrnr
                      WHERE kunnr = v_kunnr.

  SELECT SINGLE * FROM adrc
           INTO wa_adrc
          WHERE addrnumber = v_adrnr.
ENDIF.












