v_fkimg  = wa_zadvmuth-fkimg.
select single
zpsel
into v_zpsel
from zadvmuth
where vbeln = wa_zadvmuth-vbeln.
if v_zpsel = 'C'.
select single
description
into v_description
from zmatdesc
where vbeln = wa_zadvmuth-vbeln.
elseif v_zpsel = 'D'.
select single
matx1
into v_description
from zmatdesc
where vbeln = wa_zadvmuth-vbeln.

endif.























