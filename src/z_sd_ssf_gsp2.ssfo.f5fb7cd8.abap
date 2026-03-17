V_MODEOFTR = WA_HEADER-MODEOFTr.


if not v_modeoftr IS INITIAL.
  data : v_te type zadvmuth1-modeoftr.
  select single BEZEI from T173T INTO v_te
         where SPRAS = 'EN'
         and VSART = v_modeoftr.
    if sy-subrc = 0.
      clear : v_modeoftr.
      v_modeoftr = v_te.
    endif.
ENDIF.























