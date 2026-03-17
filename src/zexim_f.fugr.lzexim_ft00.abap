*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEXIM_T.........................................*
DATA:  BEGIN OF STATUS_ZEXIM_T                       .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEXIM_T                       .
CONTROLS: TCTRL_ZEXIM_T
            TYPE TABLEVIEW USING SCREEN '0100'.
*.........table declarations:.................................*
TABLES: *ZEXIM_T                       .
TABLES: ZEXIM_T                        .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
