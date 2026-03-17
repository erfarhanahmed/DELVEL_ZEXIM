*&---------------------------------------------------------------------*
*& Report  Z_FI_CONTINENT_WISE
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT z_fi_continent_wise.

*********************Types Decalaration************************
TYPES:BEGIN OF ts_ce11000,
        perio TYPE ce11000-perio,
        gjahr TYPE ce11000-gjahr,
        rbeln TYPE bkpf-xblnr,
        vkbur TYPE ce11000-vkbur,
        absmg TYPE ce11000-absmg,
        erlos TYPE ce11000-erlos,
        vrprs TYPE ce11000-vrprs,
      END OF ts_ce11000,

      BEGIN OF ts_output,
        vkbur     TYPE ce11000-vkbur,
        bezei     TYPE tvkbt-bezei,
        absmg     TYPE ce11000-absmg,
        erlos     TYPE ce11000-erlos,
        amount    TYPE bseg-dmbtr,
        total     TYPE bseg-dmbtr,
        vrprs     TYPE ce11000-vrprs,
        g_margin1 TYPE bseg-dmbtr,
        sales_qty TYPE ce11000-absmg,
        revenue   TYPE ce11000-erlos,
        stock_val TYPE ce11000-absmg,
        g_margin2 TYPE bseg-dmbtr,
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
      END OF ts_bseg.

**********************Data Decalaration************************
DATA:it_ce11000     TYPE STANDARD TABLE OF ts_ce11000,
     it_ce11000_tmp TYPE STANDARD TABLE OF ts_ce11000,
     it_bkpf_dbk    TYPE STANDARD TABLE OF ts_bkpf,
     it_bkpf_meis   TYPE STANDARD TABLE OF ts_bkpf,
     it_bseg_dbk    TYPE STANDARD TABLE OF ts_bseg,
     it_bseg_meis   TYPE STANDARD TABLE OF ts_bseg,
     it_output      TYPE STANDARD TABLE OF ts_output,
     it_fcat        TYPE STANDARD TABLE OF lvc_s_fcat,
     it_tvkbt       TYPE STANDARD TABLE OF tvkbt,
     wa_tvkbt       TYPE tvkbt,
     wa_ce11000     TYPE ts_ce11000,
     wa_ce11000_tmp TYPE ts_ce11000,
     wa_bkpf_dbk    TYPE ts_bkpf,
     wa_bkpf_meis   TYPE ts_bkpf,
     wa_bseg_dbk    TYPE ts_bseg,
     wa_bseg_meis   TYPE ts_bseg,
     wa_output      TYPE ts_output,
     wa_fcat        TYPE lvc_s_fcat,
     v_vkbur        TYPE ce11000-vkbur,
     v_perio        TYPE ce11000-perio,
     v_index        TYPE sy-tabix,
     v_rbeln        TYPE ce11000-rbeln.

***********************Selection Screen************************
SELECTION-SCREEN:BEGIN OF BLOCK b1.
SELECT-OPTIONS:s_vkbur FOR v_vkbur ,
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

*Fetch data from CE11000
  SELECT perio
         gjahr
         rbeln
         vkbur
         absmg
         erlos
         vrprs
         FROM ce11000
         INTO TABLE it_ce11000
         WHERE perio IN s_perio
         AND   vkbur IN s_vkbur.
  IF sy-subrc = 0.

****
*    SORT it_ce11000 BY vkbur.
    SORT it_ce11000 BY vkbur rbeln.
****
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
  SORT it_ce11000_tmp BY vkbur.
  DELETE ADJACENT DUPLICATES FROM it_ce11000_tmp COMPARING vkbur.
  IF it_ce11000_tmp IS NOT INITIAL.
    SELECT *
       FROM
       tvkbt
       INTO TABLE it_tvkbt
       FOR ALL ENTRIES IN it_ce11000_tmp
       WHERE spras = 'EN'
       AND   vkbur = it_ce11000_tmp-vkbur.
    IF sy-subrc = 0.
      SORT it_tvkbt BY vkbur.
    ENDIF.
    REFRESH:it_ce11000_tmp.
  ENDIF.

**** Considering initial vkbur also - start
*  DELETE it_ce11000 WHERE vkbur IS INITIAL.
**** Considering initial vkbur also - end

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

    wa_output-vkbur = wa_ce11000-vkbur.
    CLEAR:wa_tvkbt.
    READ TABLE it_tvkbt INTO wa_tvkbt WITH KEY vkbur = wa_ce11000-vkbur.
    IF sy-subrc = 0.
      wa_output-bezei = wa_tvkbt-bezei.
    ENDIF.

