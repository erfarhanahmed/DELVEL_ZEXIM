*&---------------------------------------------------------------------*
*& Report  Z_FI_PRODUCT_WISE
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT z_fi_product_wise.

*********************Types Decalaration************************

TYPES:BEGIN OF ts_tab1,
       artnr    TYPE char30,

****TASK1 temp changes – start1
       maktx    TYPE zproj_sales-maktx,
       gjahr    TYPE zproj_sales-gjahr,
       kunnr    TYPE zproj_sales-kunnr,
       name1    TYPE zproj_sales-name1,
****TASK1 temp changes – end1

       vkorg    TYPE zproj_sales-vkorg,
       land1    TYPE zproj_sales-land1,
       meins    TYPE zproj_sales-meins,
       absmg    TYPE zproj_sales-absmg,
       kg_rate  TYPE zproj_sales-kg_rate,
       value    TYPE zproj_sales-value,
       dbk_meis TYPE zproj_sales-dbk_meis,
       amount   TYPE zproj_sales-amount,
       kg_rate1 TYPE zproj_sales-kg_rate, " kg rate directly picked from zproj_sales table
       waerk    TYPE zproj_sales-waerk, " currency
       exch_rate TYPE zproj_sales-exch_rate, " exchange rate
      END OF ts_tab1,

      BEGIN OF ts_tab2,
       artnr    TYPE char30,

****TASK1 temp changes – start2
       kunnr    TYPE zproj_sales-kunnr,
****TASK1 temp changes – end2

       vkorg    TYPE zproj_sales-vkorg,
       land1    TYPE zproj_sales-land1,
       meins    TYPE zproj_sales-meins,
       absmg    TYPE zproj_sales-absmg,

**** considering currency
       waerk    TYPE zproj_sales-waerk,
****
       kg_rate  TYPE zproj_sales-kg_rate,
       value    TYPE zproj_sales-value,
       dbk_meis TYPE zproj_sales-dbk_meis,
       amount   TYPE zproj_sales-amount,
      END OF ts_tab2,

      BEGIN OF ts_tab3,

****TASK1 temp changes – start15
       kndnr    TYPE ce11000-kndnr,
****TASK1 temp changes – end15

       artnr    TYPE char30,
       vkorg    TYPE zproj_sales-vkorg,
       land1    TYPE zproj_sales-land1,
       meins    TYPE zproj_sales-meins,
       absmg    TYPE zproj_sales-absmg,
       kg_rate  TYPE zproj_sales-kg_rate,
       value    TYPE zproj_sales-value,
       dbk_meis TYPE zproj_sales-dbk_meis,
       amount   TYPE zproj_sales-amount,

**** considering currency
       frwae    TYPE frwae, " Foreign currency key
****

       consume_categ, " possible values -> 1 : OTHERS- Domestic material ,
*                                          2 : OTHERS - Export material,
*                                          3 : where country is initial,
*                                          4 : where customer is initial,
*                                          5 : where country and customer both initial,
*                                          6 : where country and customer both NOT intial,
      END OF ts_tab3,

      BEGIN OF ts_tab4,
       artnr  TYPE char30,
       land1  TYPE zproj_sales-land1,
       vkorg  TYPE zproj_sales-vkorg,
       meins  TYPE zproj_sales-meins,
       absmg  TYPE zproj_sales-absmg,
       amount TYPE zproj_sales-amount,
      END OF ts_tab4,

      BEGIN OF ts_ce11000,

****TASK1 temp changes – start3
       kndnr     TYPE ce11000-kndnr,
****TASK1 temp changes – end3

       perio    TYPE ce11000-perio,
       gjahr    TYPE ce11000-gjahr,
       artnr    TYPE ce11000-artnr,
       kursf    TYPE ce11000-kursf,
       vkorg    TYPE ce11000-vkorg,
       rbeln    TYPE bkpf-xblnr,
       land1    TYPE ce11000-land1,
       absmg_me TYPE ce11000-absmg_me,
       absmg    TYPE ce11000-absmg,
       erlos    TYPE ce11000-erlos,
       belnr    TYPE ce11000-belnr,
       consume_categ,

**** considering currency
       frwae    TYPE ce11000-frwae,
****

      END OF ts_ce11000,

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

      BEGIN OF ts_tabstrip,
        subscreen   TYPE sy-dynnr,
        prog        TYPE sy-repid ,
        pressed_tab TYPE sy-ucomm,
      END OF ts_tabstrip,


****TASK1 temp changes – start4
       BEGIN OF ts_tab,
* prefixes use in fields:
*    sp - sales projections
*    spd - sales pro-data
*    sa - sales actuals
*    va - variance
       sp_artnr    TYPE char30, "1
       sp_maktx    TYPE zproj_sales-maktx, "2
       sp_gjahr    TYPE zproj_sales-gjahr,"3
       sp_vkorg    TYPE zproj_sales-vkorg,"4
       sp_land1    TYPE zproj_sales-land1, "5
       sp_kunnr    TYPE zproj_sales-kunnr, "6
       sp_name1    TYPE zproj_sales-name1, "7
       sp_meins    TYPE zproj_sales-meins, "8
       sp_absmg    TYPE zproj_sales-absmg, "9
       sp_kg_rate  TYPE zproj_sales-kg_rate, "10
       sp_value    TYPE zproj_sales-value, "11
       sp_add_charges  TYPE zproj_sales-value, "11 additional charges

       sp_kg_rate1 TYPE zproj_sales-kg_rate, " kg rate directly picked from zproj_sales table
       sp_waerk    TYPE zproj_sales-waerk, " currency
       sp_exch_rate TYPE zproj_sales-exch_rate, " exchange rate

       sp_amount   TYPE zproj_sales-amount,"12
       spd_absmg    TYPE zproj_sales-absmg, "13
       spd_kg_rate  TYPE zproj_sales-kg_rate, "14
       spd_value    TYPE zproj_sales-value, " 15
       spd_add_charges    TYPE zproj_sales-value, " 15 additional charges
       spd_amount   TYPE zproj_sales-amount, "16
       sa_absmg    TYPE zproj_sales-absmg, "17
       sa_kg_rate  TYPE zproj_sales-kg_rate, "18
       sa_value    TYPE zproj_sales-value, "19
       sa_add_charges    TYPE zproj_sales-value, "19 additional charges
       sa_amount   TYPE zproj_sales-amount, "20
       va_absmg  TYPE zproj_sales-absmg, "21
       va_amount TYPE zproj_sales-amount, "22
         END OF ts_tab,

        BEGIN OF ts_marm,
          matnr TYPE marm-matnr,
          meinh TYPE marm-meinh,
          umrez TYPE marm-umrez,
          umren TYPE marm-umren,
          END OF ts_marm.
****TASK1 temp changes – end4


CONTROLS tabstrip TYPE TABSTRIP.

**********************Data Decalaration************************
DATA:it_proj_sales       TYPE STANDARD TABLE OF zproj_sales,
     it_proj_sales_perio TYPE STANDARD TABLE OF zproj_sales,
     it_tab1             TYPE STANDARD TABLE OF ts_tab1,
     it_tab2             TYPE STANDARD TABLE OF ts_tab2,
     it_tab3             TYPE STANDARD TABLE OF ts_tab3,
     it_tab3_tmp         TYPE STANDARD TABLE OF ts_tab3,
     it_tab4             TYPE STANDARD TABLE OF ts_tab4,
     it_ce11000          TYPE STANDARD TABLE OF ts_ce11000,
     it_ce11000_tmp      TYPE STANDARD TABLE OF ts_ce11000,
     it_bkpf_dbk         TYPE STANDARD TABLE OF ts_bkpf,
     it_bkpf_meis        TYPE STANDARD TABLE OF ts_bkpf,
     it_bseg_dbk         TYPE STANDARD TABLE OF ts_bseg,
     it_bseg_meis        TYPE STANDARD TABLE OF ts_bseg,
     ir_perio            TYPE RANGE OF ce11000-perio,
     wa_perio            LIKE LINE OF ir_perio,
     ir_land1            TYPE RANGE OF ce11000-land1,
     wa_land1            LIKE LINE OF ir_land1,
     wa_proj_sales       TYPE zproj_sales,
     wa_proj_sales_tmp   TYPE zproj_sales,
     wa_proj_sales_tmp1  TYPE zproj_sales,

****TASK1 temp changes – start5
*v_perio             TYPE i,         "" zproj_sales-perio,
     v_perio             TYPE zproj_sales-perio,
     wa_tab              TYPE ts_tab,
     wa_tab_tmp          TYPE ts_tab,
     it_tab              TYPE STANDARD TABLE OF ts_tab,
     it_tab_tmp          TYPE STANDARD TABLE OF ts_tab,
     it_fcat        TYPE STANDARD TABLE OF lvc_s_fcat,
     wa_fcat        TYPE lvc_s_fcat,
     it_marm        TYPE STANDARD TABLE OF ts_marm,
     wa_marm        TYPE ts_marm,
****TASK1 temp changes – end5

     wa_tab1             TYPE ts_tab1,
     wa_tab2             TYPE ts_tab2,
     wa_tab2_tmp         TYPE ts_tab2,
     wa_tab3             TYPE ts_tab3,
     wa_tab3_tmp         TYPE ts_tab3,
     wa_tab4             TYPE ts_tab4,
     wa_ce11000          TYPE ts_ce11000,
     wa_ce11000_tmp      TYPE ts_ce11000,
     wa_ce11000_tmp1     TYPE ts_ce11000,
     wa_bkpf_dbk         TYPE ts_bkpf,
     wa_bkpf_meis        TYPE ts_bkpf,
     wa_bseg_dbk         TYPE ts_bseg,
     wa_bseg_meis        TYPE ts_bseg,
     wa_tabstrip         TYPE ts_tabstrip,
     v_land1             TYPE zproj_sales-land1,
     v_artnr             TYPE zproj_sales-artnr,
     v_artnr_tmp         TYPE n  LENGTH 30,
     v_tabix             TYPE sy-tabix,
     v_tabix_tab         TYPE sy-tabix,
     v_lines             TYPE sy-tfill,
     v_tabstrip_no       TYPE i,
     v_rbeln             TYPE ce11000-rbeln.


***********************Selection Screen************************
SELECTION-SCREEN:BEGIN OF BLOCK b1.
PARAMETERS:p_gjahr TYPE gjahr OBLIGATORY.
SELECT-OPTIONS:s_perio FOR v_perio NO-EXTENSION OBLIGATORY,
               s_artnr FOR v_artnr," OBLIGATORY,
               s_land1 FOR v_land1." OBLIGATORY.
SELECTION-SCREEN:END OF BLOCK b1.

***********************INITIALIZATION***************************
INITIALIZATION.
  wa_tabstrip-prog        = sy-repid.
  wa_tabstrip-pressed_tab = 'TAB1'.

*********************Start-of-Selection*************************
START-OF-SELECTION.
****TASK1 temp changes – start6
**Fetch data for tab 'Sales Projection for the year'.
*  SELECT *
*         FROM zproj_sales
*         INTO TABLE it_proj_sales
*         WHERE  artnr IN s_artnr
*         AND    gjahr = p_gjahr
*         AND    land1 IN s_land1.

