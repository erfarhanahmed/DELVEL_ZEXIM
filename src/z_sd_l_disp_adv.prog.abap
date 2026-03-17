*&---------------------------------------------------------------------*
*& Report  Z_SD_L_DISP_ADV
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT z_sd_l_disp_adv.

*&---------------------------------------------------------------------*
*& Tables Declaration                                                  *
*&---------------------------------------------------------------------*
TABLES : vbap,
         vbak.

*&---------------------------------------------------------------------*
*& Table Type Declaraion                                               *
*&---------------------------------------------------------------------*
* Types for Sales Order Header Data
TYPES : BEGIN OF gt_vbak,
          vbeln     TYPE vbak-vbeln,
          erdat     TYPE vbak-erdat,
          waerk     TYPE vbak-waerk,
          vkorg     TYPE vbak-vkorg,
          spart     TYPE vbak-spart,
          knumv     TYPE vbak-knumv,
          kunnr     TYPE vbak-kunnr,
        END OF gt_vbak,

* Types Declaration for Order Business data
        BEGIN OF gt_vbkd,
          vbeln     TYPE vbkd-vbeln,
          posnr     TYPE vbkd-posnr,
          zterm     TYPE vbkd-zterm,
          bstkd     TYPE vbkd-bstkd,
          bstdk     TYPE vbkd-bstdk,
        END OF gt_vbkd,

* Types declaration for Drug License Details
        BEGIN OF gt_cdata,
          kunnr     TYPE zcust_data-kunnr,
          zdl1no    TYPE zcust_data-zdl1no,
          zdlvafr   TYPE zcust_data-zdlvafr,
          zdlvato   TYPE zcust_data-zdlvato,
          zeexpdt   TYPE zcust_data-zeexpdt,
          urnno     TYPE zcust_data-urnno,
        END OF gt_cdata,

* Types declaration for customer excise details
        BEGIN OF gt_mocust,
          kunnr     TYPE j_1imocust-kunnr,
          j_1iexcd  TYPE j_1imocust-j_1iexcd,
          j_1icstno TYPE j_1imocust-j_1icstno,
          j_1ilstno TYPE j_1imocust-j_1ilstno,
          j_1ipanno TYPE j_1imocust-j_1ipanno,
        END OF gt_mocust,

* Types declaration for Condition Details
        BEGIN OF gt_konv,
          knumv     TYPE konv-knumv,
          kposn     TYPE konv-kposn,
          stunr     TYPE konv-stunr,
          zaehk     TYPE konv-zaehk,
          kschl     TYPE konv-kschl,
          kbetr     TYPE konv-kbetr,
          waers     TYPE konv-waers,
          kkurs     TYPE konv-kkurs,
          kpein     TYPE konv-kpein,
          kmein     TYPE konv-kmein,
          kwert     TYPE konv-kwert,
        END OF gt_konv,

* Types declaration for final internal table
        BEGIN OF gt_final,
          vbeln     TYPE vbap-vbeln,
          posnr     TYPE vbap-posnr,
          arktx     TYPE vbap-arktx,
          kdmat     TYPE vbap-kdmat,
          kwmeng    TYPE vbap-kwmeng,
          vrkme     TYPE vbap-vrkme,
          netpr     TYPE vbap-netpr,
          zzpcopeia TYPE vbap-zzpcopeia,
          erdat     TYPE vbak-erdat,
          waerk     TYPE vbak-waerk,
          kunnr     TYPE vbak-kunnr,
          j_1iexcd  TYPE j_1imocust-j_1iexcd,
          j_1icstno TYPE j_1imocust-j_1icstno,
          j_1ilstno TYPE j_1imocust-j_1ilstno,
          j_1ipanno TYPE j_1imocust-j_1ipanno,
          bstkd     TYPE vbkd-bstkd,
          bstdk     TYPE vbkd-bstdk,
          text1     TYPE t052u-text1,
          zdl1no    TYPE zcust_data-zdl1no,
          zdlvafr   TYPE zcust_data-zdlvafr,
          urnno     TYPE zcust_data-urnno,
        END OF gt_final,

