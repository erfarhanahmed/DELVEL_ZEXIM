

PROCESS BEFORE OUTPUT.
  MODULE status_3001.
  LOOP AT i_advimtab INTO zadvimtab WITH CONTROL shiptab
                                         CURSOR  shiptab-current_line.
  ENDLOOP.
  MODULE set_cursor.

PROCESS AFTER INPUT.
  MODULE get_cursor.
  LOOP AT i_advimtab.
    MODULE update_advimtab.
  ENDLOOP.
  MODULE save_data_3001.
  MODULE user_command_3001.
  MODULE exit_command AT EXIT-COMMAND.
