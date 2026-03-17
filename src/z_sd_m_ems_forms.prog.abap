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
        events     TYPE cntl_simple_events,
        event      TYPE cntl_simple_event.

* create a container for the tree control
  CREATE OBJECT g_custom_container
    EXPORTING      " the container is linked to the custom control with the
      " name 'TREE_CONTAINER' on the dynpro
      container_name              = 'TREE_CONTAINER'
    EXCEPTIONS
      cntl_error                  = 1
      cntl_system_error           = 2
      create_error                = 3
      lifetime_error              = 4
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

* Node with key for master data
* Node with key 'Child02'
  CLEAR node.
  node-node_key = c_nodekey-mm.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-root.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  CLEAR node.
  node-node_key = c_nodekey-mmsi.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-mm.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  CLEAR node.
  node-node_key = c_nodekey-fms.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-mm.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  CLEAR node.
  node-node_key = c_nodekey-fmsr.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-fms.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  CLEAR node.
  node-node_key = c_nodekey-fps.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-mm.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  CLEAR node.
  node-node_key = c_nodekey-fpsr.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-fps.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.



  CLEAR node.
  node-node_key = c_nodekey-sfis.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-mm.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.
  CLEAR node.
  node-node_key = c_nodekey-sfisr.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-sfis.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.


  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-zfms01
                            c_nodekey-fmsr.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-zfms02
                            c_nodekey-fmsr.

  PERFORM apeend_node TABLES node_table
                    USING c_nodekey-zfms03
                          c_nodekey-fmsr.

  PERFORM apeend_node TABLES node_table
                     USING c_nodekey-zcnty
                           c_nodekey-fms.


  PERFORM apeend_node TABLES node_table
                    USING c_nodekey-zfpsl01
                          c_nodekey-fpsr.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-zfpsl02
                            c_nodekey-fpsr.

  PERFORM apeend_node TABLES node_table
                    USING c_nodekey-zfpsl03
                          c_nodekey-fpsr.

  PERFORM apeend_node TABLES node_table
                   USING c_nodekey-zmatn
                         c_nodekey-fps.
*
*  zfpsl01
*  zfpsl02
*  zfpsl03




  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-zse01
                            c_nodekey-sfisr.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-zse02
                            c_nodekey-sfisr.
  PERFORM apeend_node TABLES node_table
                    USING c_nodekey-zse03
                          c_nodekey-sfisr.


  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-mmsicr
                            c_nodekey-mmsi.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-mmsich
                            c_nodekey-mmsi.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-mmsidi
                            c_nodekey-mmsi.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-mmcp
                            c_nodekey-mm.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-mmpld
                            c_nodekey-mm.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-mmpod
                            c_nodekey-mm.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-mmdmg
                            c_nodekey-mm.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-mmamg
                            c_nodekey-mm.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-mmamgb
                            c_nodekey-mm.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-mmdhc
                            c_nodekey-mm.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-mmamhc
                            c_nodekey-mm.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-mmdm
                            c_nodekey-mm.
* CODE ADDED BY RAVI FOR DBK AND EPCG
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-mmde
                            c_nodekey-mm.
  PERFORM apeend_node TABLES node_table
                    USING c_nodekey-mmep
                          c_nodekey-mm.
*  BREAK-POINT.

  " BOC Added by Rajesh_Rathod on 11/09/2023
  PERFORM apeend_node TABLES node_table
               USING c_nodekey-mmrt
                     c_nodekey-mm.
  " EOC Added by Rajesh_Rathod on 11/09/2023

*  END ADDITION
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-mmbt
                            c_nodekey-mm.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-mmem
                            c_nodekey-mm.



* Node with key 'Child01'
  CLEAR node.
  node-node_key = c_nodekey-li.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-root.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  CLEAR node.
  node-node_key = c_nodekey-liapp.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-li.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  CLEAR node.
  node-node_key = c_nodekey-liappcr.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-liapp.
  node-relatship = cl_gui_list_tree=>relat_last_child.
*  node-isfolder = 'X'.
  APPEND node TO node_table.

  CLEAR node.
  node-node_key = c_nodekey-liappch.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-liapp.
  node-relatship = cl_gui_list_tree=>relat_last_child.
*  node-isfolder = 'X'.
  APPEND node TO node_table.

  CLEAR node.
  node-node_key = c_nodekey-liappdi.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-liapp.
  node-relatship = cl_gui_list_tree=>relat_last_child.
*  node-isfolder = 'X'.
  APPEND node TO node_table.

  CLEAR node.
*  node-node_key = c_nodekey-liapppr.
*  " Key of the node
*  " Node is inserted as child of the node with key 'Root'.
*  node-relatkey = c_nodekey-liapp.
*  node-relatship = cl_gui_list_tree=>relat_last_child.
**  node-isfolder = 'X'.
*  APPEND node TO node_table.
*  CLEAR node.
  node-node_key = c_nodekey-lirec.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-li.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lireccr
                            c_nodekey-lirec.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lirecch
                            c_nodekey-lirec.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lirecdi
                            c_nodekey-lirec.  .


  CLEAR node.
  node-node_key = c_nodekey-lialr.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-li.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lialrcr
                            c_nodekey-lialr.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lialrch
                            c_nodekey-lialr.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lialrdi
                            c_nodekey-lialr.
*  PERFORM apeend_node TABLES node_table
*                      USING c_nodekey-lialrpr
*                            c_nodekey-lialr.

  CLEAR node.
**DFIA Revalidation
  node-node_key = c_nodekey-lidfr.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-li.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lidfrcr
                            c_nodekey-lidfr.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lidfrch
                            c_nodekey-lidfr.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lidfrdi
                            c_nodekey-lidfr.
*  PERFORM apeend_node TABLES node_table
*                      USING c_nodekey-lidfrpr
*                            c_nodekey-lidfr.
**End
  CLEAR node.
**ADVL Enhancement
  node-node_key = c_nodekey-liale.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-li.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lialecr
                            c_nodekey-liale.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lialech
                            c_nodekey-liale.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lialedi
                            c_nodekey-liale.
