*&---------------------------------------------------------------------*
*& Report  Z_SD_R_DUE_LIST
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT z_sd_r_due_list.

*&---------------------------------------------------------------------*
* Tables Declaraion
*&---------------------------------------------------------------------*
TABLES : bsid,
         vbrk.

*&---------------------------------------------------------------------*
* Table Type Declaraion
*&---------------------------------------------------------------------*
* Types declaration for final internal table
TYPES : BEGIN OF gt_final,
          stype     TYPE char20,
          vbeln     TYPE vbrk-vbeln,
          fkart     TYPE vbrk-fkart,
          fkdat     TYPE vbrk-fkdat,
          bukrs     TYPE bkpf-bukrs,
          belnr     TYPE bkpf-belnr,
          gjahr     TYPE bkpf-gjahr,
          exnum     TYPE j_1iexchdr-exnum,
          exdat     TYPE j_1iexchdr-exdat,
          kunnr     TYPE bsid-kunnr,
          name1     TYPE kna1-name1,
          matnr     TYPE vbrp-matnr,
          arktx     TYPE vbrp-arktx,
          fkimg     TYPE vbrp-fkimg,
          vrkme     TYPE vbrp-vrkme,
          netwr     TYPE vbrp-netwr,
          waerk     TYPE vbrk-waerk,
          kurrf     TYPE vbrk-kurrf,
          lnetwr    TYPE vbrp-netwr,
          waers     TYPE t001-waers,
          bstkd     TYPE vbkd-bstkd,
          bstdk     TYPE vbkd-bstdk,
          zterm     TYPE vbrk-zterm,
          text1     TYPE t052u-text1,
          zfbdt     TYPE bsid-zfbdt,
          odays     TYPE i,
        END OF gt_final,

* Types declaration for billing header data
        BEGIN OF gt_vbrk,
          vbeln     TYPE vbrk-vbeln,
          fkart     TYPE vbrk-fkart,
          waerk     TYPE vbrk-waerk,
          vkorg     TYPE vbrk-vkorg,
          fkdat     TYPE vbrk-fkdat,
          rfbsk     TYPE vbrk-rfbsk,
          kurrf     TYPE vbrk-kurrf,
          zterm     TYPE vbrk-zterm,
          kunrg     TYPE vbrk-kunrg,
          sfakn     TYPE vbrk-sfakn,
          fksto     TYPE vbrk-fksto,
        END OF gt_vbrk,

* Types declaration for billing item data
        BEGIN OF gt_vbrp,
          vbeln     TYPE vbrp-vbeln,
          posnr     TYPE vbrp-posnr,
          fkimg     TYPE vbrp-fkimg,
          vrkme     TYPE vbrp-vrkme,
          netwr     TYPE vbrp-netwr,
          vgbel     TYPE vbrp-vgbel,
          vgpos     TYPE vbrp-vgpos,
          aubel     TYPE vbrp-aubel,
          aupos     TYPE vbrp-aupos,
          matnr     TYPE vbrp-matnr,
          arktx     TYPE vbrp-arktx,
        END OF gt_vbrp,

* Types declaration for business data
        BEGIN OF gt_vbkd,
          vbeln     TYPE vbkd-vbeln,
          posnr     TYPE vbkd-posnr,
          bstkd     TYPE vbkd-bstkd,
          bstdk     TYPE vbkd-bstdk,
        END OF gt_vbkd,

* Types declaration for accounting header data
        BEGIN OF gt_bkpf,
          bukrs     TYPE bkpf-bukrs,
          belnr     TYPE bkpf-belnr,
          gjahr     TYPE bkpf-gjahr,
          blart     TYPE bkpf-blart,
          bldat     TYPE bkpf-bldat,
          budat     TYPE bkpf-budat,
          cpudt     TYPE bkpf-cpudt,
          cputm     TYPE bkpf-cputm,
          usnam     TYPE bkpf-usnam,
          tcode     TYPE bkpf-tcode,
          xblnr     TYPE bkpf-xblnr,
          stblg     TYPE bkpf-stblg,
          stjah     TYPE bkpf-stjah,
          waers     TYPE bkpf-waers,
          kursf     TYPE bkpf-kursf,
          awtyp     TYPE bkpf-awtyp,
          awkey     TYPE vbrk-vbeln,
          xreversal TYPE bkpf-xreversal,
        END OF gt_bkpf,

* Types declaration for customer master data
        BEGIN OF gt_kna1,
          kunnr     TYPE kna1-kunnr,
          name1     TYPE kna1-name1,
        END OF gt_kna1,

* Types declaration for excise invoice data
        BEGIN OF gt_exchdr,
          trntyp    TYPE j_1iexchdr-trntyp,
          docyr     TYPE j_1iexchdr-docyr,
          docno     TYPE j_1iexchdr-docno,
          exnum     TYPE j_1iexchdr-exnum,
          exdat     TYPE j_1iexchdr-exdat,
          rdoc      TYPE j_1iexchdr-rdoc,
          status    TYPE j_1iexchdr-status,
        END OF gt_exchdr,

* Types declaration for customer open items
        BEGIN OF gt_bsid,
          bukrs     TYPE bsid-bukrs,
          kunnr     TYPE bsid-kunnr,
          umsks     TYPE bsid-umsks,
          umskz     TYPE bsid-umskz,
          augdt     TYPE bsid-augdt,
          augbl     TYPE bsid-augbl,
          zuonr     TYPE bsid-zuonr,
          gjahr     TYPE bsid-gjahr,
          belnr     TYPE bsid-belnr,
          buzei     TYPE bsid-buzei,
          budat     TYPE bsid-budat,
          bldat     TYPE bsid-bldat,
          cpudt     TYPE bsid-cpudt,
          waers     TYPE bsid-waers,
          xblnr     TYPE bsid-xblnr,
          blart     TYPE bsid-blart,
          shkzg     TYPE bsid-shkzg,
          dmbtr     TYPE vbrp-netwr, "bsid-dmbtr, "added by fahran
          wrbtr     TYPE vbrp-netwr, "bsid-wrbtr, "added by fahran
          zfbdt     TYPE bsid-zfbdt,
          zterm     TYPE bsid-zterm,
          zbd1t     TYPE bsid-zbd1t,
          zbd2t     TYPE bsid-zbd2t,
          zbd3t     TYPE bsid-zbd3t,
          zbd1p     TYPE bsid-zbd1p,
          zbd2p     TYPE bsid-zbd2p,
          rebzg     TYPE bsid-rebzg,
          rebzj     TYPE bsid-rebzj,
          rebzz     TYPE bsid-rebzz,
          vbeln     TYPE bsid-vbeln,
          read      TYPE c,
        END OF gt_bsid.

