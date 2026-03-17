*&---------------------------------------------------------------------*
*&  Include           Z_L_MM_PURCHASE_ORDER_E02_GST
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Form  PERPARE_FINAL_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*

FORM perpare_final_data .
  DATA : v_lines TYPE i.

* Move Header details
  MOVE : wa_ekko-ebeln     TO wa_head-ebeln,
         wa_ekko-bedat     TO wa_head-bedat,
         wa_ekko-kdatb     TO wa_head-kdatb,   "" added on 25.01.2014
         wa_ekko-kdate     TO wa_head-kdate,   "" added on 25.01.2014
         wa_ekko-pincr     TO wa_head-pincr,   "" added on 25.01.2014
         wa_ekko-bukrs     TO wa_head-bukrs,
         wa_ekko-lifnr     TO wa_head-lifnr,
         wa_ekko-zterm     TO wa_head-zterm,
         wa_ekko-waers     TO wa_head-waers,
         wa_ekko-ihran     TO wa_head-ihran,
         wa_ekko-ihrez     TO wa_head-ihrez,
         wa_ekko-unsez     TO wa_head-unsez,
         wa_ekko-inco1     TO wa_head-inco1,
         wa_ekko-inco2     TO wa_head-inco2,
         wa_lfa1-stceg     TO wa_head-stceg,
         wa_ekko-telf1     TO wa_head-telf1,
         wa_ekko-memory    TO wa_head-memory,
         wa_ekko-memorytype TO wa_head-memorytype,
         wa_ekko-reswk    TO wa_head-reswk,       "Added by VSE 12-08-2025
         wa_ekko-bsart    TO wa_head-bsart,
         wa_vexc-j_1icstno TO wa_head-vcstno,
         wa_vexc-j_1ilstno TO wa_head-vlstno,
         wa_vexc-j_1isern  TO wa_head-vserno,
         wa_vexc-j_1ipanno TO wa_head-vpanno,
         wa_pexc-j_1icstno TO wa_head-pcstno,
         wa_pexc-j_1ilstno TO wa_head-plstno,
         wa_pexc-j_1isern  TO wa_head-pserno,
         wa_pexc-j_1iexcd  TO wa_head-peccno,
         wa_pexc-j_1ipanno TO wa_head-ppanno.


*****************************27.01.2014

  READ TABLE it_t052u INTO wa_t052u WITH KEY zterm = wa_ekko-zterm.
  IF sy-subrc IS INITIAL.
    MOVE : wa_t052u-text1 TO wa_head-text1.
  ENDIF.


  READ TABLE it_ekpo INTO wa_ekpo WITH KEY lblkz = 'X'.
  IF sy-subrc EQ 0.
    IF wa_ekpo-emlif NE space.
      MOVE : wa_ekpo-emlif TO wa_head-emlif.
    ELSEIF wa_ekpo-adrn2 NE space.
      SELECT SINGLE lifnr FROM lfa1
        INTO wa_head-emlif WHERE adrnr = wa_ekpo-adrn2.
    ENDIF.

  ELSE.
    MOVE : wa_ekpo-werks TO wa_head-pemlif.
  ENDIF.
*
*  SELECT SINGLE text1 FROM t007s
*               INTO wa_head-taxcode WHERE spras = sy-langu
*                                      AND kalsm = '1TAXIN'
*                                      AND mwskz = wa_ekpo-mwskz.

  BREAK pmg-bp.
  LOOP AT it_ekpo INTO wa_ekpo.
    MOVE :  wa_ekpo-ebeln TO wa_item-ebeln,
            wa_ekpo-ebelp TO wa_item-ebelp,
            wa_ekpo-txz01 TO wa_item-txz01,
            wa_ekpo-matnr TO wa_item-matnr,
            wa_ekpo-werks TO wa_item-werks,
            wa_ekpo-ktmng TO wa_item-ktmng,
            wa_ekpo-menge TO wa_item-menge,
            wa_ekpo-meins TO wa_item-meins,
            wa_ekpo-pstyp TO wa_item-pstyp,
            wa_ekpo-werks TO wa_head-werks,
            wa_ekpo-netwr TO wa_item-netwr1.

*************************ADDED BY RAJABABU DATE : 22-03-2022********************************
    READ TABLE it_t001w INTO wa_t001w WITH KEY werks = wa_ekpo-werks.
    IF sy-subrc = 0.
      READ TABLE it_adrc INTO wa_adrc WITH KEY addrnumber = wa_t001w-adrnr.
      IF wa_adrc-region IS NOT INITIAL.
        MOVE : wa_adrc-region TO wa_head-region.
      ENDIF.
    ENDIF.
