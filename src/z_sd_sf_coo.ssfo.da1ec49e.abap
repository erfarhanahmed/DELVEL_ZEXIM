
*
*SELECT SINGLE * FROM zadvitm INTO wa_zadvitm WHERE vbeln = p_vbeln.
*BREAK PMG-ABAP02.

select vbelv
       posnv
       from vbfa
       into (v_salesorder,
             v_salesitem )
up to 1 rows
where vbeln    = p_vbeln
and   vbtyp_v  = 'C'.
endselect.

data:lv_tdname type stxh-tdname.

call function 'CONVERSION_EXIT_ALPHA_INPUT'
  exporting
    input  = v_salesorder
  importing
    output = v_salesorder.


call function 'CONVERSION_EXIT_ALPHA_INPUT'
  exporting
    input  = v_salesitem
  importing
    output = v_salesitem.

concatenate v_salesorder v_salesitem into lv_tdname.
condense lv_tdname no-gaps.

tables:stxh.

select single * from stxh where tdid   = 'ZI03'
                          and tdobject = 'VBBP'
                          and tdname   = lv_tdname
                          and tdspras  = sy-langu.

if sy-subrc is initial.

  call function 'READ_TEXT'
    exporting
      id       = stxh-tdid
      language = stxh-tdspras
      name     = stxh-tdname
      object   = stxh-tdobject
    tables
      lines    = lines.

endif.

*For no and kind of pack

select single * from stxh where tdid   = 'ZI02'
                          and tdobject = 'VBBP'
                          and tdname   = lv_tdname
                          and tdspras  = sy-langu.

if sy-subrc is initial.

  call function 'READ_TEXT'
    exporting
      id       = stxh-tdid
      language = stxh-tdspras
      name     = stxh-tdname
      object   = stxh-tdobject
    tables
      lines    = lines1.

endif.




select vbelv
       posnv
       from vbfa
       into (v_del,
             v_delitem )
up to 1 rows
where vbeln    = p_vbeln
and   vbtyp_v  = 'J'.
endselect.
break pmg-abap02.

select        *
              from zlips into table it_zlips
*              (v_pack_des,
*               v_dimnsn)
              where vbeln   =  v_del.
*              and POSNR    =  v_DELitem.

loop at it_zlips into wa_zlips.
     if v_pack_des is initial.
        v_pack_des = wa_zlips-pack_des.
     else.
        concatenate v_pack_des
                    wa_zlips-pack_des
               into v_pack_des
       separated by ' , '.
     endif.

     if v_dimnsn is initial.
       v_dimnsn   = wa_zlips-dimnsn.
     else.
       concatenate v_dimnsn
                   wa_zlips-dimnsn
              into v_dimnsn
         separated by ','.
     endif.
        v_packed_in = wa_zlips-packed_in.
endloop.

*For pricing conditions
  refresh it_konv[].

  select single knumv from
  vbrk into   v_kond_numb  where
  vbeln = p_vbeln.


break pmg-abap02.
  select *
    from konv
    into table it_konv
   where knumv eq v_kond_numb
*     and kposn eq wa_zadvitm-posnr
     and kinak not in ('Y','K','M','T','X').
     break pmg-abap02.

       if not it_konv[] is initial.
    sort it_konv[] by knumv kposn ascending.

    loop at it_konv into wa_konv.

      case wa_konv-kschl.

        when 'ZP06' .


        break pmg-abap02.


        v_netwr  = v_netwr + wa_konv-kwert.

        v_invval = v_invval +  v_netwr.

        endcase.
        endloop.


        endif.