* Types declaration for order item data
        BEGIN OF gt_vbap,
          vbeln     TYPE vbap-vbeln,
          posnr     TYPE vbap-posnr,
          arktx     TYPE vbap-arktx,
          kdmat     TYPE vbap-kdmat,
          kwmeng    TYPE vbap-kwmeng,
          vrkme     TYPE vbap-vrkme,
          netpr     TYPE vbap-netpr,
          kpein     TYPE vbap-kpein,
          zzpcopeia TYPE vbap-zzpcopeia,
        END OF gt_vbap.

*&---------------------------------------------------------------------*
*& Internal Table Declaraion                                           *
*&---------------------------------------------------------------------*
DATA : i_vbap    TYPE TABLE OF gt_vbap,
       i_vbkd    TYPE TABLE OF gt_vbkd,
       i_konv    TYPE TABLE OF gt_konv,
       i_final   TYPE TABLE OF zstsda,
       i_ttext   TYPE TABLE OF ttext,
       i_vbpa    TYPE TABLE OF vbpa.

*&---------------------------------------------------------------------*
*& Work Area Declaraion                                                *
*&---------------------------------------------------------------------*
DATA : w_vbap    TYPE gt_vbap,
       w_vbak    TYPE gt_vbak,
       w_vbkd    TYPE gt_vbkd,
       w_konv    TYPE gt_konv,
       w_cdata   TYPE gt_cdata,
       w_mocust  TYPE gt_mocust,
       w_final   TYPE zstsda,
       w_cadrc   TYPE adrc,
       w_dadrc   TYPE adrc,
       w_shcdet  TYPE zcust_data,
       w_spcdet  TYPE zcust_data,
       w_t052    TYPE t052,
       w_t052u   TYPE t052u,
       w_ttext   TYPE ttext,
       w_output  TYPE ssfcompop,
       w_da      TYPE ztsda,
       w_vbpa    TYPE vbpa.

DATA : wa_thead  LIKE thead,
       wa_stxh   TYPE stxh,
       i_chtext  TYPE catsxt_longtext_itab,
       it_chtext TYPE catsxt_longtext_itab,
       w_chtext  LIKE LINE  OF i_chtext,
       i_lines   LIKE TABLE OF tline,
       wa_lines  LIKE LINE  OF i_lines.

DATA : it_dynp   TYPE TABLE OF dynpread WITH HEADER LINE.

*&---------------------------------------------------------------------*
*& Variable Declaraion                                                 *
*&---------------------------------------------------------------------*
DATA : gv_form  TYPE tdsfname VALUE 'Z_SD_SSF_DISP_ADV',
       gv_tname TYPE thead-tdname,
       gv_title TYPE sytitle,
       gv_fname TYPE rs38l_fnam,
       gv_kunnr TYPE zcust_data-kunnr,
       gv_adrnr TYPE kna1-adrnr.

*&---------------------------------------------------------------------*
*& Selection Screen Declaration                                        *
*&---------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK b1
                          WITH FRAME TITLE text-001.
* Sales Order Number
SELECT-OPTIONS : s_vbeln      FOR vbap-vbeln NO INTERVALS
                                             NO-EXTENSION
                                             OBLIGATORY,
* Item Number
                 s_posnr      FOR vbap-posnr NO INTERVALS
                                             NO-EXTENSION
                                             OBLIGATORY.
SELECTION-SCREEN END OF BLOCK b1.

SELECTION-SCREEN BEGIN OF BLOCK b2
                          WITH FRAME TITLE text-002.
* Despatch On
PARAMETERS: p_zdeson TYPE ztsda-zdeson LOWER CASE,
* Balance Quanity
            p_bqty   TYPE ztsda-zbalqty,
* Transport
            p_ztrans TYPE ztsda-ztrans LOWER CASE,

            p_ztran2 TYPE ztsda-ztrans1 LOWER CASE,
* Sale Type
            p_zstype TYPE ztsda-zstype LOWER CASE,
* Contact Person
            p_zconp  TYPE ztsda-zconp  LOWER CASE,
* Documents Enclosed
            p_zdocen TYPE ztsda-zdocen LOWER CASE.