*********************************************************************************************

    wa_head-taxcode = wa_ekpo-mwskz.
    IF wa_ekpo-banfn IS NOT INITIAL.
      MOVE : wa_ekpo-banfn TO wa_head-unsez.
    ENDIF.
    i_eket[] = it_eket[].
    DELETE i_eket WHERE ebeln EQ wa_ekpo-ebeln
                    AND ebelp NE wa_ekpo-ebelp.
    DESCRIBE TABLE i_eket LINES v_lines.

    IF v_lines LE 1.
      READ TABLE it_eket INTO wa_eket WITH KEY ebeln = wa_ekpo-ebeln
                                               ebelp = wa_ekpo-ebelp.
      IF sy-subrc EQ 0.
        MOVE : wa_eket-eindt TO wa_item-eindt.
      ENDIF.
      DELETE it_eket WHERE ebeln EQ wa_ekpo-ebeln
                       AND ebelp EQ wa_ekpo-ebelp.
    ELSE.
      CLEAR : wa_item-menge.
    ENDIF.




**********************end added

* Read Price details.
**    DATA v_lifnr TYPE konv-lifnr.
    DATA v_lifnr TYPE prcd_elements-lifnr.
**    READ TABLE it_konv INTO wa_konv WITH KEY kposn = ''
    READ TABLE it_prcd_elements INTO wa_prcd_elements WITH KEY kposn = ''
       kschl+0(2) = 'ZF'.
    IF sy-subrc EQ 0.
**      v_lifnr = wa_konv-lifnr.
      v_lifnr = wa_prcd_elements-lifnr.
    ENDIF.
**    LOOP AT it_konv INTO wa_konv WHERE kposn = wa_ekpo-ebelp.
    LOOP AT it_prcd_elements INTO wa_prcd_elements WHERE kposn = wa_ekpo-ebelp.
**      CASE wa_konv-kschl.
      CASE wa_prcd_elements-kschl.
        WHEN 'ZB40' OR 'ZB20' OR 'ZB30' OR 'Z012'OR 'P101'.. " BASIC PRICE
          PERFORM build_price_stru USING  WA_prcd_elements "wa_konv "WA_prcd_elements"
                                   CHANGING  wa_item-bp_kbetr
                                             wa_item-bp_kwert
                                             wa_item-bp_krech.
* Begin of change as per issue 2016000175
          IF wa_ekpo-retpo EQ 'X'.
            IF wa_item-bp_kwert LT 0.
              wa_item-bp_kwert = wa_item-bp_kwert * -1.
            ENDIF.
          ENDIF.
* End of change as per issue 2016000175

        WHEN 'ZD10' OR 'ZD15' OR 'ZD20' OR 'ZD30' OR 'ZD31' OR
             'ZD32' OR 'ZD33' OR 'ZD35' OR 'P101'.

