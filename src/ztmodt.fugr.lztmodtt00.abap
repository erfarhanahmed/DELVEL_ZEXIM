*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZTMODT..........................................*
DATA:  BEGIN OF STATUS_ZTMODT                        .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZTMODT                        .
CONTROLS: TCTRL_ZTMODT
            TYPE TABLEVIEW USING SCREEN '0100'.
*.........table declarations:.................................*
TABLES: *ZTMODT                        .
TABLES: ZTMODT                         .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
