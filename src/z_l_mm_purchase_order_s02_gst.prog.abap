*&---------------------------------------------------------------------*
*&  Include           Z_L_MM_PURCHASE_ORDER_S02_GST
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&  Include           Z_L_MM_PURCHASE_ORDER_S02
*&---------------------------------------------------------------------*
*----------------------------------------------------------------------*
***INCLUDE Z_L_MM_PURCHASE_ORDER_S02 .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Form  FETCH_PO_DETAILS
*&---------------------------------------------------------------------*
* this subroutine fetches the Purchase order header, item and schedule
* Lines Data
*----------------------------------------------------------------------*
FORM fetch_po_details .

  MOVE : p_ebeln TO wa_ekko-ebeln.
  SELECT SINGLE ebeln
                bukrs
                bstyp
                bsart
                pincr
                lifnr
                zterm
                ekorg
                waers
                bedat
                kdatb
                kdate
                ihran
                ihrez
                telf1
                inco1
                inco2
                knumv
                unsez
                lands
                frgke
                frgsx
                memory
                memorytype
                reswk
    FROM ekko
    INTO wa_ekko
  WHERE ebeln = wa_ekko-ebeln.
  IF NOT wa_ekko IS INITIAL.

* Get item details
    SELECT  ebeln
            ebelp
            txz01
            matnr
            werks
            matkl
            ktmng
            menge
            meins
            netwr
            brtwr
            mwskz
            bwtar
            pstyp
            txjcd
            packno
            emlif
            lblkz
            adrn2
            banfn
            bnfpo
            mtart
            kzwi1
            kzwi2
            kzwi3
            kzwi4
            kzwi5
            kzwi6
            retpo
      FROM ekpo
      INTO TABLE it_ekpo
    WHERE ebeln = wa_ekko-ebeln
      AND loekz = space.

**************** Added By Varsha Ekh 21-08-2025
 IF it_ekpo IS NOT INITIAL.
*    SELECT matnr
*    bwkey
*    VPRSV
*    stprs
*    VERPR
*    FROM mbew
*    INTO TABLE IT_MBEW
*    FOR ALL ENTRIES IN it_ekpo
*    WHERE matnr = IT_ekpo-matnr
*    AND
*    bwkey = wa_ekko-reswk.

********************************

****************ADDED BY RAJABABU DATE : 22--03-2022********************

      SELECT werks
             adrnr
        FROM t001w
        INTO TABLE it_t001w
        FOR ALL ENTRIES IN it_ekpo
        WHERE werks = it_ekpo-werks.
    ENDIF.

    IF it_t001w IS NOT INITIAL.
      SELECT addrnumber
             region
        FROM adrc
        INTO TABLE it_adrc
        FOR ALL ENTRIES IN it_t001w
        WHERE addrnumber = it_t001w-adrnr.
    ENDIF.
************************************************************************

    SELECT spras
           zterm
           text1
      FROM t052u
      INTO TABLE it_t052u
      WHERE zterm = wa_ekko-zterm
       AND  spras = 'EN'.

*      SELECT EBELN
*             EBELP
*             ZEKKN
*             KOSTL
*             ANLN1
*             AUFNR
*        FROM ekkn
*  INTO TABLE it_ekkn
*       WHERE ebeln = p_ebeln.

*       SELECT SPRAS
*              KOSTL
*              MCTXT
*              from cskt
*         INTO TABLE it_cskt
*         FOR ALL ENTRIES IN it_ekkn
*         WHERE KOSTL = it_ekkn-KOSTL
*          and  spras = 'EN'.

*       SELECT PACKNO
*              EBELN
*              EBELP
*          from eslh
*         INTO TABLE it_esh
*         WHERE ebeln = p_ebeln.
*
*      SELECT PACKNO
*             EXTROW
*             SRVPOS
*             KTEXT1
*        from esll
*        INTO TABLE it_esl
*        FOR ALL ENTRIES IN it_esh
*        WHERE PACKNO = it_esh-packno.

* Get Schedule lines data
    SELECT  * FROM eket
      INTO TABLE it_eket
    WHERE ebeln = wa_ekko-ebeln.

* Get Purchase order Version Details
    SELECT * FROM erev
      INTO TABLE it_erev
    WHERE bstyp = 'F'
      AND edokn = wa_ekko-ebeln.

    SORT it_erev BY revno DESCENDING.
    READ TABLE it_erev INTO wa_erev INDEX 1.

  ENDIF.


  SELECT spras
         kalsm
         mwskz
         text1
         FROM t007s
         INTO TABLE it_t007s
         FOR ALL ENTRIES IN it_ekpo
         WHERE  mwskz = it_ekpo-mwskz
           AND  spras = 'EN'
           AND  kalsm = '1TAXIN'.

  SELECT ebeln
         ebelp
         etenr
         eindt
         menge
         rsnum
         FROM eket
         INTO TABLE it_eke
         FOR ALL ENTRIES IN it_ekpo
         WHERE ebeln = it_ekpo-ebeln.



ENDFORM.                    " FETCH_PO_DETAILS
*&---------------------------------------------------------------------*
*&      Form  FETCH_SERVICE_DETAILS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM fetch_service_details .
*  BREAK pmg-bp.
  IF wa_ekko-bsart EQ 'ZNB4'.
    IF NOT it_ekpo[] IS INITIAL.
      SELECT * FROM eslh
        INTO TABLE it_eslh
        FOR ALL ENTRIES IN it_ekpo
      WHERE
         ebeln  = it_ekpo-ebeln
        AND ebelp  = it_ekpo-ebelp
        AND packno = it_ekpo-packno.
      IF NOT it_eslh[] IS INITIAL.
        SELECT * FROM esll
          INTO TABLE it_esll
          FOR ALL ENTRIES IN it_eslh
        WHERE packno = it_eslh-packno.

        READ TABLE it_esll INTO wa_esll WITH KEY package = 'X'.
        IF sy-subrc EQ 0.
          SELECT * FROM esll
            INTO TABLE i_esll
            FOR ALL ENTRIES IN it_esll
          WHERE packno = it_esll-sub_packno.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.


