*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZGSTR...........................................*
DATA:  BEGIN OF STATUS_ZGSTR                         .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZGSTR                         .
CONTROLS: TCTRL_ZGSTR
            TYPE TABLEVIEW USING SCREEN '9000'.
*.........table declarations:.................................*
TABLES: *ZGSTR                         .
TABLES: ZGSTR                          .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
