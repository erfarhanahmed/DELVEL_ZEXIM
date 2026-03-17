


PROCESS BEFORE OUTPUT.
  MODULE status_3002.
  MODULE set_cursor.
*
PROCESS AFTER INPUT.
  MODULE get_cursor.
  FIELD zadvimi-netwr MODULE check_amount ON REQUEST.
  FIELD zadvimi-zrqty MODULE receive_qty_check ON REQUEST.
*  FIELD zadvimi-zinsamt module add_insamt on request.
*  FIELD zadvimi-zfrtamt module add_freight on request.
  MODULE user_command_3002.
  MODULE save_data_3002.
  MODULE exit_command AT EXIT-COMMAND.
