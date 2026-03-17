*&---------------------------------------------------------------------*
*& Report  Z_MM_PRPO_CLOSE
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT z_mm_prpo_close.
************************************************************************
*                      Selection Screen                                *
************************************************************************
SELECTION-SCREEN: BEGIN OF BLOCK prog
                           WITH FRAME TITLE text-c01.
PARAMETERS : pr  RADIOBUTTON GROUP rad,
             po RADIOBUTTON GROUP rad.

SELECTION-SCREEN: END OF BLOCK prog.

START-OF-SELECTION.
  IF pr = 'X'.
    CALL TRANSACTION 'ZPRCLOSE' .
  ELSE.
    CALL TRANSACTION 'ZPOCLOSE' .
  ENDIF.