*IF sy-subrc = 0.
*    SORT it_proj_sales BY artnr gjahr vkorg land1.
*
**Populate IT_TAB1 for tab 1
*    CLEAR:wa_proj_sales,v_tabix.
*    LOOP AT it_proj_sales INTO wa_proj_sales.
*      v_tabix = sy-tabix + 1.
*
*      IF wa_proj_sales-vkorg = '1100'.
*        CONCATENATE wa_proj_sales-artnr '-' 'Domestic' INTO wa_tab1-artnr.
*        wa_tab1-vkorg = wa_proj_sales-vkorg.
*        wa_tab1-land1 = wa_proj_sales-land1.
*      ELSEIF wa_proj_sales-vkorg = '1500'.
*        CONCATENATE wa_proj_sales-artnr '-' 'Export' INTO wa_tab1-artnr.
*        wa_tab1-vkorg = wa_proj_sales-vkorg.
*        wa_tab1-land1 = wa_proj_sales-land1.
*      ENDIF.
*
*      wa_tab1-meins = wa_proj_sales-meins.
*      wa_tab1-kg_rate = wa_tab1-kg_rate + wa_proj_sales-kg_rate.
*      wa_tab1-dbk_meis = wa_tab1-dbk_meis + wa_proj_sales-dbk_meis.
*
*      wa_tab1-absmg = wa_tab1-absmg + wa_proj_sales-absmg.
*      wa_tab1-value = wa_tab1-value + wa_proj_sales-value.
*      wa_tab1-amount = wa_tab1-amount + wa_proj_sales-amount.
*
*      CLEAR:wa_proj_sales_tmp.
*      READ TABLE it_proj_sales INTO wa_proj_sales_tmp INDEX v_tabix.
*      IF  wa_proj_sales-vkorg NE wa_proj_sales_tmp-vkorg.
*
*        IF wa_proj_sales-vkorg = '1500'.
*          CLEAR:wa_tab1-land1.
*        ENDIF.
*
*        SHIFT wa_tab1-artnr LEFT DELETING LEADING '0'.
*
*        APPEND wa_tab1 TO it_tab1.
*        CLEAR:wa_tab1.
*
*        IF wa_proj_sales-artnr NE wa_proj_sales_tmp-artnr.
*          CLEAR:wa_proj_sales_tmp,wa_tab1,v_tabix.
*          LOOP AT it_proj_sales INTO wa_proj_sales_tmp WHERE artnr = wa_proj_sales-artnr
*                                                       AND   vkorg = '1500'.
*            v_tabix = sy-tabix + 1.
*
*            CONCATENATE wa_proj_sales_tmp-artnr '-' 'Export' INTO wa_tab1-artnr.
*            wa_tab1-vkorg = wa_proj_sales_tmp-vkorg.
*            wa_tab1-land1 = wa_proj_sales_tmp-land1.
*            wa_tab1-meins = wa_proj_sales_tmp-meins.
*            wa_tab1-absmg = wa_tab1-absmg + wa_proj_sales_tmp-absmg.
*
*            wa_tab1-kg_rate = wa_tab1-kg_rate + wa_proj_sales_tmp-kg_rate.
*            wa_tab1-dbk_meis = wa_tab1-dbk_meis + wa_proj_sales_tmp-dbk_meis.
*
*            wa_tab1-value = wa_tab1-value + wa_proj_sales_tmp-value.
*            wa_tab1-amount = wa_tab1-amount + wa_proj_sales_tmp-amount.
*
*            CLEAR:wa_proj_sales_tmp1.
*            READ TABLE it_proj_sales INTO wa_proj_sales_tmp1 INDEX v_tabix.
*
*            IF ( wa_proj_sales_tmp-artnr = wa_proj_sales_tmp1-artnr AND
*               wa_proj_sales_tmp-land1 NE wa_proj_sales_tmp1-land1 ) OR
*               sy-subrc NE 0.
*
*              SHIFT wa_tab1-artnr LEFT DELETING LEADING '0'.
*
*              APPEND wa_tab1 TO it_tab1.
*              CLEAR:wa_tab1.
*            ENDIF.
*          ENDLOOP.
*        ENDIF.
*      ENDIF.
*    ENDLOOP.
*  ENDIF.

**Prepare range table for PERIOD
*  LOOP AT s_perio.
*    CLEAR:wa_perio.
*    wa_perio-sign = s_perio-sign.
*    wa_perio-option = s_perio-option.
*
*    CONCATENATE p_gjahr s_perio-low  INTO wa_perio-low.
*    CONCATENATE p_gjahr s_perio-high INTO wa_perio-high.
*    APPEND wa_perio TO ir_perio.
*  ENDLOOP.


*Fetch data for tab 'Sales Projection for the year'.
  SELECT *
         FROM zproj_sales
         INTO TABLE it_proj_sales
         WHERE  artnr IN s_artnr
         AND    gjahr = p_gjahr
         AND    land1 IN s_land1.
  IF sy-subrc = 0.

**** considering currency   'WAERK'
*    SORT it_proj_sales BY artnr gjahr vkorg land1 kunnr.
    SORT it_proj_sales BY artnr gjahr vkorg land1 kunnr waerk.
****

* Fetch Units of Measure for Material
    SELECT matnr meinh umrez umren
           FROM marm
           INTO TABLE it_marm
           WHERE matnr IN s_artnr.


*Populate IT_TAB1 for tab 1
    CLEAR:wa_proj_sales,v_tabix.
    LOOP AT it_proj_sales INTO wa_proj_sales.
      v_tabix = sy-tabix + 1.

      CLEAR wa_marm.
      READ TABLE it_marm WITH KEY matnr = wa_proj_sales-artnr
                                  meinh = wa_proj_sales-meins
                             INTO wa_marm.
      IF sy-subrc EQ 0.
        wa_proj_sales-absmg = ( wa_proj_sales-absmg * wa_marm-umrez ) / wa_marm-umren.
      ENDIF.

      wa_tab1-absmg = wa_tab1-absmg + wa_proj_sales-absmg.
      wa_tab1-value = wa_tab1-value + wa_proj_sales-value.
      wa_tab1-amount = wa_tab1-amount + wa_proj_sales-zfinl_amont.

      CLEAR:wa_proj_sales_tmp.
      READ TABLE it_proj_sales INTO wa_proj_sales_tmp INDEX v_tabix.
      IF wa_proj_sales-artnr NE wa_proj_sales_tmp-artnr
        OR wa_proj_sales-vkorg NE wa_proj_sales_tmp-vkorg
        OR wa_proj_sales-land1 NE wa_proj_sales_tmp-land1
        OR wa_proj_sales-kunnr NE wa_proj_sales_tmp-kunnr

**** considering currency 'WAERK'
        OR wa_proj_sales-waerk NE wa_proj_sales_tmp-waerk
****

        OR sy-subrc NE 0.

        IF wa_proj_sales-vkorg = '1100'.
          CONCATENATE wa_proj_sales-artnr '-' 'Domestic' INTO wa_tab1-artnr.
        ELSEIF wa_proj_sales-vkorg = '1500'.
          CONCATENATE wa_proj_sales-artnr '-' 'Export' INTO wa_tab1-artnr.
        ENDIF.

        wa_tab1-vkorg = wa_proj_sales-vkorg.
        wa_tab1-land1 = wa_proj_sales-land1.

**** considering currency 'WAERK'
        wa_tab1-waerk = wa_proj_sales-waerk.
        wa_tab1-kg_rate1 = wa_proj_sales-kg_rate.
        wa_tab1-exch_rate = wa_proj_sales-exch_rate.
****

        SHIFT wa_tab1-artnr LEFT DELETING LEADING '0'.

        IF wa_tab1-absmg IS INITIAL.
          wa_tab1-kg_rate = 0.
        ELSE.
          wa_tab1-kg_rate = wa_tab1-value / wa_tab1-absmg.
        ENDIF.


        CLEAR wa_marm.
        READ TABLE it_marm WITH KEY matnr = wa_proj_sales-artnr
                                    umrez = 1
                                    umren = 1
                                INTO wa_marm.
        IF sy-subrc EQ 0.
          wa_tab1-meins = wa_marm-meinh.
        ENDIF.
        wa_tab1-maktx  = wa_proj_sales-maktx.
        wa_tab1-gjahr  = wa_proj_sales-gjahr.
        wa_tab1-kunnr  = wa_proj_sales-kunnr.
        wa_tab1-name1  = wa_proj_sales-name1.
        APPEND wa_tab1 TO it_tab1.
        CLEAR:wa_tab1.
      ENDIF.
    ENDLOOP.
  ENDIF.

**Populate IT_TAB2 for tab 2
  CLEAR wa_tab1.
  IF s_perio-high IS INITIAL OR s_perio-low IS INITIAL.
    v_perio = 1.
  ELSE.
    v_perio = s_perio-high - s_perio-low + 1.
  ENDIF.

  LOOP AT it_tab1 INTO wa_tab1.
    wa_tab2-artnr = wa_tab1-artnr.
    wa_tab2-vkorg = wa_tab1-vkorg.
    wa_tab2-land1 = wa_tab1-land1.
    wa_tab2-kunnr = wa_tab1-kunnr.
    wa_tab2-kg_rate = wa_tab1-kg_rate.

**** considering currency
    wa_tab2-waerk = wa_tab1-waerk.
****

    wa_tab2-absmg = ( wa_tab1-absmg * v_perio ) / 12.
    wa_tab2-value = ( wa_tab1-value * v_perio ) / 12.
    wa_tab2-amount = ( wa_tab1-amount * v_perio ) / 12.
*    wa_tab2-kg_rate = ( wa_tab1-kg_rate * v_perio ) / 12.
    APPEND wa_tab2 TO it_tab2.

  ENDLOOP.
****TASK1 temp changes – end6

*Fetch data for actual sales for tab3

**** TASK1 temp changes – start16
*****TASK1 temp changes – start7
*  IF s_land1 IS NOT INITIAL.
*****TASK1 temp changes – end7
*
*    SELECT
*
****TASK1 temp changes – start8
*           kndnr
****TASK1 temp changes – end8
*           perio
*           gjahr
*           artnr
*           kursf
*           vkorg
*           rbeln
*           land1
*           absmg_me
*           absmg
*           erlos
*           belnr
*           FROM ce11000
*           INTO TABLE it_ce11000
*
*****TASK1 temp changes – start9 '
**WHERE perio IN ir_perio
*           WHERE perio IN s_perio[]
*****TASK1 temp changes – end9
*
*           AND   gjahr = p_gjahr
*           AND   artnr IN s_artnr
*           AND   land1 IN s_land1.
*
*****TASK1 temp changes – start10
*  ELSEIF it_proj_sales IS NOT INITIAL.

  IF it_proj_sales IS NOT INITIAL.
    CLEAR wa_proj_sales.
    READ TABLE it_proj_sales  INTO wa_proj_sales
     WITH KEY land1 = 'IN'.
    IF sy-subrc EQ 0.
      wa_land1-sign = 'I'.
      wa_land1-option = 'EQ'.
      wa_land1-low = 'ZIN'.
      APPEND wa_land1 TO ir_land1.
    ENDIF.
**** TASK1 temp changes – end16

    SELECT
           kndnr
           perio
           gjahr
           artnr
           kursf
           vkorg
           rbeln
           land1
           absmg_me
           absmg
           erlos
           belnr

**** considering currency
           frwae
****

           FROM ce11000
           INTO CORRESPONDING FIELDS OF TABLE it_ce11000
