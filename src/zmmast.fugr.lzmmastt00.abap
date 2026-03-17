*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZMMAST..........................................*
DATA:  BEGIN OF STATUS_ZMMAST                        .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZMMAST                        .
CONTROLS: TCTRL_ZMMAST
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZMMAST                        .
TABLES: ZMMAST                         .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
