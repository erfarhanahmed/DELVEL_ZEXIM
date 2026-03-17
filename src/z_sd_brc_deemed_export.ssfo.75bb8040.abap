
break pmg-abap02.

select single * from ZADVMRH
  into wa_ZADVMRH where BUKRS = wa_ZADVMUTH-bukrs
  and ZLITY = wa_ZADVMUTH-ZLITY
  and ZALNO = wa_ZADVMUTI-ZALNO.

  break pmg-abap02.

select single * from
j_1iexchdr into wa_j_1iexchdr
where rdoc = wa_ZADVMUTH-vbeln
and trntyp = 'DLFC'.


break pmg-abap02.




















