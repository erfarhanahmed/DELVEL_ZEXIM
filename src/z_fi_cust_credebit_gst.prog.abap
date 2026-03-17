*&---------------------------------------------------------------------*
*& Report  Z_FI_CUST_CREDEBIT_GST
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT Z_FI_CUST_CREDEBIT_GST.

data : i_bseg   type table of bseg,
       i_bset   type table of bset,
       i_fin    type table of zrcmii,
       w_bkpf   type bkpf,
       w_bseg   type bseg,
       w_bset   type bset,
       w_fin    type zrcmii,
       w_padrc  type zstadrc,
       w_badrc  type zstadrc,
       w_vadrc  type zstadrc,
       w_adrc   type adrc.


data : v_bupla    type bseg-bupla,
       v_werks    type t001w-werks,
       v_lifnr    type lfa1-lifnr,
       v_kunnr    type kna1-kunnr,
       v_adrnr    type adrc-addrnumber,
       v_name     type t001-butxt,
       v_formname type tdsfname value 'Z_FI_SSF_CREDEBIT_CUST1',
       v_fm_name  type rs38l_fnam,
       w_op       type ssfcompop.

*&---------------------------------------------------------------------*
*& Declaration of Selection screen
*&---------------------------------------------------------------------*
selection-screen : begin of block b1 with frame.
parameters : p_bukrs type bkpf-bukrs obligatory,
             p_belnr type bkpf-belnr obligatory,
             p_gjahr type bkpf-gjahr obligatory,
             r1 RADIOBUTTON GROUP rad1 DEFAULT 'X',
             r2 RADIOBUTTON GROUP rad1.

selection-screen : end of block b1.


*&---------------------------------------------------------------------*
*&  Start of Selection Event
*&---------------------------------------------------------------------*
start-of-selection.
  perform get_data.
  perform prepare_final_data.
  perform display_data.
*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
form get_data .
  break pmg-mm02.
  select single * from bkpf into w_bkpf
    where bukrs = p_bukrs
      and belnr = p_belnr
      and gjahr = p_gjahr.
  if w_bkpf is not initial.
    select * from bseg into table i_bseg
      where bukrs = p_bukrs
        and belnr = p_belnr
        and gjahr = p_gjahr.

    select * from bset into table i_bset
      where bukrs = p_bukrs
        and belnr = p_belnr
        and gjahr = p_gjahr.

* Read vendor line item
*    READ TABLE i_bseg INTO w_bseg WITH KEY koart = 'K'.
*    IF sy-subrc EQ 0.
*      v_lifnr = w_bseg-lifnr.
*    ENDIF.

* Read customer line item
    read table i_bseg into w_bseg with key koart = 'D'.
    if sy-subrc eq 0.
     v_kunnr = w_bseg-kunnr.
    endif.


  else.
    message 'No data exist for the given seleciton' type 'I'.
    leave to screen 0.
  endif.
endform.                    " GET_DATA
*&---------------------------------------------------------------------*
*&      Form  PREPARE_FINAL_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*

form prepare_final_data .

  data: lv_syb type c.
*BREAK-POINT.
  DELETE I_BSEG[] WHERE KOART NE 'D'.
  loop at i_bseg into w_bseg." where koart eq 'D'
                               "and kostl ne space.
    if w_bseg-bupla is not initial.
      v_bupla = w_bseg-bupla.
    endif.
    move : w_bseg-belnr   to w_fin-belnr,
           w_bseg-gjahr   to w_fin-gjahr,
           w_bseg-sgtxt   to w_fin-kobez,
           w_bseg-hsn_sac to w_fin-hsn_sac,
           w_bseg-dmbtr   to w_fin-dmbtr,
           w_bseg-WRBTR   to w_fin-WRBTR,
*           w_bseg-PSWSL   to w_fin-PSWSL,
*           w_bseg-dmbtr   to w_fin-hwbas,
*           w_bseg-WRBTR   to w_fin-hwbas,
           w_bseg-PSWSL   to w_fin-PSWSL,
           w_bseg-sgtxt   to w_fin-sgtxt.


    IF R1 = 'X' .                                    " Added on 08-06-2020 #INC-8633
      w_fin-hwbas = w_bseg-wrbtr .
      ELSEIF R2 = 'X'.
      w_fin-hwbas = w_bseg-dmbtr.
    ENDIF.


    select single txt20 from skat into w_fin-kobez
                                        where spras = sy-langu
                                          and ktopl = '1000'
                                          and saknr = w_bseg-hkont.

    loop at i_bset into w_bset where bukrs = w_bseg-bukrs
                                 and belnr = w_bseg-belnr
                                 and gjahr = w_bseg-gjahr.
