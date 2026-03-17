*&---------------------------------------------------------------------*
*& Report  Z_MM_PO_CLOSE
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT z_mm_po_close.

TABLES:ekpo,ekko.

*&---------------------------------------------------------------------*
* Table Type Declaraion
*&---------------------------------------------------------------------*

TYPES : BEGIN OF gt_final,
          sel       TYPE c,           "Selection Box
          ebeln     TYPE ekpo-ebeln,  "Purchase Order No.
          bedat     TYPE ekko-bedat,  "Purchase Order date
          ekgrp     TYPE ekko-ekgrp,  "Purchase Order Group
          po_hist   TYPE merep_outtab_purchdoc-icon_po_hist,
          lifnr     TYPE ekko-lifnr,  "Vendor Code
          name1     TYPE lfa1-name1,  "Vendor Name
          ebelp     TYPE ekpo-ebelp,  "Item no.
          matnr     TYPE ekpo-matnr,  "Material No.
          txz01     TYPE ekpo-txz01,  "Material Description
          matkl     TYPE ekpo-matkl,  "Material Group
          knttp     TYPE ekpo-knttp,  "Account assignment Category
          werks     TYPE eban-werks,  "Plant
          menge     TYPE ekpo-menge,  "Quantity
          meins     TYPE ekpo-meins,  "UOM
          netpr     TYPE ekpo-netpr,  "Net Price
          netwr     TYPE ekpo-netwr,  "Net Value
          waers     TYPE ekko-waers,  "Currency
          frgzu     TYPE ekko-frgzu,  "Release Strategy
          bsart     TYPE ekko-bsart,  "Purchase Order Doc. Type
          wamng     TYPE eket-wamng,  "Still to Deliver
          vbeln     TYPE ekes-vbeln,  "Inbound Delivery
          ibqty     TYPE ekes-menge,  "Inbound Quantity
          eindt     TYPE ekes-eindt,  "Inbound Date
          ernam     TYPE ekko-ernam,  "Created by user id
          erdat     TYPE ekko-aedat,  "Created on
          aedat     TYPE ekpo-aedat,  "Changed On
          afnam     TYPE ekpo-afnam,  "Requested by
          aufnr     TYPE ekkn-aufnr,  "Internal order No.
          kostl     TYPE ekkn-kostl,  "Cost Centre
          wrbtr     TYPE ekbe-wrbtr,  "Advance Amount
        END OF gt_final,

        BEGIN OF gt_lfa1,
          lifnr     TYPE lfa1-lifnr,
          name1     TYPE lfa1-name1,
        END OF gt_lfa1.

*&---------------------------------------------------------------------*
* Internal Table Declaraion
*&---------------------------------------------------------------------*

DATA : i_ekpo  TYPE TABLE OF ekpo,
       i_ekko  TYPE TABLE OF ekko,
       i_eket  TYPE TABLE OF eket,
       i_ekkn  TYPE TABLE OF ekkn,
       i_ekes  TYPE TABLE OF ekes,
       i_ekbe  TYPE TABLE OF ekbe,
       it_ekbe TYPE TABLE OF ekbe,
       i_lfa1  TYPE TABLE OF gt_lfa1,
       i_final TYPE TABLE OF gt_final.

*&---------------------------------------------------------------------*
* Work Area Declaraion
*&---------------------------------------------------------------------*

DATA : w_ekpo  TYPE ekpo,
       w_ekko  TYPE ekko,
       w_eket  TYPE eket,
       w_ekkn  TYPE ekkn,
       w_ekes  TYPE ekes,
       w_ekbe  TYPE ekbe,
       w_pdac  TYPE ztmpdac,
       w_lfa1  TYPE gt_lfa1,
       w_final TYPE gt_final.

*declaration for fieldcatalog
DATA: i_fieldcat  TYPE slis_t_fieldcat_alv,
      wa_fieldcat TYPE slis_fieldcat_alv.

DATA: it_extab TYPE slis_t_extab,
      wa_extab LIKE LINE OF it_extab.