*  PERFORM apeend_node TABLES node_table
*                      USING c_nodekey-lialepr
*                            c_nodekey-liale.
**End
  CLEAR node.
**Addition for extra node license enhancement DFIA
  node-node_key = c_nodekey-lidfe.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-li.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lidfecr
                            c_nodekey-lidfe.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lidfech
                            c_nodekey-lidfe.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lidfedi
                            c_nodekey-lidfe.
*  PERFORM apeend_node TABLES node_table
*                      USING c_nodekey-lidfepr
*                            c_nodekey-lidfe.

  CLEAR node.



  node-node_key = c_nodekey-lier.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-li.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-liercr
                            c_nodekey-lier.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lierch
                            c_nodekey-lier.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lierdi
                            c_nodekey-lier.

**Addition for DFIA Enhancement Receipt
  CLEAR node.

  node-node_key = c_nodekey-lidf.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-li.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lidfcr
                            c_nodekey-lidf.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lidfch
                            c_nodekey-lidf.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lidfdi
                            c_nodekey-lidf.

**End
  CLEAR node.
  node-node_key = c_nodekey-lalrd.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-li.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lalrdcr
                            c_nodekey-lalrd.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lalrdch
                            c_nodekey-lalrd.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lalrddi
                            c_nodekey-lalrd.
**Addition for DFIA Redemption
  CLEAR node.
  node-node_key = c_nodekey-ldfrd.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-li.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-ldfrdcr
                            c_nodekey-ldfrd.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-ldfrdch
                            c_nodekey-ldfrd.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-ldfrddi
                            c_nodekey-ldfrd.


**End
  CLEAR node.
  node-node_key = c_nodekey-liep.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-li.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-liepcr
                            c_nodekey-liep.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-liepch
                            c_nodekey-liep.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-liepdi
                            c_nodekey-liep.


**Previous place for export invoice close apeend node

  CLEAR node.
  node-node_key = c_nodekey-pr.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-root.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  CLEAR node.
  node-node_key = c_nodekey-liful.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-pr.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lifulcr
                            c_nodekey-liful.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lifulch
                            c_nodekey-liful.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lifuldi
                            c_nodekey-liful.



  CLEAR node.
  node-node_key = c_nodekey-lieic.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-pr.
  node-relatship = cl_gui_list_tree=>relat_last_child.
*  node-isfolder = 'X'.
  APPEND node TO node_table.


  CLEAR node.
  node-node_key = c_nodekey-lides.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-li.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lidescr
                            c_nodekey-lides.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lidesch
                            c_nodekey-lides.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lidesdi
                            c_nodekey-lides.

  CLEAR node.
  node-node_key = c_nodekey-lidep.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-li.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lidepcr
                            c_nodekey-lidep.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lidepch
                            c_nodekey-lidep.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lidepdi
                            c_nodekey-lidep.



  CLEAR node.
  node-node_key = c_nodekey-lifms.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-li.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lifmscr
                            c_nodekey-lifms.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lifmsch
                            c_nodekey-lifms.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lifmsdi
                            c_nodekey-lifms.

  CLEAR node.
  node-node_key = c_nodekey-lifmp.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-li.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lifmpcr
                            c_nodekey-lifmp.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lifmpch
                            c_nodekey-lifmp.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-lifmpdi
                            c_nodekey-lifmp.

  CLEAR node.
  node-node_key = c_nodekey-livku.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-li.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-livkpcr
                            c_nodekey-livku.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-livkpch
                            c_nodekey-livku.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-livkpdi
                            c_nodekey-livku.

*Node for imports
  CLEAR node.
  node-node_key = c_nodekey-im.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-root.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  CLEAR node.
  node-node_key = c_nodekey-liuti.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-im.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-liuticr
                            c_nodekey-liuti.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-liutich
                            c_nodekey-liuti.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-liutidi
                            c_nodekey-liuti.
*   node for Duty Draw Back added on 28.01.2010
  CLEAR node.
  node-node_key = c_nodekey-liddb.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-im.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-liddbcr
                            c_nodekey-liddb.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-liddbch
                            c_nodekey-liddb.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-liddbdp
                            c_nodekey-liddb.

*  end of addition.
* Node with key 'Child04'
  CLEAR node.
  node-node_key = c_nodekey-doc.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-root.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-dci
                            c_nodekey-doc.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-dpl
                            c_nodekey-doc.
**  Code Commented on 23/12/13 by Teja as per Requirement
***  PERFORM apeend_node TABLES node_table
***                      USING c_nodekey-dbrc
***                            c_nodekey-doc.
**  Comented End
*--BRC Deemed Exports Added on 27.01.2011
  PERFORM apeend_node TABLES node_table
                     USING c_nodekey-brcde
                           c_nodekey-doc.
*--Ended
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-dbai
                            c_nodekey-doc.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-dboe
                            c_nodekey-doc.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-dboe1
                            c_nodekey-doc.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-dboe2
                            c_nodekey-doc.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-zaxbl
                            c_nodekey-doc.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-zsbic
                            c_nodekey-doc.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-zsbic1
                            c_nodekey-doc.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-zsbiu
                            c_nodekey-doc.
**  Code Commented by Teja on 23/12/13
***  PERFORM apeend_node TABLES node_table
***                      USING c_nodekey-dcci
***                            c_nodekey-doc.
***  PERFORM apeend_node TABLES node_table
***                      USING c_nodekey-dic
***                            c_nodekey-doc.
**  Comment Ended
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-dcof
                            c_nodekey-doc.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-dgsp
                            c_nodekey-doc.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-dgspb
                            c_nodekey-doc.


