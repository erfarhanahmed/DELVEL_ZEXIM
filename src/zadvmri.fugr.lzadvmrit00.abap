*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZADVMRI.........................................*
DATA:  BEGIN OF STATUS_ZADVMRI                       .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZADVMRI                       .
CONTROLS: TCTRL_ZADVMRI
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZADVMRI                       .
TABLES: ZADVMRI                        .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
