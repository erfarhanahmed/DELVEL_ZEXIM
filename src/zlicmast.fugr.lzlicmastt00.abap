*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZLICMAST........................................*
DATA:  BEGIN OF STATUS_ZLICMAST                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZLICMAST                      .
CONTROLS: TCTRL_ZLICMAST
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZLICMAST                      .
TABLES: ZLICMAST                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
