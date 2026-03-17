break pmg-abap02.

data:lc_adrnr type t001-adrnr.

select single adrnr from t001 into lc_adrnr
             where bukrs = WA_ZADVMUTH-bukrs.

select single * from adrc into wa_adrc
        where addrnumber = lc_adrnr.

*select single * from zadvmuth into wa_zadvmuth_vbeln where vbeln =
*p_vbeln.
data:  begin of li_aitem occurs 0,
        vbeln type zadvitm-vbeln,
        matnr type zadvitm-matnr,
       end of li_aitem,

       begin of li_hst occurs 0,
         matnr   type zhmts-matnr,
         htscode type zhmts-htscode,
       end of li_hst.

      select vbeln
             matnr
             into table li_aitem
             from zadvitm
             where vbeln = p_vbeln.
      if sy-subrc is initial.
          select matnr
                 htscode
                 into table li_hst
                 from zhmts
                 for all entries in li_aitem
                 where matnr = li_aitem-matnr.
          if sy-subrc is initial.

               loop at li_aitem .
                read table li_hst with key matnr = li_aitem-matnr.
                if sy-subrc is initial.
                  concatenate v_hstxt li_hst-htscode
                              into v_hstxt separated by ', ' .

                endif.



               endloop.

               shift v_hstxt left deleting leading ', '.
               CONDENSE V_HSTXT.





         endif. " select..   li_hst

       endif. " select..   li_aitem

break pmg-abap02.
select single * from ZHMTS into WA_ZHMTS
  where matnr = v_matnr.



* if  wa_zadvmuth-matnr is not initial.
*
**          conversion exit for getting matnr as required
*
*          call function 'CONVERSION_EXIT_MATN1_INPUT'
*            exporting
*              input         =  wa_zadvmuth-matnr
*           importing
*             output        = v_matnr
*                    .
*
*          endif.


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

*tables:stxh.

select single * from stxh INTO WA_STXH
                          where tdid   = 'Z005'
                          and tdobject = 'VBBP'
                          and tdname   = lv_tdname
                          and tdspras  = sy-langu.

if sy-subrc is initial.

  call function 'READ_TEXT'
    exporting
      id       = WA_stxh-tdid
      language = WA_stxh-tdspras
      name     = WA_stxh-tdname
      object   = WA_stxh-tdobject
    tables
      lines    = lines.

endif.



*



















