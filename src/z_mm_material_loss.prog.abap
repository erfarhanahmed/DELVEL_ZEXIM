*&---------------------------------------------------------------------*
*& Report  Z_MM_MATERIAL_LOSS
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT z_mm_material_loss.

TYPES : BEGIN OF ts_tab,
        iblnr TYPE ikpf-iblnr, " Physical Inventory Document
        bldat TYPE ikpf-bldat, " Document Date in Document
        belnr TYPE bkpf-belnr, " Accounting Document Number
        blart TYPE bkpf-blart, " Document Type
        bwart TYPE mseg-bwart, " Movement Type (Inventory Management)
        budat TYPE ikpf-budat, " Posting date
        hkont TYPE bseg-hkont, " General Ledger Account
        matnr TYPE iseg-matnr, "Material Number
        maktx TYPE makt-maktx, " Material Description
        lgort TYPE iseg-lgort, " Storage Location
        buchm TYPE iseg-buchm, " Book quantity immediately prior to count
        meins TYPE iseg-meins, " Base Unit of Measure
        dmbtr TYPE iseg-dmbtr, " Difference amount in local currency
        waers TYPE iseg-waers, " Currency key
        kostl TYPE bseg-kostl, " Cost Center
        ktext TYPE cskt-ktext, " Cost Center Description
        prctr TYPE mseg-prctr, " Profit Center
        usnaz TYPE iseg-usnaz, " Entered by
        usnad TYPE iseg-usnad, " Approved by
        END OF ts_tab,

        BEGIN OF ts_ikpf,
          werks TYPE ikpf-werks,
          iblnr TYPE ikpf-iblnr,
          bldat TYPE ikpf-bldat,
          budat TYPE ikpf-budat,
          END OF ts_ikpf,

          BEGIN OF ts_bkpf,
            awkey TYPE bkpf-awkey,
            belnr TYPE bkpf-belnr,
            blart TYPE bkpf-blart,
            END OF ts_bkpf,

            BEGIN OF ts_bseg,
              belnr TYPE bseg-belnr,
              buzei TYPE bseg-buzei,
              matnr TYPE bseg-matnr,
              hkont TYPE bseg-hkont,
              kostl TYPE bseg-kostl,
              END OF ts_bseg,

              BEGIN OF ts_iseg,
                iblnr TYPE iseg-iblnr,
                matnr TYPE iseg-matnr,
                lgort TYPE iseg-lgort,
                buchm TYPE iseg-buchm,
                meins TYPE iseg-meins,
                dmbtr TYPE iseg-dmbtr,
                waers TYPE iseg-waers,
                usnaz TYPE iseg-usnaz,
                usnad TYPE iseg-usnad,
                mblnr TYPE iseg-mblnr,
                mjahr TYPE iseg-mjahr,
                awkey TYPE bkpf-awkey,
                END OF ts_iseg,

                BEGIN OF ts_makt,
                matnr TYPE makt-matnr,
                maktx TYPE makt-maktx,
                END OF ts_makt,

                BEGIN OF ts_cskt,
                kostl TYPE cskt-kostl,
                ktext TYPE cskt-ktext,
                END OF ts_cskt,

                BEGIN OF ts_mseg,
                mblnr TYPE mseg-mblnr,
                bwart TYPE mseg-bwart,
                prctr TYPE mseg-prctr,
                END OF ts_mseg.

