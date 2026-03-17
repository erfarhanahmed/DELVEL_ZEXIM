*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZTA_GR_MAIL.....................................*
DATA:  BEGIN OF STATUS_ZTA_GR_MAIL                   .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZTA_GR_MAIL                   .
CONTROLS: TCTRL_ZTA_GR_MAIL
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZTA_GR_MAIL                   .
TABLES: ZTA_GR_MAIL                    .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
