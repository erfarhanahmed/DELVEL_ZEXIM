
PROCESS BEFORE OUTPUT.
  MODULE STATUS_0110_3002.
  MODULE SET_CURSOR.
  loop at it_akkd into wa_akkd with control lc_docu.
  endloop.
  LOOP AT I_advitm INTO wa_advitm WITH CONTROL ZINVTAB.
*  module move_data.
  ENDLOOP.
*
  module calc_tot.
PROCESS AFTER INPUT.
  field: zadvmuth1-fdnum
  module check_fetch_lc on request.
    loop at it_akkd.
  endloop.
  LOOP AT I_advitm.
*    module move_data_back.
*    MODULE UPDATE_MATDESC.
      chain.
      field: WA_ADVITM-NTGEW,
             WA_ADVITM-BRGEW.
    module check_wt on chain-request.
    endchain.
      module modify_tc.
  ENDLOOP.

  MODULE GET_CURSOR.
  MODULE DO_PAI.
* MODULE USER_COMMAND_0110.
*chain.
    field ZADVMUTH1-MODBDATE.
*endchain.
PROCESS ON VALUE-REQUEST.
  FIELD ZADVMUTH-ZTERM MODULE ZTERM_HELP.
