*&---------------------------------------------------------------------*
*& Report  Z_FI_COUNTRY_WISE
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*
REPORT z_fi_country_wise.

*********************Types Decalaration************************
TYPES:BEGIN OF ts_t005t,
       land1   TYPE t005t-land1,
       landx50 TYPE t005t-landx50,
      END OF ts_t005t,

      BEGIN OF ts_ce11000,
        perio TYPE ce11000-perio,
        gjahr TYPE ce11000-gjahr,
        kndnr TYPE ce11000-kndnr,
        rbeln TYPE bkpf-xblnr,
        land1 TYPE ce11000-land1,
        absmg TYPE ce11000-absmg,
        erlos TYPE ce11000-erlos,
      END OF ts_ce11000,

      BEGIN OF ts_output,
        landx50  TYPE t005t-landx50,
        cr_amt   TYPE ce11000-erlos,
        no_custo TYPE i,
        absmg    TYPE ce11000-absmg,
        erlos    TYPE ce11000-erlos,
        dbk_amt  TYPE bseg-dmbtr,
        meis_amt TYPE bseg-dmbtr,
        rodtep1  TYPE bseg-dmbtr,
        rodtep2  TYPE bseg-dmbtr,
        tot_amt  TYPE bseg-dmbtr,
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

      BEGIN OF ts_kndnr,
        kndnr TYPE ce11000-kndnr,
      END OF ts_kndnr.

**********************Data Decalaration************************
DATA:it_ce11000     TYPE STANDARD TABLE OF ts_ce11000,
     it_ce11000_tmp TYPE STANDARD TABLE OF ts_ce11000,
     it_t005t       TYPE STANDARD TABLE OF ts_t005t,
     it_bkpf_dbk    TYPE STANDARD TABLE OF ts_bkpf,
     it_bkpf_meis   TYPE STANDARD TABLE OF ts_bkpf,
     it_bseg_dbk    TYPE STANDARD TABLE OF ts_bseg,
     it_bseg_meis   TYPE STANDARD TABLE OF ts_bseg,
     it_kndnr       TYPE STANDARD TABLE OF ts_kndnr,
     it_output      TYPE STANDARD TABLE OF ts_output,
     it_fcat        TYPE STANDARD TABLE OF lvc_s_fcat,
     wa_ce11000     TYPE ts_ce11000,
     wa_ce11000_tmp TYPE ts_ce11000,
     wa_t005t       TYPE ts_t005t,
     wa_bkpf_dbk    TYPE ts_bkpf,
     wa_bkpf_meis   TYPE ts_bkpf,
     wa_bseg_dbk    TYPE ts_bseg,
     wa_bseg_meis   TYPE ts_bseg,
     wa_kndnr       TYPE ts_kndnr,
     wa_output      TYPE ts_output,
     wa_fcat        TYPE lvc_s_fcat,
     v_land1        TYPE ce11000-land1,
     v_perio        TYPE ce11000-perio,
     v_index        TYPE sy-tabix,
     v_rbeln        TYPE ce11000-rbeln.

***********************Selection Screen************************
SELECTION-SCREEN:BEGIN OF BLOCK b1.
SELECT-OPTIONS:s_land1 FOR v_land1,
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
         rbeln
         land1
         absmg
         erlos
         FROM ce11000
         INTO TABLE it_ce11000
         WHERE perio IN s_perio
         AND   land1 IN s_land1.
  IF sy-subrc = 0.

****
*    SORT it_ce11000 BY land1.
    SORT it_ce11000 BY land1 rbeln.
****

    DELETE it_ce11000 WHERE land1 IS INITIAL.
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
  ENDIF.
  REFRESH:it_ce11000_tmp.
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

**** clubbing data of country code IN and ZIN - start
*
  DATA :
         lwa_output LIKE LINE OF it_output,
         lwa_output1 LIKE LINE OF it_output.