*           FOR ALL ENTRIES IN it_proj_sales
           WHERE perio IN s_perio[]
           AND   gjahr = p_gjahr
           AND   artnr IN s_artnr
           AND   land1 IN s_land1.
*           AND   ( land1 = it_proj_sales-land1
*                OR land1 IN ir_land1 ).


  ENDIF.
****TASK1 temp changes – end10

  IF sy-subrc = 0.

****TASK1 temp changes – start11
*    SORT it_ce11000 BY land1 artnr vkorg .
    wa_ce11000-land1 = 'IN'.
    MODIFY it_ce11000 FROM wa_ce11000
    TRANSPORTING land1 WHERE land1 = 'ZIN'.
    CLEAR wa_ce11000.

**** considering currency
*    SORT it_ce11000 BY artnr gjahr vkorg land1 kndnr rbeln .
    SORT it_ce11000 BY artnr gjahr vkorg land1 kndnr rbeln frwae.
****

****TASK1 temp changes – end11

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
*               AND   ( gjahr = '2018' AND hkont = '0024540100' OR
*                       gjahr = '2019' AND hkont = '0024540110' OR
*                       gjahr = '2020' AND hkont = '0024540111' OR
*                      gjahr = '2021' AND hkont = '0024540112' ).

                 AND bschl = '50'
                 AND  hkont = '0032010150'.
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
*                 AND   ( gjahr = '2018' AND hkont = '0024540030' OR
*                         gjahr = '2019' AND hkont = '0024540040' OR
*                         gjahr = '2020' AND hkont = '0024540041' ).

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

    CLEAR:wa_proj_sales,v_tabix.

****TASK1 temp changes – start12

*    LOOP AT it_ce11000 INTO wa_ce11000.
*      v_tabix = sy-tabix + 1.
*
*      IF wa_ce11000-vkorg = '1100'.
*        CONCATENATE wa_ce11000-artnr '-' 'Domestic' INTO wa_tab3-artnr.
*        SHIFT wa_tab3-artnr LEFT DELETING LEADING '0'.
*
*        wa_tab3-vkorg = wa_ce11000-vkorg.
*        wa_tab3-land1 = wa_ce11000-land1.
*      ELSEIF wa_ce11000-vkorg = '1500'.
*        CONCATENATE wa_ce11000-artnr '-' 'Export' INTO wa_tab3-artnr.
*        SHIFT wa_tab3-artnr LEFT DELETING LEADING '0'.
*
*        wa_tab3-vkorg = wa_ce11000-vkorg.
*        wa_tab3-land1 = wa_ce11000-land1.
*      ENDIF.
*
*      wa_tab3-meins = wa_ce11000-absmg_me.
*      wa_tab3-absmg = wa_tab3-absmg + wa_ce11000-absmg.
*      wa_tab3-value = wa_tab3-value + wa_ce11000-erlos.
*
**DBK Amount processing
*      CLEAR:wa_bkpf_dbk.
*      LOOP AT it_bkpf_dbk INTO wa_bkpf_dbk WHERE gjahr = wa_ce11000-gjahr
*                                           AND   xblnr = wa_ce11000-rbeln.
*        CLEAR:wa_bseg_dbk.
*        LOOP AT it_bseg_dbk INTO wa_bseg_dbk WHERE belnr = wa_bkpf_dbk-belnr
*                                             AND   gjahr = wa_bkpf_dbk-gjahr.
*          wa_tab3-dbk_meis = wa_tab3-dbk_meis + wa_bseg_dbk-dmbtr.
*        ENDLOOP.
*      ENDLOOP.
*
**MEIS Amount processing
*      CLEAR:wa_bkpf_meis.
*      LOOP AT it_bkpf_meis INTO wa_bkpf_meis WHERE gjahr = wa_ce11000-gjahr
*                                             AND   xblnr = wa_ce11000-rbeln.
*        CLEAR:wa_bseg_meis.
*        LOOP AT it_bseg_meis INTO wa_bseg_meis WHERE belnr = wa_bkpf_meis-belnr
*                                               AND   gjahr = wa_bkpf_meis-gjahr.
*          wa_tab3-dbk_meis = wa_tab3-dbk_meis + wa_bseg_meis-dmbtr.
*        ENDLOOP.
*      ENDLOOP.
*
*      CLEAR:wa_ce11000_tmp.
*      READ TABLE it_ce11000 INTO wa_ce11000_tmp INDEX v_tabix.
*      IF  wa_ce11000-vkorg NE wa_ce11000_tmp-vkorg OR
*        ( wa_ce11000-artnr NE wa_ce11000_tmp-artnr AND
*          wa_ce11000-vkorg =  wa_ce11000_tmp-vkorg ) OR
*        ( wa_ce11000-artnr = wa_ce11000_tmp-artnr AND
*          wa_ce11000-vkorg =  wa_ce11000_tmp-vkorg AND
*          wa_ce11000-land1 NE wa_ce11000_tmp-land1 ) .
*
*        wa_tab3-kg_rate = wa_tab3-value / wa_tab3-absmg.
*        wa_tab3-kg_rate = ( wa_tab3-kg_rate * 10000 ) / wa_ce11000-kursf.
*
*        wa_tab3-amount = wa_tab3-value + wa_tab3-dbk_meis.
*
*        APPEND wa_tab3 TO it_tab3.
*        CLEAR:wa_tab3.
*
*
*        IF wa_ce11000-artnr NE wa_ce11000_tmp-artnr.
*          CLEAR:wa_ce11000_tmp,wa_tab3,v_tabix.
*          LOOP AT it_ce11000_tmp INTO wa_ce11000_tmp WHERE artnr = wa_ce11000-artnr
*                                                     AND   vkorg = '1500'.
*            v_tabix = sy-tabix + 1.
*
*            CONCATENATE wa_ce11000_tmp-artnr '-' 'Export' INTO wa_tab3-artnr.
*            SHIFT wa_tab3-artnr LEFT DELETING LEADING '0'.
*
*            wa_tab3-vkorg = wa_ce11000_tmp-vkorg.
*            wa_tab3-land1 = wa_ce11000_tmp-land1.
*            wa_tab3-meins = wa_ce11000-absmg_me.
*            wa_tab3-absmg = wa_tab3-absmg + wa_ce11000_tmp-absmg.
*            wa_tab3-value = wa_tab3-value + wa_ce11000_tmp-erlos.
*
*            CLEAR:wa_ce11000_tmp1.
*            READ TABLE it_ce11000_tmp INTO wa_ce11000_tmp1 INDEX v_tabix.
*            IF ( wa_ce11000_tmp-artnr = wa_ce11000_tmp1-artnr AND
*               wa_ce11000_tmp-land1 NE wa_ce11000_tmp1-land1 ) OR
*               sy-subrc = 0.
*
*              wa_tab3-kg_rate = wa_tab3-value / wa_tab3-absmg.
*              wa_tab3-kg_rate = ( wa_tab3-kg_rate * 10000 ) / wa_ce11000-kursf.
*
*              wa_tab3-amount = wa_tab3-value + wa_tab3-dbk_meis.
*
*              APPEND wa_tab3 TO it_tab3.
*              CLEAR:wa_tab3.
*            ENDIF.
*
*          ENDLOOP.
*        ENDIF.
*
*      ENDIF.
*    ENDLOOP.

    LOOP AT it_ce11000 INTO wa_ce11000.
      v_tabix = sy-tabix + 1.

      v_artnr_tmp = wa_ce11000-artnr.

      CHECK v_artnr_tmp GE 15000000
      AND   v_artnr_tmp LE 16999999.

      wa_tab3-absmg = wa_tab3-absmg + wa_ce11000-absmg.
      wa_tab3-value = wa_tab3-value + wa_ce11000-erlos.

      wa_ce11000-consume_categ = abap_true.
      MODIFY it_ce11000 FROM wa_ce11000 INDEX sy-tabix.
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
            wa_tab3-dbk_meis = wa_tab3-dbk_meis + wa_bseg_dbk-dmbtr.
          ENDLOOP.
        ENDLOOP.

*MEIS Amount processing
        CLEAR:wa_bkpf_meis.
        LOOP AT it_bkpf_meis INTO wa_bkpf_meis WHERE gjahr = wa_ce11000-gjahr
                                               AND   xblnr = wa_ce11000-rbeln.
          CLEAR:wa_bseg_meis.
          LOOP AT it_bseg_meis INTO wa_bseg_meis WHERE belnr = wa_bkpf_meis-belnr
                                                 AND   gjahr = wa_bkpf_meis-gjahr.
            wa_tab3-dbk_meis = wa_tab3-dbk_meis + wa_bseg_meis-dmbtr.
          ENDLOOP.
        ENDLOOP.

**** temp changes
      ENDIF.
**** temp changes

      CLEAR:wa_ce11000_tmp.
      READ TABLE it_ce11000 INTO wa_ce11000_tmp INDEX v_tabix.

      IF wa_ce11000-artnr NE wa_ce11000_tmp-artnr
      OR wa_ce11000-gjahr NE wa_ce11000_tmp-gjahr
      OR wa_ce11000-vkorg NE wa_ce11000_tmp-vkorg
      OR wa_ce11000-land1 NE wa_ce11000_tmp-land1
      OR wa_ce11000-kndnr NE wa_ce11000_tmp-kndnr

**** considering currency 'WAERK'
        OR wa_ce11000-frwae NE wa_ce11000-frwae
****
      OR sy-subrc NE 0.

        wa_tab3-meins = wa_ce11000-absmg_me.

        IF wa_tab3-absmg IS INITIAL.
          wa_tab3-absmg = 0.
        ELSE.
          wa_tab3-kg_rate = wa_tab3-value / wa_tab3-absmg.
        ENDIF.

        IF wa_ce11000-vkorg = '1100'.
          CONCATENATE wa_ce11000-artnr '-' 'Domestic' INTO wa_tab3-artnr.
        ELSEIF wa_ce11000-vkorg = '1500'.
          CONCATENATE wa_ce11000-artnr '-' 'Export' INTO wa_tab3-artnr.
        ENDIF.

        SHIFT wa_tab3-artnr LEFT DELETING LEADING '0'.
        wa_tab3-vkorg = wa_ce11000-vkorg.
        wa_tab3-land1 = wa_ce11000-land1.
        wa_tab3-kndnr = wa_ce11000-kndnr.
        wa_tab3-amount = wa_tab3-value + wa_tab3-dbk_meis.

**** considering currency 'WAERK'
        wa_tab3-frwae = wa_ce11000-frwae.
****

        APPEND wa_tab3 TO it_tab3.
        CLEAR:wa_tab3.
      ENDIF.
    ENDLOOP.
****TASK1 temp changes – end12
  ENDIF.

****TASK1 temp changes – start13
**Delete blank line from it_tab2.
*  DELETE it_tab2 WHERE artnr = space.

