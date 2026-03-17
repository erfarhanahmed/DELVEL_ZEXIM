*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZDBKSR..........................................*
DATA:  BEGIN OF STATUS_ZDBKSR                        .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZDBKSR                        .
CONTROLS: TCTRL_ZDBKSR
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZDBKSR                        .
TABLES: ZDBKSR                         .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
