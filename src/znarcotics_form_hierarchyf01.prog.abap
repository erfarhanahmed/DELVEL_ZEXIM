*----------------------------------------------------------------------*
***INCLUDE Z_SD_M_EMS_FORMS .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Form  create_and_init_tree
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM create_and_init_tree.

  DATA: node_table TYPE treev_ntab,
        item_table TYPE item_table_type,
        events TYPE cntl_simple_events,
        event TYPE cntl_simple_event.

* create a container for the tree control
  CREATE OBJECT g_custom_container
    EXPORTING      " the container is linked to the custom control with the
         " name 'TREE_CONTAINER' on the dynpro

      container_name = 'TREE_CONTAINER'
    EXCEPTIONS
      cntl_error = 1
      cntl_system_error = 2
      create_error = 3
      lifetime_error = 4
      lifetime_dynpro_dynpro_link = 5.
  IF sy-subrc <> 0.
    MESSAGE a000(ztems).
  ENDIF.

* create a list tree
  CREATE OBJECT g_tree
    EXPORTING
      parent                      = g_custom_container
      node_selection_mode         = cl_gui_list_tree=>node_sel_mode_single
      item_selection              = 'X'
      with_headers                = ' '
    EXCEPTIONS
      cntl_system_error           = 1
      create_error                = 2
      failed                      = 3
      illegal_node_selection_mode = 4
      lifetime_error              = 5.
  IF sy-subrc <> 0.
    MESSAGE a000(ztems).
  ENDIF.

* define the events which will be passed to the backend
  " node double click
  event-eventid = cl_gui_list_tree=>eventid_node_double_click.
  event-appl_event = 'X'.                                   "
  APPEND event TO events.

  " item double click
  event-eventid = cl_gui_list_tree=>eventid_item_double_click.
  event-appl_event = 'X'.
  APPEND event TO events.

  " expand no children
  event-eventid = cl_gui_list_tree=>eventid_expand_no_children.
  event-appl_event = 'X'.
  APPEND event TO events.

  " link click
  event-eventid = cl_gui_list_tree=>eventid_link_click.
  event-appl_event = 'X'.
  APPEND event TO events.

  " button click
  event-eventid = cl_gui_list_tree=>eventid_button_click.
  event-appl_event = 'X'.
  APPEND event TO events.

  " checkbox change
  event-eventid = cl_gui_list_tree=>eventid_checkbox_change.
  event-appl_event = 'X'.
  APPEND event TO events.

  CALL METHOD g_tree->set_registered_events
    EXPORTING
      events                    = events
    EXCEPTIONS
      cntl_error                = 1
      cntl_system_error         = 2
      illegal_event_combination = 3.
  IF sy-subrc <> 0.
    MESSAGE a000(ztems).
  ENDIF.

* assign event handlers in the application class to each desired event
  SET HANDLER g_application->handle_node_double_click FOR g_tree.
  SET HANDLER g_application->handle_item_double_click FOR g_tree.
  SET HANDLER g_application->handle_expand_no_children FOR g_tree.
  SET HANDLER g_application->handle_link_click FOR g_tree.
  SET HANDLER g_application->handle_button_click FOR g_tree.
  SET HANDLER g_application->handle_checkbox_change FOR g_tree.

* add some nodes to the tree control
* NOTE: the tree control does not store data at the backend. If an
* application wants to access tree data later, it must store the
* tree data itself.

  PERFORM build_node_and_item_table USING node_table item_table.

  CALL METHOD g_tree->add_nodes_and_items
    EXPORTING
      node_table                     = node_table
      item_table                     = item_table
      item_table_structure_name      = 'MTREEITM'
    EXCEPTIONS
      failed                         = 1
      cntl_system_error              = 3
      error_in_tables                = 4
      dp_error                       = 5
      table_structure_name_not_found = 6.
  IF sy-subrc <> 0.
    MESSAGE a000(ztems).
  ENDIF.

  CALL METHOD g_tree->expand_root_nodes
    EXPORTING
      level_count         = 0