SELECTION-SCREEN END OF BLOCK b2.
*&---------------------------------------------------------------------*
*& At Start selection event                                            *
*&---------------------------------------------------------------------*
AT SELECTION-SCREEN ON s_vbeln.
* Validating Sale Order Number
  SELECT SINGLE vbeln
                vbtyp
           FROM vbak
           INTO (vbak-vbeln,vbak-vbtyp)
          WHERE vbeln EQ s_vbeln-low.
* Checking whether select query is not successful or order category
* is not "C"
  IF sy-subrc   IS NOT INITIAL OR
     vbak-vbtyp NE 'C'.
* Raising Error Message "Enter Valid Sales Order Number"
    MESSAGE e008(zmsg) WITH 'Enter Valid Sales Order Number'.
* Valid Order Number
  ELSE.
    CLEAR it_dynp[].
    it_dynp-fieldname = 'S_POSNR-LOW'.
    APPEND it_dynp.
    CLEAR it_dynp.

    CALL FUNCTION 'DYNP_VALUES_READ'
      EXPORTING
        dyname               = sy-repid
        dynumb               = sy-dynnr
      TABLES
        dynpfields           = it_dynp
      EXCEPTIONS
        invalid_abapworkarea = 1
        invalid_dynprofield  = 2
        invalid_dynproname   = 3
        invalid_dynpronummer = 4
        invalid_request      = 5
        no_fielddescription  = 6
        invalid_parameter    = 7
        undefind_error       = 8
        double_conversion    = 9
        stepl_not_found      = 10
        OTHERS               = 11.
    IF sy-subrc <> 0.
* Implement suitable error handling here
    ENDIF.

    READ TABLE it_dynp WITH KEY fieldname = 'S_POSNR-LOW'.
    IF sy-subrc EQ 0.
      MOVE it_dynp-fieldvalue TO w_da-posnr.
    ENDIF.

    SELECT SINGLE *
             FROM ztsda
             INTO w_da
            WHERE vbeln EQ s_vbeln-low
             AND  posnr EQ w_da-posnr.

    IF sy-subrc IS INITIAL.
      p_zdeson = w_da-zdeson.
      p_ztrans = w_da-ztrans.
      p_ztran2 = w_da-ztrans1.
      p_zstype = w_da-zstype.
      p_zconp  = w_da-zconp.
      p_zdocen = w_da-zdocen.
    ENDIF.
  ENDIF.

AT SELECTION-SCREEN ON s_posnr.
  CLEAR it_dynp[].
  it_dynp-fieldname = 'S_VBELN-LOW'.
  APPEND it_dynp.
  CLEAR it_dynp.

  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
      dyname               = sy-repid
      dynumb               = sy-dynnr
    TABLES
      dynpfields           = it_dynp
    EXCEPTIONS
      invalid_abapworkarea = 1
      invalid_dynprofield  = 2
      invalid_dynproname   = 3
      invalid_dynpronummer = 4
      invalid_request      = 5
      no_fielddescription  = 6
      invalid_parameter    = 7
      undefind_error       = 8
      double_conversion    = 9
      stepl_not_found      = 10
      OTHERS               = 11.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

  READ TABLE it_dynp WITH KEY fieldname = 'S_VBELN-LOW'.
  IF sy-subrc EQ 0.
    MOVE it_dynp-fieldvalue TO w_da-vbeln.
  ENDIF.

  SELECT SINGLE *
           FROM ztsda
           INTO w_da
          WHERE vbeln EQ w_da-vbeln
           AND  posnr EQ s_posnr-low.

  IF sy-subrc IS INITIAL.
    p_zdeson = w_da-zdeson.
    p_bqty   = w_da-zbalqty.
    p_ztrans = w_da-ztrans.
    p_ztran2 = w_da-ztrans1.
    p_zstype = w_da-zstype.
    p_zconp  = w_da-zconp.
    p_zdocen = w_da-zdocen.
  ENDIF.

*&---------------------------------------------------------------------*
*& Start of selection event                                            *
*&---------------------------------------------------------------------*
START-OF-SELECTION.
* For Fetching Data
  PERFORM get_data.
* Checking for presence of data in i_vbap
  CHECK i_vbap[] IS NOT INITIAL.
* For Processing Data
  PERFORM process_data.

