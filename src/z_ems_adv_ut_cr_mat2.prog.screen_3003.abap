
PROCESS BEFORE OUTPUT.
  MODULE status_0110_3003.
  MODULE set_cursor.
*
PROCESS AFTER INPUT.

  MODULE get_cursor.
*  FIELD zadvmuth-zshtyp MODULE get_ship_desc ON REQUEST.
  MODULE user_command_0110.


PROCESS ON VALUE-REQUEST.
  FIELD zadvmuth1-modeoftr MODULE zshytyp_help.


* field ZADVMUTH-ZDEST module check_landx on input.
