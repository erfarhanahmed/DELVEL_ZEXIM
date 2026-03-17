break sns.
data: temp_date type ZADVMUTH1-modbdate.
V_NLINES = V_NLINES + 1.

select single LCODT
from ZADVMUTH1
into v_lcodt
where vbeln = v_vbeln.

SELECT SINGLE STCEG
FROM VBRK
INTO V_VAT
WHERE VBELN = v_vbeln.



select single MODBDATE
from ZADVMUTH1
into temp_date
where vbeln = v_vbeln.
if sy-subrc = 0 and temp_date is not initial.
v_fkdat = temp_date.
endif.



















