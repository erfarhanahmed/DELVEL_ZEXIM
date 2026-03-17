DATA:lc_adrnr TYPE t001-adrnr.

CLEAR lc_adrnr.

SELECT SINGLE * FROM zadvmuth
         INTO wa_head
        WHERE vbeln = p_vbeln.

SELECT SINGLE adrnr FROM t001 INTO lc_adrnr
             WHERE bukrs = wa_head-bukrs.

SELECT SINGLE * FROM adrc
         INTO wa_adrc_bukrs
        WHERE addrnumber = lc_adrnr.

break pmg-abap02.
select single landx from t005t into v_landx where land1 eq wa_adrc_bukrs-country
                                               and spras eq 'EN'.
*
*select single bezei from t005u into v_pl_reg where bland eq wa_plant-region
*                                               and land1 eq wa_plant-country
*                                               and spras eq 'EN'.
break pmg-abap02.

select single * from zadvmuth into wa_zadvmuth_vbeln where vbeln = p_vbeln.

break pmg-abap02.
select single landx from t005t into v_landx1 where land1 eq
wa_zadvmuth_vbeln-zbland1 and spras eq 'EN'.

translate v_landx1 to upper case.




