* declaration for events table where user comand or set PF status will
* be defined
DATA: v_events TYPE slis_t_event,
      wa_event TYPE slis_alv_event.

*&---------------------------------------------------------------------*
* Global Working Variable Declaration
*&---------------------------------------------------------------------*
DATA : v_date           TYPE badat.
DATA : v_index          TYPE sy-tabix.
DATA : v_item           TYPE i.
DATA : v_repid          LIKE sy-repid.
DATA : l_info           TYPE string,
       my_icon_graphics TYPE string.

*&---------------------------------------------------------------------*
* Selection Screen Declaration
*&---------------------------------------------------------------------*
* Plant
SELECT-OPTIONS : s_werks FOR ekpo-werks NO-EXTENSION
                                        NO INTERVALS,
* Purchase Order Document Type
                 s_bsart FOR ekko-bsart NO-EXTENSION
                                        NO INTERVALS,
* Purchase Order Number
                 s_ebeln FOR ekpo-ebeln NO-EXTENSION
                                        NO INTERVALS,
* Date
                 s_date  FOR ekpo-aedat NO-EXTENSION
                                        NO INTERVALS
                                        DEFAULT sy-datum
                                        OBLIGATORY.

*----------------------------------------------------------------------*
*  Initialization
*----------------------------------------------------------------------*
INITIALIZATION.
* Moving Report Name
  v_repid = sy-repid.
* For Building Field Catalog
  PERFORM build_fieldcatlog.
* For Event Calling
  PERFORM event_call.
* For Populating Events
  PERFORM populate_event.

*&---------------------------------------------------------------------*
* Start of selection event
*&---------------------------------------------------------------------*
START-OF-SELECTION.
* Finding Six Months Old Date from selection screen date
  CALL FUNCTION 'CCM_GO_BACK_MONTHS'
    EXPORTING
      currdate   = s_date-low
      backmonths = 6
    IMPORTING
      newdate    = v_date.
* Information Text
  l_info = 'history/release documentation'.
* Creating Icon
  CALL FUNCTION 'ICON_CREATE'
    EXPORTING
      name   = icon_graphics
      info   = l_info
    IMPORTING
      result = my_icon_graphics
    EXCEPTIONS
      OTHERS = 0.

* For Fetching Data
  PERFORM get_data.
* Checking for presence of entries in i_eban
  CHECK i_ekpo[] IS NOT INITIAL.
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
FORM get_data .
* Checking whether Purchase Order Number is provided in selection
* screen or not
  IF s_ebeln[] IS INITIAL.
* Fetching Purchase Order Header Details
    SELECT *
      FROM ekko
      INTO TABLE i_ekko
     WHERE aedat LE s_date-low.

* Deleting entries which are not related to selection screen document
* type
    DELETE i_ekko WHERE bsart NOT IN s_bsart.
  ELSE.
    SELECT *
      FROM ekko
      INTO TABLE i_ekko
     WHERE ebeln IN s_ebeln.

* Deleting entries which are not related to selection screen document
* type
    DELETE i_ekko WHERE bsart NOT IN s_bsart.
* Deleting entries from i_ekko which are created after selection
* screen date
    DELETE i_ekko WHERE aedat GT s_date-low.
  ENDIF.
* Deleting entries from i_ekko which are created before v_date
  DELETE i_ekko WHERE aedat LT v_date.

* Checking for presence of entries in i_ekko
  IF NOT i_ekko[] IS INITIAL.
* Fetching Vendor Master Details
    SELECT lifnr
           name1
      FROM lfa1
      INTO TABLE i_lfa1
       FOR ALL ENTRIES IN i_ekko
     WHERE lifnr EQ i_ekko-lifnr.

* Fetching Purchase Order Item Details
    SELECT *
      FROM ekpo
      INTO TABLE i_ekpo
       FOR ALL ENTRIES IN i_ekko
     WHERE ebeln EQ i_ekko-ebeln.
* Deleting entries from i_ekpo which are deleted
    DELETE i_ekpo WHERE loekz IS NOT INITIAL.
* Deleting entries from i_ekpo which are not related to selection
* screen plant
    DELETE i_ekpo WHERE werks NOT IN s_werks.
