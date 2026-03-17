
PROCESS BEFORE OUTPUT.
*&SPWIZARD: PBO FLOW LOGIC FOR TABSTRIP 'ZTABSTRIP'
  MODULE ztabstrip_active_tab_set.
  CALL SUBSCREEN ztabstrip_sca
    INCLUDING g_ztabstrip-prog g_ztabstrip-subscreen.
  MODULE status_3000.
  MODULE STATUS_0110.
  MODULE set_cursor.
*
PROCESS AFTER INPUT.
  MODULE get_cursor.
  FIELD zadvmuth-vbeln MODULE document_chk ON INPUT.

*&SPWIZARD: PAI FLOW LOGIC FOR TABSTRIP 'ZTABSTRIP'
  CALL SUBSCREEN ztabstrip_sca.



  MODULE ztabstrip_active_tab_get.
  MODULE user_command_3000.
  MODULE exit_command AT EXIT-COMMAND.

PROCESS ON VALUE-REQUEST.
  FIELD zadvmuth-vbeln MODULE document_help.