ENDFORM.                    " FETCH_SERVICE_DETAILS
*&---------------------------------------------------------------------*
*&      Form  FETCH_VENDOR_DETAILS
*&---------------------------------------------------------------------*
* This subroutine fetches the Vendor master details and Excise Details
*----------------------------------------------------------------------*
FORM fetch_vendor_details .
  IF NOT wa_ekko-lifnr IS INITIAL.
    SELECT SINGLE lifnr
           stceg
      FROM lfa1
      INTO wa_lfa1
    WHERE lifnr = wa_ekko-lifnr.

* Get Vendor Excise Details
    SELECT SINGLE lifnr
           j_1icstno
           j_1ilstno
           j_1ipanno
           j_1isern
      FROM j_1imovend
      INTO wa_vexc
    WHERE lifnr = wa_ekko-lifnr.
  ENDIF.
ENDFORM.                    " FETCH_VENDOR_DETAILS
*&---------------------------------------------------------------------*
*&      Form  FETCH_PLANT_DETAILS
*&---------------------------------------------------------------------*
* This subroutine fetches the Plant Excise Details
*----------------------------------------------------------------------*
FORM fetch_plant_details .
  READ TABLE it_ekpo INTO wa_ekpo INDEX 1.
  IF sy-subrc EQ 0.

* Get Plant Excise Detials
    SELECT SINGLE bukrs
           werks
           j_1iexcd
           j_1icstno
           j_1ilstno
           j_1ipanno
           j_1isern
      FROM j_1imocomp
      INTO wa_pexc
    WHERE werks = wa_ekpo-werks.
  ENDIF.
ENDFORM.                    " FETCH_PLANT_DETAILS
*&---------------------------------------------------------------------*
*&      Form  FETCH_PRICE_DETAILS
*&---------------------------------------------------------------------*
* This subroutine Fetches the Pricing and Tax details of the selected PO
*----------------------------------------------------------------------*
FORM fetch_price_details .
  DATA : lit_komv    TYPE TABLE OF komv, "t_prcd_elements,
         v_intca     TYPE intca,
         wa_exit_ref TYPE REF TO if_ex_tax_conditions,
**wa_exit_ref TYPE REF TO t_prcd_elements,
         w_ekpo      TYPE ekpo.


  SELECT *
*         knumv
*          kposn
*          stunr
*          zaehk
*          kschl
*          krech
*          kbetr
*          kkurs
*          waers
*          kpein
*          kmein
*          kntyp
*          lifnr
*          kwert
*          kinak
    FROM prcd_elements "konv
    INTO TABLE it_prcd_elements"it_konv
  WHERE knumv = wa_ekko-knumv
    AND kinak = space.

*  delete it_konv[] where ( kschl eq 'ZF10' or kschl eq 'ZO11'
*                           or kschl eq 'ZF20' or kschl eq 'ZF30')
*                     and lifnr ne wa_ekko-lifnr.
**  Modified on 14/01/14
**  DELETE it_konv[] WHERE ( kschl EQ 'ZF20' OR kschl EQ 'ZO11')
**                     AND lifnr NE wa_ekko-lifnr.
  DELETE it_prcd_elements[] WHERE ( kschl EQ 'ZF20' OR kschl EQ 'ZO11')
                     AND lifnr NE wa_ekko-lifnr.
**  i_konv[] = it_konv[].
  i_prcd_elements[] = it_prcd_elements[].
*  DELETE it_konv WHERE kschl+0(2) NE 'ZB'
*                   AND kschl+0(2) NE 'ZD'.

**  DELETE i_konv WHERE kschl+0(2) EQ 'ZB'.
  DELETE i_prcd_elements WHERE kschl+0(2) EQ 'ZB'.

*  DELETE ADJACENT DUPLICATES FROM i_konv COMPARING knumv stunr kschl.

  SELECT SINGLE kalsm
    FROM t005
    INTO v_kalsm
  WHERE land1 = wa_ekko-lands.

* Get the Tax Details of the PO
  LOOP AT it_ekpo INTO wa_ekpo.
    wa_komk-mandt = sy-mandt.
    wa_komk-aland = wa_ekko-lands.
    wa_komk-bukrs = wa_ekko-bukrs.
    wa_komk-hwaer = wa_ekko-waers.
    wa_komk-waerk = wa_ekko-waers.
    wa_komk-lifnr = wa_ekko-lifnr.
    wa_komk-llief = wa_ekko-lifnr.
    wa_komk-kappl = 'TX'.
    wa_komk-kalsm = v_kalsm.
    wa_komk-prsdt = wa_ekko-bedat.
    wa_komk-ekorg = wa_ekko-ekorg.
    wa_komk-txjcd = wa_ekpo-txjcd.
    wa_komk-mwskz = wa_ekpo-mwskz.

    wa_komp-evrtn = wa_ekpo-ebeln.
    wa_komp-evrtp = wa_ekpo-ebelp.
    wa_komp-bwtar = wa_ekpo-bwtar.
    wa_komp-vrkme = wa_ekpo-meins.
    wa_komp-mgame = wa_ekpo-menge.
    wa_komp-kposn = wa_ekpo-ebelp.
    wa_komp-werks = wa_ekpo-werks.
    wa_komp-matnr = wa_ekpo-matnr.
    wa_komp-matkl = wa_ekpo-matkl.
    wa_komp-meins = wa_ekpo-meins.
    wa_komp-mglme = wa_ekpo-ktmng.
    wa_komp-wrbtr = wa_ekpo-netwr.
*    wa_komp-steuc = '32041740'.
    wa_komp-mwskz = wa_ekpo-mwskz.
    wa_komp-mtart = wa_ekpo-mtart.

    IF wa_ekko-bstyp EQ 'F'.
      wa_komp-mglme = wa_ekpo-menge.
    ELSEIF wa_ekko-bstyp EQ 'K' .
      wa_komp-mglme = wa_ekpo-ktmng.
    ENDIF.




    v_intca = wa_ekko-lands.
    SELECT SINGLE * FROM ekpo
      INTO w_ekpo WHERE ebeln = wa_ekpo-ebeln
                    AND ebelp = wa_ekpo-ebelp.

    CALL FUNCTION 'J_1I4_COPY_PO_DATA'
      EXPORTING
        y_ekpo = w_ekpo.

    CALL FUNCTION 'BADI_TAX_CONDITIONS'
      EXPORTING
        i_intca = v_intca
      IMPORTING
        e_exit  = wa_exit_ref.

    IF wa_exit_ref IS BOUND.
      CALL METHOD wa_exit_ref->fill_komk_komp
        EXPORTING
          flt_val = v_intca
        CHANGING
          ch_komk = wa_komk
          ch_komp = wa_komp.
    ENDIF.

