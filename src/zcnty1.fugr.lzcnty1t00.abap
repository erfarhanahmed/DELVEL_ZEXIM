*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZCNTY1..........................................*
DATA:  BEGIN OF STATUS_ZCNTY1                        .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZCNTY1                        .
CONTROLS: TCTRL_ZCNTY1
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZCNTY1                        .
TABLES: ZCNTY1                         .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
