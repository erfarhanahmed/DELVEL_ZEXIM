
PROCESS BEFORE OUTPUT.
  MODULE status_0110_3004.
  MODULE set_cursor.
  LOOP AT i_brcdet INTO zsbrcdet WITH CONTROL tc_brc
                                      CURSOR  tc_brc-current_line.
  ENDLOOP.

PROCESS AFTER INPUT.
  MODULE get_cursor.
  LOOP AT i_brcdet.
    MODULE modify_attributes.
  ENDLOOP.
  CHAIN.
    FIELD : zadvmuth-zbinv,
            zadvmuth-zbinv2,
            zadvmuth-zbinv3,
            zadvmuth-zbinv4.
    MODULE check_total ON CHAIN-REQUEST.
  ENDCHAIN.
  MODULE user_command_0110.

PROCESS ON VALUE-REQUEST.
  FIELD zadvmuth1-bradd MODULE f4_bradd.