*    CALL FUNCTION 'J_1I4_SET_KWERT'
*      EXPORTING
*        kwert     = wa_ekpo-kzwi6
*        alt_kwert = wa_ekpo-kzwi4.

    CALL FUNCTION 'PRICING'
      EXPORTING
        calculation_type = 'B'
        comm_head_i      = wa_komk
        comm_item_i      = wa_komp
      IMPORTING
        comm_head_e      = wa_komk
        comm_item_e      = wa_komp
      TABLES
        tkomv            = lit_komv.

    IF wa_exit_ref IS BOUND.
      CALL METHOD wa_exit_ref->process_tkomv
        EXPORTING
          flt_val  = v_intca
          i_komk   = wa_komk
          i_komp   = wa_komp
        CHANGING
          ch_tkomv = lit_komv[].
    ENDIF.

    APPEND LINES OF lit_komv TO it_komv.
    REFRESH lit_komv.
  ENDLOOP.

IF it_prcd_elements IS NOT INITIAL.
*code added on 02022015
  SELECT *
*        knumv
*         kposn
*         stunr
*         zaehk
*         kschl
*         krech
*         kbetr
*         kkurs
*         waers
*         kpein
*         kmein
*         kntyp
*         lifnr
*         kwert
*         kinak
  "  *"
         FROM  prcd_elements " konv
         INTO TABLE  it_prcd_elementsn "it_komvn
                     FOR ALL ENTRIES IN it_prcd_elements" it_konv
                     WHERE knumv = it_prcd_elements-knumv
*                   and kschl in ('ZF10','ZF11','ZF12','ZF15','ZF20','ZF21','ZF22','ZF30','ZF35','ZF40','ZF42').
                     AND kschl EQ 'ZF42'.
ENDIF.
  IF sy-subrc EQ 0.
*  DELETE it_komvn WHERE kposn IS INITIAL
*                   AND  kschl EQ 'ZF15'.

    DELETE it_prcd_elementsn WHERE lifnr NE wa_ekko-lifnr.
**    DELETE it_komvn WHERE lifnr NE wa_ekko-lifnr.

    APPEND LINES OF it_prcd_elementsn TO it_prcd_elements." it_komv."
**    APPEND LINES OF it_komvn TO it_komv.
  ENDIF.
  REFRESH : it_prcd_elementsn. "it_komvn. "
*code ended on 02022015


  LOOP AT it_komv INTO wa_komv.
    CASE wa_komv-kschl.
      WHEN 'JMOP' OR 'JMIP' OR 'JMIQ'."BED
        MOVE :  '9' TO wa_tax-kposn.
        wa_tax-vtext = 'Basic Excise Duty'.
        PERFORM build_tax_stru.

      WHEN 'JSRT' OR 'JES5' OR 'JSER' OR 'JSV2'."service Tax
        MOVE :  '9' TO wa_tax-kposn.
        wa_tax-vtext = 'Service Tax'.
        PERFORM build_tax_stru.

*      Added on 08.12.2015 '2015002424
        "added jsb1 on 02.02.2016
      WHEN 'JSB3' OR 'JSB1'."Swatch bharat Cess
        MOVE :  '9' TO wa_tax1-kposn.
        wa_tax1-vtext = 'Swatch Bharat Cess'.
        PERFORM build_tax_stru3.
*      Ended on 08.12.2015
      WHEN 'JKKP'."KKC
        MOVE :  '9' TO wa_tax1-kposn.
        wa_tax1-vtext = 'Krushi Kalyan Cess'.
        PERFORM build_tax_stru3.

      WHEN 'JAOP' OR 'JAIP'. " AED
        MOVE :  '10' TO wa_tax-kposn.
        wa_tax-vtext = 'Add. Excise Duty'.
        PERFORM build_tax_stru.

      WHEN 'JEC1' OR 'JEC3' OR 'JES6' OR 'JEC2' OR 'JSTE' OR 'JEC4'."ecess
        MOVE :  '11' TO wa_tax-kposn.
        wa_tax-vtext = 'Edu. Cess'.
        PERFORM build_tax_stru.

      WHEN 'JSEP' OR 'JES3' OR 'JES7' OR 'JSEI' OR 'JSHC' OR 'JSE2'."secss
        MOVE :  '12' TO wa_tax-kposn.
        wa_tax-vtext = 'S&H Cess'.
        PERFORM build_tax_stru.

      WHEN 'JVRD' OR 'JVCD' OR 'JVRN' OR 'JVCN'. "VAT
        MOVE :  '13' TO wa_tax-kposn.
        wa_tax-vtext = 'VAT'.
        PERFORM build_tax_stru.
*******************************************added on 31.01.2014
*        PERFORM build_vat.
********************************************end added
*********************
      WHEN 'JVCS'. "CST
        MOVE : '14' TO wa_tax-kposn.
        wa_tax-vtext = 'CST'.
        PERFORM build_tax_stru.
*CODE ADDED ON 02022015
*     WHEN 'ZF10' OR 'ZF11' OR 'ZF12' OR 'ZF15' OR 'ZF20' OR 'ZF21' OR 'ZF22' OR 'ZF30'  OR 'ZF35' OR 'ZF40' OR 'ZF42'.
      WHEN 'ZF42'.
        MOVE : '15' TO wa_tax-kposn.
        wa_tax-vtext = 'Freight'.
        PERFORM build_tax_stru.
*CODE ENDED ON 02022015
        CLEAR : wa_tax-kschl,
                wa_tax-krech,
                wa_tax-kbetr,
                wa_tax-waers,
                wa_tax-ftext,
                wa_tax-eindt.
    ENDCASE.
