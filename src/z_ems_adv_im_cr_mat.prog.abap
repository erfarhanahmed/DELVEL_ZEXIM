*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_ADV_IM_CR_MAT                               *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE z_ems_adv_im_cr_mat_top                 .    " global Data

INCLUDE z_ems_adv_im_cr_mat_pbo.

INCLUDE z_ems_adv_im_cr_mat_pai.

INCLUDE z_ems_adv_im_cr_mat_pov.

INCLUDE z_ems_adv_im_cr_mat_3001_pbo.

INCLUDE z_ems_adv_im_cr_mat_3001_pai.

INCLUDE z_ems_adv_im_cr_mat_3002_pbo.

INCLUDE z_ems_adv_im_cr_mat_3002_pai.

INCLUDE z_ems_adv_im_cr_mat_3003_pbo.

INCLUDE z_ems_adv_im_cr_mat_3003_pai.

INCLUDE z_ems_adv_im_cr_mat_3003_pov.

INCLUDE z_ems_adv_im_cr_mat_3004_pbo.

INCLUDE z_ems_adv_im_cr_mat_3004_pai.
*----------------------------------------------------------------------*
*--load of program event
*----------------------------------------------------------------------*

LOAD-OF-PROGRAM.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.
