*&---------------------------------------------------------------------*
*&  Include           Z_SD_M_EMS_TOP
*&---------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*& Include Z_SD_M_EMS_TOP                                    Module Pool      Z_SD_M_EMS
*&
*&---------------------------------------------------------------------*

PROGRAM  z_sd_m_ems.

CLASS lcl_application DEFINITION DEFERRED.
CLASS cl_gui_cfw DEFINITION LOAD.

* CAUTION: MTREEITM is the name of the item structure which must
* be defined by the programmer. DO NOT USE MTREEITM!
TYPES: item_table_type LIKE STANDARD TABLE OF mtreeitm
       WITH DEFAULT KEY.

DATA: g_application TYPE REF TO lcl_application.
DATA: g_custom_container TYPE REF TO cl_gui_custom_container,
      g_tree TYPE REF TO cl_gui_list_tree,
      g_ok_code TYPE sy-ucomm.

* Fields on Dynpro 100
DATA: g_event(30),
      g_node_key TYPE tv_nodekey,
      g_item_name TYPE tv_itmname.


CONSTANTS:
  BEGIN OF c_nodekey,
    root    TYPE tv_nodekey VALUE 'Root',                   "#EC NOTEXT
    li TYPE tv_nodekey VALUE 'LI',                          "#EC NOTEXT
    mm TYPE tv_nodekey VALUE 'MM',                          "#EC NOTEXT
    pr TYPE tv_nodekey VALUE 'PR',
    im TYPE tv_nodekey VALUE 'IM',
    re TYPE tv_nodekey VALUE 'RE',
    doc TYPE tv_nodekey VALUE 'DOC',

    liapp    TYPE tv_nodekey VALUE 'LIAPP',
    liappcr  TYPE tv_nodekey VALUE 'LIAPPCR',
    liappch  TYPE tv_nodekey VALUE 'LIAPPCH',
    liappdi  TYPE tv_nodekey VALUE 'LIAPPDI',
*    liapppr  TYPE tv_nodekey VALUE 'LIAPPPR',

    lirec    TYPE tv_nodekey VALUE 'LIREC',
    lireccr  TYPE tv_nodekey VALUE 'LIRECCR',
    lirecch  TYPE tv_nodekey VALUE 'LIRECCH',
    lirecdi  TYPE tv_nodekey VALUE 'LIRECDI',

    liful    TYPE tv_nodekey VALUE 'LIFUL',
    lifulcr  TYPE tv_nodekey VALUE 'LIFULCR',
    lifulch  TYPE tv_nodekey VALUE 'LIFULCH',
    lifuldi  TYPE tv_nodekey VALUE 'LIFULDI',

    liuti    TYPE tv_nodekey VALUE 'LIUTI',
    liuticr  TYPE tv_nodekey VALUE 'LIUTICR',
    liutich  TYPE tv_nodekey VALUE 'LIUTICH',
    liutidi  TYPE tv_nodekey VALUE 'LIUTIDI',

    liddb    TYPE tv_nodekey VALUE 'LIDDB',
    liddbcr  TYPE tv_nodekey VALUE 'LIDDBCR',
    liddbch  TYPE tv_nodekey VALUE 'LIDDBCH',
    liddbdp  TYPE tv_nodekey VALUE 'LIDDBDP',

    lialr    TYPE tv_nodekey VALUE 'LIALR',
    lialrcr  TYPE tv_nodekey VALUE 'LIALRCR',
    lialrch  TYPE tv_nodekey VALUE 'LIALRCH',
    lialrdi  TYPE tv_nodekey VALUE 'LIALRDI',
*    lialrpr  TYPE tv_nodekey VALUE 'LIALRPR',

    lidfr    TYPE tv_nodekey VALUE 'LIDFR',
    lidfrcr  TYPE tv_nodekey VALUE 'LIDFRCR',
    lidfrch  TYPE tv_nodekey VALUE 'LIDFRCH',
    lidfrdi  TYPE tv_nodekey VALUE 'LIDFRDI',