DATA : it_fcat   TYPE STANDARD TABLE OF lvc_s_fcat,
       it_ikpf   TYPE STANDARD TABLE OF ts_ikpf,
       it_bkpf   TYPE STANDARD TABLE OF ts_bkpf,
       it_iseg   TYPE STANDARD TABLE OF ts_iseg,
       it_mseg   TYPE STANDARD TABLE OF ts_mseg,
       it_bseg   TYPE STANDARD TABLE OF ts_bseg,
       it_makt   TYPE STANDARD TABLE OF ts_makt,
       it_cskt   TYPE STANDARD TABLE OF ts_cskt,
       it_tab    TYPE STANDARD TABLE OF ts_tab,
       wa_fcat   TYPE lvc_s_fcat,
       wa_ikpf   TYPE ts_ikpf,
       wa_bkpf   TYPE ts_bkpf,
       wa_iseg   TYPE ts_iseg,
       wa_mseg   TYPE ts_mseg,
       wa_bseg   TYPE ts_bseg,
       wa_makt   TYPE ts_makt,
       wa_cskt   TYPE ts_cskt,
       wa_tab    TYPE ts_tab,
       v_budat   TYPE ikpf-budat,
       v_werks   TYPE ikpf-werks,
       v_iblnr   TYPE ikpf-iblnr,
       v_kostl   TYPE bseg-kostl,
       v_buzei   TYPE n LENGTH 3,
       v_buzei_tmp   TYPE n LENGTH 3,
       lv_tabix  TYPE sy-tabix,
       v_matnr   TYPE iseg-matnr.

FIELD-SYMBOLS : <wa_iseg> TYPE ts_iseg.


***********************Selection Screen************************
SELECTION-SCREEN:BEGIN OF BLOCK b1.
*SELECT-OPTIONS:s_budat FOR ikpf-budat NO-EXTENSION, "posting date
SELECT-OPTIONS: s_budat FOR v_budat NO-EXTENSION, "posting date
               s_werks FOR  v_werks, " plant
               s_kostl FOR v_kostl, " Cost Center
               s_iblnr FOR  v_iblnr." physical inventory document
SELECTION-SCREEN:END OF BLOCK b1.

" 19 fields

START-OF-SELECTION.

********************* fetching record from table IKPF**************************
  SELECT iblnr bldat budat FROM ikpf
         INTO CORRESPONDING FIELDS OF TABLE it_ikpf
    WHERE budat IN s_budat
     AND  werks IN s_werks
     AND iblnr IN s_iblnr.

********************* fetching record from table ISEG**************************
  IF it_ikpf IS NOT INITIAL.
    SELECT iblnr matnr lgort buchm meins dmbtr waers usnaz usnad mblnr mjahr FROM iseg
          INTO CORRESPONDING FIELDS OF TABLE it_iseg
      FOR ALL ENTRIES IN it_ikpf
         WHERE iblnr = it_ikpf-iblnr.

    DELETE it_iseg WHERE mblnr IS INITIAL.
    LOOP AT it_iseg ASSIGNING <wa_iseg>.
      CONCATENATE <wa_iseg>-mblnr <wa_iseg>-mjahr INTO <wa_iseg>-awkey.
    ENDLOOP.
  ENDIF.


********************** fetching record from table bkpf *************************
  SELECT awkey belnr blart FROM bkpf
         INTO CORRESPONDING FIELDS OF TABLE it_bkpf
      FOR ALL ENTRIES IN it_iseg
       WHERE awkey = it_iseg-awkey.


********************** fetching record from table mseg *************************
  SELECT mblnr bwart prctr FROM mseg
          INTO CORRESPONDING FIELDS OF TABLE it_mseg
    FOR ALL ENTRIES IN it_iseg
     WHERE mblnr = it_iseg-mblnr.

************************* fetching record from table bseg***********************
  SELECT belnr buzei matnr hkont kostl FROM bseg
         INTO CORRESPONDING FIELDS OF TABLE it_bseg
    FOR ALL ENTRIES IN it_bkpf
        WHERE belnr = it_bkpf-belnr
         AND  kostl IN s_kostl
         AND  ktosl = 'GBB'.

************************* fetching record from table makt***********************

  SELECT matnr maktx FROM makt
       INTO CORRESPONDING FIELDS OF TABLE it_makt
    FOR ALL ENTRIES IN it_iseg
       WHERE matnr = it_iseg-matnr.

