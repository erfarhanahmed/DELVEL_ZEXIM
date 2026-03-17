*&---------------------------------------------------------------------*
*& Report  Z_FI_CUSTOMER_WISE
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT z_fi_customer_wise.

*********************Types Decalaration************************
TYPES:BEGIN OF ts_t005t,
       land1   TYPE t005t-land1,
       landx50 TYPE t005t-landx50,
      END OF ts_t005t,

      BEGIN OF ts_ce11000,
        perio TYPE ce11000-perio,
        gjahr TYPE ce11000-gjahr,
        kndnr TYPE ce11000-kndnr,
        artnr TYPE ce11000-artnr,
        rbeln TYPE bkpf-xblnr,
        land1 TYPE ce11000-land1,
        absmg TYPE ce11000-absmg,
        erlos TYPE ce11000-erlos,
        vrprs TYPE ce11000-vrprs,
      END OF ts_ce11000,

      BEGIN OF ts_output,
        landx50  TYPE t005t-landx50,
        kndnr    TYPE ce11000-kndnr,
        name1    TYPE kna1-name1,
        artnr    TYPE ce11000-artnr,
        maktx    TYPE makt-maktx,
        erlos    TYPE ce11000-erlos,
        dbk_amt  TYPE bseg-dmbtr,
        meis_amt TYPE bseg-dmbtr,
        rodtep1  TYPE bseg-dmbtr,
        rodtep2  TYPE bseg-dmbtr,
        tot_amt  TYPE bseg-dmbtr,
        absmg    TYPE ce11000-absmg,
        vrprs    TYPE ce11000-vrprs,
        gross    TYPE bseg-dmbtr,
      END OF ts_output,

      BEGIN OF ts_bkpf,
        belnr TYPE bkpf-belnr,
        gjahr TYPE bkpf-gjahr,
        xblnr TYPE bkpf-xblnr,
      END OF ts_bkpf,

      BEGIN OF ts_bseg,
        belnr TYPE bseg-belnr,
        gjahr TYPE bseg-gjahr,
        dmbtr TYPE bseg-dmbtr,
      END OF ts_bseg,

      BEGIN OF ts_kna1,
        kunnr TYPE kna1-kunnr,
        name1 TYPE kna1-name1,
      END OF ts_kna1,

      BEGIN OF ts_makt,
        matnr TYPE makt-matnr,
        maktx TYPE makt-maktx,
      END OF ts_makt.

**********************Data Decalaration************************
DATA:it_ce11000     TYPE STANDARD TABLE OF ts_ce11000,
     it_ce11000_tmp TYPE STANDARD TABLE OF ts_ce11000,
     it_t005t       TYPE STANDARD TABLE OF ts_t005t,
     it_bkpf_dbk    TYPE STANDARD TABLE OF ts_bkpf,
     it_bkpf_meis   TYPE STANDARD TABLE OF ts_bkpf,
     it_bseg_dbk    TYPE STANDARD TABLE OF ts_bseg,
     it_bseg_meis   TYPE STANDARD TABLE OF ts_bseg,
     it_output      TYPE STANDARD TABLE OF ts_output,
     it_fcat        TYPE STANDARD TABLE OF lvc_s_fcat,
     it_kna1        TYPE STANDARD TABLE OF ts_kna1,
     it_makt        TYPE STANDARD TABLE OF ts_makt,
     wa_kna1        TYPE ts_kna1,
     wa_makt        TYPE ts_makt,
     wa_ce11000     TYPE ts_ce11000,
     wa_ce11000_tmp TYPE ts_ce11000,
     wa_t005t       TYPE ts_t005t,
     wa_bkpf_dbk    TYPE ts_bkpf,
     wa_bkpf_meis   TYPE ts_bkpf,
     wa_bseg_dbk    TYPE ts_bseg,
     wa_bseg_meis   TYPE ts_bseg,
     wa_output      TYPE ts_output,
     wa_fcat        TYPE lvc_s_fcat,
     v_land1        TYPE ce11000-land1,
     v_perio        TYPE ce11000-perio,
     v_index        TYPE sy-tabix,
     v_rbeln       TYPE ce11000-rbeln.

***********************Selection Screen************************
SELECTION-SCREEN:BEGIN OF BLOCK b1.
SELECT-OPTIONS:s_land1 FOR v_land1 ,
               s_perio FOR v_perio OBLIGATORY.
SELECTION-SCREEN:END OF BLOCK b1.

*********************Start-of-Selection*************************
*Fetch data
PERFORM fetch_data.

CHECK it_ce11000 IS NOT INITIAL.
*Prepare final output
PERFORM prepare_output.

