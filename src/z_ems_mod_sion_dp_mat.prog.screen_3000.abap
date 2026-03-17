
PROCESS BEFORE OUTPUT.
  MODULE status_3000.
  LOOP AT i_sioni INTO wa_sioni
                  WITH CONTROL tabc
                       CURSOR  tabc-current_line.

  ENDLOOP.
  MODULE tc_cursor_set.
*
PROCESS AFTER INPUT.
  MODULE tc_cursor_get.
  FIELD wa_sion-bukrs MODULE bukrs_chk ON REQUEST.
  FIELD wa_sion-zsion MODULE sion_chk ON REQUEST.
  FIELD wa_sion-matgrp MODULE matgrph_chk ON REQUEST.
  LOOP AT i_sioni.
    FIELD wa_sioni-zitem MODULE item_chek ON REQUEST.
    FIELD wa_sioni-matgrp MODULE matgrp_chek ON REQUEST.
    MODULE update_tab_control.
  ENDLOOP.
  MODULE user_command_3000.
  MODULE exit_screen AT EXIT-COMMAND.

PROCESS ON VALUE-REQUEST.
  FIELD wa_sion-zsion MODULE sion_help.
  FIELD wa_sion-matgrp MODULE matgrp_help.
  FIELD wa_sioni-matgrp MODULE matgrp1-help.