**Get data into temp table
*  REFRESH:it_tab3_tmp.
*  it_tab3_tmp = it_tab3.
*
**Prepare data for tab4
*  LOOP AT it_tab2 INTO wa_tab2.
*
*    CLEAR:wa_tab3.
*    READ TABLE it_tab3_tmp INTO wa_tab3 WITH KEY artnr = wa_tab2-artnr
*                                             vkorg = wa_tab2-vkorg
*                                             land1 = wa_tab2-land1.
*    IF sy-subrc = 0.
*      DELETE it_tab3_tmp INDEX sy-tabix.
*    ENDIF.
*
*    wa_tab4-vkorg = wa_tab2-vkorg.
*
*    wa_tab4-artnr = wa_tab2-artnr.
*    wa_tab4-land1 = wa_tab2-land1.
*    wa_tab4-meins = wa_tab2-meins.
*    wa_tab4-absmg  = wa_tab3-absmg - wa_tab2-absmg.
*    wa_tab4-amount = wa_tab3-amount - wa_tab2-amount.
*    APPEND wa_tab4 TO it_tab4.
*    CLEAR:wa_tab4.
*  ENDLOOP.
*
**Process remaining data of it_tab3
*  LOOP AT it_tab3_tmp INTO wa_tab3.
*    wa_tab4-artnr = wa_tab3-artnr.
*    wa_tab4-land1 = wa_tab3-land1.
*    wa_tab4-meins = wa_tab3-meins.
*    wa_tab4-absmg  = wa_tab3-absmg .
*    wa_tab4-amount = wa_tab3-amount.
*    APPEND wa_tab4 TO it_tab4.
*    CLEAR:wa_tab4.
*  ENDLOOP.
  CLEAR v_tabix.
  LOOP AT it_tab1 INTO wa_tab1.
    wa_tab-sp_artnr = wa_tab1-artnr.
    wa_tab-sp_maktx = wa_tab1-maktx.
    wa_tab-sp_gjahr = wa_tab1-gjahr.
    wa_tab-sp_vkorg = wa_tab1-vkorg.
    wa_tab-sp_land1 = wa_tab1-land1.
    wa_tab-sp_kunnr = wa_tab1-kunnr.
    wa_tab-sp_name1 = wa_tab1-name1.
    wa_tab-sp_meins = wa_tab1-meins.
    wa_tab-sp_absmg = wa_tab1-absmg.
    wa_tab-sp_kg_rate = wa_tab1-kg_rate.
    wa_tab-sp_value = wa_tab1-value.
    wa_tab-sp_amount = wa_tab1-amount.
    wa_tab-sp_add_charges = wa_tab1-amount - wa_tab1-value.

**** considering currency
    wa_tab-sp_kg_rate1 = wa_tab1-kg_rate1.
    wa_tab-sp_waerk = wa_tab1-waerk.
    wa_tab-sp_exch_rate = wa_tab1-exch_rate.
****


    READ TABLE it_tab2  WITH KEY artnr = wa_tab1-artnr
                                 vkorg = wa_tab1-vkorg
                                 land1 = wa_tab1-land1
                                 kunnr = wa_tab1-kunnr
**** considering currency
                                 waerk = wa_tab1-waerk
****
                         INTO wa_tab2.
    IF sy-subrc EQ 0.
      wa_tab-spd_absmg = wa_tab2-absmg.
      wa_tab-spd_kg_rate = wa_tab2-kg_rate.
      wa_tab-spd_value = wa_tab2-value.
      wa_tab-spd_amount = wa_tab2-amount.
      wa_tab-spd_add_charges = wa_tab2-amount - wa_tab2-value.
    ENDIF.

*      IF wa_tab1-kunnr IS NOT INITIAL.
*        READ TABLE it_tab3  WITH KEY artnr = wa_tab1-artnr
*                                     vkorg = wa_tab1-vkorg
*                                     land1 = wa_tab1-land1
*                                     kndnr = wa_tab1-kunnr
*                             INTO wa_tab3.
*
*        IF sy-subrc EQ 0.
*          wa_tab-sa_absmg = wa_tab3-absmg.
*          wa_tab-sa_kg_rate = wa_tab3-kg_rate.
*          wa_tab-sa_value = wa_tab3-value.
*          wa_tab-sa_amount = wa_tab3-amount.
*          wa_tab-sa_add_charges = wa_tab3-amount - wa_tab3-value.
*
*          wa_tab-va_absmg  = wa_tab3-absmg - wa_tab2-absmg.
*          wa_tab-va_amount = wa_tab3-amount - wa_tab2-amount.
*        ENDIF.
*
*      ELSE.
*
*        LOOP AT it_tab3 INTO wa_tab3_tmp
*          WHERE artnr = wa_tab1-artnr
*           AND  vkorg = wa_tab1-vkorg
*           AND  land1 = wa_tab1-land1.
*
*          READ TABLE it_tab1 WITH KEY
*                         artnr = wa_tab3_tmp-artnr
*                         vkorg = wa_tab3_tmp-vkorg
*                         land1 = wa_tab3_tmp-land1
*                         kunnr = wa_tab3_tmp-kndnr TRANSPORTING NO FIELDS.
*          IF sy-subrc NE 0.
*            wa_tab-sa_absmg = wa_tab-sa_absmg + wa_tab3_tmp-absmg.
**            wa_tab-sa_kg_rate = wa_tab-sa_kg_rate + wa_tab3_tmp-kg_rate.
*            wa_tab-sa_value = wa_tab-sa_value + wa_tab3_tmp-value.
*            wa_tab-sa_amount = wa_tab-sa_amount +  wa_tab3_tmp-amount.
*          ENDIF.
*
*        ENDLOOP.
*        wa_tab-sa_add_charges = wa_tab-sa_amount - wa_tab-sa_value.
*        wa_tab-sa_kg_rate = wa_tab-sa_value / wa_tab-sa_absmg.
*        wa_tab-va_absmg  = wa_tab-sa_absmg - wa_tab2-absmg.
*        wa_tab-va_amount = wa_tab-sa_amount - wa_tab2-amount.
*      ENDIF.

**** new change
    IF wa_tab1-artnr EQ 'OTHERS-Domestic'
      OR wa_tab1-artnr EQ 'OTHERS-Export'.

      LOOP AT it_tab3 INTO wa_tab3_tmp
        WHERE vkorg = wa_tab1-vkorg
        AND consume_categ IS INITIAL.

        v_tabix = sy-tabix.


        IF wa_tab1-waerk IS NOT INITIAL.
          CHECK wa_tab1-waerk EQ wa_tab3_tmp-frwae.
        ENDIF.

        READ TABLE it_tab1 WITH KEY
                       artnr = wa_tab3_tmp-artnr
                       vkorg = wa_tab3_tmp-vkorg
                       land1 = wa_tab3_tmp-land1
                       kunnr = wa_tab3_tmp-kndnr
**** considering currency
                       waerk = wa_tab3_tmp-frwae
****
                        TRANSPORTING NO FIELDS.

        IF sy-subrc NE 0.
          wa_tab-sa_absmg = wa_tab-sa_absmg + wa_tab3_tmp-absmg.
          wa_tab-sa_value = wa_tab-sa_value + wa_tab3_tmp-value.
          wa_tab-sa_amount = wa_tab-sa_amount +  wa_tab3_tmp-amount.
          IF wa_tab1-artnr EQ 'OTHERS-Domestic'.
            wa_tab3_tmp-consume_categ = 1.
          ELSE.
            wa_tab3_tmp-consume_categ = 2.
          ENDIF.
          MODIFY it_tab3 FROM wa_tab3_tmp INDEX v_tabix.
*          APPEND wa_tab3_tmp TO it_tab3_tmp.
        ENDIF.
      ENDLOOP.

      wa_tab-sa_add_charges = wa_tab-sa_amount - wa_tab-sa_value.

      IF wa_tab-sa_absmg IS  NOT INITIAL.
        wa_tab-sa_kg_rate = wa_tab-sa_value / wa_tab-sa_absmg.
      ELSE.
        wa_tab-sa_kg_rate = 0.
      ENDIF.
      wa_tab-va_absmg  = wa_tab-sa_absmg - wa_tab2-absmg.
      wa_tab-va_amount = wa_tab-sa_amount - wa_tab2-amount.

    ELSEIF wa_tab1-kunnr IS INITIAL
      AND wa_tab1-land1 IS INITIAL.

      LOOP AT it_tab3 INTO wa_tab3_tmp
        WHERE artnr = wa_tab1-artnr
         AND  vkorg = wa_tab1-vkorg.
*         AND consume_categ is INITIAL.

        v_tabix = sy-tabix.

        IF wa_tab1-waerk IS NOT INITIAL.
          CHECK wa_tab1-waerk EQ wa_tab3_tmp-frwae.
        ENDIF.

        READ TABLE it_tab1 WITH KEY
                       artnr = wa_tab3_tmp-artnr
                       vkorg = wa_tab3_tmp-vkorg
                       land1 = wa_tab3_tmp-land1
                       kunnr = wa_tab3_tmp-kndnr
**** considering currency
                       waerk = wa_tab3_tmp-frwae
****
                       TRANSPORTING NO FIELDS.

        IF sy-subrc NE 0.

          IF wa_tab3_tmp-consume_categ IS NOT INITIAL.
