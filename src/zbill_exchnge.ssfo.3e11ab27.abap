DATA: v_temp TYPE i,
temp_cuky TYPE n,
temp_curr type tcurt-ktext.

data: begin of split_w occurs 0,
word(137) type c,
end of split_w.
break obtdev1.
SELECT SINGLE waerk netwr FROM vbrk INTO (v1_waerk , v1_netwr)
WHERE vbeln = v_vbeln.



CONDENSE v_str3.

IF v_str3 IS NOT INITIAL.
CONCATENATE 'AND AWB No.' v_str3 INTO v_strx SEPARATED BY space.
ENDIF.


CONDENSE v_str1.

IF v_str1 IS NOT INITIAL.
CONCATENATE 'AND THE BL No.' v_str1 INTO v_stry SEPARATED BY space.
ENDIF.




v_netwr1   =  v_netwr.

IF v_val IS NOT INITIAL.
v_netwr1 = v_val.
ENDIF.

*select single ktext into temp_curr  from TCURT
*where SPRAS = 'E' and WAERS = v1_waerk.
*if temp_curr is initial.
*  temp_curr = v1_waerk.
*endif.

*translate temp_curr to upper case.
*condense temp_curr.
*SPLIT temp_curr AT space INTO TABLE split_w.
*clear temp_curr.
*loop at split_w.
*  if temp_curr is initial.
*    move split_w-word to temp_curr.
*  else.
*    concatenate temp_curr split_w-word into temp_curr separated by '_'.
*  endif.
*endloop.
*refresh split_w.
*clear split_w.
*
if v1_waerk = 'EUR'.
temp_curr = 'EURO'.
d_curr = 'EURO'.
else.
temp_curr = v1_waerk.
d_curr = v1_waerk.
endif.

CONCATENATE  temp_curr v_netwr1 INTO v_cuky SEPARATED BY '_'.




SELECT SINGLE  znbname
znbort
znbstreet2
znbstreet3
FROM zadvmuth1
INTO  (v_nam, v_ort, v_st2, v_st3 )
WHERE vbeln = v_vbeln.
IF v_nam IS NOT INITIAL AND v_st2 IS NOT INITIAL AND v_st3 IS NOT INITIAL
AND v_ort IS NOT INITIAL.
CONCATENATE v_nam v_st2 v_st3 v_ort INTO v_ad SEPARATED BY ','.
ELSEIF v_nam IS NOT INITIAL AND v_st2 IS NOT INITIAL AND v_st3 IS NOT INITIAL.
CONCATENATE v_nam v_st2 v_st3  INTO v_ad SEPARATED BY ','.
ELSEIF v_nam IS NOT INITIAL AND v_st2 IS NOT INITIAL.
CONCATENATE v_nam v_st2  INTO v_ad SEPARATED BY ','.
ELSEIF v_nam IS NOT INITIAL.
MOVE v_nam  TO v_ad .

ENDIF.


*BREAK OBTDEV1.
*DATA: V_SYTABIX LIKE SY-TABIX.
*TEMP_CUKY = V_CUKY.
*v_temp = strlen( v_cuky ).
*DO V_TEMP TIMES.
*V_SYTABIX = SY-TABIX - 1.
*IF TEMP_CUKY+V_SYTABIX(1) = ' '.
*TEMP_CUKY+V_SYTABIX(1) = '_'.
*ENDIF.
*ENDDO.
**replace all occurrences of ' ' in v_cuky+0(v_temp) with '_' .
**replace all occurrences of ' ' in v_waerk with '_'.
**replace all occurrences of ' ' in wort1 with '_'.


**select single ktext into d_curr from TCURT
**where SPRAS = 'E' and WAERS = v1_waerk.
**if sy-subrc is initial.
**translate d_curr to upper case.
**SPLIT d_curr AT space INTO TABLE split_w.
**clear d_curr.
**loop at split_w.
**  if d_curr is initial.
**    move split_w-word to D_curr.
**  else.
**    concatenate d_curr split_w-word into D_curr separated by '_'.
**  endif.
**endloop.
**refresh split_w.
**clear split_w.
**endif.
**if d_curr is initial.
**  d_curr = v1_waerk.
**endif.