* Deleting entries from i_ekpo for which GR Completed status is
* already set
    DELETE i_ekpo WHERE elikz IS NOT INITIAL.

* Checking for presence of entries in i_ekpo
    IF NOT i_ekpo[] IS INITIAL.
* Fetching Schedule Line Details of Purchase Order
      SELECT *
        FROM eket
        INTO TABLE i_eket
         FOR ALL ENTRIES IN i_ekpo
       WHERE ebeln EQ i_ekpo-ebeln
        AND  ebelp EQ i_ekpo-ebelp.

* Fetching Account Assignment Details of Purchase Order
      SELECT *
        FROM ekkn
        INTO TABLE i_ekkn
         FOR ALL ENTRIES IN i_ekpo
       WHERE ebeln EQ i_ekpo-ebeln
        AND  ebelp EQ i_ekpo-ebelp.

* Fetching Purchase Order Vendor Confirmation Details
      SELECT *
        FROM ekes
        INTO TABLE i_ekes
         FOR ALL ENTRIES IN i_ekpo
       WHERE ebeln EQ i_ekpo-ebeln
        AND  ebelp EQ i_ekpo-ebelp.

* Deleting Entries from i_ekes which are not related to
* Inbound Delivery
      DELETE i_ekes WHERE estkz NE '2'.

* Fetching Purchase Order History Details
      SELECT *
        FROM ekbe
        INTO TABLE i_ekbe
         FOR ALL ENTRIES IN i_ekpo
       WHERE ebeln EQ i_ekpo-ebeln
        AND  ebelp EQ i_ekpo-ebelp.

* Moving all the entries of i_ekbe to it_ekbe
      it_ekbe[] = i_ekbe[].

* Deleting entries from it_ekbe which are not related to down
* payment request
      DELETE it_ekbe WHERE vgabe NE 'A'.
    ELSE.
* Raising Information Message when there are no entries
      MESSAGE 'No Data Found For Selection' TYPE 'I'.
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
* Sorting i_ekko by Purchase Order Number
  SORT i_ekko BY ebeln.
* Sorting i_lfa1 by Vendor Number
  SORT i_lfa1 BY lifnr.
* Sorting i_ekkn by Purchase Order Number, Line Item and Sequence
* Number
  SORT i_ekkn BY ebeln ebelp zekkn.
* Sorting i_eket by purchase order number, line item and schedule
* line item
  SORT i_eket BY ebeln ebelp etenr.
* Sorting i_ekbe by purchase order number and line item
  SORT i_ekbe BY ebeln ebelp.
* Sorting it_ekbe by purchase order number and line item
  SORT it_ekbe BY ebeln ebelp.
* Sorting i_ekes by purchase order number and line item
  SORT i_ekes BY ebeln ebelp.
* Clearing Work Areas and Internal Table
  CLEAR : w_ekpo,
          w_final,
          i_final[].
* Processing entries of i_ekpo
  LOOP AT i_ekpo INTO w_ekpo.
* Purchase Order Number
    MOVE : w_ekpo-ebeln TO w_final-ebeln,
* Purchase Order Item Number
           w_ekpo-ebelp TO w_final-ebelp,
* Material Code
           w_ekpo-matnr TO w_final-matnr,
* Material Description
           w_ekpo-txz01 TO w_final-txz01,
* Material Group
           w_ekpo-matkl TO w_final-matkl,
* Account Assignment Category
           w_ekpo-knttp TO w_final-knttp,
* Plant
           w_ekpo-werks TO w_final-werks,
* Quantity
           w_ekpo-menge TO w_final-menge,
* Unit of Measure
           w_ekpo-meins TO w_final-meins,
* Net Price
           w_ekpo-netpr TO w_final-netpr,
* Net Value
           w_ekpo-netwr TO w_final-netwr,
* Changed On
           w_ekpo-aedat TO w_final-aedat,
* Requested By
           w_ekpo-afnam TO w_final-afnam.