*&---------------------------------------------------------------------*
* Internal Table Declaraion
*&---------------------------------------------------------------------*
DATA : i_final     TYPE TABLE OF gt_final,
       it_final    TYPE TABLE OF gt_final,
       i_bsid      TYPE TABLE OF gt_bsid,
       it_bsid     TYPE TABLE OF gt_bsid,
       i_pay       TYPE TABLE OF gt_bsid,
       i_bkpf      TYPE TABLE OF gt_bkpf,
       i_kna1      TYPE TABLE OF gt_kna1,
       i_vbkd      TYPE TABLE OF gt_vbkd,
       i_vbrp      TYPE TABLE OF gt_vbrp,
       i_chdr      TYPE TABLE OF gt_exchdr,
       i_t052      TYPE TABLE OF t052,
       i_t052u     TYPE TABLE OF t052u,
       i_ttext     TYPE TABLE OF ttext,
       i_vbrk      TYPE TABLE OF gt_vbrk.

*&---------------------------------------------------------------------*
* Work Area Declaraion
*&---------------------------------------------------------------------*
DATA : w_final     TYPE gt_final,
       wa_final    TYPE gt_final,
       w_bsid      TYPE gt_bsid,
       w_pay       TYPE gt_bsid,
       w_bkpf      TYPE gt_bkpf,
       w_kna1      TYPE gt_kna1,
       w_vbkd      TYPE gt_vbkd,
       w_vbrp      TYPE gt_vbrp,
       w_chdr      TYPE gt_exchdr,
       w_faede     TYPE faede,
       w_t001      TYPE t001,
       w_t052      TYPE t052,
       w_t052u     TYPE t052u,
       w_ttext     TYPE ttext,
       w_vbrk      TYPE gt_vbrk.

*&---------------------------------------------------------------------*
* Global Working Variable Declaration
*&---------------------------------------------------------------------*
DATA : v_repid          LIKE sy-repid.

*&---------------------------------------------------------------------*
* ALV Dislay related Declaraions
*&---------------------------------------------------------------------*
*declaration for fieldcatalog
DATA: i_fieldcat  TYPE slis_t_fieldcat_alv,
      wa_fieldcat TYPE slis_fieldcat_alv,
      wa_print    TYPE slis_print_alv.

DATA: pdf       LIKE tline OCCURS 0 WITH HEADER LINE,
      g_spool   TYPE tsp01-rqident.

* declaration for events table where user comand or set PF status will
* be defined
DATA: v_events TYPE slis_t_event,
      wa_event TYPE slis_alv_event.

*&---------------------------------------------------------------------*
* Field Symbol Declaration
*&---------------------------------------------------------------------*
FIELD-SYMBOLS : <fs_bsid>    TYPE gt_bsid.

*&---------------------------------------------------------------------*
* Selection Screen Declaration
*&---------------------------------------------------------------------*
* Company Code
SELECT-OPTIONS : s_bukrs      FOR vbrk-bukrs DEFAULT 1000
                                             NO INTERVALS
                                             NO-EXTENSION
                                             OBLIGATORY,
* Billing Types
                 s_fkart      FOR vbrk-fkart,
* Buyer
                 s_kunnr      FOR bsid-kunnr.
* For Sending E-Mail
PARAMETER : ch_mail    TYPE c AS CHECKBOX.

*----------------------------------------------------------------------*
*  Initialization
*----------------------------------------------------------------------*
INITIALIZATION.
* Moving Report Name
  v_repid = sy-repid.
* For Building Field Catalog
  PERFORM build_fieldcatlog.
* For Building Billing Type Range
  PERFORM build_billing_type.

* At selection screen event on company code
AT SELECTION-SCREEN ON s_bukrs.
* Validating company code entered in selection screen
  SELECT SINGLE *
           FROM t001
           INTO w_t001
          WHERE bukrs EQ s_bukrs-low.
* Checking whether select query failed
  IF NOT sy-subrc IS INITIAL.
* Raising error message
    MESSAGE e008(zmsg) WITH 'Enter Valid Company Code'.
  ENDIF.

*&---------------------------------------------------------------------*
* Start of selection event
*&---------------------------------------------------------------------*
START-OF-SELECTION.
* For Fetching Data
  PERFORM get_data.
* Checking for presence of entries in i_vbrp
  CHECK i_vbrp[] IS NOT INITIAL.
* For Processing Fetched Data
  PERFORM process_data.

*----------------------------------------------------------------------*
*   End of Selection
*----------------------------------------------------------------------*
END-OF-SELECTION.
* Checking for presence of entries in i_final
  CHECK i_final[] IS NOT INITIAL.
* For Displaying ALV Output
  PERFORM display_alv_report.

*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*
*      For Fetching Data
*----------------------------------------------------------------------*
FORM get_data.
* Fetching company code details
  SELECT SINGLE *
           FROM t001
           INTO w_t001
          WHERE bukrs EQ s_bukrs-low.
* Fetching Customer Open Item Details
  SELECT bukrs
         kunnr
         umsks
         umskz
         augdt
         augbl
         zuonr
         gjahr
         belnr
         buzei
         budat
         bldat
         cpudt
         waers
         xblnr
         blart
         shkzg
         dmbtr
         wrbtr
         zfbdt
         zterm
         zbd1t
         zbd2t
         zbd3t
         zbd1p
         zbd2p
         rebzg
         rebzj
         rebzz
         vbeln
    FROM bsid
    INTO TABLE i_bsid
   WHERE bukrs IN s_bukrs
    AND  kunnr IN s_kunnr.

* Checking for presence of entries in i_bsid
  IF NOT i_bsid[] IS INITIAL.
* Fetching Accouting Document Header Details
    SELECT bukrs
           belnr
           gjahr
           blart
           bldat
           budat
           cpudt
           cputm
           usnam
           tcode
           xblnr
           stblg
           stjah
           waers
           kursf
           awtyp
           awkey
           xreversal
      FROM bkpf
      INTO TABLE i_bkpf
       FOR ALL ENTRIES IN i_bsid
     WHERE bukrs EQ i_bsid-bukrs
      AND  belnr EQ i_bsid-belnr
      AND  gjahr EQ i_bsid-gjahr.

* Deleting cancelled documents
    DELETE i_bkpf WHERE xreversal IS NOT INITIAL.

* Moving all the entries of i_bsid to it_bsid
    it_bsid[] = i_bsid[].

* Deleting entries from it_bsid where reference document number is not
* available
    DELETE it_bsid WHERE rebzg IS INITIAL.

