v_box_no = wa_header-zcbm.

DATA : v1(13),
       v2(3).

SPLIT v_box_no at '.' INTO v1 v2.

v_box_no = v1.
CONDENSE v_box_no.

