**          wa_konv-kwert = wa_konv-kwert * -1.
**          wa_konv-kbetr = wa_konv-kbetr * -1.
          WA_prcd_elements-kwert = WA_prcd_elements-kwert * -1.
          WA_prcd_elements-kbetr = WA_prcd_elements-kbetr * -1.

          PERFORM build_price_stru USING WA_prcd_elements "wa_konv
                                   CHANGING  wa_item-dc_kbetr
                                             wa_item-dc_kwert
                                             wa_item-dc_krech.

        WHEN 'ZF35' OR 'ZF30'.
          IF v_lifnr IS NOT INITIAL.
            IF  wa_head-lifnr = WA_prcd_elements-lifnr." wa_konv-lifnr.
              wa_item-fright = WA_prcd_elements-KBetR. "wa_konv-kbetr / 10.
              wa_item-frightv = WA_prcd_elements-kwert."wa_konv-kwert.
            ENDIF.
          ENDIF.
        WHEN 'ZF15' OR 'ZF10' OR 'ZF11' OR 'ZF12'  OR 'ZF20'
              OR 'ZF21'  OR 'ZF22'.
          IF v_lifnr IS NOT INITIAL.
            IF  wa_head-lifnr = WA_prcd_elements-lifnr."wa_konv-lifnr.
              wa_item-fright = WA_prcd_elements-kbetr."wa_konv-kbetr.
              wa_item-frightv = WA_prcd_elements-kwert. "wa_konv-kwert.
            ENDIF.
          ENDIF.
        WHEN 'ZC15' OR 'ZC35'.                     "added on 9.4.2018
          IF  wa_head-lifnr = WA_prcd_elements-lifnr. "wa_konv-lifnr.
            wa_item-comv = WA_prcd_elements-kwert."wa_konv-kwert.
            wa_item-com = WA_prcd_elements-kbetr. "wa_konv-kbetr.
          ENDIF.



        WHEN 'ZP30'.
          wa_item-pfr = WA_prcd_elements-kbetr."wa_konv-kbetr / 10.
          wa_item-pfv = WA_prcd_elements-kwert."wa_konv-kwert.
        WHEN 'ZP15' OR 'ZP10' OR 'ZP20' OR 'ZP40' OR 'ZP50'.
          wa_item-pfr = WA_prcd_elements-kbetr."wa_konv-kbetr / 10.
          wa_item-pfv = WA_prcd_elements-kwert."wa_konv-kwert.
      ENDCASE.
    ENDLOOP.

    LOOP AT it_komv INTO wa_komv WHERE kposn = wa_ekpo-ebelp.
      CASE wa_komv-kschl.
        WHEN 'JICG'.
          wa_item-cgstr = wa_komv-kbetr / 10.
          wa_item-cgstv = wa_komv-kwert.
        WHEN 'JISG'.
          wa_item-sgstr = wa_komv-kbetr / 10.
          wa_item-sgstv = wa_komv-kwert.
        WHEN 'JIIG'.
          wa_item-igstr = wa_komv-kbetr / 10.
          wa_item-igstv = wa_komv-kwert.
        WHEN 'JIUG'.
          wa_item-ugstr = wa_komv-kbetr / 10.
          wa_item-ugstv = wa_komv-kwert.
* ADDED ON 30102017
        WHEN 'JCIV'.
          wa_item-cessr = wa_komv-kbetr / 10.
          wa_item-cessv = wa_komv-kwert.
        WHEN 'JCNV'.
          wa_item-cessr = wa_komv-kbetr / 10.
          wa_item-cessv = wa_komv-kwert.
*ENDED ON 30102017
**           Added on 270318 304170
        WHEN 'JCIS'.
          wa_item-cessr = wa_komv-kbetr / 10.
          wa_item-cessv = wa_komv-kwert.
        WHEN 'JCIN'.
          wa_item-cessr = wa_komv-kbetr / 10.
          wa_item-cessv = wa_komv-kwert.
**
      ENDCASE.
    ENDLOOP.


*    READ TABLE it_MBEW INTO wa_MBEW WITH KEY matnr = wa_item-matnr.
*    DATA :  rate_zub1 TYPE mbew-stprs.
*    IF  wa_mbew-vprsv = 'S'.
*      rate_zub1 = wa_MBEW-stprs.
*    ELSEIF wa_mbew-vprsv = 'V'.
*      rate_zub1 = wa_MBEW-verpr.
*    ENDIF.
*    wa_item-stprs = rate_zub1.


*    IF wa_head-bsart = 'ZUB1'.                       " ADDED by VSE 29-08-25
*      Wa_item-bp_kwert =  wa_item-menge * wa_item-stprs.
*      wa_item-netwr = Wa_item-bp_kwert - wa_item-dc_kwert.
*    ELSE.
*      wa_item-netwr = wa_item-bp_kwert - wa_item-dc_kwert.
*    ENDIF.
*
*    IF wa_item-netwr < 0.
*      wa_item-netwr = 0.
*    ENDIF.

    wa_item-netwr = wa_item-bp_kwert - wa_item-dc_kwert.


    APPEND wa_item TO it_item.
    CLEAR : wa_item.
    IF wa_ekko-bsart EQ 'ZNB6'.
      PERFORM build_po_components.
    ELSEIF wa_ekko-bsart EQ 'ZNB3'.
      PERFORM build_service_details.
    ENDIF.

  ENDLOOP.
*  sort it_tax by kposn.
  DELETE it_tax WHERE kposn EQ space.
  REFRESH i_eket.
  i_eket[] = it_eket[].
*Update footer text.
  CALL FUNCTION 'READ_TEXT'
    EXPORTING
      id                      = 'ST'
      language                = sy-langu
      name                    = 'ZPOFT'
      object                  = 'TEXT'
    TABLES
      lines                   = it_line
    EXCEPTIONS
      id                      = 1
      language                = 2
      name                    = 3
      not_found               = 4
      object                  = 5
      reference_check         = 6
      wrong_access_to_archive = 7
      OTHERS                  = 8.
  IF sy-subrc EQ 0.
    LOOP AT it_line INTO wa_line.
      READ TABLE it_tax INTO wa_tax INDEX sy-tabix.
      IF sy-subrc EQ 0.
        MOVE : wa_line-tdline TO wa_tax-ftext.
        MODIFY it_tax FROM wa_tax INDEX sy-tabix TRANSPORTING ftext.

