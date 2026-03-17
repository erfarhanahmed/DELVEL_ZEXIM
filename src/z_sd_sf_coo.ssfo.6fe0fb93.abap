
break pmg-abap02.

**--As per the logic given Concatenate saleorder no and lineitem no

select vbelv
       from vbfa
       into v_vgbel
             up to 1 rows
where vbeln    = p_vbeln
and   vbtyp_v  = 'C'.
ENDSELECT.

lv_vgpos = wa_zadvitm-posnr.

break pmg-abap02.

concatenate v_vgbel lv_vgpos into lv_tdname.

**-- Checking Whether Sales Order Text in Material Master is Maintained
**or not


select single *
         from stxh
         into wa_stxh
        where tdobject = 'VBBP'
          and tdname   = lv_tdname
          and tdid     = 'Z001'
          and tdspras = sy-langu.
if sy-subrc is initial.
  call function 'READ_TEXT'
    exporting
      client                        = sy-mandt
      id                            = wa_stxh-tdid
      language                      = wa_stxh-tdspras
      name                          = wa_stxh-tdname
      object                        = wa_stxh-tdobject
*   ARCHIVE_HANDLE                = 0
*   LOCAL_CAT                     = ' '
* IMPORTING
*   HEADER                        =
    tables
      lines                         = it_lines
 exceptions
   id                            = 1
   language                      = 2
   name                          = 3
   not_found                     = 4
   object                        = 5
   reference_check               = 6
   wrong_access_to_archive       = 7
   others                        = 8
            .

            endif.
break pmg-abap02.
if wa_stxh is not initial.

  v_flag = 'X'.



break pmg-abap02.

*conversion exit for getting matnr as required

call function 'CONVERSION_EXIT_MATN1_OUTPUT'
  exporting
    input         = wa_zadvitm-matnr
 importing
   output        = v_matnr
          .
else.
break pmg-abap02.
*For material description maintained in T code YSMD
  select single desc1 desc2
  from ysd_prod_desc into (v_desc1,v_desc2) where
    matnr = wa_zadvitm-matnr.
*  matnr = v_matnr.

endif.


**-- Checking Whether Sales Order Footer Text in Material Master is Maintained
**or not


select single *
         from stxh
         into wa_stxh
        where tdobject = 'VBBP'
          and tdname   = lv_tdname
          and tdid     = 'Z005'
          and tdspras = sy-langu.
if sy-subrc is initial.
  call function 'READ_TEXT'
    exporting
      client                        = sy-mandt
      id                            = wa_stxh-tdid
      language                      = wa_stxh-tdspras
      name                          = wa_stxh-tdname
      object                        = wa_stxh-tdobject
*   ARCHIVE_HANDLE                = 0
*   LOCAL_CAT                     = ' '
* IMPORTING
*   HEADER                        =
    tables
      lines                         = it_line
 exceptions
   id                            = 1
   language                      = 2
   name                          = 3
   not_found                     = 4
   object                        = 5
   reference_check               = 6
   wrong_access_to_archive       = 7
   others                        = 8
            .

            endif.























