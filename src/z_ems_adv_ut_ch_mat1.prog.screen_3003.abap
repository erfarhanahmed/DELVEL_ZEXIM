
PROCESS BEFORE OUTPUT.
  MODULE status_0110_3003.
  MODULE set_cursor.
*
PROCESS AFTER INPUT.
  MODULE get_cursor.
*field zadvmuth-zshtyp module get_ship_desc on request.

*field ZADVMUTH-ZDEST module check_landx on input.
  MODULE user_command_303.

PROCESS ON VALUE-REQUEST.
  FIELD zadvmuth1-modeoftr MODULE zshytyp_help.