*     expand_subtree      =
    EXCEPTIONS
      failed              = 1
      illegal_level_count = 2
      cntl_system_error   = 3
      OTHERS              = 4.
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.
*CALL METHOD cl_gui_list_tree=>get_focus
**  IMPORTING
**    control           =
**  EXCEPTIONS
**    cntl_error        = 1
**    cntl_system_error = 2
**    others            = 3
*        .
*IF sy-subrc <> 0.
** MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
**            WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*ENDIF.


ENDFORM.                    " create_and_init_tree
*&---------------------------------------------------------------------*
*&      Form  BUILD_NODE_AND_ITEM_TABLE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_NODE_TABLE  text
*      -->P_ITEM_TABLE  text
*----------------------------------------------------------------------*
FORM build_node_and_item_table  USING
    node_table TYPE treev_ntab
    item_table TYPE item_table_type.

  DATA: node TYPE treev_node,
        item TYPE mtreeitm.

* Build the node table.

* Caution: The nodes are inserted into the tree according to the order
* in which they occur in the table. In consequence, a node must not
* must not occur in the node table before its parent node.

* Node with key 'Root'

  node-node_key = c_nodekey-root.
  " Key of the node
  CLEAR node-relatkey.      " Special case: A root node has no parent
  CLEAR node-relatship.                " node.

  node-hidden = ' '.                   " The node is visible,
  node-disabled = ' '.                 " selectable,
  node-isfolder = 'X'.                 " a folder.
  CLEAR node-n_image.       " Folder-/ Leaf-Symbol in state "closed":
  " use default.
  node-exp_image = 'X'.     " Folder-/ Leaf-Symbol in state "open":
  " use default
  CLEAR node-expander.                 " see below.
  " the width of the item is adjusted to its content (text)
  APPEND node TO node_table.

** Node with key for master data
** Node with key 'Child02'
*  CLEAR node.
*  node-node_key = c_nodekey-ZFORMC.
*  " Key of the node
*  " Node is inserted as child of the node with key 'Root'.
*  node-relatkey = c_nodekey-root.
*  node-relatship = cl_gui_list_tree=>relat_last_child.
*  node-isfolder = 'X'.
*  APPEND node TO node_table.
*
*  CLEAR node.
*  node-node_key = c_nodekey-ZFORMC1.
*  " Key of the node
*  " Node is inserted as child of the node with key 'Root'.
*  node-relatkey = c_nodekey-root.
*  node-relatship = cl_gui_list_tree=>relat_last_child.
*  node-isfolder = 'X'.
*  APPEND node TO node_table.
*
*  CLEAR node.
*  node-node_key = c_nodekey-ZFORMD.
*  " Key of the node
*  " Node is inserted as child of the node with key 'Root'.
*  node-relatkey = c_nodekey-root.
*  node-relatship = cl_gui_list_tree=>relat_last_child.
*  node-isfolder = 'X'.
*  APPEND node TO node_table.
*
*  CLEAR node.
*  node-node_key = c_nodekey-ZFORME.
*  " Key of the node
*  " Node is inserted as child of the node with key 'Root'.
*  node-relatkey = c_nodekey-root.
*  node-relatship = cl_gui_list_tree=>relat_last_child.
*  node-isfolder = 'X'.
*  APPEND node TO node_table.
*
*  CLEAR node.
*  node-node_key = c_nodekey-ZFORMF.
*  " Key of the node
*  " Node is inserted as child of the node with key 'Root'.
*  node-relatkey = c_nodekey-root.
*  node-relatship = cl_gui_list_tree=>relat_last_child.
*  node-isfolder = 'X'.
*  APPEND node TO node_table.
*
*  CLEAR node.
*  node-node_key = c_nodekey-ZFORMG.
*  " Key of the node
*  " Node is inserted as child of the node with key 'Root'.
*  node-relatkey = c_nodekey-root.
*  node-relatship = cl_gui_list_tree=>relat_last_child.
*  node-isfolder = 'X'.
*  APPEND node TO node_table.
*
*
*
*  CLEAR node.
*  node-node_key = c_nodekey-ZFORMH.
*  " Key of the node
*  " Node is inserted as child of the node with key 'Root'.
*  node-relatkey = c_nodekey-root.
*  node-relatship = cl_gui_list_tree=>relat_last_child.
*  node-isfolder = 'X'.
*  APPEND node TO node_table.
*  CLEAR node.
*  node-node_key = c_nodekey-ZFORMJ.
*  " Key of the node
*  " Node is inserted as child of the node with key 'Root'.
*  node-relatkey = c_nodekey-root.
*  node-relatship = cl_gui_list_tree=>relat_last_child.
*  node-isfolder = 'X'.
*  APPEND node TO node_table.
*
*  CLEAR node.
*  node-node_key = c_nodekey-ZFORMKP.
*  " Key of the node
*  " Node is inserted as child of the node with key 'Root'.
*  node-relatkey = c_nodekey-root.
*  node-relatship = cl_gui_list_tree=>relat_last_child.
*  node-isfolder = 'X'.
*  APPEND node TO node_table.
*
*    CLEAR node.
*  node-node_key = c_nodekey-ZFORMKS.
*  " Key of the node
*  " Node is inserted as child of the node with key 'Root'.
*  node-relatkey = c_nodekey-root.
*  node-relatship = cl_gui_list_tree=>relat_last_child.
*  node-isfolder = 'X'.
*  APPEND node TO node_table.
*
*    CLEAR node.
*  node-node_key = c_nodekey-ZFORM_PSY.
*  " Key of the node
*  " Node is inserted as child of the node with key 'Root'.
*  node-relatkey = c_nodekey-root.
*  node-relatship = cl_gui_list_tree=>relat_last_child.
*  node-isfolder = 'X'.
*  APPEND node TO node_table.
*





  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-ZFORMC
                            c_nodekey-root.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-ZFORMC1
                            c_nodekey-root.

  PERFORM apeend_node TABLES node_table
                    USING c_nodekey-ZFORMD
                          c_nodekey-root.

  PERFORM apeend_node TABLES node_table
                     USING c_nodekey-ZFORME
                           c_nodekey-root.


  PERFORM apeend_node TABLES node_table
                    USING c_nodekey-ZFORMF
                          c_nodekey-root.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-ZFORMG
                            c_nodekey-root.

  PERFORM apeend_node TABLES node_table
                    USING c_nodekey-ZFORMH
                          c_nodekey-root .

  PERFORM apeend_node TABLES node_table
                   USING c_nodekey-ZFORMJ
                         c_nodekey-root .
