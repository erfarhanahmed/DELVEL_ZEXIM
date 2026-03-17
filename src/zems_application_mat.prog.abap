*&---------------------------------------------------------------------*
*& Module pool       ZEMS_APPLICATION                                  *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE ZEMS_APPLICATION_MAT_TOP.

INCLUDE Z_EMS_APPLICAION_MAT_PBO.

INCLUDE Z_EMS_APPLICAION_MAT_PAI.

INCLUDE Z_EMS_APPLICATION_MAT_POV.


*--LOAD OF PROGRAM EVENT--*
LOAD-OF-PROGRAM.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.
