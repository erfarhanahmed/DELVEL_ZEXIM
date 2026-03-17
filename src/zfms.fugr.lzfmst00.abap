*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZFMS............................................*
DATA:  BEGIN OF STATUS_ZFMS                          .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZFMS                          .
CONTROLS: TCTRL_ZFMS
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZFMS                          .
TABLES: ZFMS                           .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