*    lidfrpr  TYPE tv_nodekey VALUE 'LIDFRPR',


    liale    TYPE tv_nodekey VALUE 'LIALE',
    lialecr  TYPE tv_nodekey VALUE 'LIALECR',
    lialech  TYPE tv_nodekey VALUE 'LIALECH',
    lialedi  TYPE tv_nodekey VALUE 'LIALEDI',
*    lialepr  TYPE tv_nodekey VALUE 'LIALEPR',


    lidfe    TYPE tv_nodekey VALUE 'LIDFE',   "Added for license
    lidfecr  TYPE tv_nodekey VALUE 'LIDFECR',
    lidfech  TYPE tv_nodekey VALUE 'LIDFECH',
    lidfedi  TYPE tv_nodekey VALUE 'LIDFEDI',
*    lidfepr  TYPE tv_nodekey VALUE 'LIDFEPR', "End of addition


    lier     TYPE tv_nodekey VALUE 'LIER',
    liercr   TYPE tv_nodekey VALUE 'LIERCR',
    lierch   TYPE tv_nodekey VALUE 'LIERCH',
    lierdi   TYPE tv_nodekey VALUE 'LIERDI',


    lidf     TYPE tv_nodekey VALUE 'LIDF',
    lidfcr   TYPE tv_nodekey VALUE 'LIDFCR',
    lidfch   TYPE tv_nodekey VALUE 'LIDFCH',
    lidfdi   TYPE tv_nodekey VALUE 'LIDFDI',


    lalrd    TYPE tv_nodekey VALUE 'LALRD',
    lalrdcr  TYPE tv_nodekey VALUE 'LALRDCR',
    lalrdch  TYPE tv_nodekey VALUE 'LALRDCH',
    lalrddi  TYPE tv_nodekey VALUE 'LALRDDI',

    ldfrd    TYPE tv_nodekey VALUE 'LDFRD',
    ldfrdcr  TYPE tv_nodekey VALUE 'LDFRDCR',
    ldfrdch  TYPE tv_nodekey VALUE 'LDFRDCH',
    ldfrddi  TYPE tv_nodekey VALUE 'LDFRDDI',

    liep     TYPE tv_nodekey VALUE 'LIEP',
    liepcr   TYPE tv_nodekey VALUE 'LIEPCR',
    liepch   TYPE tv_nodekey VALUE 'LIEPCH',
    liepdi   TYPE tv_nodekey VALUE 'LIEPDI',

    lides    TYPE tv_nodekey VALUE 'LIDES',
    lidescr  TYPE tv_nodekey VALUE 'LIDESCR',
    lidesch  TYPE tv_nodekey VALUE 'LIDESCH',
    lidesdi  TYPE tv_nodekey VALUE 'LIDESDI',

    lidep    TYPE tv_nodekey VALUE 'LIDEP',
    lidepcr  TYPE tv_nodekey VALUE 'LIDEPCR',
    lidepch  TYPE tv_nodekey VALUE 'LIDEPCH',
    lidepdi  TYPE tv_nodekey VALUE 'LIDEPDI',


    lifms    TYPE tv_nodekey VALUE 'LIFMS',
    lifmscr  TYPE tv_nodekey VALUE 'LIFMSCR',
    lifmsch  TYPE tv_nodekey VALUE 'LIFMSCH',
    lifmsdi  TYPE tv_nodekey VALUE 'LIFMSDI',
    lifmp    TYPE tv_nodekey VALUE 'LIFMP',
    lifmpcr  TYPE tv_nodekey VALUE 'LIFMPCR',
    lifmpch  TYPE tv_nodekey VALUE 'LIFMPCH',
    lifmpdi  TYPE tv_nodekey VALUE 'LIFMPDI',

    livku    TYPE tv_nodekey VALUE 'LIVKU',
    livkpcr  TYPE tv_nodekey VALUE 'LIVKPCR',
    livkpch  TYPE tv_nodekey VALUE 'LIVKPCH',
    livkpdi  TYPE tv_nodekey VALUE 'LIVKPDI',


    lieic    TYPE tv_nodekey VALUE 'LIEIC',
    mmsi     TYPE tv_nodekey VALUE 'MMSI',
    mmsicr   TYPE tv_nodekey VALUE 'MMSICR',
    mmsich   TYPE tv_nodekey VALUE 'MMSICH',
    mmsidi   TYPE tv_nodekey VALUE 'MMSIDI',
    mmcp     TYPE tv_nodekey VALUE 'MMCP',
    mmpld    TYPE tv_nodekey VALUE 'MMPLD',
    mmpod    TYPE tv_nodekey VALUE 'MMPOD',
    mmdmg    TYPE tv_nodekey VALUE 'MMDMG',
    mmamg    TYPE tv_nodekey VALUE 'MMAMG',
    mmamgb    TYPE tv_nodekey VALUE 'MMAMGB', " added on 29.01.2010
    mmdhc    TYPE tv_nodekey VALUE 'MMDHC',
    mmamhc   TYPE tv_nodekey VALUE 'MMAMHC',
    mmdm     TYPE tv_nodekey VALUE 'MMDM',
    mmde     TYPE tv_nodekey VALUE 'MMDE',   " added by Ravi Kiran
    mmep     TYPE tv_nodekey VALUE 'MMEP',    " added by Ravi Kiran
    mmrt     type tv_nodekey VALUE 'MMRT',    " Added By Rajesh_Rathod on 11.09.2023
    mmbt     TYPE tv_nodekey VALUE 'MMBT',
    mmem     TYPE tv_nodekey VALUE 'MMEM',
    reesr    TYPE tv_nodekey VALUE 'REESR',
    reals    TYPE tv_nodekey VALUE 'REALS',
    reir     TYPE tv_nodekey VALUE 'REIR',
    reie     TYPE tv_nodekey VALUE 'REIE',
    redls    TYPE tv_nodekey VALUE 'REDLS',
    realsu   TYPE tv_nodekey VALUE 'REALSU',
    redr     TYPE tv_nodekey VALUE 'REDR',
    rets     TYPE tv_nodekey VALUE 'RETS',
    regsr    TYPE tv_nodekey VALUE 'REGSR',
    recsr    TYPE tv_nodekey VALUE 'RECSR',
    refdl    TYPE tv_nodekey VALUE 'REFDL',   " Added By Srikanth
    reldl    TYPE tv_nodekey VALUE 'RELDL',   " Added By Srikanth
    dci      TYPE tv_nodekey VALUE 'DCI',
    dpinv    TYPE tv_nodekey VALUE 'DPINV',
    dpl      TYPE tv_nodekey VALUE 'DPL',
    dbrc     TYPE tv_nodekey VALUE 'DBRC',