* Deleting entries from it_bsid where reference document year is not
* available
    DELETE it_bsid WHERE rebzj IS INITIAL.

* Clearing Internal Table and Work Area
    CLEAR : i_pay[],
            w_pay,
            w_bsid.

* Sorting i_bkpf by company code, document number and year
    SORT i_bkpf BY bukrs belnr gjahr.

* Processing entries of it_bsid
    LOOP AT it_bsid INTO w_bsid.
* Clearing Work Area
      CLEAR : w_bkpf.
* Reading Header Entry Related to Currenct Accounting Document
      READ TABLE i_bkpf INTO w_bkpf WITH KEY bukrs = w_bsid-bukrs
                                             belnr = w_bsid-belnr
                                             gjahr = w_bsid-gjahr
                                             BINARY SEARCH.
* Checking whether read statement is successful or not
      IF sy-subrc IS INITIAL.
* Checking whether credit/debit indicator is "S" or not
        IF w_bsid-shkzg EQ 'S'.
* Document Currency Amount = Document Currency Amount * -1
          w_pay-wrbtr = w_pay-wrbtr * -1.

* Local Currency Amount = Local Currency Amount * -1
          w_pay-dmbtr = w_pay-dmbtr * -1.
        ENDIF.

* Company Code
         MOVE : w_bsid-bukrs        TO w_pay-bukrs,
* Currency
                w_bsid-waers        TO w_pay-waers,
* Local Currency
                w_bsid-dmbtr        TO w_pay-dmbtr,
* Document Currency
                w_bsid-wrbtr        TO w_pay-wrbtr,
* Reference Document
                w_bsid-rebzg        TO w_pay-rebzg,
* Reference Document Year
                w_bsid-rebzj        TO w_pay-rebzj,
* Reference Document Item
                w_bsid-rebzz        TO w_pay-rebzz.

* Colleting data
        COLLECT w_pay INTO i_pay.
      ENDIF.
* Clearing Work Area
      CLEAR : w_pay,
              w_bsid.
    ENDLOOP.

* Deleting entries which are not related to Reference Transaction
* "VBRK"
    DELETE i_bkpf WHERE awtyp NE 'VBRK'.

* Checking for presence of entries in i_bkpf
    IF NOT i_bkpf[] IS INITIAL.
* Fetching Billing Document Header Details
      SELECT vbeln
             fkart
             waerk
             vkorg
             fkdat
             rfbsk
             kurrf
             zterm
             kunrg
             sfakn
             fksto
        FROM vbrk
        INTO TABLE i_vbrk
         FOR ALL ENTRIES IN i_bkpf
       WHERE vbeln EQ i_bkpf-awkey.

* Deleting cancelled documents
      DELETE i_vbrk WHERE fksto IS NOT INITIAL.

* Deleting cancellation documents
      DELETE i_vbrk WHERE sfakn IS NOT INITIAL.

* Deleting billing document types which are not provided in
* selection screen
      DELETE i_vbrk WHERE fkart NOT IN s_fkart.

* Checking for presence of entries in i_vbrk
      IF NOT i_vbrk[] IS INITIAL.
* Fetching Billing Document Item Data
        SELECT vbeln
               posnr
               fkimg
               vrkme
               netwr
               vgbel
               vgpos
               aubel
               aupos
               matnr
               arktx
          FROM vbrp
          INTO TABLE i_vbrp
           FOR ALL ENTRIES IN i_vbrk
         WHERE vbeln EQ i_vbrk-vbeln.

* Checking for presence of entries in i_vbrp
        IF NOT i_vbrp[] IS INITIAL.
* Fetching Customer Master Data
          SELECT kunnr
                 name1
            FROM kna1
            INTO TABLE i_kna1
             FOR ALL ENTRIES IN i_bsid
           WHERE kunnr EQ i_bsid-kunnr.

* Fetching Business Data
          SELECT vbeln
                 posnr
                 bstkd
                 bstdk
            FROM vbkd
            INTO TABLE i_vbkd
             FOR ALL ENTRIES IN i_vbrp
           WHERE vbeln EQ i_vbrp-aubel.

* Fetching Payment Terms Details
          SELECT *
            FROM t052
            INTO TABLE i_t052
             FOR ALL ENTRIES IN i_vbrk
           WHERE zterm EQ i_vbrk-zterm.

* Fetching Payment Terms Texts Details
          SELECT *
            FROM t052u
            INTO TABLE i_t052u
             FOR ALL ENTRIES IN i_vbrk
           WHERE spras EQ sy-langu
            AND  zterm EQ i_vbrk-zterm.

* Fetching Excise Invoice Data
          SELECT trntyp
                 docyr
                 docno
                 exnum
                 exdat
                 rdoc
                 status
            FROM j_1iexchdr
            INTO TABLE i_chdr
             FOR ALL ENTRIES IN i_vbrk
           WHERE rdoc EQ i_vbrk-vbeln.

* Removing Deleted, Reversed and Cancelled Documents
          DELETE i_chdr WHERE status EQ 'D'
                          OR  status EQ 'R'
                          OR  status EQ 'B'.
        ELSE.
* Raising Information Message when there are no entries
          MESSAGE 'No Data Found For Selection' TYPE 'I'.
        ENDIF.
      ELSE.
* Raising Information Message when there are no entries
        MESSAGE 'No Data Found For Selection' TYPE 'I'.
      ENDIF.
    ENDIF.
  ELSE.
* Raising Information Message when there are no entries
    MESSAGE 'No Data Found For Selection' TYPE 'I'.
  ENDIF.
ENDFORM.                    "GET_DATA

*&---------------------------------------------------------------------*
*&      Form  PROCESS_DATA
*&---------------------------------------------------------------------*
*      For Processing Fetched Data
*----------------------------------------------------------------------*
FORM process_data .
* Sorting i_vbrk by billing document number
  SORT i_vbrk BY vbeln.
* Sorting i_kna1 by customer number
  SORT i_kna1 BY kunnr.
* Sorting i_vbkd by sales document number and item
  SORT i_vbkd BY vbeln posnr.
* Sorting i_bkpf by reference document number
  SORT i_bkpf BY awkey.
* Sorting i_bsid by company code, accounting document number and fiscal
* year
  SORT i_bsid BY bukrs belnr gjahr.
* Sorting i_t052 by Payment Terms
  SORT i_t052 BY zterm.
* Sorting i_t052u by Payment Terms
  SORT i_t052u BY zterm.
* Sorting i_chdr by Reference Document Number
  SORT i_chdr BY rdoc.
* Sorting i_pay by company code, reference document, fiscal year and
* item
  SORT i_pay BY bukrs rebzg rebzj rebzz.

