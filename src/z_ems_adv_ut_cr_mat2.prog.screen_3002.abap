
PROCESS BEFORE OUTPUT.
  MODULE status_0110_3002.
  MODULE set_cursor.
  loop at it_akkd into wa_akkd with control lc_docu.
  endloop.
  LOOP AT i_advitm INTO wa_advitm WITH CONTROL zinvtab
                                     CURSOR  zinvtab-current_line.
*{   REPLACE        APDK902315                                        1
*\*  module move_data.
  module move_data1.
*}   REPLACE
  ENDLOOP.
*
  module calc_tot.
PROCESS AFTER INPUT.
  field: zadvmuth1-FDNUM
  module check_fetch_lc on request.
  loop at it_akkd.
  endloop.
  LOOP AT i_advitm.
*    module move_backdata.
*    module modify_description.
   chain.
      field: WA_ADVITM-NTGEW,
             WA_ADVITM-BRGEW.
    module check_wt on chain-request.
   endchain.
   module  modify_tc.
  ENDLOOP.
  MODULE get_cursor.
  MODULE DO_PAI.

*    field: ZADVMUTH1-MODBDATE.
* MODULE USER_COMMAND_0110.


PROCESS ON VALUE-REQUEST.
  FIELD zadvmuth-zterm MODULE zterm_help.
