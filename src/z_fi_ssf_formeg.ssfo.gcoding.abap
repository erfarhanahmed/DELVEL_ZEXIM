
READ TABLE it_final INTO wa_final INDEX 1.
data : lt_final type table of zforme.

CLEAR: lv_month, lv_period.
lv_month = date_high+4(2).
SELECT SINGLE ltx
  FROM t247
  INTO lv_period
 WHERE spras EQ sy-langu
   AND mnr EQ lv_month.

CONCATENATE lv_period date_high+0(4) INTO lv_period SEPARATED BY ' '.

*SELECT single OP_FINISH
*  from J_2IRG1BAL
*  into lv_open
* WHERE DATUM eq date_low
*   and matnr eq material.

SELECT SINGLE meins
   FROM mara
   INTO lv_meins
   WHERE matnr EQ material.




*SELECT single CB_FINISH
*  from J_2IRG1BAL
*  into lv_close
* WHERE DATUM eq date_high
*   and matnr eq material.

**************************old

break pmg-bp.
*-->> STEP 1.0
DATA : lv_exdat TYPE sy-datum.
LOOP AT it_final ASSIGNING <fs_temp>
  WHERE rdoc1 IS NOT INITIAL .
*  break pmg-bp.
  SELECT SINGLE
         budat
         FROM j_1iexchdr
         INTO lv_exdat
*         WHERE docno =  <FS_TEMP>-docno
         WHERE exnum = <fs_temp>-rdoc1.

  IF sy-subrc IS INITIAL.
    IF lv_exdat EQ <fs_temp>-cpudt.
    ELSE.
      MOVE lv_exdat TO <fs_temp>-cpudt.
      CLEAR lv_exdat.
    ENDIF.
  ENDIF.

ENDLOOP.

*sort it_final by cpudt.

SORT it_final BY cpudt zconno ASCENDING.
lt_final[] = it_final[].

*delete lt_FINAL  WHERE flag NE 'X'.
*
**CODE ADDED ON 17.10.2014
*LOOP AT lt_final INTO wa_final.
*
*    IF wa_final-cpudt = v_date.
*      v_sno = v_sno + 1.
*      wa_final-sno = v_sno.
*      v_qty1 = v_qty1 + wa_final-menge.
*      wa_final1-cpudt = wa_final-cpudt.
*    ELSE.
*      CLEAR : v_qty1,v_sno,wa_final1.
*      v_sno = '1'.
*      wa_final-sno = v_sno.
*      wa_final1-sno = wa_final-sno.
*      v_qty1 = wa_final-menge.
*      v_date = wa_final-cpudt.
*    ENDIF.
**    MODIFY it_final FROM wa_final TRANSPORTING sno.
*    MOVE-CORRESPONDING wa_final TO wa_final1.
*    AT END OF cpudt.
*      wa_final1-menge = v_qty1.
*      APPEND wa_final1 TO it_final1.
*    ENDAT.

**    wa_final1-cpudt = wa_final-cpudt.
**    wa_final1-name1 = wa_final-name1.
**    wa_final1-str_suppl1 = wa_final1-str_suppl1.
**    wa_final1-street = wa_final1-street.
**    wa_final1-city1 = wa_final-city1.
**    wa_final1-bezei = wa_final-bezei.
**    wa_final1-landx = a_final-landx.
**    wa_final1-post_code1 = wa_final-post_code1.
**    wa_final1-SHname1 = wa_final-SHname1.
**    wa_final1-SHstr_suppl1 = wa_final11-SHstr_suppl1.
**    wa_final1-SHstreet = wa_final-SHstreet.
**    wa_final1-SHcity1 = wa_final-SHcity1.
**    wa_final1-shbezei
**    wa_final1-SHlandx
**    wa_final1-SHpost_code1
*ENDLOOP.
LOOP AT it_final INTO wa_final." WHERE flag NE 'X'.
  MOVE-CORRESPONDING wa_final TO wa_final1.
  APPEND wa_final1 TO it_final1.
  CLEAR : wa_final.
ENDLOOP.
*CODE ENDED ON 17.10.2014

SORT it_final1 BY cpudt zconno ASCENDING.