* Node with key 'Child03'
  CLEAR node.
  node-node_key = c_nodekey-re.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-root.
  node-relatship = cl_gui_list_tree=>relat_last_child.
  node-isfolder = 'X'.
  APPEND node TO node_table.

  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-reesr
                            c_nodekey-re.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-reals
                            c_nodekey-re.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-reir
                            c_nodekey-re.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-reie
                            c_nodekey-re.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-redls
                            c_nodekey-re.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-realsu
                            c_nodekey-re.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-redr
                            c_nodekey-re.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-rets
                            c_nodekey-re.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-regsr
                            c_nodekey-re.
  PERFORM apeend_node TABLES node_table
                      USING c_nodekey-recsr
                            c_nodekey-re.
  PERFORM apeend_node TABLES node_table
                   USING c_nodekey-zfmsst
                         c_nodekey-re.
  PERFORM apeend_node TABLES node_table
                     USING c_nodekey-zsepcg
                           c_nodekey-re.
  PERFORM apeend_node TABLES node_table
                  USING c_nodekey-zfpsst
                        c_nodekey-re.

  CLEAR node.
  node-node_key = c_nodekey-refdl.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-re.
  node-relatship = cl_gui_list_tree=>relat_last_child.
*  node-isfolder = 'X'.
  APPEND node TO node_table.

  CLEAR node.
  node-node_key = c_nodekey-reldl.
  " Key of the node
  " Node is inserted as child of the node with key 'Root'.
  node-relatkey = c_nodekey-re.
  node-relatship = cl_gui_list_tree=>relat_last_child.
*  node-isfolder = 'X'.
  APPEND node TO node_table.
* The items of the nodes:


* Node with key 'Root'
  CLEAR item.
  item-node_key = c_nodekey-root.
  item-item_name = '1'.                " Item with name '1'
  item-class = cl_gui_list_tree=>item_class_text. " Text Item
  " the with of the item is adjusted to its content (text)
  item-alignment = cl_gui_list_tree=>align_auto.
  " use proportional font for the item
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Export - Import Management System'.
  APPEND item TO item_table.

* Node with key 'Child01'
  CLEAR item.
  item-node_key = c_nodekey-li.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Licenses'.
  APPEND item TO item_table.

  CLEAR item.
  item-node_key = c_nodekey-liapp.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Application'.
  APPEND item TO item_table.

  CLEAR item.
  item-node_key = c_nodekey-liappcr.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Create'.
  item-t_image = '@15@'.
  APPEND item TO item_table.

  CLEAR item.
  item-node_key = c_nodekey-liappch.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Change'.
  item-t_image = '@15@'.
  APPEND item TO item_table.

  CLEAR item.
  item-node_key = c_nodekey-liappdi.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Display'.
  item-t_image = '@15@'.
  APPEND item TO item_table.

*  CLEAR item.
*  item-node_key = c_nodekey-liapppr.
*  item-item_name = '1'.
*  item-class = cl_gui_list_tree=>item_class_text.
*  item-alignment = cl_gui_list_tree=>align_auto.
*  item-font = cl_gui_list_tree=>item_font_prop.
*  item-text = 'Print'.
*  item-t_image = '@15@'.
*  APPEND item TO item_table.

  CLEAR item.
  item-node_key = c_nodekey-lirec.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Receipt'.
  APPEND item TO item_table.

*----------------------------------------------
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lireccr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lirecch
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lirecdi
                             'Display'.

  CLEAR item.
  item-node_key = c_nodekey-lialr.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Advance License Revalidation'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-lialrcr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lialrch
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lialrdi
                             'Display'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lialrpr
*                             'Print'.
**For the DFIA Revalidation
  CLEAR item.
  item-node_key = c_nodekey-lidfr.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Duty Free Import Authorization Revalidation'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-lidfrcr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lidfrch
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lidfrdi
                             'Display'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lidfrpr
*                             'Print'.

**For the ADVL Enhancement
  CLEAR item.
  item-node_key = c_nodekey-liale.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Advance License Enhancement'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-lialecr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lialech
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lialedi
                             'Display'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lialepr
*                             'Print'.

  CLEAR item.
**Addition for DFIA enchancement node
  item-node_key = c_nodekey-lidfe.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Duty Free Import Authorization Enhancement'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-lidfecr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lidfech
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lidfedi
                             'Display'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-lidfepr
*                             'Print'.
**End of addition
  CLEAR item.

  item-node_key = c_nodekey-lier.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Advanced License Enhancement Receipt'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-liercr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lierch
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lierdi
                             'Display'.

**Addition for DFIA Enhancement Receipt
  CLEAR item.

  item-node_key = c_nodekey-lidf.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Duty Free Import Authorization Enhancement Receipt'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-lidfcr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lidfch
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lidfdi
                             'Display'.

**End
  CLEAR item.
  item-node_key = c_nodekey-lalrd.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Advance License Redemption'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-lalrdcr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lalrdch
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lalrddi
                             'Display'.
**ADDITION OF DFIA REDEMPTION

  CLEAR item.
  item-node_key = c_nodekey-ldfrd.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Duty Free Import Authorization Redemption'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-ldfrdcr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-ldfrdch
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-ldfrddi
                             'Display'.
**End

  CLEAR item.
  item-node_key = c_nodekey-liep.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'EPCG License Redemption'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-liepcr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-liepch
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-liepdi
                             'Display'.

  CLEAR item.
  item-node_key = c_nodekey-lides.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'DEPB Sale'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-lidescr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lidesch
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lidesdi
                             'Display'.

  CLEAR item.
  item-node_key = c_nodekey-lidep.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'DEPB Purchase'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-lidepcr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lidepch
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lidepdi
                             'Display'.

  CLEAR item.
  item-node_key = c_nodekey-livku.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'VKGUY Purchase'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-livkpcr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-livkpch
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-livkpdi
                             'Display'.

** Previous place for Export invoice close

* Node with key 'Child02'
  CLEAR item.
  item-node_key = c_nodekey-mm.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Master Data'.
  APPEND item TO item_table.

  CLEAR item.
  item-node_key = c_nodekey-mmsi.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'SION'.
  APPEND item TO item_table.

  CLEAR item.
  item-node_key = c_nodekey-fms.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'FMS'.
  APPEND item TO item_table.
*
  CLEAR item.
  item-node_key = c_nodekey-fmsr.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'FMS RATE'.
  APPEND item TO item_table.

