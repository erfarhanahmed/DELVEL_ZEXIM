*&---------------------------------------------------------------------*
*&  Include           ZNARCOTICS_FORM_HIERARCHYO01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0100  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
  SET PF-STATUS 'ZMAIN'.
  SET TITLEBAR 'ZEMST'.

  IF g_application IS INITIAL.
    CREATE OBJECT g_application.
  ENDIF.

  IF g_tree IS INITIAL.
*    " The Tree Control has not been created yet.
*    " Create a Tree Control and insert nodes into it.
    PERFORM create_and_init_tree.
  ENDIF.

*  SET PF-STATUS 'xxxxxxxx'.
*  SET TITLEBAR 'xxx'.

ENDMODULE.                 " STATUS_0100  OUTPUT
