*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZRODTEP.........................................*
DATA:  BEGIN OF STATUS_ZRODTEP                       .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZRODTEP                       .
CONTROLS: TCTRL_ZRODTEP
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZRODTEP                       .
TABLES: ZRODTEP                        .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
