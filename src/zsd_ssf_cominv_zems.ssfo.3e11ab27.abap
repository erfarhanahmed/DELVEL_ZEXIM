
DATA :
v1(10)  TYPE c,
v2(10)  TYPE c.

*---Getting the Net Weight and Gross Weight.
SELECT SINGLE brgew
ntgew
FROM zadvmuth
INTO (v_grswt,
v_ntwt)
WHERE vbeln = wa_vbrp-vbeln.

v_count = v_count + 1.

SELECT SINGLE docno
exnum
exdat
num_of_pkgs
desc_pkg
mrk_pkg
nos_on_pkg
FROM j_1iexcdtl
INTO (v_docno,
v_exnum1,
v_exdat,
v_numpkgs,
v_descpkg,
v_mrkpkgs,
v_nospkgs)
WHERE rdoc1  = t_vbrp-vgbel
AND   trntyp = 'ARE1'.

fkimg  = wa_vbrp-fkimg.
fkimg1 = fkimg.

SPLIT fkimg1 AT '.' INTO v1 v2.
REPLACE ALL OCCURENCES OF ',' IN v1 WITH ''.
CONDENSE v1.
MOVE v1 TO fkimg1.
CONDENSE fkimg1.
*----
IF wasteind = 'X'.
  fkimg = wastetemp.
ENDIF.

t_qty   = t_qty + wa_final-fkimg.
brgew   = wa_final-brgew.
ntgew   = wa_final-ntgew.
netwr   = wa_final-netwr.
zcif    = wa_final-zcif .
zcif1   = wa_final-zcif1.
v_tr    = brgew - ntgew.
v_tot   = v_tot + netwr.
v_gw    = v_gw  + brgew.
v_nw    = v_nw  + ntgew.
v_sno   = v_sno + 1.
v_hsdat = wa_final-hsdat.
v_vfdat = wa_final-vfdat.
v_meins = wa_final-meins.

CONCATENATE wa_vbrp-vbeln 'N' INTO v_nokind.
wa_thead-tdid       = 'ST'.
wa_thead-tdspras    = 'E'.
wa_thead-tdobject   = 'TEXT'.
wa_thead-tdname     = v_nokind.


SELECT SINGLE tdname
FROM stxh
INTO v_tdname
WHERE tdname EQ v_nokind
AND tdid EQ 'ST'
AND tdobject EQ 'TEXT'
AND tdspras  EQ 'EN'.

IF sy-subrc IS INITIAL.
  CALL FUNCTION 'READ_TEXT'
    EXPORTING
      client   = sy-mandt
      id       = wa_thead-tdid
      language = wa_thead-tdspras
      name     = wa_thead-tdname
      object   = wa_thead-tdobject
    TABLES
      lines    = i_lines1.
ENDIF.
break pmg-abap02.
LOOP AT i_lines1 INTO wa_lines1.
  REPLACE '#' WITH space INTO wa_lines1-tdline .
  CONCATENATE v_pkg wa_lines1-tdline INTO v_pkg SEPARATED BY space.
  CLEAR wa_lines1.
ENDLOOP.

CLEAR wa_thead.

CONCATENATE wa_vbrp-vbeln 'S' INTO v_markno.


wa_thead-tdid       = 'ST'.
wa_thead-tdspras    = 'E'.
wa_thead-tdobject   = 'TEXT'.
wa_thead-tdname     = v_markno.

SELECT SINGLE tdname
FROM stxh
INTO v_tdname
WHERE tdname EQ v_markno
AND tdid     EQ 'ST'
AND tdobject EQ 'TEXT'
AND tdspras  EQ 'EN'.

IF sy-subrc IS INITIAL.
  CALL FUNCTION 'READ_TEXT'
    EXPORTING
      client   = sy-mandt
      id       = wa_thead-tdid
      language = wa_thead-tdspras
      name     = wa_thead-tdname
      object   = wa_thead-tdobject
    TABLES
      lines    = i_lines2.

  LOOP AT i_lines2 INTO wa_lines2.
    REPLACE '#' WITH space INTO wa_lines2-tdline .
    CONCATENATE v_mark wa_lines2-tdline INTO v_mark SEPARATED BY space.
    CLEAR wa_lines2.
  ENDLOOP.

ENDIF.
