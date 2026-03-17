Clear : v_caddr.

SELECT SINGLE *
        FROM zadvmuth
        INTO wa_zadvmuth
        WHERE vbeln = vbeln.

SELECT SINGLE adrnr
        FROM t001
        INTO v_adrnr
        WHERE bukrs EQ wa_zadvmuth-bukrs
          AND spras EQ 'EN'.

SELECT SINGLE *
        FROM adrc
        INTO wa_adrc
        WHERE addrnumber EQ v_adrnr.

IF wa_adrc-name1 IS NOT INITIAL.
  CONCATENATE v_caddr wa_adrc-name1 ',' INTO v_caddr
  SEPARATED BY space.
ENDIF.

IF wa_adrc-street IS NOT INITIAL.
  CONCATENATE v_caddr wa_adrc-street ',' INTO v_caddr
  SEPARATED BY space.
ENDIF.

IF wa_adrc-str_suppl1 IS NOT INITIAL.
  CONCATENATE v_caddr wa_adrc-str_suppl1 ',' INTO v_caddr
  SEPARATED BY space.
ENDIF.

IF wa_adrc-location IS NOT INITIAL.
  CONCATENATE v_caddr wa_adrc-location ',' INTO v_caddr
  SEPARATED BY space.
ENDIF.

IF wa_adrc-city1 IS NOT INITIAL.
  CONCATENATE v_caddr wa_adrc-city1 ',' INTO v_caddr
  SEPARATED BY space.
ENDIF.

IF wa_adrc-post_code1 IS NOT INITIAL.
  CONCATENATE v_caddr wa_adrc-post_code1 ',' INTO v_caddr
  SEPARATED BY space.
ENDIF.

IF wa_adrc-country IS NOT INITIAL.
  SELECT SINGLE landx
          FROM t005t
          INTO v_landx
          WHERE spras EQ 'EN'
            AND land1 EQ wa_adrc-country.
  CONCATENATE v_caddr v_landx '.' INTO v_caddr.
ENDIF.


  v_var1 = v_var1 + 1.

  break pmg-abap02.

  select single * from
    zvbak into wa_zvbak
    where vbeln = vbeln.
















