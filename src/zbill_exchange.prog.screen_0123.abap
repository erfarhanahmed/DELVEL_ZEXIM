
PROCESS BEFORE OUTPUT.
  MODULE status_0123.
*
PROCESS AFTER INPUT.
  FIELD wa_boe-vbeln MODULE user_command_0123 ON REQUEST.
  CHAIN.
    FIELD: wa_boe-check1,
           wa_boe-check2,
           wa_boe-check3,
           wa_boe-check4.
    MODULE check ON CHAIN-REQUEST.
  ENDCHAIN.
  CHAIN.
    FIELD: wa_boe-val1,
           wa_boe-val2,
           wa_boe-val3,
           wa_boe-val4.
    MODULE value_check ON CHAIN-REQUEST.
  ENDCHAIN.
  FIELD ok_code MODULE handle_ok_code ON REQUEST.
  MODULE exit AT EXIT-COMMAND.
