SELECT SINGLE zzexpno
              zzexidt
         FROM vbak
         INTO (v_zzexpno,
               v_zzexidt)
        WHERE vbeln = t_vbrp-aubel.

SELECT SINGLE vgbel
         FROM vbap
         INTO v_vgbel
        WHERE vbeln = t_vbrp-aubel.

IF sy-subrc IS INITIAL.
  SELECT SINGLE vbeln
  FROM vbfa
  INTO v_ponum
  WHERE vbelv = v_vgbel
  AND vbtyp_n = 'U'.

  IF sy-subrc IS INITIAL.
    SELECT SINGLE vbeln fkdat FROM vbrk
    INTO (lv_ponum,lv_fkdat)
    WHERE vbeln = v_ponum
    AND   fkart = 'ZP15'.

  ENDIF.


ENDIF.

















