*&---------------------------------------------------------------------*
*&
*& Report Name            :   ZE_OLE_RDP
*& Created on             :   13.02.2021
*& Technical Lead         :   Girish HC
*& Functional Consultant  :   Ashish Satpute
*& Project manager        :   Anil
*& Transaction Code       :   ZRDP
*& Description            :   RDP Printing
*& SAP Release            :   EHP6 FOR SAP ERP 6.0
*& TR                     :
*&
*& Here our agenda is integration of MS word with SAP,
*& for that we choose OLE automation.
*&
*&---------------------------------------------------------------------*
REPORT ZE_OLE_RDP .


INCLUDE ole2incl.                " OLE Include
INCLUDE ze_ole_rdp_top.          " Declerations

START-OF-SELECTION.
  INCLUDE ze_ole_rdp_download.     " Word Integration with SAP
