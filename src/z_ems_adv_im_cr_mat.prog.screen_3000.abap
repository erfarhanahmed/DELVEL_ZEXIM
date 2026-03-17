
PROCESS BEFORE OUTPUT.
  MODULE status_3000.
  MODULE set_cursor.
*
PROCESS AFTER INPUT.
  MODULE get_cursor.
  FIELD zadvimh-vbeln MODULE check_document ON REQUEST.
  FIELD zadvimh-zchcode MODULE get_name  ON REQUEST.
  FIELD zadvimh-zorigin MODULE origin_country_name_get ON REQUEST.
  FIELD zadvimh-zconct MODULE consign_country_name_get ON REQUEST.
  MODULE user_command_3000.
  MODULE exit_command AT EXIT-COMMAND.
  MODULE save_data_3000.

PROCESS ON VALUE-REQUEST.
  FIELD zadvimh-vbeln MODULE document_help.