* Clearing Work Area and Internal Table
  CLEAR : w_vbrp,
          w_final,
          it_final[],
          i_final[].
* Processing entries of i_vbrp
  LOOP AT i_vbrp INTO w_vbrp.
* Commercial Document Number
    MOVE : w_vbrp-vbeln      TO w_final-vbeln,
* Material Number
           w_vbrp-matnr      TO w_final-matnr,
* Material Description
           w_vbrp-arktx      TO w_final-arktx,
* Quantity
           w_vbrp-fkimg      TO w_final-fkimg,
* Unit of Measure
           w_vbrp-vrkme      TO w_final-vrkme.

* Clearing Work Area
    CLEAR : w_vbrk.
* Reading Billing Header Data related to current billing document
    READ TABLE i_vbrk INTO w_vbrk
                      WITH KEY vbeln = w_vbrp-vbeln
                               BINARY SEARCH.
* Checking whether read statement is successful or not
    IF sy-subrc IS INITIAL.
* Commercial Invoice Date
      MOVE : w_vbrk-fkdat      TO w_final-fkdat,
* Billing Type
             w_vbrk-fkart      TO w_final-fkart,
* Currency
             w_vbrk-waerk      TO w_final-waerk,
* Local Currecny
             w_t001-waers      TO w_final-waers,
* Exchange Rate
             w_vbrk-kurrf      TO w_final-kurrf,
* Payment Terms
             w_vbrk-zterm      TO w_final-zterm.

* Clearing Work Area
      CLEAR : w_t052u.
* Reading Entry related to current Payment Terms
      READ TABLE i_t052u INTO w_t052u
                         WITH KEY zterm = w_vbrk-zterm
                                 BINARY SEARCH.
* Checking whether read statement is successful or not
      IF sy-subrc IS INITIAL.
* Checking whether Payment Terms Description Exists or not
        IF w_t052u-text1 IS NOT INITIAL.
* Payment Terms Description
          w_final-text1 = w_t052u-text1.
        ELSE.
* Clearing Work Area and Internal Table
          CLEAR : w_t052,
                  i_ttext[].
* Reading Entry related to current Payment Terms
          READ TABLE i_t052 INTO w_t052
                            WITH KEY zterm = w_vbrk-zterm
                                     BINARY SEARCH.
* Checking whether read statement is successful or not
          IF sy-subrc IS INITIAL.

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
        ENDIF.
      ENDIF.

* Clearing Work Area
      CLEAR : w_chdr.
* Reading excise entry related to current invoice
      READ TABLE i_chdr INTO w_chdr
                        WITH KEY rdoc = w_vbrk-vbeln
                                 BINARY SEARCH.
* Checking whether read statement is successful or not
      IF sy-subrc IS INITIAL.
* Excise Invoice Number
        w_final-exnum = w_chdr-exnum.
* Excise Date
        w_final-exdat = w_chdr-exdat.
      ENDIF.

* Checking whether Sales Organization is 1500 or not
      IF w_vbrk-vkorg EQ '1500'.
* Sales Type "Export"
        w_final-stype = 'Export'.
      ELSE.
* Sales Type "Local"
        w_final-stype = 'Local'.
      ENDIF.

* Clearing Work Area
      CLEAR : w_bkpf.
* Reading Accounting Header Data related to current billing document
      READ TABLE i_bkpf INTO w_bkpf
                        WITH KEY awkey = w_vbrk-vbeln
                                 BINARY SEARCH.
* Checking whether read statement is successful or not
      IF sy-subrc IS INITIAL.
* Clearing Work Area
        CLEAR : w_faede.
* Reading Customer Open Data related to current accounting document
        READ TABLE i_bsid ASSIGNING <fs_bsid>
                          WITH KEY bukrs = w_bkpf-bukrs
                                   belnr = w_bkpf-belnr
                                   gjahr = w_bkpf-gjahr
                                   BINARY SEARCH.
* Checking whether field symbol is assigned or not
        IF <fs_bsid> IS ASSIGNED.
* Buyer
          MOVE : <fs_bsid>-kunnr      TO w_final-kunnr,
* Accounting Document Number
                 <fs_bsid>-belnr      TO w_final-belnr,
* Fiscal Year
                 <fs_bsid>-gjahr      TO w_final-gjahr,
* Company Code
                 <fs_bsid>-bukrs      TO w_final-bukrs,
* Base Line Date
                 <fs_bsid>-zfbdt      TO w_faede-zfbdt,
* Cash Discount Days 1
                 <fs_bsid>-zbd1t      TO w_faede-zbd1t,
* Cash Discount Days 2
                 <fs_bsid>-zbd2t      TO w_faede-zbd2t,
* Net Payment Terms Period
                 <fs_bsid>-zbd3t      TO w_faede-zbd3t,
* Cash Discount Percentage 1
                 <fs_bsid>-zbd1p      TO w_faede-sk1dt,
* Cash Discount Percentage 2
                 <fs_bsid>-zbd2p      TO w_faede-sk2dt,
* Gross Value in Document Currency
                 <fs_bsid>-wrbtr      TO w_final-netwr,
* Gross Value in Local Currency
                 <fs_bsid>-dmbtr      TO w_final-lnetwr.

* Checking whether credit/debit is indicator is "H" or not
          IF <fs_bsid>-shkzg EQ 'H'.
* Gross Value in Document Currency =
*               Gross Value in Document Currency * -1
            w_final-lnetwr = w_final-lnetwr * -1.

* Gross Value in Local Currency =
*               Gross Value in Local Currency * -1
            w_final-netwr = w_final-netwr * -1.
          ENDIF.

* Clearing Work Area
          CLEAR : w_pay.
* Reading Payment Entry related to current document
          READ TABLE i_pay INTO w_pay
                           WITH KEY bukrs = <fs_bsid>-bukrs
                                    rebzg = <fs_bsid>-belnr
                                    rebzj = <fs_bsid>-gjahr
                                    rebzz = <fs_bsid>-buzei.
* Checking whether read statement is successful or not
          IF sy-subrc IS INITIAL.
* Gross Value in Local Currency =
*           Gross Value in Local Curr. - Payment amount in Local Curr.
            w_final-lnetwr = w_final-lnetwr - w_pay-dmbtr.

* Gross Value in Document Currency =
*           Gross Value in Doc. Curr. - Payment amount in Doc. Curr.
            w_final-netwr = w_final-netwr - w_pay-wrbtr.
          ENDIF.

* Checking whether entry is already read or not
          IF <fs_bsid>-read IS NOT INITIAL.
