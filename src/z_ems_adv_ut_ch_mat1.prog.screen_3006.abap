
PROCESS BEFORE OUTPUT.
  MODULE status_0110_3006.
  LOOP AT i_advmuti INTO zadvmuti WITH CONTROL advmutitab
                                         CURSOR advmutitab-current_line.
    MODULE advmutitab-update.
  ENDLOOP.
  MODULE set_cursor.
*
PROCESS AFTER INPUT.
  MODULE get_cursor.
  LOOP AT i_advmuti.
    FIELD zadvmuti-fkimg MODULE quantity_chk ON REQUEST.
    MODULE advmutitab-update.
  ENDLOOP.
* MODULE USER_COMMAND_0110.
