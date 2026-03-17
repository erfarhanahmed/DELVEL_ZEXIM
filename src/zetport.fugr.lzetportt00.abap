*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZETPORT.........................................*
DATA:  BEGIN OF STATUS_ZETPORT                       .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZETPORT                       .
CONTROLS: TCTRL_ZETPORT
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZETPORT                       .
TABLES: ZETPORT                        .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