* Clearing Amount and Exchange Rate Fields
            CLEAR : w_final-netwr,
                    w_final-lnetwr,
                    w_final-kurrf.
          ELSE.
* Marking entry as read
            <fs_bsid>-read = 'X'.
          ENDIF.

* Account Type
          w_faede-koart = 'D'.

* Calculating Due Date
          CALL FUNCTION 'DETERMINE_DUE_DATE'
            EXPORTING
              i_faede                    = w_faede
*             I_GL_FAEDE                 =
            IMPORTING
              e_faede                    = w_faede
            EXCEPTIONS
              account_type_not_supported = 1
              OTHERS                     = 2.
          IF sy-subrc <> 0.
* Implement suitable error handling here
          ENDIF.

* Due Date
          MOVE : w_faede-netdt     TO w_final-zfbdt.

* Clearing Work Area
          CLEAR : w_kna1.
* Reading Customer Master Data related to current customer
          READ TABLE i_kna1 INTO w_kna1
                            WITH KEY kunnr = <fs_bsid>-kunnr
                                     BINARY SEARCH.
* Checking whether read statement is successful or not
          IF sy-subrc IS INITIAL.
* Buyer Name
            MOVE : w_kna1-name1      TO w_final-name1.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.

* Clearing Work Area
    CLEAR : w_vbkd.
* Reading Business Data related to current sales document
    READ TABLE i_vbkd INTO w_vbkd
                      WITH KEY vbeln = w_vbrp-aubel
                               BINARY SEARCH.
* Checking whether read statement is successful or not
    IF sy-subrc IS INITIAL.
* Customer PO Number
      MOVE : w_vbkd-bstkd      TO w_final-bstkd,
* Customer PO Date
             w_vbkd-bstdk      TO w_final-bstdk.
    ENDIF.

* Checking whether due date is before system date
    IF w_final-zfbdt LT sy-datum.
* Overdue Days
      w_final-odays = sy-datum - w_final-zfbdt.
    ENDIF.

* Clearing Work Area
    CLEAR : wa_final.

* Billing Type
    wa_final-fkart = w_final-fkart.

* Gross Amount in Local Currency
    wa_final-lnetwr = w_final-lnetwr.

* Collecting Data
    COLLECT wa_final INTO it_final.

* Appending Work Area to Internal Table
    APPEND w_final TO i_final.

* Clearing Work Area
    CLEAR : w_vbrp,
            w_final.
  ENDLOOP.
ENDFORM.                    "PROCESS_DATA

*&---------------------------------------------------------------------*
*&      Form  BUILD_FIELDCATLOG
*&---------------------------------------------------------------------*
*      Creating Field Catalog
*----------------------------------------------------------------------*
FORM build_fieldcatlog .
* Clearing Work Area
  CLEAR: wa_fieldcat.
* Clearing Internal Table data
  REFRESH: i_fieldcat[].
* Sales Type (Local / Export)
  PERFORM catalog_build USING 'I_FINAL'
                              'STYPE'
                              'Sales Type'
                              '10'
                              '' ''.
* Commercial Invoice Number
  PERFORM catalog_build USING 'I_FINAL'
                              'VBELN'
                              'Comm. Inv. No.'
                              '10'
                              '' ''.
* Commercial Invoice Document Type
  PERFORM catalog_build USING 'I_FINAL'
                              'FKART'
                              'Comm. Inv. Type'
                              '6'
                              '' ''.
* Commercial Invoice Date:
  PERFORM catalog_build USING 'I_FINAL'
                              'FKDAT'
                              'Comm. Inv. Dt.'
                              '10'
                              '' ''.
* Accounting Document Number
  PERFORM catalog_build USING 'I_FINAL'
                              'BELNR'
                              'Acc. Doc.'
                              '10'
                              '' ''.
* Excise Invoice Number
  PERFORM catalog_build USING 'I_FINAL'
                              'EXNUM'
                              'Exc. Inv. No.'
                              '10'
                              '' ''.
* Excise Invoice Date:
  PERFORM catalog_build USING 'I_FINAL'
                              'EXDAT'
                              'Exc. Inv. Dt.'
                              '10'
                              '' ''.
* Buyer
  PERFORM catalog_build USING 'I_FINAL'
                              'KUNNR'
                              'Buyer'
                              '10'
                              '' ''.
* Buyer Name:
  PERFORM catalog_build USING 'I_FINAL'
                              'NAME1'
                              'Buyer Name'
                              '40'
                              '' ''.
* Material Name
  PERFORM catalog_build USING 'I_FINAL'
                              'MATNR'
                              'Material'
                              '18'
                              '' ''.
* Material Description
  PERFORM catalog_build USING 'I_FINAL'
                              'ARKTX'
                              'Material Description'
                              '40'
                              '' ''.
* Quantity
  PERFORM catalog_build USING 'I_FINAL'
                              'FKIMG'
                              'Quantity'
                              '20'
                              '' 'VRKME'.
* UOM
  PERFORM catalog_build USING 'I_FINAL'
                              'VRKME'
                              'UOM'
                              '5'
                              '' ''.
* Gross Value in DC
  PERFORM catalog_build USING 'I_FINAL'
                              'NETWR'
                              'Gross Value in DC'
                              '20'
                              'WAERK' ''.
* Currency
  PERFORM catalog_build USING 'I_FINAL'
                              'WAERK'
                              'Currency'
                              '8'
                              '' ''.
* Exchange Rate
  PERFORM catalog_build USING 'I_FINAL'
                              'KURRF'
                              'Exchange Rate'
                              '20'
                              '' ''.
* Gross Value in LC
  PERFORM catalog_build USING 'I_FINAL'
                              'LNETWR'
                              'Gross Value in LC'
                              '20'
                              'WAERS' ''.
* Local Currency
  PERFORM catalog_build USING 'I_FINAL'
                              'WAERS'
                              'Loc. Curr.'
                              '8'
                              '' ''.
* Customer PO no.
  PERFORM catalog_build USING 'I_FINAL'
                              'BSTKD'
                              'Customer PO no.'
                              '20'
                              '' ''.
* Customer PO Date
  PERFORM catalog_build USING 'I_FINAL'
                              'BSTDK'
                              'Customer PO Date'
                              '10'
                              '' ''.
* Payment Terms
  PERFORM catalog_build USING 'I_FINAL'
                              'ZTERM'
                              'Payment Terms'
                              '10'
                              '' ''.
* Payment Terms Description
  PERFORM catalog_build USING 'I_FINAL'
                              'TEXT1'
                              'Payment Terms Desc.'
                              '50'
                              '' ''.
* Due Date
  PERFORM catalog_build USING 'I_FINAL'
                              'ZFBDT'
                              'Due Date'
                              '10'
                              '' ''.