* Converting Unit of Measure to External Format
    CALL FUNCTION 'CONVERSION_EXIT_CUNIT_OUTPUT'
      EXPORTING
        input          = w_final-meins
        language       = sy-langu
      IMPORTING
        output         = w_final-meins
      EXCEPTIONS
        unit_not_found = 1
        OTHERS         = 2.

* Clearing Work Area
    CLEAR : w_ekko.
* Reading entry from i_ekko related to current PO
    READ TABLE i_ekko INTO w_ekko
                      WITH KEY ebeln = w_ekpo-ebeln
                               BINARY SEARCH.
* Checking whether read statement is successful or not
    IF sy-subrc IS INITIAL.
* PO Date
      MOVE : w_ekko-bedat TO w_final-bedat,
* Purchase Group
             w_ekko-ekgrp TO w_final-ekgrp,
* Vendor
             w_ekko-lifnr TO w_final-lifnr,
* Currency
             w_ekko-waers TO w_final-waers,
* Release Strategy
             w_ekko-frgzu TO w_final-frgzu,
* Document Type
             w_ekko-bsart TO w_final-bsart,
* Created By
             w_ekko-ernam TO w_final-ernam,
* Created On
             w_ekko-aedat TO w_final-erdat.

*    ekbe

* Clearing Work Area
      CLEAR : w_lfa1.
* Reading entry from i_lfa1 related to current Vendor
      READ TABLE i_lfa1 INTO w_lfa1
                        WITH KEY lifnr = w_ekko-lifnr
                                 BINARY SEARCH.
* Checking whether read statement is successful or not
      IF sy-subrc IS INITIAL.
* Vendor Name
        MOVE : w_lfa1-name1 TO w_final-name1.
      ENDIF.
    ENDIF.
*    eket-wamng

* Clearing Work Area
    CLEAR : w_ekbe.
* Reading entry from i_ekbe related to current PO line item
    READ TABLE i_ekbe INTO w_ekbe
                      WITH KEY ebeln = w_ekpo-ebeln
                               ebelp = w_ekpo-ebelp
                               BINARY SEARCH.
* Checking whether read statement is successful or not
    IF sy-subrc IS INITIAL.
* Purchase Order History
      w_final-po_hist = my_icon_graphics.
    ENDIF.

* Clearing Work Area
    CLEAR : w_ekes.
* Reading entry from i_ekes related to current PO line item
    READ TABLE i_ekes INTO w_ekes
                      WITH KEY ebeln = w_ekpo-ebeln
                               ebelp = w_ekpo-ebelp
                               BINARY SEARCH.
* Checking whether read statement is successful or not
    IF sy-subrc IS INITIAL.
* Moving table index to variable v_index
      v_index = sy-tabix.
* Clearing Work Area
      CLEAR : w_ekes,
              v_item.
* Processing Vendor Confirmations of Current PO Line Item
      LOOP AT i_ekes INTO w_ekes FROM v_index.
* Checking whether processing PO or line item is different from
* current PO or line item
        IF w_ekes-ebeln NE w_ekpo-ebeln OR
           w_ekes-ebelp NE w_ekpo-ebelp.
* Breaking the loop process
          EXIT.
        ENDIF.

* Checking whether v_item is initial or not
        IF v_item IS INITIAL.
* Inbound Delivery Number
          MOVE : w_ekes-vbeln     TO w_final-vbeln,
* Inbound Quantity
                 w_ekes-menge     TO w_final-ibqty,
* Inbound Data
                 w_ekes-eindt     TO w_final-eindt.
        ELSE.
* Clearing Inbound Details
          CLEAR : w_final-vbeln,
                  w_final-ibqty,
                  w_final-eindt.
* For Multiple Inbound Delivery Case
          w_final-vbeln = 'Yes'.
* Breaking the loop process
          EXIT.
        ENDIF.

* Incremeting v_item by 1
        v_item = v_item + 1.
      ENDLOOP.
    ENDIF.

* Clearing Work Area
    CLEAR : w_eket.
* Reading entry from i_eket related to current PO line item
    READ TABLE i_eket INTO w_eket
                      WITH KEY ebeln = w_ekpo-ebeln
                               ebelp = w_ekpo-ebelp
                               BINARY SEARCH.
