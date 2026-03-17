*&---------------------------------------------------------------------*
*& Include ZNARCOTICS_FORM_HIERARCHYTOP                      Module Pool      ZNARCOTICS_FORM_HIERARCHY
*&
*&---------------------------------------------------------------------*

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
root      TYPE tv_nodekey VALUE 'Root',                   "#EC NOTEXT
ZFORMC    TYPE tv_nodekey VALUE  'ZFORMC',
ZFORMC1   TYPE tv_nodekey VALUE  'ZFORMC1' ,
ZFORMD    TYPE tv_nodekey VALUE  'ZFORMD' ,
ZFORME    TYPE tv_nodekey VALUE  'ZFORME'  ,
ZFORMF    TYPE tv_nodekey VALUE  'ZFORMF'  ,
ZFORMG    TYPE tv_nodekey VALUE  'ZFORMG'  ,
ZFORMH    TYPE tv_nodekey VALUE  'ZFORMH'  ,
ZFORMJ    TYPE tv_nodekey VALUE  'ZFORMJ'   ,
ZFORMKP   TYPE tv_nodekey VALUE  'ZFORMKP'  ,
ZFORMKS   TYPE tv_nodekey VALUE  'ZFORMKS'   ,
ZFORM_PSY TYPE tv_nodekey VALUE  'ZFORM_PSY',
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
