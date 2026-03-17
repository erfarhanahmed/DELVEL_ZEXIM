*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZMMASTB.........................................*
DATA:  BEGIN OF STATUS_ZMMASTB                       .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZMMASTB                       .
CONTROLS: TCTRL_ZMMASTB
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZMMASTB                       .
TABLES: ZMMASTB                        .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