*&---------------------------------------------------------------------*
*& End of Selection event                                              *
*&---------------------------------------------------------------------*
END-OF-SELECTION.
* Checking for presence of data in i_final
  CHECK i_final[] IS NOT INITIAL.
* For Displaying Output
  PERFORM display_output.

*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*
*      For Fetching Data
*----------------------------------------------------------------------*
FORM get_data.
* Fetching Sales Order Header Details
  SELECT SINGLE vbeln
                erdat
                waerk
                vkorg
                spart
                knumv
                kunnr
           FROM vbak
           INTO w_vbak
          WHERE vbeln EQ s_vbeln-low.
* Checking whether query is successful or not
  IF sy-subrc IS INITIAL.
* Fetching Sales Order Item Details
    SELECT vbeln
           posnr
           arktx
           kdmat
           kwmeng
           vrkme
           netpr
           kpein
           zzpcopeia
      FROM vbap
      INTO TABLE i_vbap
     WHERE vbeln EQ w_vbak-vbeln
      AND  posnr EQ s_posnr-low.
* Checking whether query is successful or not
    IF sy-subrc IS INITIAL.
* Fetching Sales Order Business Data
      SELECT vbeln
             posnr
             zterm
             bstkd
             bstdk
        FROM vbkd
        INTO TABLE i_vbkd
       WHERE vbeln EQ w_vbak-vbeln.

* Fetching Condition Details
      SELECT knumv
             kposn
             stunr
             zaehk
             kschl
             kbetr
             waers
             kkurs
             kpein
             kmein
             kwert
        FROM konv
        INTO TABLE i_konv
       WHERE knumv EQ w_vbak-knumv
        AND  kposn EQ s_posnr-low.

* Clearing Work Area
      CLEAR : w_vbkd.
* Reading First Entry of i_vbkd
      READ TABLE i_vbkd INTO w_vbkd INDEX 1.
* Checking whether read statement is successful or not
      IF sy-subrc IS INITIAL.
* Fetching Payterm Term Master Data
        SELECT SINGLE *
                 FROM t052
                 INTO w_t052
                WHERE zterm EQ w_vbkd-zterm.

* Fetching Payterm Term Description
        SELECT SINGLE *
                 FROM t052u
                 INTO w_t052u
                WHERE zterm EQ w_vbkd-zterm.
      ENDIF.

* Fetching Sales Order Partner Functions
      SELECT *
        FROM vbpa
        INTO TABLE i_vbpa
       WHERE vbeln EQ w_vbak-vbeln.

* Fetching Customer Master Excise Details
      SELECT SINGLE kunnr
                    j_1iexcd
                    j_1icstno
                    j_1ilstno
                    j_1ipanno
               FROM j_1imocust
               INTO w_mocust
              WHERE kunnr EQ w_vbak-kunnr.

* Clearing Variable
      CLEAR : gv_adrnr.
* Fetching Sold To Party Address Number
      SELECT SINGLE adrnr stcd3
               FROM kna1
               INTO (gv_adrnr, w_mocust-j_1iexcd)
              WHERE kunnr EQ w_vbak-kunnr.

* Checking whether select query is successful or not
      IF sy-subrc IS INITIAL.
* Fetching Sold To Party Address Details
        SELECT SINGLE *
                 FROM adrc
                 INTO w_cadrc
                WHERE addrnumber EQ gv_adrnr.
      ENDIF.

* Clearing Variable
      CLEAR : gv_kunnr.
* Checking whether Export Sale or not
      IF w_vbak-vkorg EQ '1500'.
* Clearing Work Area
        CLEAR : w_vbpa.
* Reading "CHA" partner function details
        READ TABLE i_vbpa INTO w_vbpa WITH KEY parvw = 'ZH'.
* Checking whether read statement is successful or not
        IF sy-subrc     IS INITIAL AND
           w_vbpa-lifnr IS NOT INITIAL.
* Moving Vendor to gv_kunnr
          gv_kunnr = w_vbpa-lifnr.
        ELSE.
* Clearing Work Area
          CLEAR : w_vbpa.
* Reading "Ship To Party" partner function details
          READ TABLE i_vbpa INTO w_vbpa WITH KEY parvw = 'WE'.
* Checking whether read statement is successful or not
          IF sy-subrc IS INITIAL.