* No. of days Overdue
  PERFORM catalog_build USING 'I_FINAL'
                              'ODAYS'
                              'Overdue Days'
                              '5'
                              '' ''.
ENDFORM.                    " BUILD_FIELDCATLOG

*&---------------------------------------------------------------------*
*&      Form  CATALOG_BUILD
*&---------------------------------------------------------------------*
*       Filling field Catalog
*----------------------------------------------------------------------*
FORM catalog_build  USING    u_tabname
                             u_fieldname
                             u_text
                             u_outlen
                             u_curr
                             u_quan.
* Output Length
  wa_fieldcat-outputlen  = u_outlen.
* Table Name
  wa_fieldcat-tabname    = u_tabname.
* Field Name
  wa_fieldcat-fieldname  = u_fieldname.
* Column Heading
  wa_fieldcat-seltext_m  = u_text.
* Currency Field Name
  wa_fieldcat-cfieldname = u_curr.
* Quantity Field Name
  wa_fieldcat-qfieldname = u_quan.
* Checking whether field name is "NAME1" or "ARKTX"
  IF u_fieldname = 'NAME1' OR
     u_fieldname = 'ARKTX'.
* Lowercase
    wa_fieldcat-lowercase = 'X'.
  ENDIF.

* Checking whether field name is "VBELN" or "MATNR" or "KUNNR"
  IF u_fieldname EQ 'VBELN' OR
     u_fieldname EQ 'MATNR' OR
     u_fieldname EQ 'KUNNR'.
* For Removing Leading Zeros
    wa_fieldcat-no_zero = 'X'.
  ENDIF.
* Building Field Catalog Internal Table
  APPEND wa_fieldcat TO i_fieldcat.
* Clearing Work Area
  CLEAR wa_fieldcat.
ENDFORM.                    " CATALOG_BUILD

*&---------------------------------------------------------------------*
*&      Form  DISPLAY_ALV_REPORT
*&---------------------------------------------------------------------*
*       Display Output
*----------------------------------------------------------------------*
FORM display_alv_report .
  DATA: lwa_layout TYPE slis_layout_alv.

  lwa_layout-colwidth_optimize = 'X'.

  v_repid = sy-repid.

  IF ch_mail IS NOT INITIAL.
    PERFORM send_mail.
  ELSE.
    CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
      EXPORTING
        is_layout               = lwa_layout
        i_callback_program      = v_repid
        i_callback_user_command = 'USER_COMMAND'
        it_fieldcat             = i_fieldcat[]
        i_save                  = 'A'
        it_events               = v_events
      TABLES
        t_outtab                = i_final.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.
  ENDIF.
ENDFORM.                    " DISPLAY_ALV_REPORT

*&---------------------------------------------------------------------*
*&      Form  EVENT_CALL
*&---------------------------------------------------------------------*
*      For any events like Top of Page
*----------------------------------------------------------------------*
FORM event_call .
  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
    EXPORTING
      i_list_type = 0
    IMPORTING
      et_events   = v_events.
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.
ENDFORM.                    " EVENT_CALL

*&---------------------------------------------------------------------*
*&      Form  POPULATE_EVENT
*&---------------------------------------------------------------------*
*       Populating screen events like Top-Of-Page
*----------------------------------------------------------------------*
FORM populate_event .
  READ TABLE v_events INTO wa_event WITH KEY name = 'TOP_OF_PAGE'.
  IF sy-subrc EQ 0.
    wa_event-form = 'TOP_OF_PAGE'.
    MODIFY v_events FROM         wa_event
                    TRANSPORTING form
                    WHERE        name = wa_event-form.
  ENDIF.

  READ TABLE v_events INTO wa_event WITH KEY name = 'USER_COMMAND'.
  IF sy-subrc EQ 0.
    wa_event-form = 'USER_COMMAND'.
    MODIFY v_events FROM         wa_event
                    TRANSPORTING form
                    WHERE        name = wa_event-name.
  ENDIF.
ENDFORM.                    " POPULATE_EVENT

*&--------------------------------------------------------------------*
*&      Form  USER_COMMAND
*&--------------------------------------------------------------------*
*      user command
*---------------------------------------------------------------------*
FORM user_command USING r_ucomm     LIKE sy-ucomm
                        rs_selfield TYPE slis_selfield.
* Check Field Name
  CASE rs_selfield-fieldname.
* Billing Document
    WHEN 'VBELN'.
* Clearing Work Area
      CLEAR : w_final.
* Reading the index of the selected field
      READ TABLE i_final INTO w_final INDEX rs_selfield-tabindex.
* Checking whether read statement is successful or not
      IF sy-subrc = 0.
* Setting Billing Document Number to Parameter ID "VF"
        SET PARAMETER ID 'VF' FIELD w_final-vbeln.
* Calling transaction VF03
        CALL TRANSACTION 'VF03' AND SKIP FIRST SCREEN.
      ENDIF.
* Accounting Document
    WHEN 'BELNR'.
* Clearing Work Area
      CLEAR : w_final.
* Reading the index of the selected field
      READ TABLE i_final INTO w_final INDEX rs_selfield-tabindex.
* Checking whether read statement is successful or not
      IF sy-subrc = 0.
* Setting Accouting Document Number to Parameter ID "BLN"
        SET PARAMETER ID 'BLN' FIELD w_final-belnr.
* Setting Company Code to Parameter ID "BUK"
        SET PARAMETER ID 'BUK' FIELD w_final-bukrs.
* Setting Fiscal Year to Parameter ID "GJR"
        SET PARAMETER ID 'GJR' FIELD w_final-gjahr.
* Calling transaction FB03
        CALL TRANSACTION 'FB03' AND SKIP FIRST SCREEN.
      ENDIF.
  ENDCASE.
ENDFORM.                               "USER_COMMAND

*&--------------------------------------------------------------------*
*&      Form  top_of_page
*&--------------------------------------------------------------------*
*       To display the top of page
*---------------------------------------------------------------------*
FORM top_of_page.
  DATA: lt_list_top_of_page TYPE slis_t_listheader,
        lwa_head            TYPE slis_listheader.

  lwa_head-info = text-h01.
  lwa_head-typ = 'H'.
  APPEND lwa_head TO lt_list_top_of_page.

  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = lt_list_top_of_page.

ENDFORM.                               "top_of_page

*&---------------------------------------------------------------------*
*&      Form  BUILD_BILLING_TYPE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM build_billing_type .
  CLEAR : s_fkart[],
          s_fkart.
* Sign
  s_fkart-sign = 'I'.
* Option
  s_fkart-option = 'EQ'.
