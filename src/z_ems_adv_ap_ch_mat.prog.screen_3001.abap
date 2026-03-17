PROCESS BEFORE OUTPUT.
  MODULE status_3001.
  LOOP AT i_plant INTO wa_plant WITH CONTROL planttab
                                      CURSOR planttab-current_line.
  ENDLOOP.
*
PROCESS AFTER INPUT.
 LOOP AT I_PLANT.
 module update_planttab.
 ENDLOOP.
  MODULE user_command_3001.