* Moving Ship To Party to gv_kunnr
            gv_kunnr = w_vbpa-kunnr.
          ENDIF.
        ENDIF.
* Local Sale
      ELSE.
* Reading "Ship To Party" partner function details
        READ TABLE i_vbpa INTO w_vbpa WITH KEY parvw = 'WE'.
* Checking whether read statement is successful or not
        IF sy-subrc IS INITIAL.
* Moving Ship To Party to gv_kunnr
          gv_kunnr = w_vbpa-kunnr.
        ELSE.
* Moving Sold To Party to gv_kunnr
          gv_kunnr = w_vbak-kunnr.
        ENDIF.
      ENDIF.

* Checking whether data is available in gv_kunnr or not
      IF NOT gv_kunnr IS INITIAL.
* Fetching Drug License Details
        SELECT SINGLE kunnr
                      zdl1no
                      zdlvafr
                      zdlvato
                      zeexpdt
                      urnno
                 FROM zcust_data
                 INTO w_cdata
                WHERE kunnr EQ gv_kunnr.
      ENDIF.

* Fetching Sold to Party Drug License Details
      SELECT SINGLE *
               FROM zcust_data
               INTO w_spcdet
              WHERE kunnr EQ w_vbak-kunnr.

* Clearing Work Area
      CLEAR : w_vbpa.
* Reading "Ship To Party" partner function details
      READ TABLE i_vbpa INTO w_vbpa WITH KEY parvw = 'WE'.
* Checking whether read statement is successful or not
      IF sy-subrc IS INITIAL.
* Checking whether sold to party and ship to party are different
        IF w_vbak-kunnr NE w_vbpa-kunnr.
* Fetching Ship to Party Drug License Details
          SELECT SINGLE *
                   FROM zcust_data
                   INTO w_shcdet
                  WHERE kunnr EQ w_vbpa-kunnr.
        ELSE.
* Ship to Party Drug Details
          w_shcdet = w_spcdet.
        ENDIF.
      ENDIF.

* Clearing Work Area
      CLEAR : w_vbpa.
* Reading "CHA" partner function details
      READ TABLE i_vbpa INTO w_vbpa WITH KEY parvw = 'ZH'.
* Checking whether read statement is successful or not
      IF sy-subrc     IS INITIAL AND
         w_vbpa-lifnr IS NOT INITIAL.
* Clearing Variable
        CLEAR : gv_adrnr.
* Fetching "CHA" Address Number
        SELECT SINGLE adrnr
                 FROM lfa1
                 INTO gv_adrnr
                WHERE lifnr EQ w_vbpa-lifnr.

* Checking whether select query is successful or not
        IF sy-subrc IS INITIAL.
* Fetching "CHA" Address Details
          SELECT SINGLE *
                   FROM adrc
                   INTO w_dadrc
                  WHERE addrnumber EQ gv_adrnr.
        ENDIF.
* Read statement is not successful
      ELSE.
* Clearing Work Area
        CLEAR : w_vbpa.
* Reading "Ship To Party" partner function details
        READ TABLE i_vbpa INTO w_vbpa WITH KEY parvw = 'WE'.
* Checking whether read statement is successful or not
        IF sy-subrc IS INITIAL.
* Checking whether sold to party and ship to party are different
          IF w_vbak-kunnr NE w_vbpa-kunnr.
* Clearing Variable
            CLEAR : gv_adrnr.
* Fetching Ship To Party Address Number
            SELECT SINGLE adrnr
                     FROM kna1
                     INTO gv_adrnr
                    WHERE kunnr EQ w_vbpa-kunnr.

* Checking whether select query is successful or not
            IF sy-subrc IS INITIAL.
* Fetching Ship To Party Address Details
              SELECT SINGLE *
                       FROM adrc
                       INTO w_dadrc
                      WHERE addrnumber EQ gv_adrnr.
            ENDIF.
* Both are same
          ELSE.
* Moving sold to party address data to delivery address data
            w_dadrc = w_cadrc.
          ENDIF.
        ENDIF.
      ENDIF.
* Query is not successful
    ELSE.
* Raising Information Message "No Data Exists"
      MESSAGE e008(zmsg) WITH 'No Data Exists'.
    ENDIF.
