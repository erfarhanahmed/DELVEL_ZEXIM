
PROCESS BEFORE OUTPUT.
  MODULE status_3000.
  LOOP AT i_advi INTO wa_advi WITH CONTROL advitab
                                    CURSOR advitab-current_line.
  ENDLOOP.
  MODULE set_cursor.
*
PROCESS AFTER INPUT.

  MODULE get_cursor.
  FIELD WA_ADVH-ZAPNO MODULE appno_chk ON REQUEST.
  LOOP AT i_advi.
    MODULE update_advitab.
  ENDLOOP.
  MODULE user_command_3000.
  MODULE exit_screen AT EXIT-COMMAND.

PROCESS ON VALUE-REQUEST.
  FIELD wa_advh-zapno MODULE apno_help.
  FIELD wa_advh-zsion MODULE sion_help.