*    COLLECT wa_tax INTO it_tax. "Commented on 08.12.2015
    "Added on 08.12.2015
    IF wa_komv-kschl = 'JSB3' OR wa_komv-kschl = 'JSB1'
       OR wa_komv-kschl = 'JKKP'.
      COLLECT wa_tax1 INTO it_tax1.
    ELSE.
      COLLECT wa_tax INTO it_tax.
    ENDIF.
    "End
    CLEAR : wa_tax.

  ENDLOOP.

  "Added on 08.12.2015
*  (bcoz Swatch Bharat Cess as to be display at the end of all taxes)
*  READ TABLE it_tax1 INTO wa_tax1 INDEX 1.
*  IF sy-subrc IS INITIAL.
*    APPEND wa_tax1 TO it_tax.
*  ENDIF.
  LOOP AT it_tax1 INTO wa_tax1.
    APPEND wa_tax1 TO it_tax.
  ENDLOOP.
  CLEAR wa_tax1.
  REFRESH it_tax1.
  "End

**  DELETE i_konv WHERE kposn IS INITIAL.
  DELETE i_prcd_elements WHERE kposn IS INITIAL.
* Move Price Details to it_tax.
  LOOP AT i_prcd_elements INTO wa_prcd_elements."i_konv INTO wa_konv.

    CASE wa_prcd_elements-kschl+0(2)."wa_konv-kschl+0(2).
*      BREAK pmg-bp.
*      added on 3/30/2017
      WHEN 'ZT'.
        IF wa_prcd_elements-kschl EQ 'ZT10' "wa_konv-kschl EQ 'ZT10'
        OR wa_prcd_elements-kschl EQ 'ZT11' "wa_konv-kschl EQ 'ZT11'
        OR wa_prcd_elements-kschl EQ 'ZT30'."wa_konv-kschl EQ 'ZT30'.

*      WHEN 'ZT10' or 'ZT30' or 'ZT11' . "CST
          MOVE : '14' TO wa_tax-kposn.
          wa_tax-vtext = 'Octroi'.
          PERFORM build_tax_struzt.
        ENDIF.
*        *******

      WHEN 'ZP'. " P&F CHARGES
        IF wa_prcd_elements-kschl EQ 'ZP10' "wa_konv-kschl EQ 'ZP10'
        OR wa_prcd_elements-kschl EQ 'ZP20' "wa_konv-kschl EQ 'ZP20'
        OR wa_prcd_elements-kschl EQ 'ZP30' "wa_konv-kschl EQ 'ZP30'
        OR wa_prcd_elements-kschl EQ 'ZP40'."wa_konv-kschl EQ 'ZP40'.

          MOVE :  '1' TO wa_tax-kposn.
          wa_tax-vtext = 'P&F Charges'.
*          PERFORM build_tax_stru2.
          PERFORM build_tax_pf.
        ENDIF.

      WHEN 'ZF'. " FREIGHT

        IF wa_prcd_elements-kschl EQ 'ZF60' " wa_konv-kschl EQ 'ZF60'
        OR wa_prcd_elements-kschl EQ 'ZF65' " wa_konv-kschl EQ 'ZF65'
        OR wa_prcd_elements-kschl EQ 'ZF70' .".wa_konv-kschl EQ 'ZF70' .
          MOVE :  '16' TO wa_tax-kposn.
          wa_tax-vtext = 'Agent Commision'.
          PERFORM build_tax_stru1.
        ENDIF.
**          Modified on 14/01/14
        IF wa_prcd_elements-kschl EQ 'ZF10' "wa_konv-kschl EQ 'ZF10'
        OR wa_prcd_elements-kschl EQ 'ZF30' "wa_konv-kschl EQ 'ZF30'
        OR wa_prcd_elements-kschl EQ 'ZF22'."wa_konv-kschl EQ 'ZF22'.
          MOVE :  '15' TO wa_tax-kposn.
*          wa_tax-vtext = 'Freight'.     "" comment on 09.02.2014
          PERFORM build_tax_stru2.
        ENDIF.

      WHEN 'ZI'. " INSURANCE
        MOVE :  '17' TO wa_tax-kposn.
        wa_tax-vtext = 'Insurance'.
        PERFORM build_tax_stru2.

      WHEN 'ZO'. " OTHER CHARGES & CHA CHARGES

        IF wa_prcd_elements-kschl EQ 'ZO11'. "wa_konv-kschl EQ 'ZO11'.
          MOVE :  '18' TO wa_tax-kposn.
          wa_tax-vtext = 'Other Charges'.
        ELSEIF wa_prcd_elements-kschl EQ 'ZO12'. "wa_konv-kschl EQ 'ZO12'.
          MOVE :  '18' TO wa_tax-kposn.
          wa_tax-vtext = 'Load/Unload'.
*      code added on 07.10.2014
        ELSEIF wa_prcd_elements-kschl EQ 'ZO17'"wa_konv-kschl EQ 'ZO17'
            OR wa_prcd_elements-kschl EQ 'ZO30'. "ADDED ON 22.09.2014 AS PER ISSUE NO  2013008156
          MOVE :  '18' TO wa_tax-kposn.
          wa_tax-vtext = 'Artwork Charges'.
          PERFORM build_tax_zo20.
*      code ended on 07.10.2014

        ELSEIF wa_prcd_elements-kschl EQ 'ZO20'."wa_konv-kschl EQ 'ZO20'.
          MOVE :  '18' TO wa_tax-kposn.
          wa_tax-vtext = 'Calibration Charges'.
          PERFORM build_tax_zo20.
        ELSE.
          MOVE :  '19' TO wa_tax-kposn.
          wa_tax-vtext = 'CHA Charges'.
        ENDIF.

        PERFORM build_tax_stru1.


*****************************************adding on 03.04.2014
*        BREAK pmg-bp.
*       WHEN 'ZO20'. " OTHER CHARGES & CHA CHARGES
*
*          wa_tax-vtext = 'Calibration Charges'.
*


