
data : v_hsdat TYPE lips-hsdat,
       v_vfdat TYPE lips-vfdat.


LOOP AT i_final INTO wa_final WHERE charg = wa_vbrp-charg.
*  v_hsdat = wa_final-hsdat.
*  v_vfdat = wa_final-vfdat.

ENDLOOP.


* BREAK pmg-bp.
  data: lv_month TYPE string.
  data: lv_month1 TYPE string.
     DATA: c_year(4) TYPE c,
           c_month(2) TYPE c,
           c_day(2) TYPE c.

    DATA: c_year1(4) TYPE c,
           c_month1(2) TYPE c,
           c_day1(2) TYPE c.


      c_year =  wa_final-hsdat+0(4).
      c_month = wa_final-hsdat+4(2).
      c_day =  wa_final-hsdat+6(2).

      c_year1 =  wa_final-vfdat+0(4).
      c_month1 = wa_final-vfdat+4(2).
      c_day1 =  wa_final-vfdat+6(2).

* CONCATENATE  c_day1 c_month1 c_year1 INTO wa_final-edatu SEPARATED BY '.'.


   CASE c_month.
    WHEN '01'.
      lv_month = 'January'.
    WHEN '02'.
      lv_month = 'February'.
    WHEN '03'.
      lv_month = 'March'.
    WHEN '04'.
      lv_month = 'April'.
    WHEN '05'.
      lv_month = 'May'.
    WHEN '06'.
      lv_month = 'June'.
    WHEN '07'.
      lv_month = 'July'.
    WHEN '08'.
      lv_month = 'August'.
    WHEN '09'.
      lv_month = 'September'.
    WHEN '10'.
      lv_month = 'October'.
    WHEN '11'.
      lv_month = 'November'.
    WHEN '12'.
      lv_month = 'December'.
  ENDCASE.

CONCATENATE lv_month c_year INTO lv_cm SEPARATED BY ''.


 CASE c_month1.
    WHEN '01'.
      lv_month1 = 'January'.
    WHEN '02'.
      lv_month1 = 'February'.
    WHEN '03'.
      lv_month1 = 'March'.
    WHEN '04'.
      lv_month1 = 'April'.
    WHEN '05'.
      lv_month1 = 'May'.
    WHEN '06'.
      lv_month1 = 'June'.
    WHEN '07'.
      lv_month1 = 'July'.
    WHEN '08'.
      lv_month1 = 'August'.
    WHEN '09'.
      lv_month1 = 'September'.
    WHEN '10'.
      lv_month1 = 'October'.
    WHEN '11'.
      lv_month1 = 'November'.
    WHEN '12'.
      lv_month1 = 'December'.
  ENDCASE.

CONCATENATE lv_month1 c_year1 INTO lv_cm1 SEPARATED BY ''.