*Prepare fieldcatalog and display output
PERFORM display_output.

*&---------------------------------------------------------------------*
*&      Form  FETCH_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fetch_data .
*Fetch Country Descripttion
  SELECT land1
         landx50
         FROM t005t
         INTO TABLE it_t005t
         WHERE spras = sy-langu
         AND   land1 IN s_land1.
  IF sy-subrc = 0.
    SORT it_t005t BY land1.
  ENDIF.

*Fetch data from CE11000
  SELECT perio
         gjahr
         kndnr
         artnr
         rbeln
         land1
         absmg
         erlos
         vrprs
         FROM ce11000
         INTO TABLE it_ce11000
         WHERE perio IN s_perio
         AND   land1 IN s_land1
         AND   kndnr NE space.
  IF sy-subrc = 0.

**** temp changes
*    SORT it_ce11000 BY land1 kndnr artnr.
    SORT it_ce11000 BY land1 kndnr artnr rbeln.
**** temp changes
  ENDIF.

  IF it_ce11000 IS INITIAL.
    MESSAGE 'No data found for selection criteria' TYPE 'I'.
    RETURN.
  ENDIF.

*Get data into temp table
  it_ce11000_tmp = it_ce11000.
  SORT it_ce11000_tmp BY rbeln.
  DELETE ADJACENT DUPLICATES FROM it_ce11000_tmp COMPARING rbeln.
  IF it_ce11000_tmp IS NOT INITIAL.
*Fetch data form DBK amount
    SELECT belnr
           gjahr
           xblnr
           FROM bkpf
           INTO TABLE it_bkpf_dbk
           FOR ALL ENTRIES IN it_ce11000_tmp
           WHERE gjahr  = it_ce11000_tmp-gjahr
           AND   xblnr  = it_ce11000_tmp-rbeln.
    IF it_bkpf_dbk IS NOT INITIAL.
      SORT it_bkpf_dbk BY belnr gjahr.

*Fetch data from BSEG
      SELECT belnr
             gjahr
             dmbtr
             FROM bseg
             INTO TABLE it_bseg_dbk
             FOR ALL ENTRIES IN  it_bkpf_dbk
             WHERE belnr = it_bkpf_dbk-belnr
             AND   gjahr = it_bkpf_dbk-gjahr

**** Consider hkont : 32010150 only - start
*             AND   ( gjahr = '2018' AND hkont = '0024540100' OR
*                     gjahr = '2019' AND hkont = '0024540110' OR
*                     gjahr = '2020' AND hkont = '0024540111' ).
             AND bschl = '50'
             AND hkont = '0032010150'.
**** Consider hkont : 32010150 only - end

      IF sy-subrc = 0.
        SORT it_bseg_dbk BY belnr gjahr.
      ENDIF.

*Fetch data form MEIS amount
      SELECT belnr
             gjahr
             xblnr
             FROM bkpf
             INTO TABLE it_bkpf_meis
             FOR ALL ENTRIES IN it_ce11000_tmp
             WHERE gjahr  = it_ce11000_tmp-gjahr
             AND   xblnr  = it_ce11000_tmp-rbeln.
      IF it_bkpf_dbk IS NOT INITIAL.
        SORT it_bkpf_meis BY belnr gjahr.

*Fetch data from BSEG
        SELECT belnr
               gjahr
               dmbtr
               FROM bseg
               INTO TABLE it_bseg_meis
               FOR ALL ENTRIES IN  it_bkpf_meis
               WHERE belnr = it_bkpf_meis-belnr
               AND   gjahr = it_bkpf_meis-gjahr

**** Consider hkont : 32010085 only - start
*               AND   ( gjahr = '2018' AND hkont = '0024540030' OR
*                       gjahr = '2019' AND hkont = '0024540040' OR
*                       gjahr = '2020' AND hkont = '0024540041' ).
               AND bschl = '50'
               AND hkont = '0032010085'.
**** Consider hkont : 32010085 only - end

        IF sy-subrc = 0.
          SORT it_bseg_meis BY belnr gjahr.
        ENDIF.
      ENDIF.
    ENDIF.
    REFRESH:it_ce11000_tmp.
  ENDIF.

*Get data into temp table
  it_ce11000_tmp = it_ce11000.
  SORT it_ce11000_tmp BY kndnr.
  DELETE ADJACENT DUPLICATES FROM it_ce11000_tmp COMPARING kndnr.
  IF it_ce11000_tmp IS NOT INITIAL.
    SELECT kunnr
           name1
           FROM kna1
           INTO TABLE it_kna1
           FOR ALL ENTRIES IN it_ce11000_tmp
           WHERE kunnr = it_ce11000_tmp-kndnr.
    IF sy-subrc = 0.
      SORT it_kna1 BY kunnr.
    ENDIF.
    REFRESH: it_ce11000_tmp.
  ENDIF.