* Checking whether read statement is successful or not
    IF sy-subrc IS INITIAL.
* Moving table index to variable v_index
      v_index = sy-tabix.
* Clearing Work Area
      CLEAR : w_eket.
* Processing Schedule lines of Current PO Line Item
      LOOP AT i_eket INTO w_eket FROM v_index.
* Checking whether processing PO or line item is different from
* current PO or line item
        IF w_eket-ebeln NE w_ekpo-ebeln OR
           w_eket-ebelp NE w_ekpo-ebelp.
* Breaking the loop process
          EXIT.
        ENDIF.

* Still to Deliver
        w_final-wamng = w_final-wamng +
                        w_eket-menge  -
                        w_eket-wemng  -
                        w_eket-wamng.
      ENDLOOP.
    ENDIF.

* Clearing Work Area
    CLEAR : w_ekbe.
* Reading entry from it_ekbe related to current PO line item
    READ TABLE it_ekbe INTO w_ekbe
                       WITH KEY ebeln = w_ekpo-ebeln
                                ebelp = w_ekpo-ebelp
                                BINARY SEARCH.
* Checking whether read statement is successful or not
    IF sy-subrc IS INITIAL.
* Moving table index to variable v_index
      v_index = sy-tabix.
* Clearing Work Area
      CLEAR : w_ekbe.
* Processing PO History of Current PO Line Item
      LOOP AT it_ekbe INTO w_ekbe FROM v_index.
* Checking whether processing PO or line item is different from
* current PO or line item
        IF w_ekbe-ebeln NE w_ekpo-ebeln OR
           w_ekbe-ebelp NE w_ekpo-ebelp.
* Breaking the loop process
          EXIT.
        ENDIF.

* Advance Amount
        w_final-wrbtr = w_final-wrbtr +
                        w_ekbe-wrbtr.
      ENDLOOP.
    ENDIF.

* Clearing Work Area
    CLEAR : w_ekkn.
* Reading entry from i_ekkn related to current PO line item
    READ TABLE i_ekkn INTO w_ekkn
                      WITH KEY ebeln = w_ekpo-ebeln
                               ebelp = w_ekpo-ebelp
                               BINARY SEARCH.
* Checking whether read statement is successful or not
    IF sy-subrc IS INITIAL.
* Internal Order Number
      MOVE : w_ekkn-aufnr TO w_final-aufnr,
* Cost Centre
             w_ekkn-kostl TO w_final-kostl.
    ENDIF.

* Appending Work Area to Internal Table
    APPEND w_final TO i_final.

* Clearing Work Areas
    CLEAR : w_ekpo,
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
* Entry Selection Field
  PERFORM catalog_build USING 'I_FINAL'
                              'SEL'
                              'Select'
                              '1'
                              '' ''.
* Purchase Order Number
  PERFORM catalog_build USING 'I_FINAL'
                              'EBELN'
                              'PO No.'
                              '10'
                              '' ''.
* Purchase Order Date
  PERFORM catalog_build USING 'I_FINAL'
                              'BEDAT'
                              'PO date'
                              '10'
                              '' ''.
* Purchase Group
  PERFORM catalog_build USING 'I_FINAL'
                              'EKGRP'
                              'Pur. Grp.'
                              '5'
                              '' ''.
* Purchase Order History
  PERFORM catalog_build USING 'I_FINAL'
                              'PO_HIST'
                              'POH'
                              '4'
                              '' ''.
* Vendor Code
  PERFORM catalog_build USING 'I_FINAL'
                              'LIFNR'
                              'Vendor Code'
                              '10'
                              '' ''.
* Vendor Name
  PERFORM catalog_build USING 'I_FINAL'
                              'NAME1'
                              'Vendor Name'
                              '40'
                              '' ''.
* Item Number
  PERFORM catalog_build USING 'I_FINAL'
                              'EBELP'
                              'Item No.'
                              '6'
                              '' ''.
* Material Number
  PERFORM catalog_build USING 'I_FINAL'
                              'MATNR'
                              'Material No.'
                              '18'
                              '' ''.