* Query is not successful
  ELSE.
* Raising Information Message "No Data Exists"
    MESSAGE e008(zmsg) WITH 'No Data Exists'.
  ENDIF.
ENDFORM.                    "GET_DATA

*&---------------------------------------------------------------------*
*&      Form  PROCESS_DATA
*&---------------------------------------------------------------------*
* For Building Final Internal Table
*----------------------------------------------------------------------*
FORM process_data .
* Building Text Name
  CONCATENATE 'ZSDA'
              s_vbeln-low
              s_posnr-low
         INTO gv_tname.

* Fetching entry from STXH for checking whether text exists or not
  SELECT SINGLE *
           FROM stxh
           INTO wa_stxh
          WHERE tdobject EQ 'TEXT'
           AND  tdname   EQ gv_tname
           AND  tdid     EQ 'ST'
           AND  tdspras  EQ sy-langu.

* Checking whether select query is successful or not
  IF sy-subrc IS INITIAL.
* Clearing Internal Table Data
    CLEAR : i_lines[].
* Reading the Existing Text
    CALL FUNCTION 'READ_TEXT'
      EXPORTING
        client                  = sy-mandt
        id                      = wa_stxh-tdid
        language                = wa_stxh-tdspras
        name                    = wa_stxh-tdname
        object                  = wa_stxh-tdobject
      TABLES
        lines                   = i_lines
      EXCEPTIONS
        id                      = 1
        language                = 2
        name                    = 3
        not_found               = 4
        object                  = 5
        reference_check         = 6
        wrong_access_to_archive = 7
        OTHERS                  = 8.
    IF sy-subrc <> 0.
* Implement suitable error handling here
    ENDIF.
* Checking for presence of entries in i_lines internal table
    IF i_lines[] IS NOT INITIAL.
* Clearing Work Areas
      CLEAR : wa_lines,
              w_chtext.
* Processing Entries of i_lines internal table
      LOOP AT i_lines INTO wa_lines.
* Moving text to work area w_chtext
        w_chtext = wa_lines-tdline.
* Appending Work Area to Internal Table
        APPEND w_chtext TO i_chtext.
* Clearing Work Area
        CLEAR : wa_lines,
                w_chtext.
      ENDLOOP.
* Moving all the entries of i_chtext to it_chtext
      it_chtext[] = i_chtext[].
* Title for pop-up text
      gv_title = 'Modify Batch Details if necessary'.
* Generating pop-up for providing batch details
      CALL FUNCTION 'CATSXT_SIMPLE_TEXT_EDITOR'
        EXPORTING
          im_title = gv_title
        CHANGING
          ch_text  = i_chtext[].
    ELSE.
* Title for pop-up text
      gv_title = 'Enter Batch Details'.
* Generating pop-up for providing batch details
      CALL FUNCTION 'CATSXT_SIMPLE_TEXT_EDITOR'
        EXPORTING
          im_title = gv_title
        CHANGING
          ch_text  = i_chtext[].
    ENDIF.
* Text Not Maintained
  ELSE.
* Title for pop-up text
    gv_title = 'Enter Batch Details'.
* Generating pop-up for providing batch details
    CALL FUNCTION 'CATSXT_SIMPLE_TEXT_EDITOR'
      EXPORTING
        im_title = gv_title
      CHANGING
        ch_text  = i_chtext[].
  ENDIF.

* Clearing Work Area and Internal Table
  CLEAR : w_vbap,
          w_final,
          i_final[].
* Processing entries of i_vbap
  LOOP AT i_vbap INTO w_vbap.
* Sales Order Number
    MOVE : w_vbap-vbeln       TO w_final-vbeln,
* Sales Order Item Number
           w_vbap-posnr       TO w_final-posnr,
* Material Description
           w_vbap-arktx       TO w_final-arktx,
* Customer Material Code
           w_vbap-kdmat       TO w_final-kdmat,
* Quantity
           w_vbap-kwmeng      TO w_final-kwmeng,
* UOM
           w_vbap-vrkme       TO w_final-vrkme,
* Unit Price
           w_vbap-netpr       TO w_final-netpr,
