DATA: BEGIN OF it_temp OCCURS 0,
temp(100) TYPE c,
END OF it_temp.

SPLIT v_name AT space INTO TABLE it_temp.
CLEAR v_name1.
LOOP AT it_temp.
IF it_temp-temp IS NOT INITIAL.
IF v_name1 IS INITIAL.
CONCATENATE v_name1 it_temp-temp INTO v_name1.
ELSE.
CONCATENATE v_name1 it_temp-temp INTO v_name1 SEPARATED BY '_'.
ENDIF.
ENDIF.
ENDLOOP.

CLEAR it_temp[].
SPLIT v_add AT space INTO TABLE it_temp.
CLEAR v_add1.
LOOP AT it_temp.
IF it_temp-temp IS NOT INITIAL.
IF v_add1 IS INITIAL.
CONCATENATE v_add1 it_temp-temp INTO v_add1.
ELSE.
CONCATENATE v_add1 it_temp-temp INTO v_add1 SEPARATED BY '_'.
ENDIF.
ENDIF.
ENDLOOP.

CLEAR it_temp[].
SPLIT v_st AT space INTO TABLE it_temp.
CLEAR v_st1.
LOOP AT it_temp.
IF it_temp-temp IS NOT INITIAL.
IF v_st1 IS INITIAL.
CONCATENATE v_st1 it_temp-temp INTO v_st1.
ELSE.
CONCATENATE v_st1 it_temp-temp INTO v_st1 SEPARATED BY '_'.
ENDIF.
ENDIF.
ENDLOOP.

CLEAR it_temp[].
SPLIT v_city AT space INTO TABLE it_temp.
CLEAR v_city1.
LOOP AT it_temp.
IF it_temp-temp IS NOT INITIAL.
IF v_city1 IS INITIAL.
CONCATENATE v_city1 it_temp-temp INTO v_city1.
ELSE.
CONCATENATE v_city1 it_temp-temp INTO v_city1 SEPARATED BY '_'.
ENDIF.
ENDIF.
ENDLOOP.



CLEAR it_temp[].
SPLIT v_country AT space INTO TABLE it_temp.
CLEAR v_country1.
LOOP AT it_temp.
IF it_temp-temp IS NOT INITIAL.
IF v_country1 IS INITIAL.
CONCATENATE v_country1 it_temp-temp INTO v_country1.
ELSE.
CONCATENATE v_country1 it_temp-temp INTO v_country1 SEPARATED BY '_'.
ENDIF.
ENDIF.
ENDLOOP.

