*  Code Added on 4/6/13 by Teja for FPS
  CLEAR item.
  item-node_key = c_nodekey-fps.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'FPS'.
  APPEND item TO item_table.

  CLEAR item.
  item-node_key = c_nodekey-fpsr.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'FPS RATE'.
  APPEND item TO item_table.
*Code Ended

  CLEAR item.
  item-node_key = c_nodekey-sfis.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'SFIS'.
  APPEND item TO item_table.

  CLEAR item.
  item-node_key = c_nodekey-sfisr.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'SFIS RATE'.
  APPEND item TO item_table.


*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-mmsi
*                             'SION'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-mmsicr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-mmsich
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-mmsidi
                             'Display'.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-mmcp
                             'Company Profile'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-mmpld
                             'Plant Details'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-mmpod
                             'Port Details'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-mmdmg
                             'Define Mat. Group'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-mmamg
                             'Assign Mat. Group'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-mmamgb
                             'Assign Mat. Group (Bangladesh)'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-mmdhc
                             'Define HS Code'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-mmamhc
                             'Ass.Mat to HS Code'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-mmdm
                             'DEPB Master'.
* CODE ADDED BY RAVI KIRAN FOR DBK AND EPCG
  PERFORM append_item TABLES item_table
                      USING c_nodekey-mmde
                            'DBK Master'.

  " BOC Added by Rajesh_Rathod on 11.09.2023

  PERFORM append_item TABLES item_table
                    USING c_nodekey-mmrt
                          'RODTEP Master'.

  " EOC Added by Rajesh_Rathod on 11.09.2023


  PERFORM append_item TABLES item_table
                     USING c_nodekey-mmep
                           'EPCG Master'.
* END ADDITION.

*  PERFORM append_item TABLES item_table
*                      USING c_nodekey-fms
*                            'FMS Rate Master'.

  PERFORM append_item TABLES item_table
                    USING c_nodekey-zfms01
                          'FMS Rate Master Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-zfms02
                             'FMS Rate Master Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-zfms03
                             'FMS Rate Master Display'.

  PERFORM append_item TABLES item_table
                    USING c_nodekey-zcnty
                          'FMS Country Master'.







*Added on 6/4/13 by Teja for FPS
  PERFORM append_item TABLES item_table
                    USING c_nodekey-zfpsl01
                          'FPS Rate Master Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-zfpsl02
                             'FPS Rate Master Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-zfpsl03
                             'FPS Rate Master Display'.

  PERFORM append_item TABLES item_table
                   USING c_nodekey-zmatn
                         'FPS Product Master'.
*
*
*  PERFORM append_item TABLES item_table
*                    USING c_nodekey-zmatn
*                          'FPS Product Master'.
* Code Ended

*  PERFORM append_item TABLES item_table
*                      USING c_nodekey-sfis
*                            'SFIS Rate Master'.

  PERFORM append_item TABLES item_table
                USING c_nodekey-zse01
                      'SFIS Rate Master Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-zse02
                             'SFIS Rate Master Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-zse03
                             'SFIS Rate Master Display'.


  PERFORM append_item TABLES item_table
                       USING c_nodekey-mmbt
                             'Benifit Types'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-mmem
                             'Exchange Master'.


* FMS Purchase & sale
  CLEAR item.
  item-node_key = c_nodekey-lifms.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'FMS Sale'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-lifmscr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lifmsch
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lifmsdi
                             'Display'.

  CLEAR item.
  item-node_key = c_nodekey-lifmp.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'FMS Purchase'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-lifmpcr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lifmpch
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lifmpdi
                             'Display'.

* Process
  CLEAR item.
  item-node_key = c_nodekey-liful.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Export Invoice'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-lifulcr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lifulch
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-lifuldi
                             'Display'.

  CLEAR item.
  item-node_key = c_nodekey-im.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Import'.
  APPEND item TO item_table.

  CLEAR item.
  item-node_key = c_nodekey-liuti.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Utilization-Imports'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-liuticr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-liutich
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-liutidi
                             'Display'.
* Duty Draw Back added on 28.01.2010

  CLEAR item.
  item-node_key = c_nodekey-liddb.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Duty Draw Back'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-liddbcr
                             'Create'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-liddbch
                             'Change'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-liddbdp
                             'Display'.

*  end of addition
** Shifted the Exp invoice close
  CLEAR item.
  item-node_key = c_nodekey-lieic.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Export Invoice Close'.
  item-t_image = '@15@'.
  APPEND item TO item_table.


* Node with key 'Child03'

  CLEAR item.
  item-node_key = c_nodekey-pr.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Export'. "before it was Process
  APPEND item TO item_table.

  CLEAR item.
  item-node_key = c_nodekey-re.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Reports'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-reesr
                             'Export Sales Register'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-reals
                             'Advance License Status'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-reir
                             'Imports Register'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-reie
                             'Imports Entitlement'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-redls
                             'DEPB License Status'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-realsu
                             'Advance License Summary'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-redr
                             'DBK Register'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-rets
                             'Target + Status'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-regsr
                             'EPCG Status Report - Imports'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-recsr
                             'EPC Status Report'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-refdl
                             'Files Due List'.

  PERFORM append_item TABLES item_table
                     USING c_nodekey-zfmsst
                           'FMS License Status'.
  PERFORM append_item TABLES item_table
                     USING c_nodekey-zfpsst
                           'FPS License Status'.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-reldl
                             'License Due List'.
  PERFORM append_item TABLES item_table
                     USING c_nodekey-zsepcg
                           'EPCG Due Amount - Exports'.

* Node with key 'Child04'
  CLEAR item.
  item-node_key = c_nodekey-doc.
  item-item_name = '1'.
  item-class = cl_gui_list_tree=>item_class_text.
  item-alignment = cl_gui_list_tree=>align_auto.
  item-font = cl_gui_list_tree=>item_font_prop.
  item-text = 'Documents'.
  APPEND item TO item_table.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-dci
                             'Commercial Invoice'.