* Lower Limit
  s_fkart-low    = 'ZF22'.
* Appending Range
  APPEND s_fkart.
* Clearing Lower Limit
  CLEAR s_fkart-low.
* Lower Limit
  s_fkart-low    = 'ZF23'.
* Appending Range
  APPEND s_fkart.
* Clearing Lower Limit
  CLEAR s_fkart-low.
* Lower Limit
  s_fkart-low    = 'ZF10'.
* Appending Range
  APPEND s_fkart.
* Clearing Lower Limit
  CLEAR s_fkart-low.
* Lower Limit
  s_fkart-low    = 'ZF50'.
* Appending Range
  APPEND s_fkart.
* Clearing Lower Limit
  CLEAR s_fkart-low.
* Lower Limit
  s_fkart-low    = 'ZL2E'.
* Appending Range
  APPEND s_fkart.
* Clearing Lower Limit
  CLEAR s_fkart-low.
* Lower Limit
  s_fkart-low    = 'ZL2D'.
* Appending Range
  APPEND s_fkart.
* Clearing Lower Limit
  CLEAR s_fkart-low.
* Lower Limit
  s_fkart-low    = 'ZG2E'.
* Appending Range
  APPEND s_fkart.
* Clearing Lower Limit
  CLEAR s_fkart-low.
* Lower Limit
  s_fkart-low    = 'ZG2D'.
* Appending Range
  APPEND s_fkart.
* Clearing Lower Limit
  CLEAR s_fkart-low.
* Lower Limit
  s_fkart-low    = 'ZF55'.
* Appending Range
  APPEND s_fkart.
* Clearing Lower Limit
  CLEAR s_fkart-low.
* Lower Limit
  s_fkart-low    = 'ZF21'.
* Appending Range
  APPEND s_fkart.
* Clearing Lower Limit
  CLEAR s_fkart-low.
* Lower Limit
  s_fkart-low    = 'ZF15'.
* Appending Range
  APPEND s_fkart.
* Clearing Range
  CLEAR s_fkart.
ENDFORM.                    " BUILD_BILLING_TYPE
*&---------------------------------------------------------------------*
*&      Form  SEND_MAIL
*&---------------------------------------------------------------------*
* For Sending Mail
*----------------------------------------------------------------------*
FORM send_mail .
  TYPES:
    t_document_data  TYPE  sodocchgi1,
    t_packing_list   TYPE  sopcklsti1,
    t_attachment     TYPE  solisti1,
    t_body_msg       TYPE  solisti1,
    t_receivers      TYPE  somlreci1,
    t_pdf            TYPE  tline.
  "Workareas
  DATA :
      w_document_data  TYPE  t_document_data,
      w_packing_list   TYPE  t_packing_list,
      w_attachment     TYPE  t_attachment,
      w_body_msg       TYPE  t_body_msg,
      w_receivers      TYPE  t_receivers,
      w_pdf            TYPE  t_pdf.
  "Internal Tables
  DATA :
      i_document_data  TYPE STANDARD TABLE OF t_document_data,
      i_packing_list   TYPE STANDARD TABLE OF t_packing_list,
      i_attachment     TYPE STANDARD TABLE OF t_attachment,
      i_body_msg       TYPE STANDARD TABLE OF t_body_msg,
      i_receivers      TYPE STANDARD TABLE OF t_receivers,
      i_pdf            TYPE STANDARD TABLE OF t_pdf.

  DATA :
    g_sent_to_all   TYPE sonv-flag,
    g_tab_lines     TYPE i,
    v_buff          TYPE string.
  DATA:gt_pdf TYPE TABLE OF tline WITH HEADER LINE,
       bin LIKE solisti1 OCCURS 0 WITH HEADER LINE,
       pack LIKE sopcklsti1 OCCURS 0 WITH HEADER LINE.
  DATA: v_binlines TYPE i.
  DATA: tab_lines  LIKE sy-tabix.

  DATA : i_dli TYPE TABLE OF sodlienti1,
         w_dli TYPE sodlienti1.

  DATA : i_tvfkt TYPE TABLE OF tvfkt,
         w_tvfkt TYPE tvfkt.

  DATA: it_attach TYPE STANDARD TABLE OF solisti1 INITIAL SIZE 0
                                         WITH HEADER LINE.

  CONSTANTS: con_tab  TYPE  c
                      VALUE cl_abap_char_utilities=>horizontal_tab,
             con_cret TYPE  c
                      VALUE cl_abap_char_utilities=>cr_lf.

  DATA : gv_fkdat(10)     TYPE c,
         gv_exdat(10)     TYPE c,
         gv_fkimg(20)     TYPE c,
         gv_netwr(20)     TYPE c,
         gv_kurrf(20)     TYPE c,
         gv_lnetwr(20)    TYPE c,
         gv_bstdk(10)     TYPE c,
         gv_zfbdt(10)     TYPE c,
         gv_odays(10)     TYPE c.

* Checking for presence of entries in it_final
  IF NOT it_final[] IS INITIAL.
* Fetching Billing Types Descriptions
    SELECT *
      FROM tvfkt
      INTO TABLE i_tvfkt
       FOR ALL ENTRIES IN it_final
     WHERE spras EQ sy-langu
      AND  fkart EQ it_final-fkart.
  ENDIF.

  CONCATENATE 'Sales Type'
              'Comm. Inv. No.'
              'Comm. Inv. Type'
              'Comm. Inv. Dt.'
              'Exc. Inv. No.'
              'Exc. Inv. Dt.'
              'Buyer'
              'Buyer Name'
*              'Material'
              'Material Desc.'
              'Quantity'
              'UOM'
              'Value in DC'
              'Curr.'
              'Exch. Rate'
              'Value in LC'
              'Cust. PO no.'
              'Cust. PO Dt.'