*        sort it_tax ."by kposn ascending.
        CLEAR : wa_tax.

      ELSE.
        MOVE : sy-tabix TO wa_tax-kposn,
               wa_line-tdline TO wa_tax-ftext.
        APPEND wa_tax TO it_tax.
        CLEAR : wa_tax.

      ENDIF.
    ENDLOOP.
  ENDIF.
************ADDED ON 28.01.2014
*  DELETE ADJACENT DUPLICATES FROM it_item COMPARING srvpos.
ENDFORM.                    " PERPARE_FINAL_DATA
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM display_data .

*  IF wa_ekko-frgke      EQ 'I' OR
*     wa_ekko-frgsx      EQ ''.
  IF wa_head-memorytype IS INITIAL.
    IF wa_ekko-bstyp EQ 'F'.
      IF sy-tcode EQ 'ME9F'.
        CLEAR wa_opt-tdnoprint.
      ELSE.
        wa_opt-tdnoprint = 'X'.
      ENDIF.

      IF wa_ekko-frgsx IS NOT INITIAL.
        IF wa_ekko-frgke NE 'I'.
          DATA:v_frgke TYPE ekko-frgke.
          v_frgke = wa_ekko-frgke.
          EXPORT v_frgke TO MEMORY ID 'ZREL'.
*


          v_fname = 'Z_SSF_DOMESTIC_PO_GST'.
          CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
            EXPORTING
              formname           = v_fname
            IMPORTING
              fm_name            = v_fm_name
            EXCEPTIONS
              no_form            = 1
              no_function_module = 2
              OTHERS             = 3.
          IF sy-subrc <> 0.

          ENDIF.

          CALL FUNCTION v_fm_name " '/1BCDWB/SF00000163'
            EXPORTING
              output_options = wa_opt
              wa_head        = wa_head
              wa_erev        = wa_erev
            TABLES
              it_item        = it_item[]
              it_tax         = it_tax[]
              it_cdoc        = i_cdoc[]
              it_eket        = i_eket[]
*             EXCEPTIONS
*             FORMATTING_ERROR           = 1
*             INTERNAL_ERROR = 2
*             SEND_ERROR     = 3
*             USER_CANCELED  = 4
*             OTHERS         = 5
            .
          IF sy-subrc <> 0.
* Implement suitable error handling here
          ENDIF.



        ELSE.
          v_fname = 'Z_SSF_DOMESTIC_PO_GST'.
          CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
            EXPORTING
              formname           = v_fname
            IMPORTING
              fm_name            = v_fm_name
            EXCEPTIONS
              no_form            = 1
              no_function_module = 2
              OTHERS             = 3.
          IF sy-subrc <> 0.

          ENDIF.
          CALL FUNCTION v_fm_name " '/1BCDWB/SF00000163'
            EXPORTING
              wa_head          = wa_head
              wa_erev          = wa_erev
            TABLES
              it_item          = it_item[]
              it_tax           = it_tax[]
              it_cdoc          = i_cdoc[]
              it_eket          = i_eket[]
            EXCEPTIONS
              formatting_error = 1
              internal_error   = 2
              send_error       = 3
              user_canceled    = 4
              OTHERS           = 5.
          IF sy-subrc <> 0.
* Implement suitable error handling here
          ENDIF.

        ENDIF.
      ELSE.
        v_fname = 'Z_SSF_DOMESTIC_PO_GST'.
        CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
          EXPORTING
            formname           = v_fname
          IMPORTING
            fm_name            = v_fm_name
          EXCEPTIONS
            no_form            = 1
            no_function_module = 2
            OTHERS             = 3.
        IF sy-subrc <> 0.

        ENDIF.

        CLEAR : wa_opt.

        IF wa_head-memorytype IS NOT INITIAL.
          wa_opt-tdnoprint = 'X'.
        ENDIF.

        CALL FUNCTION v_fm_name    "'/1BCDWB/SF00000002'
          EXPORTING
            output_options   = wa_opt
            wa_head          = wa_head
            wa_erev          = wa_erev
          TABLES
            it_item          = it_item[]
            it_tax           = it_tax[]
            it_cdoc          = i_cdoc[]
            it_eket          = i_eket[]
          EXCEPTIONS
            formatting_error = 1
            internal_error   = 2
            send_error       = 3
            user_canceled    = 4
            OTHERS           = 5.
        IF sy-subrc <> 0.
