*&---------------------------------------------------------------------*
*& Report  Z_MM_PR_CLOSE
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT z_mm_pr_close.

TABLES:eban.
*&---------------------------------------------------------------------*
* Table Type Declaraion
*&---------------------------------------------------------------------*

TYPES : BEGIN OF gt_final,
          sel       TYPE c,           "Selection Box
          banfn     TYPE eban-banfn,  "Purchase Requisition No.
          badat     TYPE eban-badat,  "Purchase Requisition Date
          bnfpo     TYPE eban-bnfpo,  "Item No.
          matnr     TYPE eban-matnr,  "Material No.
          txz01     TYPE eban-txz01,  "Material Description
          menge     TYPE eban-menge,  "Quantity
          meins     TYPE eban-meins,  "UOM
          lfdat     TYPE eban-lfdat,  "Delivery Date
          matkl     TYPE eban-matkl,  "Material Group
          lgort     TYPE eban-lgort,  "Storage Location
          ekorg     TYPE eban-ekorg,  "Purchase Group
          werks     TYPE eban-werks,  "Plant
          bsart     TYPE eban-bsart,  "Purchase Requisition Doc. Type
          frgzu     TYPE eban-frgzu,  "Release Strategy
          frgdt     TYPE eban-frgdt,  "Release Date
          preis     TYPE eban-preis,  "Value price
          waers     TYPE eban-waers,  "Currency
          ernam     TYPE eban-ernam,  "Created by user id
          erdat     TYPE eban-erdat,  "Changed on
          afnam     TYPE eban-afnam,  "Requested by
          aufnr     TYPE ebkn-aufnr,  "Internal order No.
          kostl     TYPE ebkn-kostl,  "Cost Centre
        END OF gt_final.

*&---------------------------------------------------------------------*
* Internal Tables Declaration
*&---------------------------------------------------------------------*
DATA : i_eban  TYPE TABLE OF eban,
       i_ebkn  TYPE TABLE OF ebkn,
       i_final TYPE TABLE OF gt_final.

*&---------------------------------------------------------------------*
* Work Areas Declaration
*&---------------------------------------------------------------------*
DATA : w_eban  TYPE eban,
       w_ebkn  TYPE ebkn,
       w_pdac  TYPE ztmpdac,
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
DATA : v_date  TYPE badat.
DATA : v_repid LIKE sy-repid .

*&---------------------------------------------------------------------*
* Selection Screen Declaration
*&---------------------------------------------------------------------*
* Plant
SELECT-OPTIONS : s_werks FOR eban-werks NO-EXTENSION
                                        NO INTERVALS,
* Purchase Requisition Document Type
                 s_bsart FOR eban-bsart NO-EXTENSION
                                        NO INTERVALS,
* Purchase Requisition Document Number
                 s_banfn FOR eban-banfn NO-EXTENSION
                                        NO INTERVALS,
* Requisition Date
                 s_date FOR  eban-badat NO-EXTENSION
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
* For calculating Three Months Back date from date provided in
* selection screen
  CALL FUNCTION 'CCM_GO_BACK_MONTHS'
    EXPORTING
      currdate   = s_date-low
      backmonths = 3
    IMPORTING
      newdate    = v_date.

* For Fetching Data
  PERFORM get_data.
* Checking for presence of entries in i_eban
  CHECK i_eban[] IS NOT INITIAL.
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
* Fetching Purchase Requisition data for the given selection criteria
  SELECT *
    FROM eban
    INTO TABLE i_eban
   WHERE bsart IN s_bsart
    AND  werks IN s_werks
    AND  badat LE s_date-low
*{   INSERT         ESDK902131                                        1
*    and STATU = 'N'                "COMMENTED BY ARUN M ON 14.09.2023
*    and BANPR in ('02', '05')      "COMMENTED BY ARUN M ON 14.09.2023
*    and STATU = 'B'                "Added by Arun M on 14.09.2023
*    and STATU EQ 'N'                 "Added by Arun M on 05.10.2023
    and BANPR in ('02', '05')      "Added by Arun M ON 14.09.2023
    and BSMNG EQ 0                 "Added by Arun M ON 06.10.2023

*    OR BANPR = '05'
*}   INSERT
    AND  banfn IN s_banfn.

* Removing already closed Purchase Requisitions
  DELETE i_eban WHERE ebakz NE space.
* Removing deleted purchase requisition items
  DELETE i_eban WHERE loekz NE space.
* Removing entries from i_eban which were created before Three months
* back date based on selection data
*{   REPLACE        ESDK902276                                        2
*\  DELETE i_eban WHERE badat GE v_date.
  DELETE i_eban WHERE badat GE v_date.     "commented by Arun M on 05.10.2023
*}   REPLACE
* Sorting i_eban by PR Number and it's item
  SORT i_eban BY banfn bnfpo.
