
if wa_batch-vfdat is not initial.
 wa_batch-qndat = wa_batch-vfdat.
endif.

read table it_t247 into wa_t247 with key mnr = wa_batch-qndat+4(2).
if sy-subrc eq 0.
concatenate  v_edate wa_t247-ktx wa_batch-qndat+0(4)
into v_edate separated by ','.
endif.