*
*  zfpsl01
*  zfpsl02
*  zfpsl03




  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-ZFORMKP
                            c_nodekey-root.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-ZFORMKS
                            c_nodekey-root.
  PERFORM apeend_node TABLES node_table
                    USING c_nodekey-ZFORM_PSY
                          c_nodekey-root.

 PERFORM append_item TABLES item_table
                  USING c_nodekey-ZFORMC
                        'Narcotic Form C'.

  PERFORM append_item TABLES item_table
                  USING c_nodekey-ZFORMC1
                        'Narcotic Form C1'.

  PERFORM append_item TABLES item_table
                  USING c_nodekey-ZFORMd
                        'Narcotic Form D'.

  PERFORM append_item TABLES item_table
                  USING c_nodekey-ZFORMe
                        'Narcotic Form E'.

  PERFORM append_item TABLES item_table
                  USING c_nodekey-ZFORMF
                        'Narcotic Form F'.

  PERFORM append_item TABLES item_table
                  USING c_nodekey-ZFORMg
                        'Narcotic Form G'.

  PERFORM append_item TABLES item_table
                  USING c_nodekey-ZFORMh
                        'Narcotic Form H'.

  PERFORM append_item TABLES item_table
                  USING c_nodekey-ZFORMJ
                        'Narcotic Form J'.

  PERFORM append_item TABLES item_table
                  USING c_nodekey-ZFORMKP
                        'Narcotic Form K for purchase'.

 PERFORM append_item TABLES item_table
                  USING c_nodekey-ZFORMKS
                        'Narcotic Form K for sale'.

 PERFORM append_item TABLES item_table
                  USING c_nodekey-ZFORM_PSY
                        'Psychotropic Form'.