* Checking for presence of entries in i_eban
  IF i_eban[] IS NOT INITIAL.
* Fetching Account Assignment data of PR
    SELECT *
      FROM ebkn
      INTO TABLE i_ebkn
       FOR ALL ENTRIES IN i_eban
     WHERE banfn EQ i_eban-banfn
      AND  bnfpo EQ i_eban-bnfpo.
  ELSE.
    MESSAGE 'No Data Found For Selection' TYPE 'I'.
  ENDIF.
ENDFORM.                    "GET_DATA

*&---------------------------------------------------------------------*
*&      Form  PROCESS_DATA
*&---------------------------------------------------------------------*
*      For Processing Fetched Data
*----------------------------------------------------------------------*
FORM process_data .
* Sorting i_ebkn by PR Number, Item and Serial Number
  SORT i_ebkn BY banfn bnfpo zebkn.

* Clearing Work Areas and Internal Table
  CLEAR : w_eban,
          w_final,
          i_final[].
* Processing entries of i_eban
  LOOP AT i_eban INTO w_eban.
* Purchase Requisition Number
    MOVE : w_eban-banfn  TO w_final-banfn,
* Requisition Date
           w_eban-badat  TO w_final-badat,
* Purchase Requisition Item
           w_eban-bnfpo  TO w_final-bnfpo,
* Material Number
           w_eban-matnr  TO w_final-matnr,
* Material Description
           w_eban-txz01  TO w_final-txz01,
* Quantity
           w_eban-menge  TO w_final-menge,
* UOM
           w_eban-meins  TO w_final-meins,
* Delivery Date
           w_eban-lfdat  TO w_final-lfdat,
* Material Group
           w_eban-matkl  TO w_final-matkl,
* Storage Location
           w_eban-lgort  TO w_final-lgort,
* Purchase Group
           w_eban-ekorg  TO w_final-ekorg,
* Plant
           w_eban-werks  TO w_final-werks,
* PR Document Type
           w_eban-bsart  TO w_final-bsart,
* Release Date
           w_eban-frgdt  TO w_final-frgdt,
* Realease Strategy
           w_eban-frgzu  TO w_final-frgzu,
* Valuation Price
           w_eban-preis  TO w_final-preis,
* Curency
           w_eban-waers  TO w_final-waers,
* Created By
           w_eban-ernam  TO w_final-ernam,
* Changed On
           w_eban-erdat  TO w_final-erdat,
* Requisitioner
           w_eban-afnam  TO w_final-afnam.

* Checking whether price unit is available or not
    IF NOT w_eban-peinh IS INITIAL.
* Valuation Price = Valuation Price / Price Unit
      w_final-preis = w_final-preis / w_eban-peinh.
    ENDIF.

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
    CLEAR : w_ebkn.
* Reading entry from i_ebkn related to current PR line item
    READ TABLE i_ebkn INTO w_ebkn
                      WITH KEY banfn = w_eban-banfn
                               bnfpo = w_eban-bnfpo.
* Checking whether read statement is successful or not
    IF sy-subrc IS INITIAL.
* Internal Order
      MOVE : w_ebkn-aufnr  TO w_final-aufnr,
* Cost Center
             w_ebkn-kostl  TO w_final-kostl.
    ENDIF.

* Appending Work Area to Internal Table
    APPEND w_final TO i_final.

* Clearing Work Areas
    CLEAR : w_eban,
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
                              '3'
                              '' ''.
* Purchase Requisition Number
  PERFORM catalog_build USING 'I_FINAL'
                              'BANFN'
                              'PR No.'
                              '10'
                              '' ''.
* Purchase Requisition Date
  PERFORM catalog_build USING 'I_FINAL'
                              'BADAT'
                              'PR Date'
                              '10'
                              '' ''.
* Purchase Requisition Item Number
  PERFORM catalog_build USING 'I_FINAL'
                              'BNFPO'
                              'Item No.'
                              '8'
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
                              '6'
                              '' ''.
* Delivery Date
  PERFORM catalog_build USING 'I_FINAL'
                              'LFDAT'
                              'Delivery Date'
                              '10'
                              '' ''.
* Material Group
  PERFORM catalog_build USING 'I_FINAL'
                              'MATKL'
                              'Mat. Grp.'
                              '6'
                              '' ''.
* Storage Location
  PERFORM catalog_build USING 'I_FINAL'
                              'LGORT'
                              'S.Loc.'
                              '6'
                              '' ''.
* Purchase Group
  PERFORM catalog_build USING 'I_FINAL'
                              'EKORG'
                              'Pur. Grp.'
                              '5'
                              '' ''.
* Plant
  PERFORM catalog_build USING 'I_FINAL'
                              'WERKS'
                              'Plant'
                              '5'
                              '' ''.
