*&---------------------------------------------------------------------*
*&  Include           Z_SD_M_20030005_LOCK                             *
*&---------------------------------------------------------------------*



*-- form routine for locking & unlocking of invoice no

*---------------------------------------------------------------------*
*      Form  z_enque_vbeln
*---------------------------------------------------------------------*
FORM z_enque_vbeln .
  CALL FUNCTION 'ENQUEUE_EZSDLO_INVNO'
   EXPORTING
     mode_zsdtannxinv       = 'E'
     mandt                  = sy-mandt
     vbeln                  = wa_zsdtannxinv-vbeln
*    X_VBELN                = ' '
            .

ENDFORM.                    " z_enque_vbeln


*-- form routine for locking & unlocking of invoice no
*---------------------------------------------------------------------*
*      Form  z_DEQUEUE_vbeln
*---------------------------------------------------------------------*
FORM z_dequeue_vbeln .
  CALL FUNCTION 'DEQUEUE_EZSDLO_INVNO'
   EXPORTING
     mode_zsdtannxinv       = 'E'
     mandt                  = sy-mandt
     vbeln                  = wa_zsdtannxinv-vbeln
*    X_VBELN                = ' '
            .

ENDFORM.                    " z_DEQUEUE_vbeln
*&---------------------------------------------------------------------*
*&      Form  LOCK_SALE_ORDER
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form LOCK_SALE_ORDER .


CALL FUNCTION 'ENQUEUE_EZSORD4INV'
 EXPORTING
   MODE_VBAK            = 'E'
   MANDT                = SY-MANDT
   VBELN                = wa_vbrp1-aubel
   _WAIT                = 'X'
 EXCEPTIONS
   FOREIGN_LOCK         = 1
   SYSTEM_FAILURE       = 2
   OTHERS               = 3
          .
IF sy-subrc <> 0.
Message 'Sale order is currently processed by other user' type 'E'.
ENDIF.


endform.                    " LOCK_SALE_ORDER
*&---------------------------------------------------------------------*
*&      Form  UNLOCK_SALEORDER
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form UNLOCK_SALEORDER .

loop at it_aubel into wa_vbrp1.
CALL FUNCTION 'DEQUEUE_EZSORD4INV'
 EXPORTING
   MODE_VBAK       = 'E'
   MANDT           = SY-MANDT
   VBELN           = wa_vbrp1-aubel
*   X_VBELN         = ' '
*   _SCOPE          = '3'
*   _SYNCHRON       = ' '
*   _COLLECT        = ' '
          .

endloop.

endform.                    " UNLOCK_SALEORDER