*--BRC Deemed Exports Added On 27.01.2011
    brcde    TYPE tv_nodekey VALUE 'BRCDE',
*--Ended
    dbai     TYPE tv_nodekey VALUE 'DBAI',
    dboe     TYPE tv_nodekey VALUE 'DBOE',    " added by Ravi Kiran
    dboe1    TYPE tv_nodekey VALUE 'DBOE1',
    dboe2    TYPE tv_nodekey VALUE 'DBOE2',
    zaxbl    TYPE tv_nodekey VALUE 'ZAXBL', "added by chandan
    zsbic    TYPE tv_nodekey VALUE 'ZSBIC', "added by chandan
    zsbic1    TYPE tv_nodekey VALUE 'ZSBIC1', "added by chandan
    zsbiu    TYPE tv_nodekey VALUE 'ZSBIU', "added by chandan
    dcci     TYPE tv_nodekey VALUE 'DCCI',
    dic      TYPE tv_nodekey VALUE 'DIC',
    dcof     TYPE tv_nodekey VALUE 'DCOF',
    dgsp     TYPE tv_nodekey VALUE 'DGSP',
    dgspb    TYPE tv_nodekey VALUE 'DGSPB',
    zsepcg   TYPE tv_nodekey VALUE 'ZSEPCG',
    fms      TYPE tv_nodekey VALUE 'FMS',
    fmsr     TYPE tv_nodekey VALUE 'FMSR',
    zcnty    TYPE tv_nodekey VALUE  'ZCNTY',
    fps      TYPE tv_nodekey VALUE 'FPS', "Added by Teja on 4/6/13
    fpsr     TYPE tv_nodekey VALUE 'FPSR', "Added by Teja on 4/6/13
    zmatn    TYPE tv_nodekey VALUE  'ZMATN', "Added by Teja on 4/6/13
    zfpsl01  TYPE tv_nodekey VALUE 'ZFPSL01', "Added by Teja on 4/6/13
    zfpsl02  TYPE tv_nodekey VALUE 'ZFPSL02', "Added by Teja on 4/6/13
    zfpsl03  TYPE tv_nodekey VALUE 'ZFPSL03', "Added by Teja on 4/6/13
    zfms01   TYPE tv_nodekey VALUE 'ZFMS01',
    zfms02   TYPE tv_nodekey VALUE 'ZFMS02',
    zfms03   TYPE tv_nodekey VALUE 'ZFMS03',
    sfis     TYPE tv_nodekey VALUE 'SFIS',
    sfisr    TYPE tv_nodekey VALUE 'SFISR',
    zse01    TYPE tv_nodekey VALUE 'ZSE01',
    zse02    TYPE tv_nodekey VALUE 'ZSE02',
    zse03    TYPE tv_nodekey VALUE 'ZSE03',
    zfpsst   TYPE tv_nodekey VALUE 'ZFPSST',
    zfmsst   TYPE tv_nodekey VALUE 'ZFMSST',



  END OF c_nodekey.