* Purchase Requisition Document Type
  PERFORM catalog_build USING 'I_FINAL'
                              'BSART'
                              'Doc. Type'
                              '5'
                              '' ''.
* Release Strategy
  PERFORM catalog_build USING 'I_FINAL'
                              'FRGZU'
                              'Release Strategy'
                              '10'
                              '' ''.
* Release Date
  PERFORM catalog_build USING 'I_FINAL'
                              'FRGDT'
                              'Release Date'
                              '10'
                              '' ''.
* Valuation Price
  PERFORM catalog_build USING 'I_FINAL'
                              'PREIS'
                              'Value price'
                              '20'
                              'WAERS' ''.
* Currency
  PERFORM catalog_build USING 'I_FINAL'
                              'WAERS'
                              'Currency'
                              '6'
                              '' ''.
* Created By
  PERFORM catalog_build USING 'I_FINAL'
                              'ERNAM'
                              'Created by'
                              '20'
                              '' ''.
* Created On
  PERFORM catalog_build USING 'I_FINAL'
                              'ERDAT'
                              'Changed on'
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
  ELSEIF u_fieldname = 'AFNAM' OR
         u_fieldname = 'TXZ01'.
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
FORM user_command USING r_ucomm LIKE sy-ucomm
                      rs_selfield TYPE slis_selfield.
  DATA: ref_grid   TYPE REF TO cl_gui_alv_grid.
  DATA: lwa_layout TYPE slis_layout_alv,
        lv_valid   TYPE        c.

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

        LOOP AT it_final INTO w_final .
*{   INSERT         ESDK902357                                        2
*
*******************************added by srinivas 07-11-2023
*for deleting pr in me23n
 data : wa_BAPIEBAND TYPE   BAPIEBAND OCCURS 0 WITH HEADER LINE,
        wa_BAPIRETURN type BAPIRETURN OCCURS 0 WITH HEADER LINE.

IF w_final-banfn IS NOT INITIAL.
    wa_BAPIEBAND-PREQ_ITEM = w_final-bnfpo.
    wa_BAPIEBAND-DELETE_IND = 'X'.
    wa_BAPIEBAND-CLOSED  = 'X'.    "added by srinivas 20-11-2023

    APPEND wa_BAPIEBAND .
    CLEAR :wa_BAPIEBAND .

  CALL FUNCTION 'BAPI_REQUISITION_DELETE'
    EXPORTING
      number                            = w_final-banfn
    tables
      requisition_items_to_delete       = wa_BAPIEBAND
     RETURN                             = wa_BAPIRETURN
            .
  if wa_BAPIRETURN-type <> 'E'.
    WAIT  UP TO 1 SECONDS.
 CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
  EXPORTING
    WAIT          = 'X'.
  ELSE.
    MESSAGE ' gettin error ' TYPE 'E'.
 endif.
 endif.
********************************************
*}   INSERT
          UPDATE eban SET ebakz = 'X' WHERE banfn = w_final-banfn
                                        AND bnfpo = w_final-bnfpo
                                        AND badat = w_final-badat.
          IF sy-subrc EQ 0.
            CLEAR : w_pdac.
            w_pdac-ebeln = w_final-banfn.
            w_pdac-ebelp = w_final-bnfpo.
            w_pdac-tcode = sy-tcode.
            w_pdac-usnam = sy-uname.
            w_pdac-erdat = sy-datum.
            w_pdac-uzeit = sy-uzeit.
            INSERT ztmpdac FROM w_pdac.
*            WRITE :/ 'Purchase Requistion ' , w_final-banfn,
*             'And Item No' , w_final-bnfpo , 'is Successfully Closed' .
          ELSE.
            w_final-sel = ''.
            MODIFY i_final FROM         w_final
                           TRANSPORTING sel
                                  WHERE banfn = w_final-banfn
                                   AND  bnfpo = w_final-bnfpo.
          ENDIF.

        ENDLOOP.

        DELETE i_final WHERE sel IS NOT INITIAL.
    ENDCASE.
    CLEAR : r_ucomm.
  ELSE.
* Check Field Name
    CASE rs_selfield-fieldname.
* Purchase Requisition Field
      WHEN 'BANFN'.
* Clearing Work Area
        CLEAR : w_final.
* Reading the index of the selected field
        READ TABLE i_final INTO w_final INDEX rs_selfield-tabindex.
* Checking whether read statement is successful or not
        IF sy-subrc = 0.
* Setting Purchase Requisition Number to Parameter ID "BAN"
          SET PARAMETER ID 'BAN' FIELD w_final-banfn.
* Calling transaction ME53N
          CALL TRANSACTION 'ME53N' AND SKIP FIRST SCREEN.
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
