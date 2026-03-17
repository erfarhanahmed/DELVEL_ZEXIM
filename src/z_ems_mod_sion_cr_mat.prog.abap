*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_MOD_SION_CR                                 *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE z_ems_mod_sion_mat_top.

INCLUDE z_ems_mod_sion_mat_o01.
INCLUDE z_ems_mod_sion_mat_i01.

INCLUDE z_ems_mod_sion_mat_pov_o01.

LOAD-OF-PROGRAM.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.
