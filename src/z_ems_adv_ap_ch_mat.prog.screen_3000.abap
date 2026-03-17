

PROCESS BEFORE OUTPUT.
  MODULE status_3000.
  LOOP AT i_advi INTO wa_advi WITH CONTROL advitab
                                    CURSOR advitab-current_line.
  module change_tab_attributes.
  ENDLOOP.
  MODULE set_cursor.
*
PROCESS AFTER INPUT.
  MODULE get_cursor.
  FIELD wa_advh-zapno MODULE appno_chk ON REQUEST.
  FIELD wa_advh-zsion MODULE sion_chk ON REQUEST.
  FIELD wa_advh-matgrp MODULE material_chk ON REQUEST.
  FIELD wa_advh-ZPORT MODULE port_chk ON REQUEST.
  FIELD wa_advh-zflno MODULE fileno_chk ON REQUEST.
  FIELD wa_advh-zfldt MODULE filedate_chk ON REQUEST.
  FIELD wa_advh-fkimg MODULE qty_chk ON REQUEST.
  LOOP AT i_advi.
    FIELD wa_advi-matgrp MODULE import_material_chk.
    MODULE update_advitab.
  ENDLOOP.
  MODULE user_command_3000.
  MODULE exit_screen AT EXIT-COMMAND.

PROCESS ON VALUE-REQUEST.
  FIELD wa_advh-zapno MODULE apno_help.
  FIELD wa_advh-zsion MODULE sion_help.
  FIELD wa_advh-zport MODULE port_help.
  FIELD wa_advh-matgrp MODULE matgrp_help.
  FIELD wa_advi-matgrp MODULE matgrpi_help.
