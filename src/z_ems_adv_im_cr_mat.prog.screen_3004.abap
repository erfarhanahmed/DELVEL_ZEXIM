

PROCESS BEFORE OUTPUT.
  MODULE status_3004.

PROCESS AFTER INPUT.
  FIELD zimtab-zcvdcash MODULE cash_chk ON REQUEST.
  CHAIN.
    FIELD: zimtab-zcdamt,
                    zimtab-zcvdamt,
                    zimtab-zedamt,
                    zimtab-zseccvd,
                    zimtab-zectd,
                    zimtab-zsectd,
                    zimtab-zadtam  .
    MODULE add_duties ON CHAIN-INPUT.
  ENDCHAIN.
  MODULE user_command_3004.