*              'Pay. Terms'
              'Pay. Terms Desc.'
              'Due Date'
              'Overdue Days'
         INTO bin
    SEPARATED BY con_tab.

  CONCATENATE con_cret bin INTO bin.
  APPEND bin.

  LOOP AT i_final INTO w_final.
    CLEAR : gv_fkdat,
            gv_exdat,
            gv_fkimg,
            gv_netwr,
            gv_kurrf,
            gv_lnetwr,
            gv_bstdk,
            gv_zfbdt,
            gv_odays.

    IF NOT w_final-fkdat IS INITIAL.
      CONCATENATE w_final-fkdat+6(2)
                  w_final-fkdat+4(2)
                  w_final-fkdat+0(4)
             INTO gv_fkdat
        SEPARATED BY '.'.
    ENDIF.

    IF NOT w_final-exdat IS INITIAL.
      CONCATENATE w_final-exdat+6(2)
                  w_final-exdat+4(2)
                  w_final-exdat+0(4)
             INTO gv_exdat
        SEPARATED BY '.'.
    ENDIF.

    IF NOT w_final-bstdk IS INITIAL.
      CONCATENATE w_final-bstdk+6(2)
                  w_final-bstdk+4(2)
                  w_final-bstdk+0(4)
             INTO gv_bstdk
        SEPARATED BY '.'.
    ENDIF.

    IF NOT w_final-zfbdt IS INITIAL.
      CONCATENATE w_final-zfbdt+6(2)
                  w_final-zfbdt+4(2)
                  w_final-zfbdt+0(4)
             INTO gv_zfbdt
        SEPARATED BY '.'.
    ENDIF.

    WRITE w_final-netwr
       TO gv_netwr NO-GROUPING CURRENCY w_final-waerk.

    WRITE w_final-fkimg
       TO gv_fkimg NO-GROUPING UNIT w_final-vrkme.

    WRITE w_final-netwr
       TO gv_netwr NO-GROUPING CURRENCY w_final-waers.

    gv_odays = w_final-odays.

    gv_lnetwr = w_final-lnetwr.

    gv_kurrf  = w_final-kurrf.

    CONDENSE : gv_fkdat,
               gv_exdat,
               gv_fkimg,
               gv_netwr,
               gv_kurrf,
               gv_lnetwr,
               gv_bstdk,
               gv_zfbdt,
               gv_odays,
               w_final-name1,
               w_final-text1.

    CONCATENATE w_final-stype+0(3)
                w_final-vbeln
                w_final-fkart
                gv_fkdat
                w_final-exnum
                gv_exdat
                w_final-kunnr
                w_final-name1
*                w_final-matnr
                w_final-arktx
                gv_fkimg
                w_final-vrkme
                gv_netwr
                w_final-waerk
                gv_kurrf
                gv_lnetwr
                w_final-bstkd
                gv_bstdk
*                w_final-zterm
                w_final-text1
                gv_zfbdt
                gv_odays
           INTO bin
      SEPARATED BY con_tab.

    CONCATENATE con_cret bin INTO bin.
    APPEND bin.
  ENDLOOP.

  DESCRIBE TABLE bin LINES v_binlines.

  w_body_msg-line = text-009.
  APPEND w_body_msg TO i_body_msg.

  w_body_msg-line = ''.
  APPEND w_body_msg TO i_body_msg.

  w_body_msg-line = text-010.
  APPEND w_body_msg TO i_body_msg.

  w_body_msg-line = ''.
  APPEND w_body_msg TO i_body_msg.

  CONCATENATE text-006
              w_t001-waers
         INTO w_body_msg-line
    SEPARATED BY space.

  APPEND w_body_msg TO i_body_msg.

  w_body_msg-line = ''.
  APPEND w_body_msg TO i_body_msg.

  LOOP AT it_final INTO wa_final.
    CLEAR : w_tvfkt.
    READ TABLE i_tvfkt INTO w_tvfkt
                       WITH KEY fkart = wa_final-fkart.

    CLEAR : gv_netwr.

    WRITE wa_final-lnetwr
       TO gv_netwr NO-GROUPING CURRENCY w_t001-waers.

    CONDENSE : gv_netwr.

    CONCATENATE wa_final-fkart
                w_tvfkt-vtext
                '-'
                gv_netwr
           INTO w_body_msg-line
      SEPARATED BY space.

    APPEND w_body_msg TO i_body_msg.
  ENDLOOP.

  w_body_msg-line = ''.
  APPEND w_body_msg TO i_body_msg.

  w_body_msg-line = text-007.
  APPEND w_body_msg TO i_body_msg.


  DESCRIBE TABLE i_body_msg LINES tab_lines.
  READ TABLE i_body_msg INTO w_body_msg INDEX tab_lines.

  w_document_data-doc_size = ( tab_lines - 1 ) * 255 +
                             strlen( w_body_msg ).

  w_document_data-obj_name = 'CUST_DUE'.
  w_document_data-obj_descr = text-008.
  w_document_data-sensitivty = 'F'.

  CLEAR : pack.

* main text
  CLEAR pack-transf_bin.
  pack-head_start = 1.
  pack-head_num = 0.
  pack-body_start = 1.
  pack-body_num = tab_lines.
  pack-doc_type = 'RAW'.
  APPEND pack.

  CLEAR : pack.

  pack-transf_bin = 'X'.
  pack-head_start = 1.
  pack-head_num = 1.
  pack-body_start = 1.
  pack-body_num   = v_binlines.
  pack-doc_type   = 'XLS'.
  pack-obj_descr  = 'Customer Due List'.
  pack-doc_size   = v_binlines * 255.
  pack-obj_name = 'CUST_DUE'.

  APPEND pack.
  CLEAR pack.

  CLEAR : i_receivers[].

  CALL FUNCTION 'SO_DLI_READ_API1'
    EXPORTING
      dli_name                   = 'CUST_DUE'
      shared_dli                 = 'X'
    TABLES
      dli_entries                = i_dli
    EXCEPTIONS
      dli_not_exist              = 1
      operation_no_authorization = 2
      parameter_error            = 3
      x_error                    = 4
      OTHERS                     = 5.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

  CLEAR : w_dli.
  LOOP AT i_dli INTO w_dli.
    w_receivers-rec_type   = 'U'.  "Internet address
    w_receivers-receiver   = w_dli-full_name.
    w_receivers-com_type   = 'INT'.
    w_receivers-notif_del  = 'X'.
    w_receivers-notif_ndel = 'X'.
    APPEND w_receivers TO i_receivers .
    CLEAR:w_receivers.
    CLEAR : w_dli.
  ENDLOOP.

  CALL FUNCTION 'SO_NEW_DOCUMENT_ATT_SEND_API1'
    EXPORTING
      document_data              = w_document_data
      put_in_outbox              = 'X'
      commit_work                = 'X'
    IMPORTING
      sent_to_all                = g_sent_to_all
    TABLES
      packing_list               = pack
      contents_bin               = bin
      contents_txt               = i_body_msg
      receivers                  = i_receivers
    EXCEPTIONS
      too_many_receivers         = 1
      document_not_sent          = 2
      document_type_not_exist    = 3
      operation_no_authorization = 4
      parameter_error            = 5
      x_error                    = 6
      enqueue_error              = 7.
  IF sy-subrc = 0 .
    MESSAGE 'Mail has been Successfully Sent.' TYPE 'S'.
  ELSE.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
ENDFORM.                    " SEND_MAIL