* Implement suitable error handling here
        ENDIF.

      ENDIF.
*    ENDIF.

    ENDIF.
  ENDIF.
*  ENDIF.
  FREE : v_kalsm, v_fname,  v_menge, v_fm_name, it_ekpo, it_prcd_elements, i_prcd_elements," it_konv, i_konv ,
  it_eket, it_esll, i_esll , it_eslh, it_komv, it_line, it_item, it_comp,
  it_tax , wa_ekko, wa_ekpo, wa_eket,  wa_esll, w_esll , wa_eslh, wa_prcd_elements,"wa_konv,
  wa_pexc, wa_vexc, wa_lfa1, wa_komk, wa_komp, wa_komv, wa_line, wa_head,
  wa_item, wa_comp, wa_tax , wa_opt, it_cdoc, i_cdoc, wa_cdoc, w_cdoc.

ENDFORM.                    " DISPLAY_DATA

*&---------------------------------------------------------------------*
*&      Form  BUILD_PRICE_STRU
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM build_price_stru  USING  p_wa_prcd_elements TYPE prcd_elements "t_prcd_elements " p_wa_konv TYPE t_konv
                       CHANGING wa_item_kbetr TYPE zstmm_item_gst-bp_kbetr "prcd_elements-kbetr"konv-kbetr
                                wa_item_kwert TYPE zstmm_item_gst-bp_kwert"prcd_elements-kwert"konv-kwert
                                wa_item_krech TYPE zstmm_item-bp_krech.

  CASE p_wa_prcd_elements-krech."p_wa_konv-krech.
    WHEN 'A'.
      wa_item_kbetr = p_wa_prcd_elements-kbetr." p_wa_konv-kbetr / 10.
      wa_item_krech = '%'.
      wa_item_kwert = p_wa_prcd_elements-kwert."p_wa_konv-kwert.

    WHEN 'B'.
      wa_item_kwert = p_wa_prcd_elements-kwert. " p_wa_konv-kwert.

    WHEN 'C'.

      wa_item_kbetr = p_wa_prcd_elements-kbetr / p_wa_prcd_elements-kpein." p_wa_konv-kbetr / p_wa_konv-kpein.
      v_menge = wa_ekpo-menge.
**      IF p_wa_konv-kmein NE wa_ekpo-meins.
      IF p_wa_prcd_elements-kmein NE wa_ekpo-meins.
        CALL FUNCTION 'MD_CONVERT_MATERIAL_UNIT'
          EXPORTING
            i_matnr              = wa_ekpo-matnr
            i_in_me              = wa_ekpo-meins
            i_out_me             = p_wa_prcd_elements-kmein "p_wa_konv-kmein
            i_menge              = v_menge
          IMPORTING
            e_menge              = v_menge
          EXCEPTIONS
            error_in_application = 1
            error                = 2
            OTHERS               = 3.
        IF sy-subrc <> 0.
        ENDIF.
*        wa_item_kbetr = wa_item_kbetr * v_menge.
      ENDIF.
      wa_item_kwert = p_wa_prcd_elements-kwert."p_wa_konv-kwert.

      CONCATENATE 'Per 1'  wa_ekpo-meins INTO wa_item_krech SEPARATED BY space.


  ENDCASE.

********************************************ADDED ON 31.01.2014
*BREAK PMG-BP.
  DATA : v_text1 TYPE char6,
         v_text2 TYPE char6.
  LOOP AT it_komv INTO wa_komv WHERE kposn = wa_item-ebelp.
    wa_komv-kbetr = wa_komv-kbetr / 10.
    MOVE : wa_komv-kbetr TO wa_tax-kbetr.
    CONDENSE wa_tax-kbetr.
    wa_tax-krech = '%'.

    CASE wa_komv-kschl.
      WHEN 'JVCS'.
        MOVE wa_komv-kbetr TO wa_item-kbetr1.
        wa_item-text1 = 'JVCS'.



      WHEN 'JVRD'.
        MOVE wa_komv-kbetr TO wa_item-kbetr1.

        wa_item-text1 = 'JVRD'.

    ENDCASE.


  ENDLOOP.
********************************************END ADDED

ENDFORM.                    " BUILD_PRICE_STRU
