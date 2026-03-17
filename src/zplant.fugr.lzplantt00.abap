*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZPLANT..........................................*
DATA:  BEGIN OF STATUS_ZPLANT                        .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZPLANT                        .
CONTROLS: TCTRL_ZPLANT
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZPLANT                        .
TABLES: ZPLANT                         .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
