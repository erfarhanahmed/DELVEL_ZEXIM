DATA: v_temp_fob_usd TYPE zadvmuth-zspfob,
      v_temp_fob_inr TYPE zadvmuth-zspfob.
DATA: v_exch_rate TYPE zadvmuth-zspex.
break pmg-abap02.
SELECT SINGLE zspfob
              zspex
FROM zadvmuth
INTO (v_temp_fob_usd, v_exch_rate )
WHERE vbeln = wa_header-vbeln.

v_temp_fob_inr = v_exch_rate * v_temp_fob_usd.

v_fob_inr = v_temp_fob_inr.
v_fob_usd = v_temp_fob_usd.

SHIFT v_fob_inr LEFT DELETING LEADING SPACE.
SHIFT v_fob_usd LEFT DELETING LEADING SPACE.


SELECT SINGLE waerk
FROM vbrk
INTO v_waerk
WHERE vbeln = wa_header-vbeln.























