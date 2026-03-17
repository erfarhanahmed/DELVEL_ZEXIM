*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZMIODT..........................................*
DATA:  BEGIN OF STATUS_ZMIODT                        .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZMIODT                        .
CONTROLS: TCTRL_ZMIODT
            TYPE TABLEVIEW USING SCREEN '0100'.
*.........table declarations:.................................*
TABLES: *ZMIODT                        .
TABLES: ZMIODT                         .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
