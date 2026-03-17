PROCESS BEFORE OUTPUT.

MODULE STATUS_3001.
LOOP AT i_plant  INTO wa_plant WITH CONTROL planttab
                                      CURSOR  planttab-current_line.
ENDLOOP.

PROCESS AFTER INPUT.

  LOOP AT i_plant.
  ENDLOOP.
  MODULE user_command_3001.