* Material Description
  PERFORM catalog_build USING 'I_FINAL'
                              'TXZ01'
                              'Material Description'
                              '40'
                              '' ''.
* Material Group
  PERFORM catalog_build USING 'I_FINAL'
                              'MATKL'
                              'Mat. Grp.'
                              '6'
                              '' ''.
* Account Assignment Category
  PERFORM catalog_build USING 'I_FINAL'
                              'KNTTP'
                              'Acc. ass. Cat.'
                              '3'
                              '' ''.
* Plant
  PERFORM catalog_build USING 'I_FINAL'
                              'WERKS'
                              'Plant'
                              '5'
                              '' ''.
* Quantity
  PERFORM catalog_build USING 'I_FINAL'
                              'MENGE'
                              'Quantity'
                              '20'
                              '' 'MEINS'.
* UOM
  PERFORM catalog_build USING 'I_FINAL'
                              'MEINS'
                              'UOM'
                              '5'
                              '' ''.
* Net Price
  PERFORM catalog_build USING 'I_FINAL'
                              'NETPR'
                              'Net Price'
                              '20'
                              'WAERS' ''.
* Net Value
  PERFORM catalog_build USING 'I_FINAL'
                              'NETWR'
                              'Net Value'
                              '20'
                              'WAERS' ''.
* Currency
  PERFORM catalog_build USING 'I_FINAL'
                              'WAERS'
                              'Currency'
                              '5'
                              '' ''.
* Release Strategy
  PERFORM catalog_build USING 'I_FINAL'
                              'FRGZU'
                              'Rel. Strategy'
                              '10'
                              '' ''.
* Doc. Type
  PERFORM catalog_build USING 'I_FINAL'
                              'BSART'
                              'Doc. Type'
                              '5'
                              '' ''.
* Still to Deliver
  PERFORM catalog_build USING 'I_FINAL'
                              'WAMNG'
                              'Still to Deliver'
                              '20'
                              '' 'MEINS'.
* Inbound Delivery Number
  PERFORM catalog_build USING 'I_FINAL'
                              'VBELN'
                              'Inbound No.'
                              '10'
                              '' ''.
* Inbound Quantity
  PERFORM catalog_build USING 'I_FINAL'
                              'IBQTY'
                              'Inbound Qty.'
                              '20'
                              '' 'MEINS'.
* Inbound Date
  PERFORM catalog_build USING 'I_FINAL'
                              'EINDT'
                              'Inbound Dt.'
                              '10'
                              '' ''.
* Created by
  PERFORM catalog_build USING 'I_FINAL'
                              'ERNAM'
                              'Created by'
                              '20'
                              '' ''.
* Created On
  PERFORM catalog_build USING 'I_FINAL'
                              'ERDAT'
                              'Created on'
                              '10'
                              '' ''.
* Changed On
  PERFORM catalog_build USING 'I_FINAL'
                              'AEDAT'
                              'Changed On'
                              '10'
                              '' ''.
* Requested By
  PERFORM catalog_build USING 'I_FINAL'
                              'AFNAM'
                              'Requested by'
                              '20'
                              '' ''.
* Internal Order Number
  PERFORM catalog_build USING 'I_FINAL'
                              'AUFNR'
                              'Internal order No.'
                              '10'
                              '' ''.
* Cost Centre
  PERFORM catalog_build USING 'I_FINAL'
                              'KOSTL'
                              'Cost Centre'
                              '10'
                              '' ''.
* Advance Amount
  PERFORM catalog_build USING 'I_FINAL'
                              'WRBTR'
                              'Advance Amount'
                              '20'
                              'WAERS' ''.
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
* Checking whether field name is "SEL" or not
  IF u_fieldname = 'SEL'.
* Field is checkbox
    wa_fieldcat-checkbox = 'X'.
* Field is editable
    wa_fieldcat-edit = 'X'.
  ELSEIF u_fieldname = 'NAME1' OR
         u_fieldname = 'TXZ01' OR
         u_fieldname = 'AFNAM'.
