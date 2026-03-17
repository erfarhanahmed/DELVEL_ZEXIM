
break sns.

*-- Added By Balavardhan.K (02-05-2006)
*--Code For Storage Bin No

TABLES : mseg,
mard.


*--Selecting the data from MSEG
SELECT SINGLE *
FROM mseg
WHERE mblnr = wa_final1-mblnr
AND zeile = wa_final1-zeile.

IF sy-subrc IS INITIAL.
*--Selecting Storage BIN No from MARD
SELECT SINGLE *
FROM mard
WHERE matnr = mseg-matnr
AND werks = mseg-werks
AND lgort = mseg-lgort.
ENDIF.

IF mard-lgpbe IS NOT INITIAL.
MOVE : mard-lgpbe TO v_lgpbe.
ENDIF.





















