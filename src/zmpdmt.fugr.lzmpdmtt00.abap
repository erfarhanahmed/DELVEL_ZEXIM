*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZMPDMT..........................................*
DATA:  BEGIN OF STATUS_ZMPDMT                        .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZMPDMT                        .
CONTROLS: TCTRL_ZMPDMT
            TYPE TABLEVIEW USING SCREEN '0100'.
*.........table declarations:.................................*
TABLES: *ZMPDMT                        .
TABLES: ZMPDMT                         .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
