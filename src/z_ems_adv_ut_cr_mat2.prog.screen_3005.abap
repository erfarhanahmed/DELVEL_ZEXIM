
PROCESS BEFORE OUTPUT.
  MODULE status_0110_3005.

  MODULE set_cursor.
*  MODULE set_attributes.
  LOOP AT i_zepcgati INTO w_zepcgati WITH CONTROL epcgati.
    MODULE set_attributes.
  ENDLOOP.

PROCESS AFTER INPUT.

  MODULE get_cursor.
  FIELD zadvmuth-zlity MODULE check_lic ON REQUEST.
* MODULE USER_COMMAND_0110.
  MODULE chng_txt.
  LOOP AT i_zepcgati.
    MODULE modify_data.
  ENDLOOP.

PROCESS ON VALUE-REQUEST.
*  FIELD ZADVMUTH-ZLITY MODULE doc_help.
