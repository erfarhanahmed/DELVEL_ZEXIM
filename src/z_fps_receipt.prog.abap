*&---------------------------------------------------------------------*
*& Module Pool       Z_FPS_RECEIPT
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*


INCLUDE Z_FPS_RECEIPTTOP                        .    " global Data

 INCLUDE Z_FPS_RECEIPTO01                        .  " PBO-Modules
 INCLUDE Z_FPS_RECEIPTI01                        .  " PAI-Modules
 INCLUDE Z_FPS_RECEIPTF01                        .  " FORM-Routines
  load-OF-PROGRAM.
   MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.
