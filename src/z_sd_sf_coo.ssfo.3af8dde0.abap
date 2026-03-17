break pmg-abap02.

read table it_t247 into wa_t247 with key mnr = wa_batch-hsdat+4(2).
if sy-subrc eq 0.
concatenate  v_mfg wa_t247-ktx wa_batch-hsdat+0(4)
into v_mfg separated by ','.
endif.
























