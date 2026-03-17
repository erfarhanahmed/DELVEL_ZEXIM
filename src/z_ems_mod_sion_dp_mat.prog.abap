*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_MOD_SION_CR                                 *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE Z_EMS_MOD_SION_DP_MAT_TOP.
*INCLUDE z_ems_mod_sion_mat_top.

INCLUDE Z_EMS_MOD_SION_DP_MAT_O01.
*INCLUDE z_ems_mod_sion_mat_o01.
INCLUDE Z_EMS_MOD_SION_DP_MAT_I01.
*INCLUDE z_ems_mod_sion_mat_i01.

INCLUDE Z_EMS_MOD_SION_DP_MAT_POV_O01.
*INCLUDE z_ems_mod_sion_mat_pov_o01.

LOAD-OF-PROGRAM.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.