*Get data into temp table
  it_ce11000_tmp = it_ce11000.
  SORT it_ce11000_tmp BY artnr.
  DELETE ADJACENT DUPLICATES FROM it_ce11000_tmp COMPARING artnr.
  IF it_ce11000_tmp IS NOT INITIAL.
    SELECT matnr
           maktx
           FROM makt
           INTO TABLE it_makt
           FOR ALL ENTRIES IN it_ce11000_tmp
           WHERE matnr = it_ce11000_tmp-artnr.
    IF sy-subrc = 0.
      SORT it_makt BY matnr.
    ENDIF.
    REFRESH: it_ce11000_tmp.
  ENDIF.
ENDFORM.                    " FETCH_DATA
*&---------------------------------------------------------------------*
*&      Form  PREPARE_OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM prepare_output .

  LOOP AT it_ce11000 INTO wa_ce11000.
    v_index = sy-tabix + 1.

    READ TABLE it_t005t INTO wa_t005t WITH KEY land1 = wa_ce11000-land1
                                               BINARY SEARCH.
    IF sy-subrc = 0.
      wa_output-landx50 = wa_t005t-landx50.
    ENDIF.

    wa_output-kndnr = wa_ce11000-kndnr.
    CLEAR:wa_kna1.
    READ TABLE it_kna1 INTO wa_kna1 WITH KEY kunnr = wa_ce11000-kndnr
                                             BINARY SEARCH.
    IF sy-subrc = 0.
      wa_output-name1 = wa_kna1-name1.
    ENDIF.

    CLEAR:wa_makt.
    READ TABLE it_makt INTO wa_makt WITH KEY matnr = wa_ce11000-artnr
                                             BINARY SEARCH.
    IF sy-subrc = 0.
      wa_output-maktx = wa_makt-maktx.
    ENDIF.

    wa_output-artnr = wa_ce11000-artnr.
    wa_output-erlos = wa_output-erlos + wa_ce11000-erlos.
    wa_output-absmg = wa_output-absmg + wa_ce11000-absmg.
    wa_output-vrprs = wa_output-vrprs + wa_ce11000-vrprs.

**** temp changes
    IF v_rbeln IS INITIAL OR v_rbeln NE wa_ce11000-rbeln.
      v_rbeln = wa_ce11000-rbeln.
**** temp changes

*DBK Amount processing
    CLEAR:wa_bkpf_dbk.
    LOOP AT it_bkpf_dbk INTO wa_bkpf_dbk WHERE gjahr = wa_ce11000-gjahr
                                         AND   xblnr = wa_ce11000-rbeln.
      CLEAR:wa_bseg_dbk.
      LOOP AT it_bseg_dbk INTO wa_bseg_dbk WHERE belnr = wa_bkpf_dbk-belnr
                                           AND   gjahr = wa_bkpf_dbk-gjahr.
        wa_output-dbk_amt = wa_output-dbk_amt + wa_bseg_dbk-dmbtr.
      ENDLOOP.
    ENDLOOP.

*MEIS Amount processing
    CLEAR:wa_bkpf_meis.
    LOOP AT it_bkpf_meis INTO wa_bkpf_meis WHERE gjahr = wa_ce11000-gjahr
                                           AND   xblnr = wa_ce11000-rbeln.
      CLEAR:wa_bseg_meis.
      LOOP AT it_bseg_meis INTO wa_bseg_meis WHERE belnr = wa_bkpf_meis-belnr
                                             AND   gjahr = wa_bkpf_meis-gjahr.
        wa_output-meis_amt = wa_output-meis_amt + wa_bseg_meis-dmbtr.
      ENDLOOP.
    ENDLOOP.

**** temp changes
    ENDIF.
**** temp changes

    CLEAR:wa_ce11000_tmp.
    READ TABLE it_ce11000 INTO wa_ce11000_tmp INDEX v_index.
    IF wa_ce11000-artnr NE wa_ce11000_tmp-artnr OR
       ( wa_ce11000-kndnr NE wa_ce11000_tmp-kndnr AND
         wa_ce11000-artnr = wa_ce11000_tmp-artnr ) .

      wa_output-tot_amt = wa_output-erlos    + wa_output-dbk_amt +
                          wa_output-meis_amt + wa_output-rodtep1 +
                          wa_output-rodtep2.

      wa_output-gross = wa_output-tot_amt - wa_output-vrprs.

      APPEND wa_output TO it_output.
      CLEAR:wa_output,v_index.
    ENDIF.
  ENDLOOP.

