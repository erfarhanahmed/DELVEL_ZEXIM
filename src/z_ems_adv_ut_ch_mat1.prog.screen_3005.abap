
PROCESS BEFORE OUTPUT.
  MODULE status_0110_3005.
  MODULE set_cursor.

  LOOP AT i_zepcgati INTO w_zepcgati WITH CONTROL epcgati.
    MODULE set_attributes.
  ENDLOOP.

PROCESS AFTER INPUT.
  MODULE get_cursor.
  FIELD zadvmuth-zlity MODULE check_lic ON REQUEST.
  LOOP AT i_zepcgati.
    MODULE modify_data.
  ENDLOOP.
  MODULE user_command_3005.
 PROCESS ON VALUE-REQUEST.
 FIELD  ZADVMUTH-ZALNO MODULE HELP.
