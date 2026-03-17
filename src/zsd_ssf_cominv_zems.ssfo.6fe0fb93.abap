*break pmg-bp.
DATA: v_waerk TYPE vbrk-waerk.
*DATA: v_waerk TYPE p DECIMALS 3.

CLEAR :
v_knumv,
wa_konv.

SELECT SINGLE knumv waerk FROM vbrk
INTO (v_knumv, v_waerk)
WHERE vbeln = wa_vbrp-vbeln.

IF sy-subrc IS INITIAL.

  SELECT SINGLE * FROM konv INTO wa_konv WHERE knumv EQ v_knumv
  AND   kposn EQ wa_vbrp-posnr
  AND   kschl EQ 'ZP01'.

*  kwert  = wa_konv-kwert.
*
*  WRITE kwert  TO  v_amt CURRENCY v_waerk.
*
*  IF NOT fkimg IS INITIAL.
*    kbetr  = kwert / fkimg.
*
*  ENDIF.

ENDIF.

kwert  = wa_vbrp-netwr.

WRITE kwert  TO  v_amt CURRENCY v_waerk.

IF NOT fkimg IS INITIAL.
  kbetr  = kwert / fkimg.
ENDIF.

*t_vbrk-waerk


*---IF WASTE INVOICE
IF wasteind EQ 'X'  .

  kbetr = wa_konv-kbetr.
ENDIF.


MOVE kbetr TO v_kbetr2 .


*WRITE v_kbetr2  TO v_kbetr1 CURRENCY wa_konv-WAERS .
CLEAR kbetr.
MOVE v_kbetr2 TO kbetr.