ENDFORM.                    " PREPARE_OUTPUT
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM display_output .

*Country
  PERFORM prepare_fieldcatalog USING 'LANDX50'
                                     'Country'
                                     'Country'
                                     'Country'
                                     '1'
                                     '12'.

*Customer
  PERFORM prepare_fieldcatalog USING 'KNDNR'
                                     'Customer'
                                     'Customer'
                                     'Customer'
                                     '2'
                                     '12'.

*Customer Description
  PERFORM prepare_fieldcatalog USING 'NAME1'
                                     'Customer Description'
                                     'Customer Description'
                                     'Customer Description'
                                     '3'
                                     '31'.

*Product
  PERFORM prepare_fieldcatalog USING 'ARTNR'
                                     'Product'
                                     'Product'
                                     'Product'
                                     '4'
                                     '19'.


*Product Description
  PERFORM prepare_fieldcatalog USING 'MAKTX'
                                     'Product Description'
                                     'Product Description'
                                     'Product Description'
                                     '5'
                                     '41'.


*Sum of 1 Revenue 1 INR
  PERFORM prepare_fieldcatalog USING 'ERLOS'
                                     'Sum of 1 Revenue 1 INR'
                                     'Sum of 1 Revenue 1 INR'
                                     'Sum of 1 Revenue 1 INR'
                                     '6'
                                     '12'.


*DBK Amt
  PERFORM prepare_fieldcatalog USING 'DBK_AMT'
                                     'DBK'
                                     'DBK'
                                     'DBK'
                                     '7'
                                     '12'.

*MEIS
  PERFORM prepare_fieldcatalog USING 'MEIS_AMT'
                                     'MEIS'
                                     'MEIS'
                                     'MEIS'
                                     '8'
                                     '12'.

*RoDTEP1
  PERFORM prepare_fieldcatalog USING 'RODTEP1'
                                     'RoDTEP1'
                                     'RoDTEP1'
                                     'RoDTEP1'
                                     '9'
                                     '12'.

*RoDTEP2
  PERFORM prepare_fieldcatalog USING 'RODTEP2'
                                     'RoDTEP2'
                                     'RoDTEP2'
                                     'RoDTEP2'
                                     '10'
                                     '12'.

*TOTAL
  PERFORM prepare_fieldcatalog USING 'TOT_AMT'
                                     'Toal'
                                     'Toal'
                                     'Toal'
                                     '11'
                                     '12'.


*Sum of 1 Sales Qty 1
  PERFORM prepare_fieldcatalog USING 'ABSMG'
                                     'Sum of 1 Sales Qty 1'
                                     'Sum of 1 Sales Qty 1'
                                     'Sum of 1 Sales Qty 1'
                                     '12'
                                     '12'.

*Sum of 1 Stock val. 1 INR
  PERFORM prepare_fieldcatalog USING 'VRPRS'
                                     'Sum of 1 Stock val. 1 INR'
                                     'Sum of 1 Stock val. 1 INR'
                                     'Sum of 1 Stock val. 1 INR'
                                     '13'
                                     '12'.

*Sum of 1 Gross Marg 1 INR
  PERFORM prepare_fieldcatalog USING 'GROSS'
                                     'Sum of 1 Gross Marg 1 INR'
                                     'Sum of 1 Gross Marg 1 INR'
                                     'Sum of 1 Gross Marg 1 INR'
                                     '14'
                                     '12'.

*Call FM to ALV list display
  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY_LVC'
    EXPORTING
      i_callback_program = sy-repid
      i_structure_name   = 'IT_OUTPUT'
      it_fieldcat_lvc    = it_fcat
    TABLES
      t_outtab           = it_output
    EXCEPTIONS
      program_error      = 1
      OTHERS             = 2.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
ENDFORM.                    " DISPLAY_OUTPUT
*&---------------------------------------------------------------------*
*&      Form  PREPARE_FIELDCATALOG
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_0724   text
*      -->P_0725   text
*      -->P_0726   text
*      -->P_0727   text
*      -->P_0728   text
*----------------------------------------------------------------------*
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
  wa_fcat-lowercase = 'X'.
  wa_fcat-no_zero   = 'X'.
  wa_fcat-col_opt   = 'X'.
  APPEND wa_fcat TO it_fcat.
ENDFORM.                    " PREPARE_FIELDCATALOG
