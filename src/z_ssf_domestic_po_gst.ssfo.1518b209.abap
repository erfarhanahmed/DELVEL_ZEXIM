data : v_per type AD_PERSNUM,
      v_addr type AD_ADDRNUM.

select single ernam
  from ekko
  into v_ernam
  where ebeln eq wa_head-ebeln.
  if v_ernam is NOT INITIAL.
  select single PERSNUMBER
                ADDRNUMBER
         from usr21
    into (v_per, v_addr)
    where bname = v_ernam.
    if v_per is not INITIAL.
      select single NAME_TEXT
        from adrp
         into v_username
        where PERSNUMBER = v_per.
        endif.
     if v_per is not INITIAL and
       v_addr is NOT INITIAL.
      select single SMTP_ADDR
        from adr6
         into v_usermail
        where ADDRNUMBER =  v_addr
        and PERSNUMBER = v_per.
        endif.


    endif.























