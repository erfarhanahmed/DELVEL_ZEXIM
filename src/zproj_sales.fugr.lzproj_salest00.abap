*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZPROJ_SALES.....................................*
DATA:  BEGIN OF STATUS_ZPROJ_SALES                   .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZPROJ_SALES                   .
CONTROLS: TCTRL_ZPROJ_SALES
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZPROJ_SALES                   .
TABLES: ZPROJ_SALES                    .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
