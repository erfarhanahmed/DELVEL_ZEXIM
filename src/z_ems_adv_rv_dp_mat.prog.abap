*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_ADV_RV_CR                                   *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE z_ems_adv_rv_dp_mat_top.

INCLUDE z_ems_adv_rv_dp_mat_pbo.

INCLUDE z_ems_adv_rv_dp_mat_pai.

INCLUDE z_ems_adv_rv_dp_mat_pov.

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
