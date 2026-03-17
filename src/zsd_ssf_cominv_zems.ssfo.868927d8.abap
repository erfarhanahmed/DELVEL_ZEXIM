break sapsupport.
DATA: v_waerk TYPE vbrk-waerk.

CLEAR :
v_knumv,
wa_konv.
SELECT SINGLE knumv waerk FROM vbrk
INTO (v_knumv, v_waerk)
WHERE vbeln = wa_vbrp-vbeln.

IF sy-subrc IS INITIAL.

  SELECT SINGLE * FROM konv INTO wa_konv WHERE knumv EQ v_knumv
  AND   kposn EQ wa_vbrp-posnr
  AND   kschl = 'ZD01'.

  WRITE wa_konv-kwert TO v_zd01 CURRENCY v_waerk .
ENDIF.




