*************************************end added

      WHEN OTHERS.
        CASE wa_prcd_elements-kschl."wa_konv-kschl.
          WHEN 'JCDB' OR 'ZCDB'.
            MOVE :  '20' TO wa_tax-kposn.
            wa_tax-vtext = 'Basic Customs Duty'.
            PERFORM build_tax_stru1.

          WHEN 'JCV1'.
            MOVE :  '21' TO wa_tax-kposn.
            wa_tax-vtext = 'CVD'.
            PERFORM build_tax_stru1.

          WHEN 'JECV' OR 'JECS' OR 'JEXC'.
            MOVE :  '22' TO wa_tax-kposn.
            IF wa_prcd_elements-kschl = 'JECV'."wa_konv-kschl = 'JECV'.
              wa_tax-vtext = 'Edu Cess on CVD'.
            ELSEIF  wa_prcd_elements-kschl = 'JECS'."wa_konv-kschl = 'JECS'.
              wa_tax-vtext = 'Manual Excise'.
            ELSEIF wa_prcd_elements-kschl = 'JEXC'."wa_konv-kschl = 'JEXC'.
              wa_tax-vtext = 'Manual ECS & SECS'.
            ENDIF.
            PERFORM build_tax_stru1.

          WHEN 'J1CV'.
            MOVE :  '23' TO wa_tax-kposn.
            wa_tax-vtext = 'Sec ECESS ON CVD'.
            PERFORM build_tax_stru1.

          WHEN 'JEDB' OR 'ZEDB'.
            MOVE :  '24' TO wa_tax-kposn.
            wa_tax-vtext = 'E Cess on Tot.Duties'.
            PERFORM build_tax_stru1.

          WHEN 'JSDB' OR 'ZSDB'.
            MOVE :  '25' TO wa_tax-kposn.
            wa_tax-vtext = 'H&S Edu. Cess on Duties'.
            PERFORM build_tax_stru1.

          WHEN 'JADC'.
            MOVE :  '26' TO wa_tax-kposn.
            wa_tax-vtext = 'Addl. Duty'.
            PERFORM build_tax_stru1.

          WHEN 'ZD40' OR 'ZD41' OR 'ZD42'.
            MOVE : '2' TO wa_tax-kposn.
            IF wa_prcd_elements-kschl = 'ZD40'. "wa_konv-kschl = 'ZD40'.
              wa_tax-vtext = 'Trade Val Disc Bfr ED'.
            ELSEIF wa_prcd_elements-kschl = 'ZD41'. "wa_konv-kschl = 'ZD41'.
              wa_tax-vtext = 'Trade Dis/qt Befr ED'.
            ELSEIF wa_prcd_elements-kschl = 'ZD42'. "wa_konv-kschl = 'ZD42'.
              wa_tax-vtext = 'TRD%Dis basic Bfr ED'.
            ENDIF.
            PERFORM build_tax_stru1.

          WHEN 'ZD45' OR 'ZD46' OR 'ZD47'.
            MOVE : '3' TO wa_tax-kposn.
            IF wa_prcd_elements-kschl = 'ZD45'." wa_konv-kschl = 'ZD45'.
              wa_tax-vtext = 'Loc/RegVal Dis Bf ED'.
            ELSEIF wa_prcd_elements-kschl = 'ZD46'."wa_konv-kschl = 'ZD46'.
              wa_tax-vtext = 'Loc/RgDis%Basi bfrED'.
            ELSEIF wa_prcd_elements-kschl = 'ZD47'."wa_konv-kschl = 'ZD47'.
              wa_tax-vtext = 'Loc/Rg DisQTY bfr ED'.
            ENDIF.
            PERFORM build_tax_stru1.

          WHEN 'ZD65' OR 'ZD66' OR 'ZD67'.
            MOVE : '4' TO wa_tax-kposn.
            IF wa_prcd_elements-kschl = 'ZD65' ."wa_konv-kschl = 'ZD65'.
              wa_tax-vtext = 'CashDis %basic bfrED'.
            ELSEIF wa_prcd_elements-kschl = 'ZD66'. "wa_konv-kschl = 'ZD66'.
              wa_tax-vtext = 'Cash Dis val bfr ED'.
            ELSEIF wa_prcd_elements-kschl = 'ZD67' ."wa_konv-kschl = 'ZD67'.
              wa_tax-vtext = 'Cash Dis/quant.bfrED'.
            ENDIF.
            PERFORM build_tax_stru1.

          WHEN 'ZD50' OR 'ZD55' OR 'ZD60'.
            MOVE : '5' TO wa_tax-kposn.
            IF wa_prcd_elements-kschl = 'ZD50'." wa_konv-kschl = 'ZD50'.
              wa_tax-vtext = 'CashDis%basic aftED'.
            ELSEIF wa_prcd_elements-kschl = 'ZD55'."wa_konv-kschl = 'ZD55'.
              wa_tax-vtext = 'Cash Dis qty aftr ED'.
            ELSEIF wa_prcd_elements-kschl = 'ZD60'."wa_konv-kschl = 'ZD60'.
              wa_tax-vtext = 'Cash Dis Val aftr ED'.
            ENDIF.
            PERFORM build_tax_stru1.

          WHEN 'SKTO'.
