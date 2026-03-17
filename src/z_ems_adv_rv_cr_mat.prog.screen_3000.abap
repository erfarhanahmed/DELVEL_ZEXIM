
PROCESS BEFORE OUTPUT.
  MODULE status_3000.
  MODULE modify_tab.

  LOOP AT i_advri INTO wa_advri WITH CONTROL advritab
                                      CURSOR advritab-current_line.
  ENDLOOP.
  MODULE set_cursor.

*
PROCESS AFTER INPUT.
  MODULE get_cursor.
  FIELD wa_advrh-zflno MODULE fileno_chk ON REQUEST.
  FIELD wa_advrh-zalno MODULE licence_chk ON REQUEST.
  FIELD wa_advrh-zsion MODULE sion_chk ON REQUEST.
  FIELD wa_advrh-matgrp MODULE material_chk ON REQUEST.
  FIELD wa_advrh-zlsdt MODULE licence_date_chk ON REQUEST.
  FIELD wa_advrh-zport MODULE port_desc ON REQUEST.
  FIELD wa_advrh-fkimg MODULE qty_chg ON REQUEST.
  FIELD WA_ADVRH-ZDDAT MODULE CHECK_DDDATE ON REQUEST.

  LOOP AT i_advri.
*    FIELD wa_advri-zapqty.
    MODULE update_advritab.
  ENDLOOP.
  MODULE user_command_3000.
  MODULE exit_screen AT EXIT-COMMAND.

PROCESS ON VALUE-REQUEST.
  FIELD wa_advrh-zflno MODULE file_help.
  FIELD wa_advrh-zsion MODULE sion_help.


