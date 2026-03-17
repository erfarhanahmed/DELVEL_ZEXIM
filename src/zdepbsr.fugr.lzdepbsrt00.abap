*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZDEPBSR.........................................*
DATA:  BEGIN OF STATUS_ZDEPBSR                       .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZDEPBSR                       .
CONTROLS: TCTRL_ZDEPBSR
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZDEPBSR                       .
TABLES: ZDEPBSR                        .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