* Lowercase
    wa_fieldcat-lowercase = 'X'.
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

  CLEAR : it_extab[].

  CLEAR : wa_extab.
  wa_extab-fcode = '&VGRID'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&VCRYSTAL'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&VLOTUS'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '%ML'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&LIS'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&LFO'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&NFO'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&CRB'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&CRE'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&CRR'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&CRL'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&OL1'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&OL2'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&OL3'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&OL4'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&OL5'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&XML'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&COUNT'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&FG_SUBTOT'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&SUM'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&AUF'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&ILD'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&CDF'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = 'P--'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = 'P-'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = 'P++'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = 'P+'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '%SC+'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&XINT'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&EB1'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&EB3'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&EB9'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&EBA'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&EBB'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&EBC'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&EBD'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&EBN'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&CRTEMPL'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&CRDESIG'.
  APPEND wa_extab TO it_extab.
  CLEAR : wa_extab.
  wa_extab-fcode = '&CRBATCH'.
  APPEND wa_extab TO it_extab.

  lwa_layout-box_fieldname = 'SEL'.

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      is_layout               = lwa_layout
      i_callback_program      = v_repid
      i_callback_user_command = 'USER_COMMAND'
      it_fieldcat             = i_fieldcat[]
      it_excluding            = it_extab
      i_save                  = 'A'
      it_events               = v_events
    TABLES
      t_outtab                = i_final.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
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
  DATA: ref_grid   TYPE REF TO cl_gui_alv_grid.
  DATA: lwa_layout TYPE slis_layout_alv,
        lv_valid   TYPE        c.

  DATA:lr_factory TYPE REF TO if_mmpur_history_factory,
       lr_handle  TYPE REF TO if_mmpur_history.

  DATA : it_final  TYPE TABLE OF gt_final.

  IF r_ucomm EQ '&DATA_SAVE'.
    lwa_layout-colwidth_optimize = 'X'.

    IF ref_grid IS INITIAL.
      CALL FUNCTION 'GET_GLOBALS_FROM_SLVC_FULLSCR'
        IMPORTING
          e_grid = ref_grid.
    ENDIF.

    IF NOT ref_grid IS INITIAL.
      CALL METHOD ref_grid->check_changed_data
        IMPORTING
          e_valid = lv_valid.
    ENDIF.

    rs_selfield-refresh = 'X'.
    CALL METHOD ref_grid->refresh_table_display.

    CASE r_ucomm.
      WHEN '&DATA_SAVE'.
        it_final[] = i_final[].

        DELETE it_final WHERE sel IS INITIAL.
*commented on 10.4.2017
*        LOOP AT it_final INTO w_final .
*          UPDATE ekpo SET   elikz = 'X'
*                            lewed = sy-datum
*                      WHERE ebeln = w_final-ebeln
*                       AND  ebelp = w_final-ebelp.

          DATA: xreturn  like BAPIRET2      occurs 0 with header line,
                xpoitem  like BAPIMEPOITEM  occurs 0 with header line,
                xpoitemx like BAPIMEPOITEMX occurs 0 with header line.

          LOOP AT it_final INTO w_final .
                xpoitem-po_item = w_final-ebelp.  " set position here
                xpoitem-no_more_gr = 'X'.
              append xpoitem.
                xpoitemx-po_item = w_final-ebelp. " set position here
                xpoitemx-no_more_gr = 'X'.
                append xpoitemx.

        CALL FUNCTION 'BAPI_PO_CHANGE'
           EXPORTING
              purchaseorder    = w_final-ebeln "set ebeln here
              TABLES
              return           = xreturn
              poitem           = xpoitem
              poitemx          = xpoitemx.
        if sy-subrc = 0.
          CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
       EXPORTING WAIT = 'X'.
          endif.
*ENDLOOP.
***************************

          IF sy-subrc EQ 0.
            CLEAR : w_pdac.
            w_pdac-ebeln = w_final-ebeln.
            w_pdac-ebelp = w_final-ebelp.
            w_pdac-tcode = sy-tcode.
            w_pdac-usnam = sy-uname.
            w_pdac-erdat = sy-datum.
            w_pdac-uzeit = sy-uzeit.
            INSERT ztmpdac FROM w_pdac.