*                                 and taxps = w_bseg-taxps.
      case w_bset-kschl.
        when 'JOCG'."  or 'JICG'."or 'ZCRN'
          w_fin-cgstr = w_bset-kbetr / 10.
          w_fin-cgstv = w_bset-hwste.
        when 'JOSG' ."or 'JIUG'  or 'JISG'."or 'ZSRN' or 'ZURN'
          w_fin-sgstr = w_bset-kbetr / 10.
          w_fin-sgstv = w_bset-hwste.
        when 'JOIG'."  or 'JIIG'. "or 'ZIRN' .
          w_fin-igstr = w_bset-kbetr / 10.
          w_fin-igstv = w_bset-hwste.
      endcase.
    endloop.

    if w_fin-cgstv IS NOT INITIAL or w_fin-sgstv IS NOT INITIAL or w_fin-igstv IS NOT INITIAL.
      w_fin-hwbas = w_fin-hwbas - w_fin-cgstv - w_fin-sgstv - w_fin-igstv.
    endif.
        w_fin-wrbtr = w_fin-hwbas + w_fin-cgstv + w_fin-sgstv + w_fin-igstv .
    append w_fin to i_fin.
    clear : w_fin.
  endloop.
* Get Plant Address
  select single werks adrnr from t001w into (v_werks, v_adrnr)
    where j_1bbranch = w_bseg-bupla."v_bupla.

  select single * from adrc into w_adrc where addrnumber = v_adrnr.
  move-corresponding : w_adrc to w_padrc.

  select single landx from t005t
    into w_padrc-landx where spras = sy-langu
                         and land1 = w_padrc-country.
  select single bezei from t005u
    into w_padrc-bezei where spras = sy-langu
                         and land1 = w_padrc-country
                         and bland = w_padrc-region.

* Get Business Place Address J_1BBRANCH
  clear : v_adrnr.
*
  select single adrnr gstin from j_1bbranch into (v_adrnr, w_vadrc-gstin)
    where bukrs = p_bukrs
      and branch = v_bupla.


*
*  select single * from adrc into w_adrc where addrnumber = v_adrnr.
*  move-corresponding : w_adrc to w_badrc.
*
*  select single landx from t005t
*    into w_badrc-landx where spras = sy-langu
*                         and land1 = w_badrc-country.
*
*  select single bezei from t005u
*    into w_badrc-bezei where spras = sy-langu
*                         and land1 = w_badrc-country
*                         and bland = w_badrc-region.
*
*  select single gregio from zgstr
*    into w_badrc-gregio
*  where sregio = w_badrc-region.

***  get customer address
  select single adrnr stcd3 from kna1 into (v_adrnr,w_badrc-gstin)
  where kunnr = v_kunnr.

  select single * from adrc into w_adrc where addrnumber = v_adrnr.
  move-corresponding : w_adrc to w_badrc.

  select single landx from t005t
 into w_badrc-landx where spras = sy-langu
                      and land1 = w_badrc-country.

  select single bezei from t005u
 into w_badrc-bezei where spras = sy-langu
                      and land1 = w_badrc-country
                      and bland = w_badrc-region.

  select single gregio from zgstr
into w_badrc-gregio
where sregio = w_badrc-region.



* Get Vendor address
  clear : v_adrnr.

  select single adrnr from lfa1 into v_adrnr
    where lifnr = v_lifnr.
*
*  SELECT SINGLE adrnr stcd3 FROM lfa1 INTO (v_adrnr, w_vadrc-gstin)
*    WHERE lifnr = v_lifnr.

  select single * from adrc into w_adrc where addrnumber = v_adrnr.
  move-corresponding : w_adrc to w_vadrc.

  select single landx from t005t
    into w_badrc-landx where spras = sy-langu
                         and land1 = w_vadrc-country.

  select single bezei from t005u
    into w_vadrc-bezei where spras = sy-langu
                         and land1 = w_vadrc-country
                         and bland = w_vadrc-region.

  select single gregio from zgstr
    into w_vadrc-gregio
  where sregio = w_vadrc-region.


  select single butxt from t001 into v_name where bukrs = p_bukrs.
endform.                    " PREPARE_FINAL_DATA
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
form display_data .
  call function 'SSF_FUNCTION_MODULE_NAME'
    exporting
      formname           = v_formname
    importing
      fm_name            = v_fm_name
    exceptions
      no_form            = 1
      no_function_module = 2
      others             = 3.
  if sy-subrc <> 0.
* Implement suitable error handling here
  endif.
  w_op-tdcopies = 003.
  call function v_fm_name "'/1BCDWB/SF00000112'
    exporting
      output_options = w_op
      gv_bukrs       = p_bukrs
      gv_name        = v_name
      w_bkpf         = w_bkpf
      w_padrc        = w_padrc
      w_badrc        = w_badrc
      w_vadrc        = w_vadrc
    tables
      i_item         = i_fin[].
  if sy-subrc <> 0.
* Implement suitable error handling here
  endif.

endform.                    " DISPLAY_DATA
