

SELECT SINGLE waerk netwr FROM vbrk INTO (v1_waerk , v1_netwr)
WHERE vbeln = v_vbeln.



CONDENSE V_STR3.

IF v_str3 IS NOT INITIAL.
CONCATENATE 'AND AWB No.' v_str3 INTO v_strx SEPARATED BY space.
ENDIF.


CONDENSE V_STR1.

IF v_str1 IS NOT INITIAL.
CONCATENATE 'AND THE BL No.' v_str1 INTO v_strY SEPARATED BY space.
ENDIF.



