*            OR wa_tab3_tmp-consume_categ EQ 1
*            OR wa_tab3_tmp-consume_categ EQ 2.

            IF wa_tab3_tmp-consume_categ EQ 1.
              READ TABLE it_tab WITH KEY
                                  sp_artnr = 'OTHERS-Domestic'
                                  sp_vkorg = wa_tab3_tmp-vkorg
                                  sp_waerk = wa_tab1-waerk
                                   INTO wa_tab_tmp.

            ELSEIF wa_tab3_tmp-consume_categ EQ 2.
              READ TABLE it_tab WITH KEY
                                  sp_artnr = 'OTHERS-Export'
                                  sp_vkorg = wa_tab3_tmp-vkorg
                                  sp_waerk = wa_tab1-waerk
                                   INTO wa_tab_tmp.
            ENDIF.

            IF sy-subrc EQ 0.
              v_tabix_tab = sy-tabix.
              wa_tab_tmp-sa_absmg = wa_tab_tmp-sa_absmg - wa_tab3_tmp-absmg.
              wa_tab_tmp-sa_value = wa_tab_tmp-sa_value - wa_tab3_tmp-value.
              wa_tab_tmp-sa_amount = wa_tab_tmp-sa_amount - wa_tab3_tmp-amount.
              wa_tab_tmp-sa_add_charges = wa_tab_tmp-sa_amount - wa_tab_tmp-sa_value.

              IF wa_tab_tmp-sa_absmg  IS NOT INITIAL.
                wa_tab_tmp-sa_kg_rate = wa_tab_tmp-sa_value / wa_tab_tmp-sa_absmg. """
              ELSE.
                wa_tab_tmp-sa_kg_rate = 0.
              ENDIF.

              READ TABLE it_tab2  WITH KEY    artnr = wa_tab3_tmp-artnr
                                              vkorg = wa_tab3_tmp-vkorg
                                              land1 = wa_tab3_tmp-land1
                                              kunnr = wa_tab3_tmp-kndnr
**** considering currency
                                              waerk = wa_tab1-waerk
****

                                      INTO wa_tab2_tmp.
              IF sy-subrc EQ 0.
                wa_tab_tmp-va_absmg  = wa_tab_tmp-sa_absmg - wa_tab2_tmp-absmg.
                wa_tab_tmp-va_amount = wa_tab_tmp-sa_amount - wa_tab2_tmp-amount.
              ENDIF.
              MODIFY it_tab FROM wa_tab_tmp INDEX v_tabix_tab. " update the output line item
            ENDIF.
          ENDIF.

          IF wa_tab3_tmp-consume_categ NE 3
          AND wa_tab3_tmp-consume_categ NE 4
          AND wa_tab3_tmp-consume_categ NE 5
          AND wa_tab3_tmp-consume_categ NE 6.

            wa_tab-sa_absmg = wa_tab-sa_absmg + wa_tab3_tmp-absmg.
            wa_tab-sa_value = wa_tab-sa_value + wa_tab3_tmp-value.
            wa_tab-sa_amount = wa_tab-sa_amount +  wa_tab3_tmp-amount.
            wa_tab3_tmp-consume_categ = 5.
            MODIFY it_tab3 FROM wa_tab3_tmp INDEX v_tabix.
*          APPEND wa_tab3_tmp TO it_tab3_tmp.

          ENDIF.
        ENDIF.
      ENDLOOP.
      wa_tab-sa_add_charges = wa_tab-sa_amount - wa_tab-sa_value.

      IF wa_tab-sa_absmg IS NOT INITIAL.
        wa_tab-sa_kg_rate = wa_tab-sa_value / wa_tab-sa_absmg.
      ELSE.
        wa_tab-sa_kg_rate = 0.
      ENDIF.

      wa_tab-va_absmg  = wa_tab-sa_absmg - wa_tab2-absmg.
      wa_tab-va_amount = wa_tab-sa_amount - wa_tab2-amount.


    ELSEIF wa_tab1-kunnr IS NOT INITIAL
       AND wa_tab1-land1 IS INITIAL.

      LOOP AT it_tab3 INTO wa_tab3_tmp
        WHERE artnr = wa_tab1-artnr
         AND  vkorg = wa_tab1-vkorg
         AND  kndnr = wa_tab1-kunnr.
*         AND  consume_categ is INITIAL.

        v_tabix = sy-tabix.

        IF wa_tab1-waerk IS NOT INITIAL.
          CHECK wa_tab1-waerk EQ wa_tab3_tmp-frwae.
        ENDIF.

        READ TABLE it_tab1 WITH KEY
                       artnr = wa_tab3_tmp-artnr
                       vkorg = wa_tab3_tmp-vkorg
                       land1 = wa_tab3_tmp-land1
**** considering currency
                       waerk = wa_tab3_tmp-frwae
****
                       kunnr = wa_tab3_tmp-kndnr TRANSPORTING NO FIELDS.
        IF sy-subrc NE 0.

*          READ TABLE it_tab3_tmp
*                       WITH KEY artnr = wa_tab3_tmp-artnr
*                                vkorg = wa_tab3_tmp-vkorg
*                                land1 = wa_tab3_tmp-land1
*                                kndnr = wa_tab3_tmp-kndnr TRANSPORTING NO FIELDS.
          IF wa_tab3_tmp-consume_categ IS NOT INITIAL.
*            READ TABLE it_tab WITH KEY
*                                sp_artnr = wa_tab3_tmp-artnr
*                                sp_vkorg = wa_tab3_tmp-vkorg
*                                sp_land1 = ''
*                                sp_kunnr = wa_tab3_tmp-kndnr INTO wa_tab_tmp.
            IF wa_tab3_tmp-consume_categ EQ 1.
              READ TABLE it_tab WITH KEY
                                  sp_artnr = 'OTHERS-Domestic'
                                  sp_vkorg = wa_tab3_tmp-vkorg
**** considering currency
                                  sp_waerk = wa_tab1-waerk
****

                                   INTO wa_tab_tmp.
            ELSEIF wa_tab3_tmp-consume_categ EQ 2.
              READ TABLE it_tab WITH KEY
                                  sp_artnr = 'OTHERS-Export'
                                  sp_vkorg = wa_tab3_tmp-vkorg
**** considering currency
                                  sp_waerk = wa_tab1-waerk
****
                                   INTO wa_tab_tmp.
            ELSEIF wa_tab3_tmp-consume_categ EQ 4.
              READ TABLE it_tab WITH KEY
                                  sp_artnr = wa_tab3_tmp-artnr
                                  sp_vkorg = wa_tab3_tmp-vkorg
                                  sp_land1 = wa_tab3_tmp-land1
                                  sp_kunnr = ''
**** considering currency
                                  sp_waerk = wa_tab1-waerk
****
                                   INTO wa_tab_tmp.
            ELSEIF wa_tab3_tmp-consume_categ EQ 5.
              READ TABLE it_tab WITH KEY
                                  sp_artnr = wa_tab3_tmp-artnr
                                  sp_vkorg = wa_tab3_tmp-vkorg
                                  sp_land1 = ''
                                  sp_kunnr = ''
**** considering currency
                                  sp_waerk = wa_tab1-waerk
****
                                   INTO wa_tab_tmp.
            ENDIF.
            IF sy-subrc EQ 0.
              v_tabix_tab = sy-tabix.
              wa_tab_tmp-sa_absmg = wa_tab_tmp-sa_absmg - wa_tab3_tmp-absmg.
              wa_tab_tmp-sa_value = wa_tab_tmp-sa_value - wa_tab3_tmp-value.
              wa_tab_tmp-sa_amount = wa_tab_tmp-sa_amount - wa_tab3_tmp-amount.
              wa_tab_tmp-sa_add_charges = wa_tab_tmp-sa_amount - wa_tab_tmp-sa_value.

              IF wa_tab_tmp-sa_absmg IS NOT INITIAL.
                wa_tab_tmp-sa_kg_rate = wa_tab_tmp-sa_value / wa_tab_tmp-sa_absmg. """
              ELSE.
                wa_tab_tmp-sa_kg_rate = 0.
              ENDIF.

              READ TABLE it_tab2  WITH KEY    artnr = wa_tab3_tmp-artnr
                                              vkorg = wa_tab3_tmp-vkorg
                                              land1 = wa_tab3_tmp-land1
                                              kunnr = wa_tab3_tmp-kndnr
**** considering currency
                                              waerk = wa_tab1-waerk
****
                                      INTO wa_tab2_tmp.
              IF sy-subrc EQ 0.
                wa_tab_tmp-va_absmg  = wa_tab_tmp-sa_absmg - wa_tab2_tmp-absmg.
                wa_tab_tmp-va_amount = wa_tab_tmp-sa_amount - wa_tab2_tmp-amount.
              ENDIF.

              MODIFY it_tab FROM wa_tab_tmp INDEX v_tabix_tab.
            ENDIF.
          ENDIF.

          IF wa_tab3-consume_categ NE 3
          AND wa_tab3-consume_categ NE 6.
            wa_tab-sa_absmg = wa_tab-sa_absmg + wa_tab3_tmp-absmg.
            wa_tab-sa_value = wa_tab-sa_value + wa_tab3_tmp-value.
            wa_tab-sa_amount = wa_tab-sa_amount +  wa_tab3_tmp-amount.
            wa_tab3_tmp-consume_categ = 3.
            MODIFY it_tab3 FROM wa_tab3_tmp INDEX v_tabix.
          ENDIF.
*          APPEND wa_tab3_tmp TO it_tab3_tmp.
        ENDIF.

      ENDLOOP.
      wa_tab-sa_add_charges = wa_tab-sa_amount - wa_tab-sa_value.

      IF wa_tab-sa_absmg IS NOT INITIAL.
        wa_tab-sa_kg_rate = wa_tab-sa_value / wa_tab-sa_absmg.
      ELSE.
        wa_tab-sa_kg_rate = 0.
      ENDIF.

      wa_tab-va_absmg  = wa_tab-sa_absmg - wa_tab2-absmg.
      wa_tab-va_amount = wa_tab-sa_amount - wa_tab2-amount.

    ELSEIF wa_tab1-kunnr IS INITIAL
      AND wa_tab1-land1 IS NOT INITIAL.

      LOOP AT it_tab3 INTO wa_tab3_tmp
        WHERE artnr = wa_tab1-artnr
         AND  vkorg = wa_tab1-vkorg
         AND  land1 = wa_tab1-land1.
*         AND  consume_categ is INITIAL.

        v_tabix = sy-tabix.

**** considering currency
        IF wa_tab1-waerk IS NOT INITIAL.
          CHECK wa_tab1-waerk EQ wa_tab3_tmp-frwae.
        ENDIF.
****
        READ TABLE it_tab1 WITH KEY
                       artnr = wa_tab3_tmp-artnr
                       vkorg = wa_tab3_tmp-vkorg
                       land1 = wa_tab3_tmp-land1
                       kunnr = wa_tab3_tmp-kndnr
**** considering currency
                       waerk = wa_tab3_tmp-frwae
****
                       TRANSPORTING NO FIELDS.
        IF sy-subrc NE 0.

*          READ TABLE it_tab3_tmp
*                       WITH KEY artnr = wa_tab3_tmp-artnr
*                                vkorg = wa_tab3_tmp-vkorg
*                                land1 = wa_tab3_tmp-land1
*                                kndnr = wa_tab3_tmp-kndnr TRANSPORTING NO FIELDS.
          IF wa_tab3_tmp-consume_categ IS NOT INITIAL.
*           OR wa_tab3_tmp-consume_categ EQ 1
*           OR wa_tab3_tmp-consume_categ EQ 2
*           OR wa_tab3_tmp-consume_categ EQ 5 .

            IF wa_tab3_tmp-consume_categ EQ 1.
              READ TABLE it_tab WITH KEY
                                  sp_artnr = 'OTHERS-Domestic'
                                  sp_vkorg = wa_tab3_tmp-vkorg
**** considering currency
                                  sp_waerk = wa_tab1-waerk
****
                                   INTO wa_tab_tmp.

            ELSEIF wa_tab3_tmp-consume_categ EQ 2.
              READ TABLE it_tab WITH KEY
                                  sp_artnr = 'OTHERS-Export'
                                  sp_vkorg = wa_tab3_tmp-vkorg
**** considering currency
                                  sp_waerk = wa_tab1-waerk
****
                                   INTO wa_tab_tmp.
            ELSEIF wa_tab3_tmp-consume_categ EQ 5.
              READ TABLE it_tab WITH KEY
                                  sp_artnr = wa_tab3_tmp-artnr
                                  sp_vkorg = wa_tab3_tmp-vkorg
                                  sp_land1 = ''
                                  sp_kunnr = ''
**** considering currency
                                  sp_waerk = wa_tab1-waerk
