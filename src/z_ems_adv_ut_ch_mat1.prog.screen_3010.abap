
PROCESS BEFORE OUTPUT.
  MODULE status_3010.
  LOOP AT i_licences INTO wa_licences WITH CONTROL lictab
                                            CURSOR lictab-current_line.
  ENDLOOP.

*
PROCESS AFTER INPUT.
  LOOP AT i_licences.
    MODULE update_lictab.
  ENDLOOP.

 MODULE USER_COMMAND_3010.