* Pharmacopeia
           w_vbap-zzpcopeia   TO w_final-zzpcopeia,
* Sale Order Creation Date
           w_vbak-erdat       TO w_final-erdat,
* Currency
           w_vbak-waerk       TO w_final-waerk,
* Sold To Party
           w_vbak-kunnr       TO w_final-kunnr,
* ECC Number
           w_mocust-j_1iexcd  TO w_final-j_1iexcd,
* CST Number
           w_mocust-j_1icstno TO w_final-j_1icstno,
* VAT Number
           w_mocust-j_1ilstno TO w_final-j_1ilstno,
* PAN Number
           w_mocust-j_1ipanno TO w_final-j_1ipanno,
* Drug Licence Number
           w_cdata-zdl1no     TO w_final-zdl1no,
* Valid Upto
           w_cdata-zdlvato    TO w_final-zdlvafr,
* URN Number
           w_cdata-urnno      TO w_final-urnno.

* Checking whether pricing unit is available or not
    IF NOT w_vbap-kpein IS INITIAL.
* Unit Price = Unit Price / Pricing Unit
      w_final-netpr = w_final-netpr / w_vbap-kpein.
    ENDIF.

* Clearing Work Area
*    CLEAR : w_final-netpr,
     CLEAR : w_konv.
* Reading Condition Details related to current line item "ZP01"
* Condition Type
    READ TABLE i_konv INTO w_konv
                      WITH KEY kposn = w_vbap-posnr
                               kschl = 'ZP01'.
* Checking whether read statement is succesful or not
    IF sy-subrc IS INITIAL.
* Checking whether Condition UOM is same item UOM
      IF w_final-vrkme EQ w_konv-kmein.
* Unit Price = Basic Price Rate
        w_final-netpr = w_konv-kbetr.
* Checking whether pricing unit is available or not
        IF NOT w_konv-kpein IS INITIAL.
* Unit Price = Unit Price / Pricing Unit
          w_final-netpr = w_final-netpr / w_konv-kpein.
        ENDIF.
      ELSE.
* Unit Price = Total Basic Price Amount
        w_final-netpr = w_konv-kwert.

* Checking whether Sale Order Quantity is available or not
        IF w_final-kwmeng IS NOT INITIAL.
* Unit Price = Unti Price / Sale Order Quantity
          w_final-netpr = w_final-netpr / w_final-kwmeng.
        ENDIF.
      ENDIF.
    ENDIF.

* Clearing Work Area
    CLEAR : w_vbkd.
* Reading business data related to current sale order
    READ TABLE i_vbkd INTO w_vbkd
                      WITH KEY vbeln = w_vbap-vbeln.
* Checking whether read statement is successful or not
    IF sy-subrc IS INITIAL.
* Customer PO Number
      MOVE : w_vbkd-bstkd      TO w_final-bstkd,
* Customer PO Date
             w_vbkd-bstdk      TO w_final-bstdk.
    ENDIF.

* Checking whether Payment Terms Description Exists or not
    IF w_t052u-text1 IS NOT INITIAL.
* Payment Terms Description
      w_final-text1 = w_t052u-text1.
    ELSE.
* Clearing Work Area and Internal Table
      CLEAR : i_ttext[].
* Calling Function Module for Payment Terms Description
      CALL FUNCTION 'FI_TEXT_ZTERM'
        EXPORTING
          i_t052  = w_t052
        TABLES
          t_ztext = i_ttext.

* Clearing Work Area
      CLEAR : w_ttext.
* Reading first entry of i_ttext
      READ TABLE i_ttext INTO w_ttext INDEX 1.
* Cheking whether read statement is successful or not
      IF sy-subrc IS INITIAL.
* Payment Terms Description
        w_final-text1 = w_ttext-text1.
      ENDIF.
    ENDIF.

* Appending Work Area to Internal Table
    APPEND w_final TO i_final.

* Clearing Work Area
    CLEAR : w_vbap,
            w_final.
  ENDLOOP.
ENDFORM.                    " PROCESS_DATA

*&---------------------------------------------------------------------*
*&      Form  DISPLAY_OUTPUT
*&---------------------------------------------------------------------*
* For Displaying Output
*----------------------------------------------------------------------*
FORM display_output .
* Checking whether exists of not
  IF i_chtext[] NE it_chtext[].