**** clubbing data of country code IN and ZIN - end

  LOOP AT it_ce11000 INTO wa_ce11000.
    v_index = sy-tabix + 1.

    READ TABLE it_t005t INTO wa_t005t WITH KEY land1 = wa_ce11000-land1
                                               BINARY SEARCH.
    IF sy-subrc = 0.
      wa_output-landx50 = wa_t005t-landx50.
    ENDIF.

    wa_output-absmg = wa_output-absmg + wa_ce11000-absmg.
    wa_output-erlos = wa_output-erlos + wa_ce11000-erlos.

    CLEAR:wa_kndnr.
    READ TABLE it_kndnr INTO wa_kndnr WITH KEY kndnr = wa_ce11000-kndnr.
    IF sy-subrc NE 0.
      wa_kndnr-kndnr = wa_ce11000-kndnr.
      APPEND wa_kndnr TO it_kndnr.
    ENDIF.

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
    IF wa_ce11000-land1 NE wa_ce11000_tmp-land1.

      DESCRIBE TABLE it_kndnr LINES wa_output-no_custo.

      wa_output-tot_amt = wa_output-erlos    + wa_output-dbk_amt +
                          wa_output-meis_amt + wa_output-rodtep1 +
                          wa_output-rodtep2.

      wa_output-cr_amt  = wa_output-tot_amt / 10000000.

      APPEND wa_output TO it_output.
      CLEAR:wa_output,v_index.
      REFRESH: it_kndnr.
    ENDIF.
  ENDLOOP.

**** clubbing data of country code IN and ZIN - start
  LOOP AT it_output INTO lwa_output WHERE landx50 EQ 'India'.
    lwa_output1-landx50 = lwa_output-landx50.
    lwa_output1-cr_amt = lwa_output1-cr_amt + lwa_output-cr_amt.
    lwa_output1-no_custo = lwa_output1-no_custo + lwa_output-no_custo.
    lwa_output1-absmg  = lwa_output1-absmg + lwa_output-absmg.
    lwa_output1-erlos = lwa_output1-erlos + lwa_output-erlos.
    lwa_output1-dbk_amt = lwa_output1-dbk_amt + lwa_output-dbk_amt.
    lwa_output1-meis_amt = lwa_output1-meis_amt + lwa_output-meis_amt.
    lwa_output1-rodtep1 = lwa_output1-rodtep1 + lwa_output-rodtep1.
    lwa_output1-rodtep2 = lwa_output1-rodtep2 + lwa_output-rodtep2.
    lwa_output1-tot_amt = lwa_output1-tot_amt + lwa_output-tot_amt.
    DELETE it_output.
    CLEAR lwa_output.
  ENDLOOP.
  APPEND lwa_output1 TO it_output.
**** clubbing data of country code IN and ZIN - end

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
                                     '50'.

*Amount in CR
  PERFORM prepare_fieldcatalog USING 'CR_AMT'
                                     'Amount in CR'
                                     'Amount in CR'
                                     'Amount in CR'
                                     '2'
                                     '12'.

*No of Customers
  PERFORM prepare_fieldcatalog USING 'NO_CUSTO'
                                     'No of Customers'
                                     'No of Customers'
                                     'No of Customers'
                                     '3'
                                     '12'.

*Sales Qty
  PERFORM prepare_fieldcatalog USING 'ABSMG'
                                     'Sales Qty'
                                     'Sales Qty'
                                     'Sales Qty'
                                     '4'
                                     '12'.

*Invoice Amt
  PERFORM prepare_fieldcatalog USING 'ERLOS'
                                     'Invoice Amt'
                                     'Invoice Amt'
                                     'Invoice Amt'
                                     '5'
                                     '12'.

*DBK
  PERFORM prepare_fieldcatalog USING 'DBK_AMT'
                                     'DBK'
                                     'DBK'
                                     'DBK'
                                     '6'
                                     '12'.

*MEIS
  PERFORM prepare_fieldcatalog USING 'MEIS_AMT'
                                     'MEIS'
                                     'MEIS'
                                     'MEIS'
                                     '7'
                                     '12'.

*RoDTEP1
  PERFORM prepare_fieldcatalog USING 'RODTEP1'
                                     'RoDTEP1'
                                     'RoDTEP1'
                                     'RoDTEP1'
                                     '8'
                                     '12'.

*RoDTEP2
  PERFORM prepare_fieldcatalog USING 'RODTEP2'
                                     'RoDTEP2'
                                     'RoDTEP2'
                                     'RoDTEP2'
                                     '9'
                                     '12'.

*Total
  PERFORM prepare_fieldcatalog USING 'TOT_AMT'
                                     'Total'
                                     'Total'
                                     'Total'
                                     '10'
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
  wa_fcat-no_zero   = 'X'.
  wa_fcat-col_opt   = 'X'.
  wa_fcat-lowercase = 'X'.
  APPEND wa_fcat TO it_fcat.
ENDFORM.                    " PREPARE_FIELDCATALOG
