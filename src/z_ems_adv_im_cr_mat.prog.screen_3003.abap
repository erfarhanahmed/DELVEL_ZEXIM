*--for PBO Processing

PROCESS BEFORE OUTPUT.
  MODULE status_3003.
  LOOP AT i_imtab INTO zimtab WITH CONTROL lictab
                                    CURSOR lictab-current_line.

*--to change the field attributes of the table control
    MODULE change_table_flds_attributes.
  ENDLOOP.

*--to set the cursor position
  MODULE set_cursor.
*
*--for PAI Processing
PROCESS AFTER INPUT.

*--to get the cursor postion
  MODULE get_cursor.

  LOOP AT i_imtab.

*--to validate the licene number entered
    FIELD zimtab-zalno MODULE licence_chk ON REQUEST.

*-- for validating the quantity entered
    FIELD zimtab-fkimg MODULE lic_qty_check ON REQUEST.

*--for updating the table control
    MODULE update_lictab.

  ENDLOOP.

*--for accessing the user action and performing necessary actions
  MODULE user_command_3003.

*--for saving the data
  MODULE save_data_3003.

*--for exit the screen
  MODULE exit_command AT EXIT-COMMAND.

*--for h4 help requests
PROCESS ON VALUE-REQUEST.
  FIELD zimtab-zalno MODULE licence_help.
  FIELD zimtab-zlity MODULE zlicty_f4.
