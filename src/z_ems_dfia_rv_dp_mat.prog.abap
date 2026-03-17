*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_ADV_RV_CR                                   *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE Z_EMS_DFIA_RV_DP_MAT_TOP.
*INCLUDE z_ems_adv_rv_dp_mat_top.

INCLUDE Z_EMS_DFIA_RV_DP_MAT_PBO.
*INCLUDE z_ems_adv_rv_dp_mat_pbo.

INCLUDE Z_EMS_DFIA_RV_DP_MAT_PAI.
*INCLUDE z_ems_adv_rv_dp_mat_pai.

INCLUDE Z_EMS_DFIA_RV_DP_MAT_POV.
*INCLUDE z_ems_adv_rv_dp_mat_pov.

*--load of program event--*
LOAD-OF-PROGRAM.
  CLEAR v_bukrs.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.

  GET PARAMETER ID 'COMP' FIELD v_bukrs.

  select bukrs
         werks
         name1
    from zplant
  into table i_temp
  where bukrs = v_bukrs.