** Node with key 'Root'
*  CLEAR item.
*  item-node_key = c_nodekey-root.
*  item-item_name = '1'.                " Item with name '1'
*  item-class = cl_gui_list_tree=>item_class_text. " Text Item
*  " the with of the item is adjusted to its content (text)
*  item-alignment = cl_gui_list_tree=>align_auto.
*  " use proportional font for the item
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Export - Import Management System'.
*  APPEND item TO item_table.

** Node with key 'Child01'
*  CLEAR item.
*  item-node_key = c_nodekey-li.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Licenses'.
*  APPEND item TO item_table.
*
*  CLEAR item.
*  item-node_key = c_nodekey-liapp.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Application'.
*  APPEND item TO item_table.
*
*  CLEAR item.
*  item-node_key = c_nodekey-liappcr.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Create'.
*  item-t_image = '@15@'.
*  APPEND item TO item_table.
*
*  CLEAR item.
*  item-node_key = c_nodekey-liappch.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Change'.
*  item-t_image = '@15@'.
*  APPEND item TO item_table.
*
*  CLEAR item.
*  item-node_key = c_nodekey-liappdi.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Display'.
*  item-t_image = '@15@'.
*  APPEND item TO item_table.
*
**  CLEAR item.
**  item-node_key = c_nodekey-liapppr.
**  item-item_name = '1'.
**  item-class = cl_gui_list_tree=>item_class_text.
**  item-alignment = cl_gui_list_tree=>align_auto.
**  item-font = cl_gui_list_tree=>item_font_prop.
**  item-text = 'Print'.
**  item-t_image = '@15@'.
**  APPEND item TO item_table.
*
*  CLEAR item.
*  item-node_key = c_nodekey-lirec.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Receipt'.
*  APPEND item TO item_table.
*
**----------------------------------------------
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lireccr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lirecch
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lirecdi
*                             'Display'.
*
*  CLEAR item.
*  item-node_key = c_nodekey-lialr.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Advance License Revalidation'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lialrcr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lialrch
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lialrdi
*                             'Display'.
**  PERFORM append_item TABLES item_table
**                       USING c_nodekey-lialrpr
**                             'Print'.
***For the DFIA Revalidation
*  CLEAR item.
*  item-node_key = c_nodekey-lidfr.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Duty Free Import Authorization Revalidation'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lidfrcr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lidfrch
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lidfrdi
*                             'Display'.
**  PERFORM append_item TABLES item_table
**                       USING c_nodekey-lidfrpr
**                             'Print'.
*
***For the ADVL Enhancement
*  CLEAR item.
*  item-node_key = c_nodekey-liale.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Advance License Enhancement'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lialecr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lialech
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lialedi
*                             'Display'.
**  PERFORM append_item TABLES item_table
**                       USING c_nodekey-lialepr
**                             'Print'.
*
*  CLEAR item.
***Addition for DFIA enchancement node
*  item-node_key = c_nodekey-lidfe.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Duty Free Import Authorization Enhancement'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lidfecr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lidfech
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lidfedi
*                             'Display'.
**  PERFORM append_item TABLES item_table
**                       USING c_nodekey-lidfepr
**                             'Print'.
***End of addition
*  CLEAR item.
*
*  item-node_key = c_nodekey-lier.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Advanced License Enhancement Receipt'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-liercr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lierch
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lierdi
*                             'Display'.
*
***Addition for DFIA Enhancement Receipt
*  CLEAR item.
*
*  item-node_key = c_nodekey-lidf.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Duty Free Import Authorization Enhancement Receipt'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lidfcr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lidfch
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lidfdi
*                             'Display'.
*
***End
*  CLEAR item.
*  item-node_key = c_nodekey-lalrd.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Advance License Redemption'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lalrdcr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lalrdch
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lalrddi
*                             'Display'.
***ADDITION OF DFIA REDEMPTION
*
*  CLEAR item.
*  item-node_key = c_nodekey-ldfrd.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Duty Free Import Authorization Redemption'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-ldfrdcr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-ldfrdch
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-ldfrddi
*                             'Display'.
***End
*
*  CLEAR item.
*  item-node_key = c_nodekey-liep.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'EPCG License Redemption'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-liepcr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-liepch
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-liepdi
*                             'Display'.
*
*  CLEAR item.
*  item-node_key = c_nodekey-lides.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'DEPB Sale'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lidescr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lidesch
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lidesdi
*                             'Display'.
*
*  CLEAR item.
*  item-node_key = c_nodekey-lidep.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'DEPB Purchase'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lidepcr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lidepch
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lidepdi
*                             'Display'.
*
*  CLEAR item.
*  item-node_key = c_nodekey-livku.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'VKGUY Purchase'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-livkpcr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-livkpch
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-livkpdi
*                             'Display'.
*
*** Previous place for Export invoice close
*
** Node with key 'Child02'
*  CLEAR item.
*  item-node_key = c_nodekey-mm.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Master Data'.
*  APPEND item TO item_table.
*
*  CLEAR item.
*  item-node_key = c_nodekey-mmsi.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'SION'.
*  APPEND item TO item_table.
*
*  CLEAR item.
*  item-node_key = c_nodekey-fms.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'FMS'.
*  APPEND item TO item_table.
**
*  CLEAR item.
*  item-node_key = c_nodekey-fmsr.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'FMS RATE'.
*  APPEND item TO item_table.
*
**  Code Added on 4/6/13 by Teja for FPS
*  CLEAR item.
*  item-node_key = c_nodekey-fps.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'FPS'.
*  APPEND item TO item_table.
*
*  CLEAR item.
*  item-node_key = c_nodekey-fpsr.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'FPS RATE'.
*  APPEND item TO item_table.
**Code Ended
*
*  CLEAR item.
*  item-node_key = c_nodekey-sfis.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'SFIS'.
*  APPEND item TO item_table.
*
*  CLEAR item.
*  item-node_key = c_nodekey-sfisr.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'SFIS RATE'.
*  APPEND item TO item_table.
*
*
**  PERFORM append_item TABLES item_table
**                       USING c_nodekey-mmsi
**                             'SION'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-mmsicr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-mmsich
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-mmsidi
*                             'Display'.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-mmcp
*                             'Company Profile'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-mmpld
*                             'Plant Details'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-mmpod
*                             'Port Details'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-mmdmg
*                             'Define Mat. Group'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-mmamg
*                             'Assign Mat. Group'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-mmamgb
*                             'Assign Mat. Group (Bangladesh)'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-mmdhc
*                             'Define HS Code'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-mmamhc
*                             'Ass.Mat to HS Code'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-mmdm
*                             'DEPB Master'.
** CODE ADDED BY RAVI KIRAN FOR DBK AND EPCG
*  PERFORM append_item TABLES item_table
*                      USING c_nodekey-mmde
*                            'DBK Master'.
*  PERFORM append_item TABLES item_table
*                     USING c_nodekey-mmep
*                           'EPCG Master'.
** END ADDITION.
*
**  PERFORM append_item TABLES item_table
**                      USING c_nodekey-fms
**                            'FMS Rate Master'.
*
*  PERFORM append_item TABLES item_table
*                    USING c_nodekey-zfms01
*                          'FMS Rate Master Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-zfms02
*                             'FMS Rate Master Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-zfms03
*                             'FMS Rate Master Display'.
*
*  PERFORM append_item TABLES item_table
*                    USING c_nodekey-zcnty
*                          'FMS Country Master'.
*
*
*
*
*
*
*
**Added on 6/4/13 by Teja for FPS
*  PERFORM append_item TABLES item_table
*                    USING c_nodekey-zfpsl01
*                          'FPS Rate Master Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-zfpsl02
*                             'FPS Rate Master Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-zfpsl03
*                             'FPS Rate Master Display'.
*
*  PERFORM append_item TABLES item_table
*                   USING c_nodekey-zmatn
*                         'FPS Product Master'.
**
**
**  PERFORM append_item TABLES item_table
**                    USING c_nodekey-zmatn
**                          'FPS Product Master'.
** Code Ended
*
**  PERFORM append_item TABLES item_table
**                      USING c_nodekey-sfis
**                            'SFIS Rate Master'.
*
*  PERFORM append_item TABLES item_table
*                USING c_nodekey-zse01
*                      'SFIS Rate Master Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-zse02
*                             'SFIS Rate Master Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-zse03
*                             'SFIS Rate Master Display'.
*
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-mmbt
*                             'Benifit Types'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-mmem
*                             'Exchange Master'.
*
*
** FMS Purchase & sale
*  CLEAR item.
*  item-node_key = c_nodekey-lifms.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'FMS Sale'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lifmscr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lifmsch
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lifmsdi
*                             'Display'.
*
*  CLEAR item.
*  item-node_key = c_nodekey-lifmp.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'FMS Purchase'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lifmpcr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lifmpch
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lifmpdi
*                             'Display'.
*
** Process
*  CLEAR item.
*  item-node_key = c_nodekey-liful.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Export Invoice'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lifulcr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lifulch
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lifuldi
*                             'Display'.
*
*  CLEAR item.
*  item-node_key = c_nodekey-im.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Import'.
*  APPEND item TO item_table.
*
*  CLEAR item.
*  item-node_key = c_nodekey-liuti.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Utilization-Imports'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-liuticr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-liutich
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-liutidi
*                             'Display'.
** Duty Draw Back added on 28.01.2010
*
*  CLEAR item.
*  item-node_key = c_nodekey-liddb.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Duty Draw Back'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-liddbcr
*                             'Create'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-liddbch
*                             'Change'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-liddbdp
*                             'Display'.
*
**  end of addition
*** Shifted the Exp invoice close
*  CLEAR item.
*  item-node_key = c_nodekey-lieic.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Export Invoice Close'.
*  item-t_image = '@15@'.
*  APPEND item TO item_table.
*
*
** Node with key 'Child03'
*
*  CLEAR item.
*  item-node_key = c_nodekey-pr.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Export'. "before it was Process
*  APPEND item TO item_table.
*
*  CLEAR item.
*  item-node_key = c_nodekey-re.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Reports'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-reesr
*                             'Export Sales Register'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-reals
*                             'Advance License Status'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-reir
*                             'Imports Register'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-reie
*                             'Imports Entitlement'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-redls
*                             'DEPB License Status'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-realsu
*                             'Advance License Summary'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-redr
*                             'DBK Register'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-rets
*                             'Target + Status'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-regsr
*                             'EPCG Status Report - Imports'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-recsr
*                             'EPC Status Report'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-refdl
*                             'Files Due List'.
*
*  PERFORM append_item TABLES item_table
*                     USING c_nodekey-zfmsst
*                           'FMS License Status'.
*  PERFORM append_item TABLES item_table
*                     USING c_nodekey-zfpsst
*                           'FPS License Status'.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-reldl
*                             'License Due List'.
*  PERFORM append_item TABLES item_table
*                     USING c_nodekey-zsepcg
*                           'EPCG Due Amount - Exports'.
*
** Node with key 'Child04'
*  CLEAR item.
*  item-node_key = c_nodekey-doc.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Documents'.
*  APPEND item TO item_table.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-dci
*                             'Commercial Invoice'.
*
**  PERFORM append_item TABLES item_table
**                       USING c_nodekey-dpinv
**                             'Preshipment Invoice'.
*
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-dpl
*                             'Packing List'.
***  Code Commented on 23/12/13 by Teja
****  PERFORM append_item TABLES item_table
****                       USING c_nodekey-dbrc
****                             'Bank Realisation Certificate'.
***  Comment Ended
**--BRC Deemed Exports Added on 27.01.2011
*  PERFORM append_item TABLES item_table
*                     USING c_nodekey-brcde
*                           'BRC Deemed Exports'.
**--Ended
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-dbai
*                             'Bank Attested Invoice'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-dboe
*                             'Bill of Exchange'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-dboe1
*                             'Bill of Exchange 1'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-dboe2
*                            'Bill of Exchange 2'.
***  Code Commented by Teja on 23/12/13
****  PERFORM append_item TABLES item_table
****                       USING c_nodekey-dcci
****                             'Canada Customer Invoice'.
****  PERFORM append_item TABLES item_table
****                       USING c_nodekey-dic
****                             'Insurance Certificate'.
***  Comment Ended
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-dcof
*                             'Certificate of Origin'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-dgsp
*                             'GSP'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-dgspb
*                             'GSP Back'.
ENDFORM.                    " BUILD_NODE_AND_ITEM_TABLE
*&---------------------------------------------------------------------*
*&      Form  apeend_node
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM apeend_node TABLES node_table TYPE treev_ntab
                 USING c_node   TYPE tv_nodekey
                       c_parent TYPE tv_nodekey.
  DATA: node TYPE treev_node.
  CLEAR node.
  node-node_key = c_node.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_parent.
  node-relatship = cl_gui_list_tree=>relat_last_child.
