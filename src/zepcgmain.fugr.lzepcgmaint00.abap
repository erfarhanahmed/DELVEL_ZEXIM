*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEPCGMAIN.......................................*
DATA:  BEGIN OF STATUS_ZEPCGMAIN                     .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEPCGMAIN                     .
CONTROLS: TCTRL_ZEPCGMAIN
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEPCGMAIN                     .
TABLES: ZEPCGMAIN                      .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