*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-dpinv
*                             'Preshipment Invoice'.

  PERFORM append_item TABLES item_table
                       USING c_nodekey-dpl
                             'Packing List'.
**  Code Commented on 23/12/13 by Teja
***  PERFORM append_item TABLES item_table
***                       USING c_nodekey-dbrc
***                             'Bank Realisation Certificate'.
**  Comment Ended
*--BRC Deemed Exports Added on 27.01.2011
  PERFORM append_item TABLES item_table
                     USING c_nodekey-brcde
                           'BRC Deemed Exports'.
*--Ended
  PERFORM append_item TABLES item_table
                       USING c_nodekey-dbai
                             'Bank Attested Invoice'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-dboe
                             'Bill of Exchange'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-dboe1
                             'Bill of Exchange 1'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-dboe2
                            'Bill of Exchange 2'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-zaxbl
                            'Axis Logment'.
  PERFORM append_item TABLES item_table
                      USING c_nodekey-zsbic
                           'SBI Logment Cover Letter Collection'.
  PERFORM append_item TABLES item_table
                      USING c_nodekey-zsbic1
                           'SBI Logment Cover Letter Advance'.
  PERFORM append_item TABLES item_table
                      USING c_nodekey-zsbiu
                           'SBI Logment Undertaking'.
*  PERFORM append_item TABLES item_table
*                       USING c_nodekey-zsbil
*                            'SBI Logment'.
**  Code Commented by Teja on 23/12/13
***  PERFORM append_item TABLES item_table
***                       USING c_nodekey-dcci
***                             'Canada Customer Invoice'.
***  PERFORM append_item TABLES item_table
***                       USING c_nodekey-dic
***                             'Insurance Certificate'.
**  Comment Ended
  PERFORM append_item TABLES item_table
                       USING c_nodekey-dcof
                             'Certificate of Origin'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-dgsp
                             'GSP'.
  PERFORM append_item TABLES item_table
                       USING c_nodekey-dgspb
                             'GSP Back'.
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

    WHEN 'LIAPPCR'.
      temp_code = 'APCR'.
    WHEN 'LIAPPCH'.
      temp_code = 'APCH'.
    WHEN 'LIAPPDI'.
      temp_code = 'APDP'.
    WHEN 'LIAPPPR'.
      temp_code = 'APPT'.
    WHEN 'LIRECCR'.
      temp_code = 'RVCR'.
    WHEN 'LIRECCH'.
      temp_code = 'RVCH'.
    WHEN 'LIRECDI'.
      temp_code = 'RVDP'.
    WHEN 'LALRDCR'.
      temp_code = 'RCREAT'.
    WHEN 'LALRDCH'.
      temp_code = 'RCHANG'.
    WHEN 'LALRDDI'.
      temp_code = 'RDISP'.
    WHEN 'LIEPCR'.
      temp_code = 'ERECR'.
    WHEN 'LIEPCH'.
      temp_code = 'ERECH'.
    WHEN 'LIEPDI'.
      temp_code = 'EREDP'.
    WHEN 'LIDESCR'.
      temp_code = 'SALECR'.
    WHEN 'LIDESCH'.
      temp_code = 'SALECH'.
    WHEN 'LIDESDI'.
      temp_code = 'SALEDP'.
    WHEN 'LIDEPCH'.
      temp_code = 'DPURCH'.
    WHEN 'LIDEPDI'.
      temp_code = 'DPURDP'.
    WHEN 'LIDEPCR'.
      temp_code = 'DPURCR'.
    WHEN 'LIVKPCH'.
      temp_code = 'VPURCH'.
    WHEN 'LIVKPDI'.
      temp_code = 'VPURDP'.
    WHEN 'LIVKPCR'.
      temp_code = 'VPURCR'.
    WHEN 'LIFULCR'.
      temp_code = 'UTCR'.
    WHEN 'LIFULCH'.
      temp_code = 'UTCH'.
    WHEN 'LIFULDI'.
      temp_code = 'UTDP'.
    WHEN 'LIUTICR'.
      temp_code = 'IMCR'.
    WHEN 'LIUTICH'.
      temp_code = 'IMCH'.
    WHEN 'LIUTIDI'.
      temp_code = 'IMDP'.
    WHEN 'LIALRCR'.
      temp_code = 'ALRCR'.
    WHEN 'LIALRCH'.
      temp_code = 'ALRCH'.
    WHEN 'LIALRDI'.
      temp_code = 'ALRDP'.
    WHEN 'LIALRPR'.
      temp_code = 'ALRPT'.
    WHEN 'LIALECR'.
      temp_code = 'ALECR'.
    WHEN 'LIALECH'.
      temp_code = 'ALECH'.
    WHEN 'LIALEDI'.
      temp_code = 'ALEDP'.
    WHEN 'LIALEPR'.
      temp_code = 'ALEPT'.
    WHEN 'LIERCR'.
      temp_code = 'ALERC'.
    WHEN 'LIERCH'.
      temp_code = 'ALERM'.
    WHEN 'LIERDP'.
      temp_code = 'ALERD'.
    WHEN 'LIEIC'.
      temp_code = 'EXINCL'.
    WHEN 'MMSICR'.
      temp_code = 'SNCR'.
    WHEN 'MMSICH'.
      temp_code = 'SNCH'.
    WHEN 'MMSIDI'.
      temp_code = 'SNDP'.