*  node-isfolder = 'X'.
  APPEND node TO node_table.

ENDFORM.                    " apeend_node
*&---------------------------------------------------------------------*
*&      Form  append_ITEM
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_ITEM  text
*      -->P_C_NODEKEY_LIFUL  text
*----------------------------------------------------------------------*
FORM append_item  TABLES item_table STRUCTURE mtreeitm
                  USING  c_node TYPE tv_nodekey
                         text   TYPE mtreeitm-text.
  DATA : item TYPE mtreeitm.
  CLEAR item.
  item-node_key = c_node.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = text.
  item-t_image = '@15@'.
  APPEND item TO item_table.

ENDFORM.                    " append_ITEM
*&---------------------------------------------------------------------*
*&      Form  handle_node
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_G_NODE_KEY  text
*----------------------------------------------------------------------*
FORM handle_node  USING g_node_key TYPE tv_nodekey.

  DATA : temp_code TYPE char10.

  CASE g_node_key.

    WHEN 'ZFORMC'.
      temp_code = 'ZFORMC'.
    WHEN 'ZFORMC1'.
      temp_code = 'ZFORMC1'.
    WHEN 'ZFORMD'.
      temp_code = 'ZFORMD'.
    WHEN 'ZFORME'.
      temp_code = 'ZFORME'.
    WHEN 'ZFORMF'.
      temp_code = 'ZFORMF'.
    WHEN 'ZFORMG'.
      temp_code = 'ZFORMG'.
    WHEN 'ZFORMH'.
      temp_code = 'ZFORMH'.
    WHEN 'ZFORMJ'.
      temp_code = 'ZFORMJ'.
    WHEN 'ZFORMKP'.
      temp_code = 'ZFORMKP'.
    WHEN 'ZFORMKS'.
      temp_code = 'ZFORMKS'.
    WHEN 'ZFORM_PSY'.
      temp_code = 'ZFORM_PSY'.

