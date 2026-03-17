*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZADVEH..........................................*
DATA:  BEGIN OF STATUS_ZADVEH                        .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZADVEH                        .
CONTROLS: TCTRL_ZADVEH
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZADVEH                        .
TABLES: ZADVEH                         .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