*            MOVE : '5' TO wa_tax-kposn.     "" comment by konda 30.01.2014
*            wa_tax-vtext = 'Cash Discount'. "" comment by konda 30.01.2014
            PERFORM build_tax_stru1.

          WHEN 'ZD70' OR 'ZD75' OR 'ZD80'.
            MOVE : '6' TO wa_tax-kposn.
            IF wa_prcd_elements-kschl = 'ZD70' ."wa_konv-kschl = 'ZD70'.
              wa_tax-vtext = 'TrdDis% Basic aftED'.
            ELSEIF wa_prcd_elements-kschl = 'ZD75'."wa_konv-kschl = 'ZD75'.
              wa_tax-vtext = 'Trade Dis qty aft ED'.
            ELSEIF wa_prcd_elements-kschl = 'ZD80'."wa_konv-kschl = 'ZD80'.
              wa_tax-vtext = 'Trade Dis Val aft ED'.
            ENDIF.
            PERFORM build_tax_stru1.

          WHEN 'ZD85' OR 'ZD90' OR 'ZD95'.
            MOVE : '7' TO wa_tax-kposn.
            IF wa_prcd_elements-kschl = 'ZD85'. "wa_konv-kschl = 'ZD85'.
              wa_tax-vtext = 'L/Reg Dis Val aft ED'.
            ELSEIF wa_prcd_elements-kschl = 'ZD90'. "wa_konv-kschl = 'ZD90'.
              wa_tax-vtext = 'L/RegDis% Bas aftED'.
            ELSEIF wa_prcd_elements-kschl = 'ZD95'."wa_konv-kschl = 'ZD95'.
              wa_tax-vtext = 'L/RegDis% Bas aftED'.
            ENDIF.
            PERFORM build_tax_stru1.

          WHEN 'ZD36' OR 'ZD37' OR 'ZD38'.
            MOVE : '8' TO wa_tax-kposn.
            IF wa_prcd_elements-kschl = 'ZD36'. "wa_konv-kschl = 'ZD36'.
              wa_tax-vtext = 'Disc Value aft ED'.
            ELSEIF wa_prcd_elements-kschl = 'ZD37'. "wa_konv-kschl = 'ZD37'.
              wa_tax-vtext = 'Disc/Quant aft ED'.
            ELSEIF wa_prcd_elements-kschl = 'ZD38'. "wa_konv-kschl = 'ZD38'.
              wa_tax-vtext = 'Dis % onBasic aft ED'.
            ENDIF.
            PERFORM build_tax_stru1.

**            Added on 15/01/14
          WHEN 'ZD10' OR 'ZD20'. " OR 'ZD31'.
            MOVE : '27' TO wa_tax-kposn.
            IF wa_prcd_elements-kschl = 'ZD10'."wa_konv-kschl = 'ZD10'.
              wa_tax-vtext = 'Discount Value'.
            ELSEIF wa_prcd_elements-kschl = 'ZD20'."wa_konv-kschl = 'ZD20'.
              wa_tax-vtext = 'Discount/Quantity'.
*            ELSEIF wa_konv-kschl = 'ZD31'.
*              wa_tax-vtext = 'Dis % Net'.
            ENDIF.
            PERFORM build_tax_stru1.
**            Code Ended

*           *        added on24.3.17

*      WHEN 'ZT10' or 'ZT30' or 'ZT11' . "CST
*        MOVE : '14' TO wa_tax-kposn.
*        wa_tax-vtext = 'CST'.
*        PERFORM build_tax_stru.

*       WHEN 'ZT30'. "CST
*        MOVE : '14' TO wa_tax-kposn.
*        wa_tax-vtext = 'CST'.
*        PERFORM build_tax_stru.
*
*        WHEN 'ZT11'. "CST
*        MOVE : '14' TO wa_tax-kposn.
*        wa_tax-vtext = 'CST'.
*        PERFORM build_tax_stru.

        ENDCASE.
    ENDCASE.


    COLLECT wa_tax INTO it_tax.
    CLEAR : wa_tax , wa_prcd_elements."wa_konv.
  ENDLOOP.
  SORT it_tax BY kposn.
ENDFORM.                    " FETCH_PRICE_DETAILS
*&---------------------------------------------------------------------*
*&      Form  BUILD_TAX_STRU
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM build_tax_stru .
  CLEAR : v_menge.

  MOVE :  wa_komv-kschl TO wa_tax-kschl,
          wa_komv-kwert TO wa_tax-kwert,
          wa_komv-waers TO wa_tax-waers.


  CASE wa_komv-krech.
    WHEN 'A'.              "Percentage
      wa_komv-kbetr = wa_komv-kbetr / 10.
      MOVE : wa_komv-kbetr TO wa_tax-kbetr.
      CONDENSE wa_tax-kbetr.
      wa_tax-krech = '%'.
    WHEN 'B'.             "Fixed amount

    WHEN 'C'.             "Quantity
      wa_komv-kbetr = wa_komv-kbetr / wa_komv-kpein.
      v_menge = wa_ekpo-menge.
      IF wa_komv-kmein NE wa_ekpo-meins.
        CALL FUNCTION 'MD_CONVERT_MATERIAL_UNIT'
          EXPORTING
            i_matnr              = wa_ekpo-matnr
            i_in_me              = wa_ekpo-meins
            i_out_me             = wa_komv-kmein
            i_menge              = v_menge
          IMPORTING
            e_menge              = v_menge
          EXCEPTIONS
            error_in_application = 1
            error                = 2
            OTHERS               = 3.
        IF sy-subrc <> 0.
        ENDIF.

*        wa_komv-kbetr = wa_komv-kbetr * v_menge.
        MOVE : wa_komv-kbetr TO wa_tax-kbetr.
        CONDENSE wa_tax-kbetr.
        CONCATENATE 'Per 1'  wa_ekpo-meins INTO wa_tax-krech SEPARATED BY space.
      ENDIF.

  ENDCASE.
ENDFORM.                    " BUILD_TAX_STRU
*&---------------------------------------------------------------------*
*&      Form  BUILD_TAX_STRU1
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM build_tax_stru1 .
  CLEAR : v_menge.

  MOVE : wa_prcd_elements-kschl TO wa_tax-kschl, "wa_konv-kschl TO wa_tax-kschl,
*          wa_konv-kwert TO wa_tax-kwert, "" comment on 30.01.2014
         wa_prcd_elements-waers TO wa_tax-waers." wa_konv-waers TO wa_tax-waers.

  CASE wa_prcd_elements-krech."wa_konv-krech.
    WHEN 'A'.              "Percentage
*      BREAK PMG-BP.
*      IF WA_KONV-KSCHL NE 'JVRD'.
*      wa_konv-kbetr = wa_konv-kbetr / 10.     "" comment on 30.01.2014
*      ENDIF.
*      MOVE : wa_konv-kbetr TO wa_tax-kbetr.   "" comment on 30.01.2014
*      CONDENSE wa_tax-kbetr.                  "" comment on 30.01.2014
*      wa_tax-krech = '%'.
*      ENDIF.                   "" comment on 30.01.2014
    WHEN 'B'.             "Fixed amount
