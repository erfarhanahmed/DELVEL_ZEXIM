
PROCESS BEFORE OUTPUT.
  MODULE status_3000.
  MODULE modify_tab.

  LOOP AT i_advri INTO wa_advri WITH CONTROL advritab
                                      CURSOR advritab-current_line.
  ENDLOOP.
  MODULE set_cursor.

*  MODULE SCREEN_VALIDATE.
PROCESS AFTER INPUT.
  MODULE get_cursor.
  FIELD WA_ADVRH-ZALNO MODULE licence_chk ON REQUEST.
*  FIELD WA_ADVRH-ZALNO MODULE expiry_chk ON REQUEST.
  LOOP AT i_advri.
*    FIELD wa_advri-zapqty.
*    MODULE update_advritab.
  ENDLOOP.
  MODULE user_command_3000.
  MODULE exit_screen AT EXIT-COMMAND.

PROCESS ON VALUE-REQUEST.
  FIELD WA_ADVRH-ZALNO MODULE file_help.



