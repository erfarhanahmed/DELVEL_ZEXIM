*----------------------------------------------------------------------*
***INCLUDE LZMMASTI01 .
*----------------------------------------------------------------------*

*{   INSERT         APDK902752                                        3
*&---------------------------------------------------------------------*
*&      Module  CHECK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module CHECK input.
data : lv_matnr type zmmast-matnr,
       lv_str type string.
clear : lv_matnr,lv_str.
select single matnr
from zmmast into lv_matnr
where matgrp = zmmast-matgrp.
if sy-subrc is initial.
concatenate 'Material Group' zmmast-matgrp 'is already assigned to'
lv_matnr into lv_str separated by space.
message lv_str type 'E'.
endif.
endmodule.                 " CHECK  INPUT

module grp_chk.
*clear : lv_matnr,lv_str.
*select single matnr
*from zmmast into lv_matnr
*where matgrp = zmmast-matgrp.
*if sy-subrc is initial.
*concatenate 'Material Group' zmmast-matgrp 'is already assigned to'
*lv_matnr into lv_str separated by space.
*message lv_str type 'E'.
*endif.
endmodule.                 " CHECK  INPUT

form grp_chk.
data : lv_matnr type zmmast-matnr,
       lv_str type string.
       clear : lv_matnr,lv_str.
*select single matnr
*from zmmast into lv_matnr
*where matgrp = zmmast-matgrp.
*if sy-subrc is initial.
*concatenate 'Material Group' zmmast-matgrp 'is already assigned to'
*lv_matnr into lv_str separated by space.
*message lv_str type 'E'.
*endif.
endform.

*}   INSERT

*{   INSERT         APDK902759                                        5


*}   INSERT