*      MOVE : "wa_konv-kbetr TO wa_tax-kbetr,
*             wa_konv-kwert TO wa_tax-kwert.   "" comment on 30.01.2014
    WHEN 'C'.             "Quantity
      wa_prcd_elements-kbetr = wa_prcd_elements-kbetr / wa_prcd_elements-kpein."wa_konv-kbetr = wa_konv-kbetr / wa_konv-kpein.
      v_menge = wa_ekpo-menge.
      IF wa_prcd_elements-kmein NE wa_ekpo-meins.  " wa_konv-kmein NE wa_ekpo-meins.
        CALL FUNCTION 'MD_CONVERT_MATERIAL_UNIT'
          EXPORTING
            i_matnr              = wa_ekpo-matnr
            i_in_me              = wa_ekpo-meins
            i_out_me             = wa_prcd_elements-kmein "wa_konv-kmein
            i_menge              = v_menge
          IMPORTING
            e_menge              = v_menge
          EXCEPTIONS
            error_in_application = 1
            error                = 2
            OTHERS               = 3.
        IF sy-subrc <> 0.
        ENDIF.

*        wa_konv-kbetr = wa_konv-kbetr * v_menge.
        MOVE : wa_prcd_elements-kbetr TO wa_tax-kbetr."wa_konv-kbetr TO wa_tax-kbetr.
        CONDENSE wa_tax-kbetr.
        CONCATENATE 'Per 1'  wa_ekpo-meins INTO wa_tax-krech SEPARATED BY space.
      ELSE.
        MOVE : wa_prcd_elements-kbetr TO wa_tax-kbetr."wa_konv-kbetr TO wa_tax-kbetr.
        CONDENSE wa_tax-kbetr.
        CONCATENATE 'Per 1'  wa_ekpo-meins INTO wa_tax-krech SEPARATED BY space.
        CONDENSE wa_tax-krech.
      ENDIF.
  ENDCASE.

ENDFORM.                    " BUILD_TAX_STRU1
*&---------------------------------------------------------------------*
*&      Form  FETCH_AMENDMENT_DETAILS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM fetch_amendment_details .
  DATA : v_len   TYPE i,
         v_kschl TYPE konv-kschl.

  IF wa_erev-revno GT 0.
    CALL FUNCTION 'ME_CHANGEDOC_SELECT'
      EXPORTING
        i_document_category = wa_ekko-bstyp
        i_document_number   = wa_ekko-ebeln
        i_all_items         = 'X'
        i_revisionlist      = 'X'
      IMPORTING
        e_outtab            = it_cdoc.

    IF it_cdoc[] IS NOT INITIAL.
      LOOP AT it_cdoc INTO wa_cdoc.
        MOVE : wa_cdoc-ebeln TO w_cdoc-ebeln,
               wa_cdoc-ebelp TO w_cdoc-ebelp.

        CASE wa_cdoc-tabname.
          WHEN 'EKKO'.
            IF wa_cdoc-fname EQ 'ZTERM'.
              MOVE : wa_cdoc-ftext TO w_cdoc-ftext,
                     wa_cdoc-f_old TO w_cdoc-f_old,
                     wa_cdoc-f_new TO w_cdoc-f_new.
            ENDIF.

          WHEN 'EKPO'.
            IF wa_cdoc-fname EQ 'MWSKZ'.
              MOVE : wa_cdoc-ftext TO w_cdoc-ftext,
                     wa_cdoc-f_old TO w_cdoc-f_old,
                     wa_cdoc-f_new TO w_cdoc-f_new.
            ENDIF.

          WHEN 'EKET'.
            IF wa_cdoc-fname EQ 'EINDT'.
              MOVE : wa_cdoc-ftext TO w_cdoc-ftext,
                     wa_cdoc-f_old TO w_cdoc-f_old,
                     wa_cdoc-f_new TO w_cdoc-f_new.

            ELSEIF wa_cdoc-fname EQ 'MENGE'.
              MOVE : wa_cdoc-ftext TO w_cdoc-ftext,
                     wa_cdoc-f_old TO w_cdoc-f_old,
                     wa_cdoc-f_new TO w_cdoc-f_new.
            ENDIF.

          WHEN 'KONVC'.
            IF wa_cdoc-fname EQ 'KBETR'.
              v_len = strlen( wa_cdoc-tabkey ).
              v_len = v_len - 4.
              MOVE : wa_cdoc-tabkey+v_len(4) TO v_kschl.
              MOVE : wa_cdoc-f_old TO w_cdoc-f_old,
                     wa_cdoc-f_new TO w_cdoc-f_new.

              PERFORM get_cond_desc USING v_kschl
                                    CHANGING w_cdoc-ftext.

            ENDIF.
        ENDCASE.
        APPEND w_cdoc TO i_cdoc.
        CLEAR : w_cdoc.
      ENDLOOP.
    ENDIF.
  ENDIF.
  DELETE i_cdoc WHERE ftext EQ space.
  DATA : v_sno   TYPE i,
         v_index TYPE sy-tabix.

  SORT i_cdoc BY ebeln ebelp.
  LOOP AT i_cdoc INTO w_cdoc WHERE ebelp IS NOT INITIAL.
    v_index = sy-tabix.
    ON CHANGE OF w_cdoc-ebelp.
      v_sno = v_sno + 1.
      w_cdoc-extrow = v_sno.
      MODIFY i_cdoc FROM w_cdoc TRANSPORTING extrow
                             WHERE ebelp = w_cdoc-ebelp.
    ENDON.
  ENDLOOP.
  SORT i_cdoc BY ebeln extrow.
ENDFORM.                    " FETCH_AMENDMENT_DETAILS
*&---------------------------------------------------------------------*
*&      Form  BUILD_TAX_STRU2
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM build_tax_stru2 .
  CLEAR : v_menge.

*  MOVE: wa_konv-kwert TO wa_tax-kwert.    "" comment on 09.02.2014
*        wa_konv-waers TO wa_tax-waers.