*----------------------------------------------------------------------*
*       CLASS LCL_APPLICATION DEFINITION
*----------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
CLASS lcl_application DEFINITION.
  PUBLIC SECTION.
    METHODS:
      handle_node_double_click
        FOR EVENT node_double_click
        OF cl_gui_list_tree
        IMPORTING node_key,
      handle_expand_no_children
        FOR EVENT expand_no_children
        OF cl_gui_list_tree
        IMPORTING node_key,
      handle_item_double_click
        FOR EVENT item_double_click
        OF cl_gui_list_tree
        IMPORTING node_key item_name,
      handle_button_click
        FOR EVENT button_click
        OF cl_gui_list_tree
        IMPORTING node_key item_name,
      handle_link_click
        FOR EVENT link_click
        OF cl_gui_list_tree
        IMPORTING node_key item_name,
      handle_checkbox_change
        FOR EVENT checkbox_change
        OF cl_gui_list_tree
        IMPORTING node_key item_name checked.
ENDCLASS.                    "LCL_APPLICATION DEFINITION
*&---------------------------------------------------------------------*
*&       Class (Implementation)  lcl_application
*&---------------------------------------------------------------------*
*        Text
*----------------------------------------------------------------------*
CLASS lcl_application IMPLEMENTATION.

  METHOD  handle_node_double_click.
    " this method handles the node double click event of the tree
    " control instance

    " show the key of the double clicked node in a dynpro field
    g_event = 'NODE_DOUBLE_CLICK'.
    g_node_key = node_key.

    PERFORM handle_node USING g_node_key.

  ENDMETHOD.                    "HANDLE_NODE_DOUBLE_CLICK

  METHOD  handle_item_double_click.
    " this method handles the item double click event of the tree
    " control instance

    " show the key of the node and the name of the item
    " of the double clicked item in a dynpro field
    g_event = 'ITEM_DOUBLE_CLICK'.
    g_node_key = node_key.
    g_item_name = item_name.

    PERFORM handle_node USING g_node_key.

  ENDMETHOD.                    "HANDLE_ITEM_DOUBLE_CLICK

  METHOD  handle_link_click.
    " this method handles the link click event of the tree
    " control instance

    " show the key of the node and the name of the item
    " of the clicked link in a dynpro field
    g_event = 'LINK_CLICK'.
    g_node_key = node_key.
    g_item_name = item_name.
  ENDMETHOD.                    "HANDLE_LINK_CLICK

  METHOD  handle_button_click.
    " this method handles the button click event of the tree
    " control instance

    " show the key of the node and the name of the item
    " of the clicked button in a dynpro field
    g_event = 'BUTTON_CLICK'.
    g_node_key = node_key.
    g_item_name = item_name.
  ENDMETHOD.                    "HANDLE_BUTTON_CLICK

  METHOD  handle_checkbox_change.
    " this method handles the checkbox_change event of the tree
    " control instance

    " show the key of the node and the name of the item
    " of the clicked checkbox in a dynpro field
    g_event = 'CHECKBOX_CHANGE'.
    g_node_key = node_key.
    g_item_name = item_name.
  ENDMETHOD.                    "HANDLE_CHECKBOX_CHANGE


  METHOD handle_expand_no_children.
    DATA: node_table TYPE treev_ntab,
          node TYPE treev_node,
          item_table TYPE item_table_type,
          item TYPE mtreeitm.

