select vbelv
       posnv
       from vbfa
       into (v_del,
             v_delitem)
up to 1 rows
where vbeln    = p_vbeln
and   vbtyp_v  = 'J'.
endselect.

select charg hsdat vfdat matnr
              from lips
              into corresponding fields of table it_lips1
              where vbeln   =  v_del
                and charg <> space
                and hsdat <> space
                and vfdat <> space.



break pmg-abap02.

if not it_lips1[] is initial.
    break pmg-abap02.
    select a~matnr
           a~charg
           a~qndat
           a~hsdat
           a~vfdat
           b~posnr
           b~charg from mch1 as a inner join lips as b
           on a~charg eq b~charg
           into corresponding fields of table it_batch
           for all entries in it_lips1
           where a~matnr = it_lips1-matnr
             and a~charg = it_lips1-charg
             and b~vbeln eq v_del.
  endif.


sort it_batch by posnr.
