Break pmg-abap.
SELECT SINGLE * FROM zsdtannxinv INTO
wa_zsdtannxinv WHERE vbeln =  p_vbeln.

SELECT SINGLE fkdat stceg
FROM  vbrk
INTO (v_fkdat, v_vat)
WHERE vbeln =  p_vbeln.

SELECT SINGLE gsptxt1
gsptxt2
gsptxt3
gsptxt4
gsptxt5
zport
FROM zsafipreship
INTO (gsptxt1,
gsptxt2,
gsptxt3,
gsptxt4,
gsptxt5,
v_port)
WHERE vbeln = p_vbeln.



















