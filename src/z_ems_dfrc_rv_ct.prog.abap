*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_DFRC_RV_CT                                  *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE z_ems_dfrc_rv_ct_top                    .    " global Data
INCLUDE z_ems_dfrc_rv_ct_pbo.
INCLUDE z_ems_dfrc_rv_ct_pai.

*&---------------------------------------------------------------------*
*--load of program event
*&---------------------------------------------------------------------*
LOAD-OF-PROGRAM.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.
  GET PARAMETER ID 'COMP' FIELD v_bukrs.