**  MOVE :  wa_konv-kschl TO wa_tax-kschl,
**          wa_konv-kwert TO wa_tax-kwert,
**          wa_konv-waers TO wa_tax-waers.
**
**  CASE wa_konv-krech.
**    WHEN 'A'.              "Percentage
***      IF WA_KONV-KSCHL NE 'SKTO'.
**      wa_konv-kbetr = wa_konv-kbetr / 10.
***      ENDIF.
**      MOVE : wa_konv-kbetr TO wa_tax-kbetr.
**      CONDENSE wa_tax-kbetr.
**      wa_tax-krech = '%'.
**    WHEN 'B'.             "Fixed amount
**      MOVE : "wa_konv-kbetr TO wa_tax-kbetr,
**             wa_konv-kwert TO wa_tax-kwert.
**    WHEN 'C'.             "Quantity
**      wa_konv-kbetr = wa_konv-kbetr / wa_konv-kpein.
**      v_menge = wa_ekpo-menge.
**      IF wa_konv-kmein NE wa_ekpo-meins.
**        CALL FUNCTION 'MD_CONVERT_MATERIAL_UNIT'
**          EXPORTING
**            i_matnr              = wa_ekpo-matnr
**            i_in_me              = wa_ekpo-meins
**            i_out_me             = wa_konv-kmein
**            i_menge              = v_menge
**          IMPORTING
**            e_menge              = v_menge
**          EXCEPTIONS
**            error_in_application = 1
**            error                = 2
**            OTHERS               = 3.
**        IF sy-subrc <> 0.
**        ENDIF.
**
***        wa_konv-kbetr = wa_konv-kbetr * v_menge.
**        MOVE : wa_konv-kbetr TO wa_tax-kbetr.
**        CONDENSE wa_tax-kbetr.
**        CONCATENATE 'Per 1'  wa_ekpo-meins INTO wa_tax-krech SEPARATED BY space.
**      ELSE.
**        MOVE : wa_konv-kbetr TO wa_tax-kbetr.
**        CONDENSE wa_tax-kbetr.
**        CONCATENATE 'Per 1'  wa_ekpo-meins INTO wa_tax-krech SEPARATED BY space.
**        CONDENSE wa_tax-krech.
**      ENDIF.
**  ENDCASE.
ENDFORM.                    " BUILD_TAX_STRU2
*&---------------------------------------------------------------------*
*&      Form  BUILD_TAX_STRU3
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM build_tax_stru3 .

  CLEAR : v_menge.

  MOVE :  wa_komv-kschl TO wa_tax1-kschl,
          wa_komv-kwert TO wa_tax1-kwert,
          wa_komv-waers TO wa_tax1-waers.


  CASE wa_komv-krech.
    WHEN 'A'.              "Percentage
      wa_komv-kbetr = wa_komv-kbetr / 10.
      MOVE : wa_komv-kbetr TO wa_tax1-kbetr.
      CONDENSE wa_tax1-kbetr.
      wa_tax1-krech = '%'.
    WHEN 'B'.             "Fixed amount

    WHEN 'C'.             "Quantity
      wa_komv-kbetr = wa_komv-kbetr / wa_komv-kpein.
      v_menge = wa_ekpo-menge.
      IF wa_komv-kmein NE wa_ekpo-meins.
        CALL FUNCTION 'MD_CONVERT_MATERIAL_UNIT'
          EXPORTING
            i_matnr              = wa_ekpo-matnr
            i_in_me              = wa_ekpo-meins
            i_out_me             = wa_komv-kmein
            i_menge              = v_menge
          IMPORTING
            e_menge              = v_menge
          EXCEPTIONS
            error_in_application = 1
            error                = 2
            OTHERS               = 3.
        IF sy-subrc <> 0.
        ENDIF.

*        wa_komv-kbetr = wa_komv-kbetr * v_menge.
        MOVE : wa_komv-kbetr TO wa_tax1-kbetr.
        CONDENSE wa_tax1-kbetr.
        CONCATENATE 'Per 1'  wa_ekpo-meins INTO wa_tax1-krech SEPARATED BY space.
      ENDIF.

  ENDCASE.

ENDFORM.                    " BUILD_TAX_STRU3
*&---------------------------------------------------------------------*
*&      Form  BUILD_TAX_STRUZT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM build_tax_struzt .

  CLEAR : v_menge.

  MOVE : wa_prcd_elements-kschl TO wa_tax-kschl,"  "wa_konv-kschl TO wa_tax-kschl,
         wa_prcd_elements-kwert TO wa_tax-kwert, "wa_konv-kwert TO wa_tax-kwert,
         wa_prcd_elements-waers TO wa_tax-waers. "wa_konv-waers TO wa_tax-waers.


  CASE wa_prcd_elements-krech. "wa_konv-krech.
    WHEN 'A'.              "Percentage
      wa_prcd_elements-kbetr = wa_prcd_elements-kbetr ." wa_konv-kbetr = wa_konv-kbetr / 10.

      MOVE : wa_prcd_elements-kbetr TO wa_tax-kbetr. "wa_konv-kbetr TO wa_tax-kbetr.
      CONDENSE wa_tax-kbetr.
      wa_tax-krech = '%'.
    WHEN 'B'.             "Fixed amount

    WHEN 'C'.             "Quantity
      wa_prcd_elements-kbetr = wa_prcd_elements-kbetr / wa_prcd_elements-kpein. " wa_konv-kbetr = wa_konv-kbetr / wa_konv-kpein.
      v_menge = wa_ekpo-menge.
      IF wa_prcd_elements-kmein NE wa_ekpo-meins. "wa_konv-kmein NE wa_ekpo-meins.
        CALL FUNCTION 'MD_CONVERT_MATERIAL_UNIT'
          EXPORTING
            i_matnr              = wa_ekpo-matnr
            i_in_me              = wa_ekpo-meins
            i_out_me             = wa_prcd_elements-kmein "wa_konv-kmein
            i_menge              = v_menge
          IMPORTING
            e_menge              = v_menge
          EXCEPTIONS
            error_in_application = 1
            error                = 2
            OTHERS               = 3.
        IF sy-subrc <> 0.
        ENDIF.

*        wa_komv-kbetr = wa_komv-kbetr * v_menge.
        MOVE :  wa_prcd_elements-kbetr TO wa_tax-kbetr. " wa_konv-kbetr TO wa_tax-kbetr.
        CONDENSE wa_tax-kbetr.
        CONCATENATE 'Per 1'  wa_ekpo-meins INTO wa_tax-krech SEPARATED BY space.
      ENDIF.

  ENDCASE.

ENDFORM.                    " BUILD_TAX_STRUZT