*     WHEN 'MMSICR'.
*      temp_code = 'SNCR'.
*    WHEN 'MMSICH'.
*      temp_code = 'SNCH'.
*    WHEN 'MMSIDI'.
*      temp_code = 'SNDP'.

    WHEN 'LIFMSCR'.
      temp_code = 'FSALECR'.
    WHEN 'LIFMSCH'.
      temp_code = 'FSALECH'.
    WHEN 'LIFMSDI'.
      temp_code = 'FSALEDP'.
    WHEN 'LIFMPCH'.
      temp_code = 'FPURCH'.
    WHEN 'LIFMPDI'.
      temp_code = 'FPURDP'.
    WHEN 'LIFMPCR'.
      temp_code = 'FPURCR'.

    WHEN 'MMCP'.
      temp_code = 'PROF'.
    WHEN 'MMPLD'.
      temp_code = 'PLANT'.
    WHEN 'MMPOD'.
      temp_code = 'PORT'.
    WHEN 'MMDMG'.
      temp_code = 'DMAT'.
    WHEN 'MMAMG'.
      temp_code = 'AMAT'.
    WHEN 'MMDHC'.
      temp_code = 'HSC'.
    WHEN 'MMAMHC'.
      temp_code = 'MHSC'.
    WHEN 'MMDM'.
      temp_code = 'DEPB'.
    WHEN 'MMDE'.
      temp_code = 'DBK'.

      " + BOC added By Rajesh_Rathod onn 11/09/2023
    WHEN 'MMRT'.
      temp_code = 'RODTEP'.
      " + EOC added By Rajesh_Rathod onn 11/09/2023

    WHEN 'MMEP'.
      temp_code = 'EPCG'.
    WHEN 'MMBT'.
      temp_code = 'LICTYP'.
    WHEN 'MMEM'.
      temp_code = 'EXMAST'.
    WHEN 'REESR'.
      temp_code = 'EXREP'.
    WHEN 'REALS'.
      temp_code = 'ADVST'.
    WHEN 'REIR'.
      temp_code = 'IMREG'.
    WHEN 'REIE'.
      temp_code = 'IMENT'.
    WHEN 'REDLS'.
      temp_code = 'DEPST'.
    WHEN 'REALSU'.
      temp_code = 'ADVLSUM'.
    WHEN 'REDR'.
      temp_code = 'DBKSR'.
    WHEN 'RETS'.
      temp_code = 'TARGET'.
    WHEN 'REGSR'.
      temp_code = 'EPCGS'.
    WHEN 'REGSR'.
      temp_code = 'ZSEPCG'.
    WHEN 'RECSR'.
      temp_code = 'EPCS'.
    WHEN 'DCI'.
      temp_code = 'COMINV'.
    WHEN 'DPL'.
      temp_code = 'PLIST'.
**      Commented on 23/12/13
*    WHEN 'DBRC'.
*      temp_code = 'BRC'.
**      Comment Ended
*--BRC Deemed Exports Added on 27.01.2011
    WHEN 'BRCDE'.
      temp_code = 'BRCDE'.
*--Ended
    WHEN 'DBAI'.
      temp_code = 'BAI'.
    WHEN 'DBOE1'.
      temp_code = 'BOE1'.
    WHEN 'DBOE2'.
      temp_code = 'BOE2'.
    WHEN 'DBOE'.
      temp_code = 'BOE'.
    WHEN 'ZAXBL'.  "CHANDAN
      temp_code = 'ZAXBL'.
    WHEN 'ZSBIC'.  "CHANDAN
      temp_code = 'ZSBIC'.
    WHEN 'ZSBIC1'.  "CHANDAN
      temp_code = 'ZSBIC1'.
    WHEN 'ZSBIU'.  "CHANDAN
      temp_code = 'ZSBIU'.
**      Commented on 23/12/13
**    WHEN 'DCCI'.
**      temp_code = 'CCI'.
**    WHEN 'DIC'.
**      temp_code = 'MIC'.
**      Commeted End.
    WHEN 'LDFRDCR'.
      temp_code = 'DFRCRE'.
    WHEN 'LDFRDCH'.
      temp_code = 'DFRCHA'.
    WHEN 'LDFRDDI'.
      temp_code = 'DFRDIS'.

  ENDCASE.
  SET PARAMETER ID 'TEMP' FIELD temp_code.
  IF g_node_key = 'LIAPPCR' OR g_node_key = 'LIAPPCH'
     OR g_node_key = 'LIAPPDI' OR g_node_key = 'LIAPPPR'
     OR g_node_key = 'LIRECCR' OR g_node_key = 'LIRECCH'
     OR g_node_key = 'LIRECDI' OR g_node_key = 'LALRDCR'
     OR g_node_key = 'LALRDCH' OR g_node_key = 'LALRDDI'
     OR g_node_key = 'LIEPCR' OR g_node_key = 'LIEPCH'
     OR g_node_key = 'LIEPDI' OR g_node_key = 'LIDESCR'
     OR g_node_key = 'LIDESCH' OR g_node_key = 'LIDESDI'
     OR g_node_key = 'LIDEPCH' OR g_node_key = 'LIDEPDI'
     OR g_node_key = 'LIDEPCR' OR g_node_key = 'LDFRDCR'
     OR g_node_key = 'LDFRDCH' OR g_node_key = 'LDFRDDI'
     OR g_node_key = 'LIVKPDI' OR g_node_key = 'LIVKPCR'
     OR g_node_key = 'LIVKPCH'
     OR g_node_key = 'LIFMS'
     OR g_node_key = 'LIFMSCR'
     OR g_node_key = 'LIFMSCH'
     OR g_node_key = 'LIFMSDI'
     OR g_node_key = 'LIFMP'
     OR g_node_key = 'LIFMPCR'
     OR g_node_key = 'LIFMPCH'
     OR g_node_key = 'LIFMPDI'.



    CALL TRANSACTION 'ZAPP1'.
  ENDIF.

  IF g_node_key = 'LIFULCR'.
    CALL TRANSACTION 'ZUTCR3'.
  ENDIF.

  IF g_node_key = 'LIFULCH'.
    CALL TRANSACTION 'ZUTCH'.
  ENDIF.

  IF g_node_key = 'LIFULDI'.
    CALL TRANSACTION 'ZUTDP'.
  ENDIF.

  IF g_node_key = 'LIUTICR'.
    CALL TRANSACTION 'ZIMCR'.
  ENDIF.

  IF g_node_key = 'LIUTICH'.
    CALL TRANSACTION 'ZIMCH'.
  ENDIF.

  IF g_node_key = 'LIUTIDI'.
    CALL TRANSACTION 'ZIMDP'.
  ENDIF.

