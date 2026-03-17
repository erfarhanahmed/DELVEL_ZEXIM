*BREAK-POINT.

"+ BOC added by Rajesh_Rathod on 10.04.2024
DATA v_knumv TYPE vbrk-knumv.
DATA v_KWERT TYPE prcd_elements-kwert.
DATA v_KBETR TYPE prcd_elements-kbetr.
SELECT SINGLE vbeln
              knumv
         FROM vbrk
         INTO (v_vbeln, v_knumv)
        WHERE vbeln = v_vbeln
        AND fkart = 'ZF20'.

BREAK EMBIO-DVP.
SELECT SINGLE
  kwert kbetr
  FROM prcd_elements
  INTO (v_KWERT, v_KBETR)
  WHERE knumv = v_knumv
*  AND kschl = 'JWTS'.
  AND kschl = 'JTC2'.  "added on 18.05.2024 by rajesh_rathod

lv_tcsper11 = v_KWERT.

DATA: lv_integral_part   TYPE string,
      lv_fractional_part TYPE string.
DATA lv_kbetr TYPE string.

lv_kbetr = v_KBETR.

SPLIT lv_kbetr AT '.' INTO lv_integral_part lv_fractional_part.

lv_num = lv_integral_part.
*concatenate '@' lv_num INTO LV_TCSPER1.
"+ EOC added by Rajesh_Rathod on 10.04.2024