ENDCASE.






if g_node_key = 'ZFORMC'.
    CALL TRANSACTION 'ZFORMC'.
  ENDIF.

  IF g_node_key = 'ZFORMC1'.
    CALL TRANSACTION 'ZFORMC1'.
  ENDIF.

  IF g_node_key = 'ZFORMD'.
    CALL TRANSACTION 'ZFORMD'.
  ENDIF.

  IF g_node_key = 'ZFORME'.
    CALL TRANSACTION 'ZFORME'.
  ENDIF.

  IF g_node_key = 'ZFORMF'.
    CALL TRANSACTION 'ZFORMF'.
  ENDIF.

  IF g_node_key = 'ZFORMG'.
    CALL TRANSACTION 'ZFORMG'.
  ENDIF.

  IF g_node_key = 'ZFORMH'.
    CALL TRANSACTION 'ZFORMH'.
  ENDIF.

*  Duty Draw Back added on 28.01.2010

  IF g_node_key = 'ZFORMJ'.
    CALL TRANSACTION 'ZFORMJ'.
  ENDIF.

  IF g_node_key = 'ZFORMKP'.
    CALL TRANSACTION 'ZFORMKP'.
  ENDIF.

  IF g_node_key = 'ZFORMKS'.
    CALL TRANSACTION 'ZFORMKS'.
  ENDIF.



  IF g_node_key = 'ZFORM_PSY'.
    CALL TRANSACTION 'ZFORM_PSY'.
  ENDIF.
ENDFORM.                    " handle_node--------------------*