************************* fetching record from table cskt***********************

  SELECT kostl ktext FROM cskt
     INTO CORRESPONDING FIELDS OF TABLE it_cskt
    FOR ALL ENTRIES IN it_bseg
     WHERE kostl = it_bseg-kostl.

  LOOP AT it_ikpf INTO wa_ikpf.
    CLEAR : wa_iseg, wa_tab , lv_tabix.

    wa_tab-iblnr = wa_ikpf-iblnr.

    LOOP AT it_iseg INTO wa_iseg WHERE iblnr EQ wa_ikpf-iblnr.

      CLEAR : wa_makt, wa_bkpf, wa_bseg, wa_cskt, wa_mseg , v_buzei_tmp.
      lv_tabix = lv_tabix + 1.

*      if v_matnr is INITIAL.
*        v_matnr = wa_iseg-matnr.
*        elseif v_matnr ne wa_iseg-matnr.
*          lv_tabix = 1.
*        endif.

      wa_tab-bldat = wa_ikpf-bldat.
      wa_tab-budat = wa_ikpf-budat.

      wa_tab-matnr = wa_iseg-matnr.
      wa_tab-lgort = wa_iseg-lgort.
      wa_tab-buchm = wa_iseg-buchm.
      wa_tab-meins = wa_iseg-meins.
      wa_tab-dmbtr = wa_iseg-dmbtr.
      wa_tab-waers = wa_iseg-waers.
      wa_tab-usnaz = wa_iseg-usnaz.
      wa_tab-usnad = wa_iseg-usnad.

      READ TABLE it_makt INTO wa_makt WITH KEY matnr = wa_iseg-matnr.
      IF sy-subrc EQ 0.
        wa_tab-maktx = wa_makt-maktx.
      ENDIF.

      READ TABLE it_bkpf INTO wa_bkpf WITH KEY awkey = wa_iseg-awkey.
      IF sy-subrc EQ 0.
        wa_tab-belnr = wa_bkpf-belnr.
        wa_tab-blart = wa_bkpf-blart.

        v_buzei_tmp = lv_tabix * 2.
        READ TABLE it_bseg INTO wa_bseg WITH KEY belnr = wa_bkpf-belnr
                                                 buzei = v_buzei_tmp
                                                 matnr = wa_iseg-matnr.
        IF sy-subrc EQ 0.
          wa_tab-hkont = wa_bseg-hkont.
          wa_tab-kostl = wa_bseg-kostl.

          READ TABLE it_cskt INTO wa_cskt WITH KEY kostl = wa_bseg-kostl.
          IF sy-subrc EQ 0.
            wa_tab-ktext = wa_cskt-ktext.
          ENDIF.

        ENDIF.
      ENDIF.

      READ TABLE it_mseg INTO wa_mseg WITH KEY mblnr = wa_iseg-mblnr.
      IF sy-subrc EQ 0.
        wa_tab-bwart = wa_mseg-bwart.
        wa_tab-prctr = wa_mseg-prctr.
      ENDIF.

      APPEND wa_tab TO it_tab.
      CLEAR wa_tab.
    ENDLOOP.
  ENDLOOP.


  PERFORM display_output.
