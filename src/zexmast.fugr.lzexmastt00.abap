*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEXMAST.........................................*
DATA:  BEGIN OF STATUS_ZEXMAST                       .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEXMAST                       .
CONTROLS: TCTRL_ZEXMAST
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEXMAST                       .
TABLES: ZEXMAST                        .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