****
                                   INTO wa_tab_tmp.
            ENDIF.

            IF sy-subrc EQ 0.
              v_tabix_tab = sy-tabix.
              wa_tab_tmp-sa_absmg = wa_tab_tmp-sa_absmg - wa_tab3_tmp-absmg.
              wa_tab_tmp-sa_value = wa_tab_tmp-sa_value - wa_tab3_tmp-value.
              wa_tab_tmp-sa_amount = wa_tab_tmp-sa_amount - wa_tab3_tmp-amount.
              wa_tab_tmp-sa_add_charges = wa_tab_tmp-sa_amount - wa_tab_tmp-sa_value.

              IF wa_tab_tmp-sa_absmg IS NOT INITIAL.
                wa_tab_tmp-sa_kg_rate = wa_tab_tmp-sa_value / wa_tab_tmp-sa_absmg. """
              ELSE.
                wa_tab_tmp-sa_kg_rate = 0.
              ENDIF.

              READ TABLE it_tab2  WITH KEY    artnr = wa_tab3_tmp-artnr
                                              vkorg = wa_tab3_tmp-vkorg
                                              land1 = wa_tab3_tmp-land1
                                              kunnr = wa_tab3_tmp-kndnr
**** considering currency
                                              waerk = wa_tab1-waerk
****
                                      INTO wa_tab2_tmp.
              IF sy-subrc EQ 0.
                wa_tab_tmp-va_absmg  = wa_tab_tmp-sa_absmg - wa_tab2_tmp-absmg.
                wa_tab_tmp-va_amount = wa_tab_tmp-sa_amount - wa_tab2_tmp-amount.
              ENDIF.
              MODIFY it_tab FROM wa_tab_tmp INDEX v_tabix_tab. " update the output line item
            ENDIF.
          ENDIF.

          IF wa_tab3_tmp-consume_categ NE 3
            AND wa_tab3_tmp-consume_categ NE 6
            AND wa_tab3_tmp-consume_categ NE 4.
            wa_tab-sa_absmg = wa_tab-sa_absmg + wa_tab3_tmp-absmg.
            wa_tab-sa_value = wa_tab-sa_value + wa_tab3_tmp-value.
            wa_tab-sa_amount = wa_tab-sa_amount +  wa_tab3_tmp-amount.
            wa_tab3_tmp-consume_categ = 4.
            MODIFY it_tab3 FROM wa_tab3_tmp INDEX v_tabix.
*            APPEND wa_tab3_tmp TO it_tab3_tmp.
          ENDIF.
        ENDIF.

      ENDLOOP.
      wa_tab-sa_add_charges = wa_tab-sa_amount - wa_tab-sa_value.

      IF wa_tab-sa_absmg IS NOT INITIAL.
        wa_tab-sa_kg_rate = wa_tab-sa_value / wa_tab-sa_absmg.
      ELSE.
        wa_tab-sa_kg_rate  = 0.
      ENDIF.

      wa_tab-va_absmg  = wa_tab-sa_absmg - wa_tab2-absmg.
      wa_tab-va_amount = wa_tab-sa_amount - wa_tab2-amount.

    ELSEIF wa_tab1-kunnr IS NOT INITIAL
      AND wa_tab1-land1 IS NOT INITIAL.

      LOOP AT it_tab3 INTO wa_tab3_tmp
        WHERE artnr = wa_tab1-artnr
         AND  vkorg = wa_tab1-vkorg
         AND  land1 = wa_tab1-land1
         AND  kndnr = wa_tab1-kunnr.

        v_tabix = sy-tabix.

        IF wa_tab1-waerk IS NOT INITIAL.
          CHECK wa_tab1-waerk EQ wa_tab3_tmp-frwae.
        ENDIF.

***************************************************************
*        READ TABLE it_tab1  WITH KEY artnr = wa_tab3_tmp-artnr
*                                     vkorg = wa_tab3_tmp-vkorg
*                                     land1 = wa_tab3_tmp-land1
*                                     kunnr = wa_tab3_tmp-kndnr
***** considering currency
*                                     waerk = wa_tab3_tmp-frwae
*****
**                           INTO wa_tab3.
*                                    TRANSPORTING NO FIELDS.
*
**      IF sy-subrc EQ 0.
*        IF sy-subrc NE 0.
************************************************************
*        v_tabix = sy-tabix.
*        AND wa_tab3-consume_categ IS INITIAL.

*          READ TABLE it_tab3_tmp " read on it_tab3_tmp to check if this actuals value has already been consumed elsewhere
*                       WITH KEY artnr = wa_tab3-artnr
*                                vkorg = wa_tab3-vkorg
*                                land1 = wa_tab3-land1
*                                kndnr = wa_tab3-kndnr TRANSPORTING NO FIELDS.
*OTHERS-Domestic'
*      OR wa_tab1-artnr EQ 'OTHERS-Export'
          IF wa_tab3_tmp-consume_categ IS NOT INITIAL.
            IF wa_tab3_tmp-consume_categ EQ 1.
              READ TABLE it_tab WITH KEY
                                  sp_artnr = 'OTHERS-Domestic'
                                  sp_vkorg = wa_tab3_tmp-vkorg
**** considering currency
                                  sp_waerk = wa_tab1-waerk
****
                                   INTO wa_tab_tmp.
            ELSEIF wa_tab3_tmp-consume_categ EQ 2.
              READ TABLE it_tab WITH KEY
                                  sp_artnr = 'OTHERS-Export'
                                  sp_vkorg = wa_tab3_tmp-vkorg
**** considering currency
                                  sp_waerk = wa_tab1-waerk
****
                                   INTO wa_tab_tmp.
            ELSEIF wa_tab3_tmp-consume_categ EQ 3.
              READ TABLE it_tab WITH KEY
                                  sp_artnr = wa_tab3_tmp-artnr
                                  sp_vkorg = wa_tab3_tmp-vkorg
                                  sp_land1 = ''
                                  sp_kunnr = wa_tab3_tmp-kndnr
**** considering currency
                                  sp_waerk = wa_tab1-waerk
****
                                   INTO wa_tab_tmp.
            ELSEIF wa_tab3-consume_categ EQ 4.
              READ TABLE it_tab WITH KEY
                                  sp_artnr = wa_tab3_tmp-artnr
                                  sp_vkorg = wa_tab3_tmp-vkorg
                                  sp_land1 = wa_tab3_tmp-land1
                                  sp_kunnr = ''
**** considering currency
                                  sp_waerk = wa_tab1-waerk
****
                                   INTO wa_tab_tmp.
            ELSEIF wa_tab3-consume_categ EQ 5.
              READ TABLE it_tab WITH KEY
                                  sp_artnr = wa_tab3_tmp-artnr
                                  sp_vkorg = wa_tab3_tmp-vkorg
                                  sp_land1 = ''
                                  sp_kunnr = ''
**** considering currency
                                  sp_waerk = wa_tab1-waerk
****
                                   INTO wa_tab_tmp.
            ENDIF.

            IF sy-subrc EQ 0. " if actuals value found used in any of the above scenario
*                then we have to make the adjustment in the value, amount , charges, variance etc.
              v_tabix_tab = sy-tabix.
              wa_tab_tmp-sa_absmg = wa_tab_tmp-sa_absmg - wa_tab3_tmp-absmg.
              wa_tab_tmp-sa_value = wa_tab_tmp-sa_value - wa_tab3_tmp-value.
              wa_tab_tmp-sa_amount = wa_tab_tmp-sa_amount - wa_tab3_tmp-amount.
              wa_tab_tmp-sa_add_charges = wa_tab_tmp-sa_amount - wa_tab_tmp-sa_value.

              IF wa_tab_tmp-sa_absmg IS NOT INITIAL.
                wa_tab_tmp-sa_kg_rate = wa_tab_tmp-sa_value / wa_tab_tmp-sa_absmg. """
              ELSE.
                wa_tab_tmp-sa_absmg  = 0.
              ENDIF.

              READ TABLE it_tab2  WITH KEY    artnr = wa_tab3_tmp-artnr
                                              vkorg = wa_tab3_tmp-vkorg
                                              land1 = wa_tab3_tmp-land1
                                              kunnr = wa_tab3_tmp-kndnr
**** considering currency
                                              waerk = wa_tab1-waerk
****
                                      INTO wa_tab2_tmp.
              IF sy-subrc EQ 0.
                wa_tab_tmp-va_absmg  = wa_tab_tmp-sa_absmg - wa_tab2_tmp-absmg.
                wa_tab_tmp-va_amount = wa_tab_tmp-sa_amount - wa_tab2_tmp-amount.
              ENDIF.

              MODIFY it_tab FROM wa_tab_tmp INDEX v_tabix_tab. " update the output line item
            ENDIF.
          ENDIF.

          IF wa_tab3_tmp-consume_categ NE 6.
            wa_tab3_tmp-consume_categ = 6. " mark this flag to let us know that this actual line item from it_tab3 has been consumed.
            MODIFY it_tab3 FROM wa_tab3_tmp INDEX v_tabix.
            wa_tab-sa_absmg = wa_tab-sa_absmg + wa_tab3_tmp-absmg.
*          wa_tab-sa_kg_rate = wa_tab3_tmp-kg_rate.
            wa_tab-sa_value = wa_tab-sa_value + wa_tab3_tmp-value.
            wa_tab-sa_amount = wa_tab-sa_amount + wa_tab3_tmp-amount.
*          wa_tab-sa_add_charges = wa_tab3_tmp-amount - wa_tab3_tmp-value.

*          wa_tab-va_absmg  = wa_tab3_tmp-absmg - wa_tab2-absmg.
*          wa_tab-va_amount = wa_tab3_tmp-amount - wa_tab2-amount.
          ENDIF.
*        APPEND wa_tab3 TO it_tab3_tmp. " add to this temp table : it_tab3_tmp to later cross check with for the consumed actuals
*        ENDIF.
      ENDLOOP.

      wa_tab-sa_add_charges = wa_tab-sa_amount - wa_tab-sa_value.

      IF wa_tab-sa_absmg IS NOT INITIAL.
        wa_tab-sa_kg_rate = wa_tab-sa_value / wa_tab-sa_absmg.
      ELSE.
        wa_tab-sa_kg_rate = 0.
      ENDIF.

      wa_tab-va_absmg  = wa_tab-sa_absmg - wa_tab2-absmg.
      wa_tab-va_amount = wa_tab-sa_amount - wa_tab2-amount.
    ENDIF.
*    ENDIF.
**** new change
    APPEND wa_tab TO it_tab. " add to output line item

    CLEAR : wa_tab,wa_tab1, wa_tab2 , wa_tab3 , wa_tab4, wa_tab3_tmp.
  ENDLOOP.

  PERFORM display_output.
****TASK1 temp changes – end13



*call screen for display data in 4 tabs
****TASK1 temp changes – start14
**  CALL SCREEN 100.
*  CALL SCREEN 200.
****TASK1 temp changes – end14

  INCLUDE z_fi_product_wise_screen.

*&SPWIZARD: DECLARATION OF TABLECONTROL 'TABC_0101' ITSELF
  CONTROLS: tabc_0101 TYPE TABLEVIEW USING SCREEN 0101.

*&SPWIZARD: LINES OF TABLECONTROL 'TABC_0101'
  DATA:     g_tabc_0101_lines  LIKE sy-loopc.

  DATA:     ok_code LIKE sy-ucomm.

*&SPWIZARD: OUTPUT MODULE FOR TC 'TABC_0101'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: UPDATE LINES FOR EQUIVALENT SCROLLBAR
MODULE tabc_0101_change_tc_attr OUTPUT.
  DESCRIBE TABLE it_tab1 LINES tabc_0101-lines.
ENDMODULE.

*&SPWIZARD: OUTPUT MODULE FOR TC 'TABC_0101'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: GET LINES OF TABLECONTROL
MODULE tabc_0101_get_lines OUTPUT.
  g_tabc_0101_lines = sy-loopc.
ENDMODULE.

*&SPWIZARD: INPUT MODULE FOR TC 'TABC_0101'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: PROCESS USER COMMAND
MODULE tabc_0101_user_command INPUT.
  ok_code = sy-ucomm.
  PERFORM user_ok_tc USING    'TABC_0101'
                              'IT_TAB1'
                              ' '
                     CHANGING ok_code.
  sy-ucomm = ok_code.
ENDMODULE.

*----------------------------------------------------------------------*
*   INCLUDE TABLECONTROL_FORMS                                         *
*----------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*&      Form  USER_OK_TC                                               *
*&---------------------------------------------------------------------*
FORM user_ok_tc USING    p_tc_name TYPE dynfnam
                         p_table_name
                         p_mark_name
                CHANGING p_ok      LIKE sy-ucomm.