*            WRITE :/ 'Purchase Order ' , w_final-ebeln,
*             'And Item No' , w_final-ebelp , 'is Successfully Closed' .
          ELSE.
            w_final-sel = ''.
            MODIFY i_final FROM         w_final
                           TRANSPORTING sel
                                  WHERE ebeln = w_final-ebeln
                                   AND  ebelp = w_final-ebeln.
          ENDIF.

        ENDLOOP.

        DELETE i_final WHERE sel IS NOT INITIAL.
    ENDCASE.
    CLEAR : r_ucomm.
  ELSE.
* Check Field Name
    CASE rs_selfield-fieldname.
* Purchase Order Field
      WHEN 'EBELN'.
* Clearing Work Area
        CLEAR : w_final.
* Reading the index of the selected field
        READ TABLE i_final INTO w_final INDEX rs_selfield-tabindex.
* Checking whether read statement is successful or not
        IF sy-subrc = 0.
* Setting Purchase Order Number to Parameter ID "BES"
          SET PARAMETER ID 'BES' FIELD w_final-ebeln.
* Calling transaction ME23N
          CALL TRANSACTION 'ME23N' AND SKIP FIRST SCREEN.
        ENDIF.
* Purchase Order History Field
      WHEN 'PO_HIST'.
* Clearing Work Area
        CLEAR : w_final.
* Reading the index of the selected field
        READ TABLE i_final INTO w_final INDEX rs_selfield-tabindex.
* Checking whether read statement is successful or not
        IF sy-subrc = 0 AND w_final-po_hist IS NOT INITIAL.
          CALL FUNCTION 'MMHIPO_GET_FACTORY'
            IMPORTING
              eo_factory = lr_factory.

          TRY.
              lr_handle =
              lr_factory->get_document_handle( iv_document = w_final-ebeln
                                               iv_doc_item = w_final-ebelp ).
              lr_handle->call_gui( cl_mmpur_constants=>yes ).
              lr_factory->close( w_final-ebeln ).
            CATCH cx_mmpur_not_found.
              RETURN.
            CATCH cx_mmpur_not_relevant.
              RETURN.
          ENDTRY.
        ENDIF.
    ENDCASE.
  ENDIF.
ENDFORM.                               "USER_COMMAND

*&---------------------------------------------------------------------*
*&      Form  caller_exit
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM caller_exit USING is_data TYPE slis_data_caller_exit.
* Switch to OO_ALV:
  DATA: lr_alv TYPE REF TO cl_gui_alv_grid.
  CALL FUNCTION 'GET_GLOBALS_FROM_SLVC_FULLSCR'
    IMPORTING
      e_grid = lr_alv.
* Register ENTER as edit event:
  CALL METHOD lr_alv->register_edit_event
    EXPORTING
      i_event_id = cl_gui_alv_grid=>mc_evt_enter.


  CALL METHOD lr_alv->register_edit_event
    EXPORTING
      i_event_id = cl_gui_alv_grid=>mc_evt_modified.
ENDFORM.                    "caller_exit

*&--------------------------------------------------------------------*
*&      Form  top_of_page
*&--------------------------------------------------------------------*
*       To display the top of page
*---------------------------------------------------------------------*
FORM top_of_page.
  DATA: lt_list_top_of_page TYPE slis_t_listheader,
        lwa_head            TYPE slis_listheader.

  DATA:  rf_grid TYPE REF TO cl_gui_alv_grid.

  IF rf_grid IS INITIAL.
    CALL FUNCTION 'GET_GLOBALS_FROM_SLVC_FULLSCR'
      IMPORTING
        e_grid = rf_grid.
  ENDIF.

  CALL METHOD rf_grid->refresh_table_display.

  lwa_head-info = text-h01.
  lwa_head-typ = 'H'.
  APPEND lwa_head TO lt_list_top_of_page.

  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = lt_list_top_of_page.

ENDFORM.                               "top_of_page