*  Duty Draw Back added on 28.01.2010

  IF g_node_key = 'LIDDBCR'.
    CALL TRANSACTION 'ZDBKCR'.
  ENDIF.

  IF g_node_key = 'LIDDBCH'.
    CALL TRANSACTION 'ZDBKCH'.
  ENDIF.

  IF g_node_key = 'LIDDBDP'.
    CALL TRANSACTION 'ZDBKDP'.
  ENDIF.

* end of addition

  IF g_node_key = 'LIALRCR'.
    CALL TRANSACTION 'ZALRC'.
  ENDIF.

  IF g_node_key = 'LIALRCH'.
    CALL TRANSACTION 'ZALRM'.
  ENDIF.

  IF g_node_key = 'LIALRDI'.
    CALL TRANSACTION 'ZALRD'.
  ENDIF.

  IF g_node_key = 'LIALRPR'.
    CALL TRANSACTION 'ZALRPT'.
  ENDIF.

**Addition for handling the DFIA Revalidation
  IF g_node_key = 'LIDFRCR'.
    CALL TRANSACTION 'ZDFIAALRC'.
  ENDIF.

  IF g_node_key = 'LIDFRCH'.
    CALL TRANSACTION 'ZDFIAALRM'.
  ENDIF.

  IF g_node_key = 'LIDFRDI'.
    CALL TRANSACTION 'ZDFIAALRD'.
  ENDIF.

  IF g_node_key = 'LIDFRPR'.
    CALL TRANSACTION 'ZDFIAALRPT'.
  ENDIF.

**End of addition
  IF g_node_key = 'LIALECR'.
    CALL TRANSACTION 'ZALEC'.
  ENDIF.

  IF g_node_key = 'LIALECH'.
    CALL TRANSACTION 'ZALEM'.
  ENDIF.

  IF g_node_key = 'LIALEDI'.
    CALL TRANSACTION 'ZALED'.
  ENDIF.

  IF g_node_key = 'LIALEPR'.
    CALL TRANSACTION 'ZALEPT'.
  ENDIF.

**Addition for handling the DFIA Enhancement
  IF g_node_key = 'LIDFECR'.
    CALL TRANSACTION 'ZDFIAALEC'.
  ENDIF.

  IF g_node_key = 'LIDFECH'.
    CALL TRANSACTION 'ZDFIAALEM'.
  ENDIF.

  IF g_node_key = 'LIDFEDI'.
    CALL TRANSACTION 'ZDFIAALED'.
  ENDIF.

  IF g_node_key = 'LIDFEPR'.
    CALL TRANSACTION 'ZDFIAALEPT'.
  ENDIF.
**End of addition
  IF g_node_key = 'LIERCR'.
    CALL TRANSACTION 'ZALERC'.
  ENDIF.

  IF g_node_key = 'LIERCH'.
    CALL TRANSACTION 'ZALERM'.
  ENDIF.

  IF g_node_key = 'LIERDI'.
    CALL TRANSACTION 'ZALERD'.
  ENDIF.
**Addition for handling the DFIA Enhancement receipt
  IF g_node_key = 'LIDFCR'.
    CALL TRANSACTION 'ZDFIAALERC'.
  ENDIF.

  IF g_node_key = 'LIDFCH'.
    CALL TRANSACTION 'ZDFIAALERM'.
  ENDIF.

  IF g_node_key = 'LIDFDI'.
    CALL TRANSACTION 'ZDFIAALERD'.
  ENDIF.
**End
  IF g_node_key = 'ZSEPCG'.
    CALL TRANSACTION 'ZSEPCG'.
  ENDIF.

  IF g_node_key = 'LIEIC'.
    CALL TRANSACTION 'ZEXCL'.
  ENDIF.

  IF g_node_key = 'MMSICR'.
    CALL TRANSACTION 'ZSNCR1'.
  ENDIF.

  IF g_node_key = 'MMSICH'.
    CALL TRANSACTION 'ZSNCH1'.
  ENDIF.

  IF g_node_key = 'MMSIDI'.
    CALL TRANSACTION 'ZSNDP'.
  ENDIF.

  IF g_node_key = 'ZFMS01'.
    CALL TRANSACTION 'ZFMS01'.
  ENDIF.

  IF g_node_key = 'ZFMS02'.
    CALL TRANSACTION 'ZFMS02'.
  ENDIF.

  IF g_node_key = 'ZFMS03'.
    CALL TRANSACTION 'ZFMS03'.
  ENDIF.

  IF g_node_key = 'ZFPSL01'.
    CALL TRANSACTION 'ZFPSL01'.
  ENDIF.

  IF g_node_key = 'ZFPSL02'.
    CALL TRANSACTION 'ZFPSL02'.
  ENDIF.

  IF g_node_key = 'ZFPSL03'.
    CALL TRANSACTION 'ZFPSL03'.
  ENDIF.

  IF g_node_key = 'ZCNTY'.
    CALL TRANSACTION 'ZCNTY'.
  ENDIF.

*  IF g_node_key = 'ZCNTY'.
*    CALL TRANSACTION 'ZCNTY'.
*  ENDIF.

  IF g_node_key = 'ZMATN'.
    CALL TRANSACTION 'ZMATN'.
  ENDIF.

  IF g_node_key = 'ZSE01'.
    CALL TRANSACTION 'ZSE01'.
  ENDIF.

  IF g_node_key = 'ZSE02'.
    CALL TRANSACTION 'ZSE02'.
  ENDIF.

  IF g_node_key = 'ZSE03'.
    CALL TRANSACTION 'ZSE03'.
  ENDIF.

* FMS Report
  IF g_node_key = 'ZFMSST'.
    CALL TRANSACTION 'ZFMSST'.
  ENDIF.

