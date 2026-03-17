*BREAK-POINT.
DATA : wt TYPE vbrk.

SELECT SINGLE * FROM vbrk INTO wt WHERE vbeln = t_vbrk-vbeln.
IF wt-fkart NE 'ZF52'.

  SELECT SINGLE exnum
  exdat
  FROM j_1iexchdr
  INTO (v_exnum,
  v_exdat)
  WHERE rdoc  = t_vbrk-vbeln
  AND  trntyp = 'DLFC'.
ELSE.
  v_exnum = wt-vbeln.
  v_exdat = wt-fkdat.
ENDIF.

















