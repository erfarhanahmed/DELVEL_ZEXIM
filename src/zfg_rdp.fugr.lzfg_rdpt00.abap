*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZTA_QM_RDP......................................*
DATA:  BEGIN OF STATUS_ZTA_QM_RDP                    .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZTA_QM_RDP                    .
CONTROLS: TCTRL_ZTA_QM_RDP
            TYPE TABLEVIEW USING SCREEN '0001'.
*...processing: ZTA_QM_RDP_03...................................*
DATA:  BEGIN OF STATUS_ZTA_QM_RDP_03                 .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZTA_QM_RDP_03                 .
CONTROLS: TCTRL_ZTA_QM_RDP_03
            TYPE TABLEVIEW USING SCREEN '0002'.
*...processing: ZTA_QM_RDP_04...................................*
DATA:  BEGIN OF STATUS_ZTA_QM_RDP_04                 .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZTA_QM_RDP_04                 .
CONTROLS: TCTRL_ZTA_QM_RDP_04
            TYPE TABLEVIEW USING SCREEN '0003'.
*.........table declarations:.................................*
TABLES: *ZTA_QM_RDP                    .
TABLES: *ZTA_QM_RDP_03                 .
TABLES: *ZTA_QM_RDP_04                 .
TABLES: ZTA_QM_RDP                     .
TABLES: ZTA_QM_RDP_03                  .
TABLES: ZTA_QM_RDP_04                  .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
