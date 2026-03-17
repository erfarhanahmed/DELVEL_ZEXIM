
PROCESS BEFORE OUTPUT.
  MODULE status_0100.

PROCESS AFTER INPUT.
  FIELD zadvddb-vbeln MODULE check_document ON REQUEST.
  FIELD zadvddb-zdbkamt MODULE check_amount ON REQUEST.
  FIELD zadvddb-zexrate MODULE get_amount ON REQUEST.
  FIELD zadvddb-zdback MODULE get_value ON REQUEST.
  MODULE user_command_0100.
  MODULE exit AT EXIT-COMMAND.

PROCESS ON VALUE-REQUEST.
  FIELD zadvddb-vbeln MODULE document_help.