FORM display_output.

  PERFORM prepare_fieldcatalog USING 'IBLNR' "1
                                     'PI Document'
                                     'PI Document'
                                     'PI Document'
                                     '1'
                                     '10'.

  PERFORM prepare_fieldcatalog USING 'BLDAT' "2
                                     'Document Date'
                                     'Document Date'
                                     'Document Date'
                                     '2'
                                     '10'.

  PERFORM prepare_fieldcatalog USING 'BELNR' "3
                                     'Accounting Document'
                                     'Accounting Document'
                                     'Accounting Document'
                                     '3'
                                     '10'.

  PERFORM prepare_fieldcatalog USING 'BLART' "4
                                     'Document Type'
                                     'Document Type'
                                     'Document Type'
                                     '4'
                                     '2'.

  PERFORM prepare_fieldcatalog USING 'BWART' "5
                                     'Movement Type'
                                     'Movement Type'
                                     'Movement Type'
                                     '5'
                                     '3'.

  PERFORM prepare_fieldcatalog USING 'BUDAT' "6
                                     'Posting Date'
                                     'Posting Date'
                                     'Posting Date'
                                     '6'
                                     '10'.

  PERFORM prepare_fieldcatalog USING 'HKONT' "7
                                     'GL Account'
                                     'GL Account'
                                     'GL Account'
                                     '7'
                                     '10'.

  PERFORM prepare_fieldcatalog USING 'MATNR' "8
                                     'Material Code'
                                     'Material Code'
                                     'Material Code'
                                     '8'
                                     '18'.

  PERFORM prepare_fieldcatalog USING 'MAKTX' "9
                                     'Material Description'
                                     'Material Description'
                                     'Material Description'
                                     '9'
                                     '40'.

  PERFORM prepare_fieldcatalog USING 'LGORT' "10
                                     'Storage Location'
                                     'Storage Location'
                                     'Storage Location'
                                     '10'
                                     '4'.

  PERFORM prepare_fieldcatalog USING 'BUCHM' "11
                                     'Qty'
                                     'Qty'
                                     'Qty'
                                     '11'
                                     '18'.

  PERFORM prepare_fieldcatalog USING 'MEINS' "12
                                     'Unit'
                                     'Unit'
                                     'Unit'
                                     '12'
                                     '3'.

  PERFORM prepare_fieldcatalog USING 'DMBTR' "13
                                     'Amount'
                                     'Amount'
                                     'Amount'
                                     '13'
                                     '16'.

  PERFORM prepare_fieldcatalog USING 'WAERS' "14
                                     'Currency'
                                     'Currency'
                                     'Currency'
                                     '14'
                                     '5'.

  PERFORM prepare_fieldcatalog USING 'KOSTL' "15
                                     'Cost Center'
                                     'Cost Center'
                                     'Cost Center'
                                     '15'
                                     '10'.

  PERFORM prepare_fieldcatalog USING 'KTEXT' "16
                                     'Cost Center Description'
                                     'Cost Center Description'
                                     'Cost Center Description'
                                     '16'
                                     '20'.

  PERFORM prepare_fieldcatalog USING 'PRCTR' "17
                                     'Profit Center'
                                     'Profit Center'
                                     'Profit Center'
                                     '17'
                                     '10'.

  PERFORM prepare_fieldcatalog USING 'USNAZ' "18
                                     'Entered By'
                                     'Entered By'
                                     'Entered By'
                                     '18'
                                     '12'.

  PERFORM prepare_fieldcatalog USING 'USNAD' "19
                                     'Approved By'
                                     'Approved By'
                                     'Approved By'
                                     '19'
                                     '12'.

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY_LVC'
    EXPORTING
      i_callback_program = sy-repid
      i_structure_name   = 'IT_TAB'
      it_fieldcat_lvc    = it_fcat
    TABLES
      t_outtab           = it_tab
    EXCEPTIONS
      program_error      = 1
      OTHERS             = 2.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

ENDFORM.

FORM prepare_fieldcatalog  USING pv_fieldname
                                 pv_l_text
                                 pv_m_text
                                 pv_s_text
                                 pv_col_pos
                                 pv_output_len.
  CLEAR:wa_fcat.
  wa_fcat-fieldname = pv_fieldname.
  wa_fcat-scrtext_l = pv_l_text.
  wa_fcat-scrtext_m = pv_m_text.
  wa_fcat-scrtext_s = pv_s_text.
  wa_fcat-col_pos   = pv_col_pos..
  wa_fcat-outputlen = pv_output_len.
  wa_fcat-no_zero   = 'X'.
  wa_fcat-col_opt   = 'X'.
  wa_fcat-lowercase = 'X'.
  APPEND wa_fcat TO it_fcat.
ENDFORM.
