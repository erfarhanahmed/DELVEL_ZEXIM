*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_DFRC_AP_CT                                  *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE z_ems_dfrc_ap_ct_top                    .    " global Data
INCLUDE z_ems_dfrc_ap_ct_pbo.
INCLUDE z_ems_dfrc_ap_ct_pai.
INCLUDE z_ems_dfrc_ap_ct_pov.

*&---------------------------------------------------------------------*
*--load of program event
*&---------------------------------------------------------------------*
LOAD-OF-PROGRAM.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.
  GET PARAMETER ID 'COMP' FIELD v_bukrs.