* Text ID
    wa_thead-tdid       = 'ST'.
* Language
    wa_thead-tdspras    = sy-langu.
* Text Object
    wa_thead-tdobject   = 'TEXT'.
* Text Name
    wa_thead-tdname     = gv_tname.

* Clearing Internal Table Data
    CLEAR : i_lines[].
* Processing Entered Text
    LOOP AT i_chtext INTO w_chtext.
* Text Format
      wa_lines-tdformat = 'CH'.
* Text Line
      wa_lines-tdline = w_chtext.
* Appending Work Area to Internal Table
      APPEND wa_lines TO i_lines.
    ENDLOOP.

* Saving Text
    CALL FUNCTION 'SAVE_TEXT'
      EXPORTING
        client          = sy-mandt
        header          = wa_thead
        insert          = ''
        savemode_direct = ''
      TABLES
        lines           = i_lines
      EXCEPTIONS
        id              = 1
        language        = 2
        name            = 3
        object          = 4
        OTHERS          = 5.

    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.
  ENDIF.

* Checking whether manual data are changed or not
  IF w_da-zdeson  NE p_zdeson OR
     w_da-zbalqty NE p_bqty   OR
     w_da-ztrans  NE p_ztrans OR
     w_da-zstype  NE p_zstype OR
     w_da-zconp   NE p_zconp  OR
     w_da-zdocen  NE p_zdocen OR
     w_da-ztrans1 NE p_ztran2 .

* Sale Order Number
    w_da-vbeln  = s_vbeln-low.
* Item Number
    w_da-posnr  = s_posnr-low.
* Despatch On
    w_da-zdeson = p_zdeson.
* Balance Quantity
    w_da-zbalqty = p_bqty.
* Transport
    w_da-ztrans = p_ztrans.
* Transport2
    w_da-ztrans1 = p_ztran2.
* Sale Type
    w_da-zstype = p_zstype.
* Contact Number and Name of Person
    w_da-zconp  = p_zconp.
* Documents Enclosed
    w_da-zdocen = p_zdocen.

* Checking whether creation data is available or not
    IF w_da-ernam IS INITIAL.
* Created By
      w_da-ernam = sy-uname.
* Created On
      w_da-erdat = sy-datum.
* Created At
      w_da-erzet = sy-uzeit.
    ELSE.
* Changed By
      w_da-aenam = sy-uname.
* Changed On
      w_da-aedat = sy-datum.
* Changed At
      w_da-arzet = sy-uzeit.
    ENDIF.

* Updating Data to Data Base
    MODIFY ztsda FROM w_da.
  ENDIF.

* For Function Module Name against smartform
  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname           = gv_form
    IMPORTING
      fm_name            = gv_fname
    EXCEPTIONS
      no_form            = 1
      no_function_module = 2
      OTHERS             = 3.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

* Checking whether division is "10" or "15"
  IF w_vbak-spart EQ '10' OR
     w_vbak-spart EQ '15'.
* Clearing Work Area
    CLEAR : w_output.
* Checking whether Drug License Details are available or not
    IF w_cdata-zdl1no  IS INITIAL OR
       w_cdata-zdlvato LT sy-datum.
* For removing print option
      w_output-tdnoprint = 'X'.
    ENDIF.
  ENDIF.

* Calling Smartform
  CALL FUNCTION gv_fname
    EXPORTING
      output_options   = w_output
      user_settings    = ''
      w_cadrc          = w_cadrc
      w_dadrc          = w_dadrc
      p_zdeson         = p_zdeson
      p_ztrans         = p_ztrans
      p_zstype         = p_zstype
      p_zconp          = p_zconp
      p_zdocen         = p_zdocen
      p_bqty           = p_bqty
      w_shcdet         = w_shcdet
      w_spcdet         = w_spcdet
      p_ztran2         = p_ztran2
    TABLES
      gt_final         = i_final
    EXCEPTIONS
      formatting_error = 1
      internal_error   = 2
      send_error       = 3
      user_canceled    = 4
      OTHERS           = 5.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.
ENDFORM.                    " DISPLAY_OUTPUT