* FPS Report
  IF g_node_key = 'ZFPSST'.
    CALL TRANSACTION 'ZFPSST'.
  ENDIF.

  IF g_node_key = 'MMCP'.
    CALL TRANSACTION 'ZCOMP'.
  ENDIF.

  IF g_node_key = 'MMPLD'.
    CALL TRANSACTION 'ZPLANT'.
  ENDIF.

  IF g_node_key = 'MMPOD'.
    CALL TRANSACTION 'ZPORT'.
  ENDIF.

  IF g_node_key = 'MMDMG'.
    CALL TRANSACTION 'ZMGRP'.
  ENDIF.

  IF g_node_key = 'MMAMG'.
    CALL TRANSACTION 'ZMAST1'.
  ENDIF.

  IF g_node_key = 'MMAMGB'.
    CALL TRANSACTION 'ZMASTB'.
  ENDIF.

  IF g_node_key = 'MMDHC'.
    CALL TRANSACTION 'ZHTC'.
  ENDIF.

  IF g_node_key = 'MMAMHC'.
    CALL TRANSACTION 'ZAMHS'.
  ENDIF.

  IF g_node_key = 'MMDM'.
    CALL TRANSACTION 'ZDEPBSR'.
  ENDIF.

* CODE ADDED BY RAVI KIRAB DT 07.07.2008
  IF g_node_key = 'MMDE'.
    CALL TRANSACTION 'ZDBK'.
  ENDIF.

  IF g_node_key = 'MMEP'.
    CALL TRANSACTION 'ZEPCGMAIN'.
  ENDIF.
*  END ADDITION
  IF g_node_key = 'MMBT'.
    CALL TRANSACTION 'ZLICMAST'.
  ENDIF.
* commented and added by ravi
*  IF g_node_key = 'MMEM'.
*    CALL TRANSACTION 'ZEXMAST'.
*  ENDIF.


  " + BOC added By Rajesh_Rathod onn 11/09/2023
  IF g_node_key = 'MMRT'.
    CALL TRANSACTION 'ZROD'.
  ENDIF.
  " + EOC added By Rajesh_Rathod onn 11/09/2023

  IF g_node_key = 'MMEM'.
    CALL TRANSACTION 'ZEXMAT'.
  ENDIF.
* end addition.

  IF g_node_key = 'REESR'.
*    CALL TRANSACTION 'ZSER1'.
    CALL TRANSACTION 'ZESRG'.
  ENDIF.

  IF g_node_key = 'REALS'.
    CALL TRANSACTION 'ZADVST'.
  ENDIF.

  IF g_node_key = 'REIR'.
    CALL TRANSACTION 'ZIMREG'.
  ENDIF.

  IF g_node_key = 'REIE'.
    CALL TRANSACTION 'ZIMENT'.
  ENDIF.

  IF g_node_key = 'REDLS'.
    CALL TRANSACTION 'ZDEPST'.
  ENDIF.

  IF g_node_key = 'REALSU'.
    CALL TRANSACTION 'ZADVLSUMMARY'.
  ENDIF.

  IF g_node_key = 'REDR'.
    CALL TRANSACTION 'ZEDBK'.
  ENDIF.

  IF g_node_key = 'RETS'.
    CALL TRANSACTION 'ZTPS'.
  ENDIF.

  IF g_node_key = 'REGSR'.
    CALL TRANSACTION 'ZEPCG'.
  ENDIF.

  IF g_node_key = 'RECSR'.
    CALL TRANSACTION 'ZECS'.
  ENDIF.

  IF g_node_key = 'DCI'.
    CALL TRANSACTION 'ZEINV'.
  ENDIF.

*  IF g_node_key = 'DPINV'.
*    CALL TRANSACTION 'ZPREINV'.
*  ENDIF.

  IF g_node_key = 'DPL'.
    CALL TRANSACTION 'ZPLIST'.
  ENDIF.

**Commented on 23/12/13
****  IF g_node_key = 'DBRC'.
****    CALL TRANSACTION 'ZBRC'.
****  ENDIF.
**Comment Ended

*--BRC Deemed Exports  Added On 27.01.2011
  IF g_node_key = 'BRCDE'.
    CALL TRANSACTION 'ZBRCDE'.
  ENDIF.
*--Ended
  """"""""
  IF g_node_key = 'ZAXBL'.
    CALL TRANSACTION 'ZAXBL'.
  ENDIF.
  IF g_node_key = 'ZSBIC'.
    CALL TRANSACTION 'ZSBIC'.
  ENDIF.
  IF g_node_key = 'ZSBIC1'.
    CALL TRANSACTION 'ZSBIC1'.
  ENDIF.
  IF g_node_key = 'ZSBIU'.
    CALL TRANSACTION 'ZSBIU'.
  ENDIF.

  """""""""
  IF g_node_key = 'DBAI'.
    CALL TRANSACTION 'ZEINVB'.
  ENDIF.

* code added by ravi
  IF g_node_key = 'DBOE'.
    CALL TRANSACTION 'ZSBOE'.
  ENDIF.
* end addition

  IF g_node_key = 'DBOE1'.
*    CALL TRANSACTION 'ZBOE1'.
    CALL TRANSACTION 'ZBOEXC'.
  ENDIF.

  IF g_node_key = 'DBOE2'.
*    CALL TRANSACTION 'ZBOE2'.
    CALL TRANSACTION 'ZBOEXC2'.
  ENDIF.

**Commented on 23/12/13
***  IF g_node_key = 'DCCI'.
***    CALL TRANSACTION 'ZCCI'.
***  ENDIF.
***
****  IF g_node_key = 'DIC'.
****    CALL TRANSACTION 'ZSMINS'.
****  ENDIF.
**  Comment Ended

  IF g_node_key = 'REFDL'.
    CALL TRANSACTION 'ZFLDL'.
  ENDIF.

  IF g_node_key = 'DCOF'.
    CALL TRANSACTION 'ZECOF'.
  ENDIF.

  IF g_node_key = 'DGSP'.
    CALL TRANSACTION 'ZEGSP'.
  ENDIF.

  IF g_node_key = 'RELDL'.
    CALL TRANSACTION 'ZLIDL'.
  ENDIF.

  IF g_node_key = 'DGSPB'.
    CALL TRANSACTION 'ZGSPB'.
  ENDIF.

ENDFORM.                    " handle_node
