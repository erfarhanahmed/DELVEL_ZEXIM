

PROCESS BEFORE OUTPUT.
  MODULE status_3000.
  LOOP AT i_advi INTO wa_advi WITH CONTROL advitab
                                    CURSOR advitab-current_line.
    MODULE LOOP_SCREEN_3000.
  ENDLOOP.
  MODULE set_cursor.
*
PROCESS AFTER INPUT.
  MODULE get_cursor.
  FIELD WA_ZADVMRH-ZALNO MODULE licence_chk ON REQUEST.
  FIELD WA_ZADVMRH-ZALNO MODULE already_chk ON REQUEST.
  LOOP AT i_advi.
*    FIELD wa_advi-matgrp MODULE import_material_chk.
    MODULE update_advitab.
  ENDLOOP.
  MODULE user_command_3000.
  MODULE exit_screen AT EXIT-COMMAND.

PROCESS ON VALUE-REQUEST.
  FIELD wa_zadvmrh-zalno MODULE apno_help.

