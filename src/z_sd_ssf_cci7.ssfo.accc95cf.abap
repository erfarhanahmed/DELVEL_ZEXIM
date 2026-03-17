********VENDOR ADDRESS******
select A~butxt
A~ort01
A~address2
A~city2
A~city1
A~pin
B~landX
from zprofile AS A INNER JOIN T005T AS B ON A~LAND1 = B~LAND1
into table it_zprofile
where A~bukrs eq WA_ZADVMUTH-bukrs AND SPRAS EQ 'EN'.
