**** Considering initial vkbur also - start
    IF wa_output-vkbur IS INITIAL.
      wa_output-bezei = 'Sales Office (Blank)'.
    ENDIF.
**** Considering initial vkbur also - end

    wa_output-absmg = wa_output-absmg + wa_ce11000-absmg.
    wa_output-erlos = wa_output-erlos + wa_ce11000-erlos.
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
        wa_output-amount = wa_output-amount + wa_bseg_dbk-dmbtr.
      ENDLOOP.
    ENDLOOP.

*MEIS Amount processing
    CLEAR:wa_bkpf_meis.
    LOOP AT it_bkpf_meis INTO wa_bkpf_meis WHERE gjahr = wa_ce11000-gjahr
                                           AND   xblnr = wa_ce11000-rbeln.
      CLEAR:wa_bseg_meis.
      LOOP AT it_bseg_meis INTO wa_bseg_meis WHERE belnr = wa_bkpf_meis-belnr
                                             AND   gjahr = wa_bkpf_meis-gjahr.
        wa_output-amount = wa_output-amount + wa_bseg_meis-dmbtr.
      ENDLOOP.
    ENDLOOP.

**** temp changes
    ENDIF.
**** temp changes

    CLEAR:wa_ce11000_tmp.
    READ TABLE it_ce11000 INTO wa_ce11000_tmp INDEX v_index.
    IF wa_ce11000-vkbur NE wa_ce11000_tmp-vkbur.

      wa_output-total = wa_output-erlos + wa_output-amount.

      wa_output-g_margin1 = wa_output-amount - wa_output-vrprs.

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

*Sales Office
  PERFORM prepare_fieldcatalog USING 'VKBUR'
                                     'Sales Office'
                                     'Sales Office'
                                     'Sales Office'
                                     '1'
                                     '12'.

*Sales Office
  PERFORM prepare_fieldcatalog USING 'BEZEI'
                                     'Continent'
                                     'Continent'
                                     'Continent'
                                     '2'
                                     '22'.

*Sales Qty
  PERFORM prepare_fieldcatalog USING 'ABSMG'
                                     'Sales Qty'
                                     'Sales Qty'
                                     'Sales Qty'
                                     '3'
                                     '12'.

*Sales Amount
  PERFORM prepare_fieldcatalog USING 'ERLOS'
                                     'Sales Amount'
                                     'Sales Amount'
                                     'Sales Amount'
                                     '4'
                                     '12'.

*DBK + MEIS+ RoDTEP
  PERFORM prepare_fieldcatalog USING 'AMOUNT'
                                     'DBK + MEIS+ RoDTEP'
                                     'DBK + MEIS+ RoDTEP'
                                     'DBK + MEIS+ RoDTEP'
                                     '5'
                                     '12'.

*Total
  PERFORM prepare_fieldcatalog USING 'TOTAL'
                                     'Total'
                                     'Total'
                                     'Total'
                                     '6'
                                     '12'.

*Stock Val
  PERFORM prepare_fieldcatalog USING 'VRPRS'
                                     'Stock Val'
                                     'Stock Val'
                                     'Stock Val'
                                     '7'
                                     '12'.

*Gross Margin
  PERFORM prepare_fieldcatalog USING 'G_MARGIN1'
                                     'Gross Margin'
                                     'Gross Margin'
                                     'Gross Margin'
                                     '8'
                                     '12'.

*Sales Qty
  PERFORM prepare_fieldcatalog USING 'SALES_QTY'
                                     'Sales Qty'
                                     'Sales Qty'
                                     'Sales Qty'
                                     '9'
                                     '12'.

*Revenue PL
  PERFORM prepare_fieldcatalog USING 'REVENUE'
                                     'Revenue PL'
                                     'Revenue PL'
                                     'Revenue PL'
                                     '10'
                                     '12'.

*Stock Valuation
  PERFORM prepare_fieldcatalog USING 'STOCK_VAL'
                                     'Stock Valuation'
                                     'Stock Valuation'
                                     'Stock Valuation'
                                     '11'
                                     '12'.

*Gross Margin
  PERFORM prepare_fieldcatalog USING 'G_MARGIN2'
                                     'Gross Margin'
                                     'Gross Margin'
                                     'Gross Margin'
                                     '12'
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
  IF pv_fieldname = 'VKBUR'.
    wa_fcat-no_out = 'X'.
  ENDIF.
  APPEND wa_fcat TO it_fcat.
ENDFORM.                    " PREPARE_FIELDCATALOG
