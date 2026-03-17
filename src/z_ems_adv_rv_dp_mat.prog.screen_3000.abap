
PROCESS BEFORE OUTPUT.
  MODULE status_3000.
  module modify_tab.
  LOOP AT i_advri INTO wa_advri WITH CONTROL advritab
                                      CURSOR advritab-current_line.
  ENDLOOP.
*
PROCESS AFTER INPUT.
  FIELD wa_advrh-zalno MODULE licno_chk.
  FIELD wa_advrh-zsion MODULE sion_chk ON REQUEST.
  FIELD wa_advrh-zlsdt MODULE ex_datecal ON REQUEST.
  LOOP AT i_advri.
  ENDLOOP.
  MODULE user_command_3000.
  MODULE exit_screen AT EXIT-COMMAND.

PROCESS ON VALUE-REQUEST.
  FIELD wa_advrh-zalno MODULE licno_help.
  FIELD wa_advrh-zsion MODULE sion_help.