*&SPWIZARD: BEGIN OF LOCAL DATA----------------------------------------*
  DATA: l_ok              TYPE sy-ucomm,
        l_offset          TYPE i.
*&SPWIZARD: END OF LOCAL DATA------------------------------------------*

*&SPWIZARD: Table control specific operations                          *
*&SPWIZARD: evaluate TC name and operations                            *
  SEARCH p_ok FOR p_tc_name.
  IF sy-subrc <> 0.
    EXIT.
  ENDIF.
  l_offset = strlen( p_tc_name ) + 1.
  l_ok = p_ok+l_offset.
*&SPWIZARD: execute general and TC specific operations                 *
  CASE l_ok.
    WHEN 'INSR'.                      "insert row
      PERFORM fcode_insert_row USING    p_tc_name
                                        p_table_name.
      CLEAR p_ok.

    WHEN 'DELE'.                      "delete row
      PERFORM fcode_delete_row USING    p_tc_name
                                        p_table_name
                                        p_mark_name.
      CLEAR p_ok.

    WHEN 'P--' OR                     "top of list
         'P-'  OR                     "previous page
         'P+'  OR                     "next page
         'P++'.                       "bottom of list
      PERFORM compute_scrolling_in_tc USING p_tc_name
                                            l_ok.
      CLEAR p_ok.
*     WHEN 'L--'.                       "total left
*       PERFORM FCODE_TOTAL_LEFT USING P_TC_NAME.
*
*     WHEN 'L-'.                        "column left
*       PERFORM FCODE_COLUMN_LEFT USING P_TC_NAME.
*
*     WHEN 'R+'.                        "column right
*       PERFORM FCODE_COLUMN_RIGHT USING P_TC_NAME.
*
*     WHEN 'R++'.                       "total right
*       PERFORM FCODE_TOTAL_RIGHT USING P_TC_NAME.
*
    WHEN 'MARK'.                      "mark all filled lines
      PERFORM fcode_tc_mark_lines USING p_tc_name
                                        p_table_name
                                        p_mark_name   .
      CLEAR p_ok.

    WHEN 'DMRK'.                      "demark all filled lines
      PERFORM fcode_tc_demark_lines USING p_tc_name
                                          p_table_name
                                          p_mark_name .
      CLEAR p_ok.

*     WHEN 'SASCEND'   OR
*          'SDESCEND'.                  "sort column
*       PERFORM FCODE_SORT_TC USING P_TC_NAME
*                                   l_ok.

  ENDCASE.

ENDFORM.                              " USER_OK_TC

*&---------------------------------------------------------------------*
*&      Form  FCODE_INSERT_ROW                                         *
*&---------------------------------------------------------------------*
FORM fcode_insert_row
              USING    p_tc_name           TYPE dynfnam
                       p_table_name             .

*&SPWIZARD: BEGIN OF LOCAL DATA----------------------------------------*
  DATA l_lines_name       LIKE feld-name.
  DATA l_selline          LIKE sy-stepl.
  DATA l_lastline         TYPE i.
  DATA l_line             TYPE i.
  DATA l_table_name       LIKE feld-name.
  FIELD-SYMBOLS <tc>                 TYPE cxtab_control.
  FIELD-SYMBOLS <table>              TYPE STANDARD TABLE.
  FIELD-SYMBOLS <lines>              TYPE i.
*&SPWIZARD: END OF LOCAL DATA------------------------------------------*

  ASSIGN (p_tc_name) TO <tc>.

*&SPWIZARD: get the table, which belongs to the tc                     *
  CONCATENATE p_table_name '[]' INTO l_table_name. "table body
  ASSIGN (l_table_name) TO <table>.                "not headerline

*&SPWIZARD: get looplines of TableControl                              *
  CONCATENATE 'G_' p_tc_name '_LINES' INTO l_lines_name.
  ASSIGN (l_lines_name) TO <lines>.

*&SPWIZARD: get current line                                           *
  GET CURSOR LINE l_selline.
  IF sy-subrc <> 0.                   " append line to table
    l_selline = <tc>-lines + 1.
*&SPWIZARD: set top line                                               *
    IF l_selline > <lines>.
      <tc>-top_line = l_selline - <lines> + 1 .
    ELSE.
      <tc>-top_line = 1.
    ENDIF.
  ELSE.                               " insert line into table
    l_selline = <tc>-top_line + l_selline - 1.
    l_lastline = <tc>-top_line + <lines> - 1.
  ENDIF.
*&SPWIZARD: set new cursor line                                        *
  l_line = l_selline - <tc>-top_line + 1.

*&SPWIZARD: insert initial line                                        *
  INSERT INITIAL LINE INTO <table> INDEX l_selline.
  <tc>-lines = <tc>-lines + 1.
*&SPWIZARD: set cursor                                                 *
  SET CURSOR LINE l_line.

ENDFORM.                              " FCODE_INSERT_ROW

*&---------------------------------------------------------------------*
*&      Form  FCODE_DELETE_ROW                                         *
*&---------------------------------------------------------------------*
FORM fcode_delete_row
              USING    p_tc_name           TYPE dynfnam
                       p_table_name
                       p_mark_name   .

*&SPWIZARD: BEGIN OF LOCAL DATA----------------------------------------*
  DATA l_table_name       LIKE feld-name.

  FIELD-SYMBOLS <tc>         TYPE cxtab_control.
  FIELD-SYMBOLS <table>      TYPE STANDARD TABLE.
  FIELD-SYMBOLS <wa>.
  FIELD-SYMBOLS <mark_field>.
*&SPWIZARD: END OF LOCAL DATA------------------------------------------*

  ASSIGN (p_tc_name) TO <tc>.

*&SPWIZARD: get the table, which belongs to the tc                     *
  CONCATENATE p_table_name '[]' INTO l_table_name. "table body
  ASSIGN (l_table_name) TO <table>.                "not headerline

*&SPWIZARD: delete marked lines                                        *
  DESCRIBE TABLE <table> LINES <tc>-lines.

  LOOP AT <table> ASSIGNING <wa>.

*&SPWIZARD: access to the component 'FLAG' of the table header         *
    ASSIGN COMPONENT p_mark_name OF STRUCTURE <wa> TO <mark_field>.

    IF <mark_field> = 'X'.
      DELETE <table> INDEX syst-tabix.
      IF sy-subrc = 0.
        <tc>-lines = <tc>-lines - 1.
      ENDIF.
    ENDIF.
  ENDLOOP.

ENDFORM.                              " FCODE_DELETE_ROW

*&---------------------------------------------------------------------*
*&      Form  COMPUTE_SCROLLING_IN_TC
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_TC_NAME  name of tablecontrol
*      -->P_OK       ok code
*----------------------------------------------------------------------*
FORM compute_scrolling_in_tc USING    p_tc_name
                                      p_ok.
*&SPWIZARD: BEGIN OF LOCAL DATA----------------------------------------*
  DATA l_tc_new_top_line     TYPE i.
  DATA l_tc_name             LIKE feld-name.
  DATA l_tc_lines_name       LIKE feld-name.
  DATA l_tc_field_name       LIKE feld-name.

  FIELD-SYMBOLS <tc>         TYPE cxtab_control.
  FIELD-SYMBOLS <lines>      TYPE i.
*&SPWIZARD: END OF LOCAL DATA------------------------------------------*

  ASSIGN (p_tc_name) TO <tc>.
*&SPWIZARD: get looplines of TableControl                              *
  CONCATENATE 'G_' p_tc_name '_LINES' INTO l_tc_lines_name.
  ASSIGN (l_tc_lines_name) TO <lines>.


*&SPWIZARD: is no line filled?                                         *
  IF <tc>-lines = 0.
*&SPWIZARD: yes, ...                                                   *
    l_tc_new_top_line = 1.
  ELSE.
*&SPWIZARD: no, ...                                                    *
    CALL FUNCTION 'SCROLLING_IN_TABLE'
      EXPORTING
        entry_act             = <tc>-top_line
        entry_from            = 1
        entry_to              = <tc>-lines
        last_page_full        = 'X'
        loops                 = <lines>
        ok_code               = p_ok
        overlapping           = 'X'
      IMPORTING
        entry_new             = l_tc_new_top_line
      EXCEPTIONS
*       NO_ENTRY_OR_PAGE_ACT  = 01
*       NO_ENTRY_TO           = 02
*       NO_OK_CODE_OR_PAGE_GO = 03
        OTHERS                = 0.
  ENDIF.

*&SPWIZARD: get actual tc and column                                   *
  GET CURSOR FIELD l_tc_field_name
             AREA  l_tc_name.

  IF syst-subrc = 0.
    IF l_tc_name = p_tc_name.
*&SPWIZARD: et actual column                                           *
      SET CURSOR FIELD l_tc_field_name LINE 1.
    ENDIF.
  ENDIF.

*&SPWIZARD: set the new top line                                       *
  <tc>-top_line = l_tc_new_top_line.


ENDFORM.                              " COMPUTE_SCROLLING_IN_TC

*&---------------------------------------------------------------------*
*&      Form  FCODE_TC_MARK_LINES
*&---------------------------------------------------------------------*
*       marks all TableControl lines
*----------------------------------------------------------------------*
*      -->P_TC_NAME  name of tablecontrol
*----------------------------------------------------------------------*
FORM fcode_tc_mark_lines USING p_tc_name
                               p_table_name
                               p_mark_name.
*&SPWIZARD: EGIN OF LOCAL DATA-----------------------------------------*
  DATA l_table_name       LIKE feld-name.

  FIELD-SYMBOLS <tc>         TYPE cxtab_control.
  FIELD-SYMBOLS <table>      TYPE STANDARD TABLE.
  FIELD-SYMBOLS <wa>.
  FIELD-SYMBOLS <mark_field>.
*&SPWIZARD: END OF LOCAL DATA------------------------------------------*

  ASSIGN (p_tc_name) TO <tc>.

*&SPWIZARD: get the table, which belongs to the tc                     *
  CONCATENATE p_table_name '[]' INTO l_table_name. "table body
  ASSIGN (l_table_name) TO <table>.                "not headerline

*&SPWIZARD: mark all filled lines                                      *
  LOOP AT <table> ASSIGNING <wa>.

*&SPWIZARD: access to the component 'FLAG' of the table header         *
    ASSIGN COMPONENT p_mark_name OF STRUCTURE <wa> TO <mark_field>.

    <mark_field> = 'X'.
  ENDLOOP.
ENDFORM.                                          "fcode_tc_mark_lines

*&---------------------------------------------------------------------*
*&      Form  FCODE_TC_DEMARK_LINES
*&---------------------------------------------------------------------*
*       demarks all TableControl lines
*----------------------------------------------------------------------*
*      -->P_TC_NAME  name of tablecontrol
*----------------------------------------------------------------------*
FORM fcode_tc_demark_lines USING p_tc_name
                                 p_table_name
                                 p_mark_name .
*&SPWIZARD: BEGIN OF LOCAL DATA----------------------------------------*
  DATA l_table_name       LIKE feld-name.

  FIELD-SYMBOLS <tc>         TYPE cxtab_control.
  FIELD-SYMBOLS <table>      TYPE STANDARD TABLE.
  FIELD-SYMBOLS <wa>.
  FIELD-SYMBOLS <mark_field>.
*&SPWIZARD: END OF LOCAL DATA------------------------------------------*

  ASSIGN (p_tc_name) TO <tc>.

