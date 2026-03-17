*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZHMTS...........................................*
DATA:  BEGIN OF STATUS_ZHMTS                         .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZHMTS                         .
CONTROLS: TCTRL_ZHMTS
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZHMTS                         .
TABLES: ZHMTS                          .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
