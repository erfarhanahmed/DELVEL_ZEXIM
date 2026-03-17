*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZCNTY...........................................*
DATA:  BEGIN OF STATUS_ZCNTY                         .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZCNTY                         .
CONTROLS: TCTRL_ZCNTY
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZCNTY                         .
TABLES: ZCNTY                          .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