** show the key of the expanded node in a dynpro field
*    g_event = 'EXPAND_NO_CHILDREN'.
*    g_node_key = node_key.
*
*    IF node_key = c_nodekey-child2.
** add the children for node with key 'Child2'
** Node with key 'New3'
*      CLEAR node.
*      node-node_key = c_nodekey-new3.
*      node-relatkey = c_nodekey-child2.
*      node-relatship = cl_gui_list_tree=>relat_last_child.
*      APPEND node TO node_table.
*
** Node with key 'New4'
*      CLEAR node.
*      node-node_key = c_nodekey-new4.
*      node-relatkey = c_nodekey-child2.
*      node-relatship = cl_gui_list_tree=>relat_last_child.
*      APPEND node TO node_table.
*
** Items of node with key 'New3'
*      CLEAR item.
*      item-node_key = c_nodekey-new3.
*      item-item_name = '1'.
*      item-class = cl_gui_list_tree=>item_class_text.
*      item-length = 11.
*      item-usebgcolor = 'X'. "
*      item-text = 'SAPTROX1'.
*      APPEND item TO item_table.
*
*      CLEAR item.
*      item-node_key = c_nodekey-new3.
*      item-item_name = '2'.
*      item-class = cl_gui_list_tree=>item_class_text.
*      item-alignment = cl_gui_list_tree=>align_auto.
*      item-font = cl_gui_list_tree=>item_font_prop.
*      item-text = 'Kommentar zu SAPTROX1'(001).
*      APPEND item TO item_table.
*
** Items of node with key 'New4'
*      CLEAR item.
*      item-node_key = c_nodekey-new4.
*      item-item_name = '1'.
*      item-class = cl_gui_list_tree=>item_class_text.
*      item-length = 11.
*      item-usebgcolor = 'X'. "
*      item-text = 'SAPTRIXTROX'.
*      APPEND item TO item_table.
*
*      CLEAR item.
*      item-node_key = c_nodekey-new4.
*      item-item_name = '2'.
*      item-class = cl_gui_list_tree=>item_class_text.
*      item-alignment = cl_gui_list_tree=>align_auto.
*      item-font = cl_gui_list_tree=>item_font_prop.
*      item-text = 'Kommentar zu SAPTRIXTROX'(002).
*      APPEND item TO item_table.
*    ENDIF.
*
*    CALL METHOD g_tree->add_nodes_and_items
*      EXPORTING
*        node_table                     = node_table
*        item_table                     = item_table
*        item_table_structure_name      = 'MTREEITM'
*      EXCEPTIONS
*        failed                         = 1
*        cntl_system_error              = 3
*        error_in_tables                = 4
*        dp_error                       = 5
*        table_structure_name_not_found = 6.
*    IF sy-subrc <> 0.
*      MESSAGE a000(ztems).
*    ENDIF.
  ENDMETHOD.                    "HANDLE_EXPAND_NO_CHILDREN


ENDCLASS.               "lcl_application
