"inner join

select a~vbeln
stlno
bstkd
rate
prposnr
value
b~fkimg
b~vrkme
C~MSEHL
from zmatdesc as a inner join vbrp as b
on a~vbeln eq b~vbeln
and a~posnr eq b~posnr INNER JOIN T006A AS C
ON B~VRKME EQ C~MSEHI
into corresponding fields of table it_matdesc
where a~vbeln = wa_zadvmuth-vbeln AND C~SPRAS = 'EN'.
sort it_matdesc.
loop at it_matdesc into wa_matdesc.
move wa_matdesc to wa_matdesc1.
collect wa_matdesc1 into it_matdesc1.
clear: wa_matdesc,wa_matdesc1.
endloop.

CLEAR WA_MATDESC.
READ TABLE it_matdesc INTO WA_MATDESC INDEX 1.
V_VRKME = WA_MATDESC-VRKME.

CLEAR WA_MATDESC.


*select single vgbel from vbrp into v_vgbel
*                   where vbeln = wa_zadvmuth-vbeln.
*
*select single  volum
*       from likp  into v_volum
*       where vbeln = v_vgbel.
*





















