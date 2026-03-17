*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZQA32...........................................*
DATA:  BEGIN OF STATUS_ZQA32                         .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZQA32                         .
CONTROLS: TCTRL_ZQA32
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZQA32                         .
TABLES: ZQA32                          .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