*&SPWIZARD: get the table, which belongs to the tc                     *
  CONCATENATE p_table_name '[]' INTO l_table_name. "table body
  ASSIGN (l_table_name) TO <table>.                "not headerline

*&SPWIZARD: demark all filled lines                                    *
  LOOP AT <table> ASSIGNING <wa>.

*&SPWIZARD: access to the component 'FLAG' of the table header         *
    ASSIGN COMPONENT p_mark_name OF STRUCTURE <wa> TO <mark_field>.

    <mark_field> = space.
  ENDLOOP.
ENDFORM.                                          "fcode_tc_mark_lines

*&SPWIZARD: DECLARATION OF TABLECONTROL 'TABC_0104' ITSELF
CONTROLS: tabc_0104 TYPE TABLEVIEW USING SCREEN 0104.

*&SPWIZARD: LINES OF TABLECONTROL 'TABC_0104'
DATA:     g_tabc_0104_lines  LIKE sy-loopc.

*&SPWIZARD: OUTPUT MODULE FOR TC 'TABC_0104'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: UPDATE LINES FOR EQUIVALENT SCROLLBAR
MODULE tabc_0104_change_tc_attr OUTPUT.
  DESCRIBE TABLE it_tab4 LINES tabc_0104-lines.
ENDMODULE.

*&SPWIZARD: OUTPUT MODULE FOR TC 'TABC_0104'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: GET LINES OF TABLECONTROL
MODULE tabc_0104_get_lines OUTPUT.
  g_tabc_0104_lines = sy-loopc.
ENDMODULE.

*&SPWIZARD: INPUT MODULE FOR TC 'TABC_0104'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: PROCESS USER COMMAND
MODULE tabc_0104_user_command INPUT.
  ok_code = sy-ucomm.
  PERFORM user_ok_tc USING    'TABC_0104'
                              'IT_TAB4'
                              ' '
                     CHANGING ok_code.
  sy-ucomm = ok_code.
ENDMODULE.

*&SPWIZARD: DECLARATION OF TABLECONTROL 'TABC_0103' ITSELF
CONTROLS: tabc_0103 TYPE TABLEVIEW USING SCREEN 0103.

*&SPWIZARD: LINES OF TABLECONTROL 'TABC_0103'
DATA:     g_tabc_0103_lines  LIKE sy-loopc.

*&SPWIZARD: OUTPUT MODULE FOR TC 'TABC_0103'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: UPDATE LINES FOR EQUIVALENT SCROLLBAR
MODULE tabc_0103_change_tc_attr OUTPUT.
  DESCRIBE TABLE it_tab3 LINES tabc_0103-lines.
ENDMODULE.

*&SPWIZARD: OUTPUT MODULE FOR TC 'TABC_0103'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: GET LINES OF TABLECONTROL
MODULE tabc_0103_get_lines OUTPUT.
  g_tabc_0103_lines = sy-loopc.
ENDMODULE.

*&SPWIZARD: INPUT MODULE FOR TC 'TABC_0103'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: PROCESS USER COMMAND
MODULE tabc_0103_user_command INPUT.
  ok_code = sy-ucomm.
  PERFORM user_ok_tc USING    'TABC_0103'
                              'IT_TAB3'
                              ' '
                     CHANGING ok_code.
  sy-ucomm = ok_code.
ENDMODULE.

*&SPWIZARD: DECLARATION OF TABLECONTROL 'TABC_0102' ITSELF
CONTROLS: tabc_0102 TYPE TABLEVIEW USING SCREEN 0102.

*&SPWIZARD: LINES OF TABLECONTROL 'TABC_0102'
DATA:     g_tabc_0102_lines  LIKE sy-loopc.

*&SPWIZARD: OUTPUT MODULE FOR TC 'TABC_0102'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: UPDATE LINES FOR EQUIVALENT SCROLLBAR
MODULE tabc_0102_change_tc_attr OUTPUT.
  DESCRIBE TABLE it_tab2 LINES tabc_0102-lines.
ENDMODULE.

*&SPWIZARD: OUTPUT MODULE FOR TC 'TABC_0102'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: GET LINES OF TABLECONTROL
MODULE tabc_0102_get_lines OUTPUT.
  g_tabc_0102_lines = sy-loopc.
ENDMODULE.

*&SPWIZARD: INPUT MODULE FOR TC 'TABC_0102'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: PROCESS USER COMMAND
MODULE tabc_0102_user_command INPUT.
  ok_code = sy-ucomm.
  PERFORM user_ok_tc USING    'TABC_0102'
                              'IT_TAB2'
                              ' '
                     CHANGING ok_code.
  sy-ucomm = ok_code.
ENDMODULE.

****TASK1 temp changes – start
FORM display_output .

  PERFORM prepare_fieldcatalog USING 'SP_ARTNR' "1
                                     'Product'
                                     'Product'
                                     'Product'
                                     '1'
                                     '30'.

  PERFORM prepare_fieldcatalog USING 'SP_MAKTX'  "2
                                     'Description'
                                     'Description'
                                     'Description'
                                     '2'
                                     '40'.

  PERFORM prepare_fieldcatalog USING 'SP_GJAHR'  "3
                                     'Year'
                                     'Year'
                                     'Year'
                                     '3'
                                     '4'.

  PERFORM prepare_fieldcatalog USING 'SP_VKORG' "4
                                     'Sales Org'
                                     'Sales Org'
                                     'Sales Org'
                                     '4'
                                     '4'.

  PERFORM prepare_fieldcatalog USING 'SP_LAND1' "5
                                     'Country'
                                     'Country'
                                     'Country'
                                     '5'
                                     '3'.

  PERFORM prepare_fieldcatalog USING 'SP_KUNNR' "6
                                     'Customer'
                                     'Customer'
                                     'Customer'
                                     '6'
                                     '10'.

  PERFORM prepare_fieldcatalog USING 'SP_NAME1' "7
                                     'Customer Description'
                                     'Customer Description'
                                     'Customer Description'
                                     '7'
                                     '35'.

  PERFORM prepare_fieldcatalog USING 'SP_MEINS' "8
                                     'Unit'
                                     'Unit'
                                     'Unit'
                                     '8'
                                     '3'.
*    wa_tab-sp_kg_rate1 = wa_tab1-kg_rate1.
*    wa_tab-sp_waerk = wa_tab1-waerk.
*    wa_tab-sp_exch_rate = wa_tab1-exch_rate.

  PERFORM prepare_fieldcatalog USING 'SP_WAERK' "8
                                     'Currency'
                                     'Currency'
                                     'Currency'
                                     '8'
                                     '5'.
  PERFORM prepare_fieldcatalog USING 'SP_KG_RATE1' "8
                                     'Rate/kg'
                                     'Rate/kg'
                                     'Rate/kg'
                                     '8'
                                     '15'.
  PERFORM prepare_fieldcatalog USING 'SP_EXCH_RATE' "8
                                     'Exchange Rate'
                                     'Exchange Rate'
                                     'Exchange Rate'
                                     '8'
                                     '15'.

  PERFORM prepare_fieldcatalog USING 'SP_ABSMG' "9
                                     'Projected Qty'
                                     'Projected Qty'
                                     'Projected Qty'
                                     '9'
                                     '20'.

  PERFORM prepare_fieldcatalog USING 'SP_KG_RATE' "10
                                     'Projected Rate/kg'
                                     'Projected Rate/kg'
                                     'Projected Rate/kg'
                                     '10'
                                     '21'.

  PERFORM prepare_fieldcatalog USING 'SP_VALUE'  "11
                                     'Projected Sales Value'
                                     'Projected Sales Value'
                                     'Projected Sales Value'
                                     '11'
                                     '21'.

  PERFORM prepare_fieldcatalog USING 'SP_ADD_CHARGES'  "11
                                     'Projected DBK/MEIS/RoDTEP 1&2'
                                     'Projected DBK/MEIS/RoDTEP 1&2'
                                     'Projected DBK/MEIS/RoDTEP 1&2'
                                     '11'
                                     '21'.

  PERFORM prepare_fieldcatalog USING 'SP_AMOUNT'  "12
                                     'Total Budgeted Amount'
                                     'Total Budgeted Amount'
                                     'Total Budgeted Amount'
                                     '12'
                                     '21'.

  PERFORM prepare_fieldcatalog USING 'SPD_ABSMG'  "13
                                     'Pro Rata Qty'
                                     'Pro Rata Qty'
                                     'Pro Rata Qty'
                                     '13'
                                     '20'.

  PERFORM prepare_fieldcatalog USING 'SPD_KG_RATE'  "14
                                     'Pro Rata Rate/kg'
                                     'Pro Rata Rate/kg'
                                     'Pro Rata Rate/kg'
                                     '14'
                                     '21'.

  PERFORM prepare_fieldcatalog USING 'SPD_VALUE' "15
                                     'Pro Rata Sales Value'
                                     'Pro Rata Sales Value'
                                     'Pro Rata Sales Value'
                                     '15'
                                     '21'.

  PERFORM prepare_fieldcatalog USING 'SPD_ADD_CHARGES' "15
                                     'Pro rata DBK/MEIS/RoDTEP 1&2'
                                     'Pro rata DBK/MEIS/RoDTEP 1&2'
                                     'Pro rata DBK/MEIS/RoDTEP 1&2'
                                     '15'
                                     '21'.


  PERFORM prepare_fieldcatalog USING 'SPD_AMOUNT' "16
                                     'Total Pro Rata Amount'
                                     'Total Pro Rata Amount'
                                     'Total Pro Rata Amount'
                                     '16'
                                     '21'.

  PERFORM prepare_fieldcatalog USING 'SA_ABSMG' "17
                                     'Actual Qty'
                                     'Actual Qty'
                                     'Actual Qty'
                                     '17'
                                     '20'.

  PERFORM prepare_fieldcatalog USING 'SA_KG_RATE' "18
                                     'Actual Rate/kg'
                                     'Actual Rate/kg'
                                     'Actual Rate/kg'
                                     '18'
                                     '21'.

  PERFORM prepare_fieldcatalog USING 'SA_VALUE' "19
                                     'Actual Sales Value'
                                     'Actual Sales Value'
                                     'Actual Sales Value'
                                     '19'
                                     '21'.

  PERFORM prepare_fieldcatalog USING 'SA_ADD_CHARGES' "19
                                     'Actual DBK/MEIS/RoDTEP 1&2'
                                     'Actual DBK/MEIS/RoDTEP 1&2'
                                     'Actual DBK/MEIS/RoDTEP 1&2'
                                     '19'
                                     '21'.

  PERFORM prepare_fieldcatalog USING 'SA_AMOUNT' "20
                                     'Actual Amount'
                                     'Actual Amount'
                                     'Actual Amount'
                                     '20'
                                     '21'.

  PERFORM prepare_fieldcatalog USING 'VA_ABSMG' "21
                                     'Qty Variance'
                                     'Qty Variance'
                                     'Qty Variance'
                                     '21'
                                     '20'.

  PERFORM prepare_fieldcatalog USING 'VA_AMOUNT' "22
                                     'Amount Variance'
                                     'Amount Variance'
                                     'Amount Variance'
                                     '22'
                                     '21'.
*Call FM to ALV list display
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
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
ENDFORM.

FORM prepare_fieldcatalog  USING pv_fieldname
                                 pv_l_text
                                 pv_m_text
                                 pv_s_text
                                 pv_col_pos
                                 pv_output_len..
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
****TASK1 temp changes – end
