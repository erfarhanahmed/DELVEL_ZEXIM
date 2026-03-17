*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_ADV_UT_CR_MAT1                              *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE z_ems_adv_ut_ch_mat1_top.
* necessary to flush the automation queue
CLASS cl_gui_cfw DEFINITION LOAD.


INCLUDE z_ems_adv_ut_ch_mat1_pbo.
INCLUDE z_ems_adv_ut_ch_mat1_pai.
INCLUDE z_ems_adv_ut_ch_mat1_pov.
INCLUDE z_ems_adv_ut_ch_mat1_3001_pbo.
INCLUDE z_ems_adv_ut_ch_mat1_3002_pbo.
INCLUDE z_ems_adv_ut_ch_mat1_3003_pbo.

INCLUDE z_ems_adv_ut_ch_mat1_3005_pbo.

*--LOAD OF PROGRAM--*
LOAD-OF-PROGRAM.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.
*-- selecting country key and desc
  SELECT land1
         landx
    FROM t005t
    INTO TABLE i_land
    WHERE spras = 'E'.

*-- selecting country regions
  SELECT land1
         bland
         bezei
    FROM t005u
    INTO TABLE i_region
    WHERE spras = 'E'.

*-- selecting Shipment types
  SELECT * FROM t173t
           INTO TABLE it_shiptyp
           WHERE spras = 'E'.

  INCLUDE z_ems_adv_ut_ch_mat1_3004_pbo.

  INCLUDE z_ems_adv_ut_ch_mat1_3006_pbo.

  INCLUDE z_ems_adv_ut_ch_mat1_3010_pbo.

  INCLUDE z_ems_adv_ut_ch_mat1_3010_pai.

  INCLUDE z_ems_adv_ut_ch_mat1_3006_pai.

  INCLUDE z_ems_adv_ut_ch_mat1_3004_pai.

  INCLUDE z_ems_adv_ut_ch_mat1_3002_pai.

  INCLUDE z_ems_adv_ut_ch_mat1_3003_pai.

  INCLUDE z_ems_adv_ut_ch_mat1_3001_pov.

  INCLUDE z_ems_adv_ut_ch_mat1_3011_pai.
*{   INSERT         APDK903130                                        1
*
  INCLUDE z_ems_adv_ut_ch_mat1_3007_pai.
*}   INSERT

*{   INSERT         ESDK902269                                        2
*&---------------------------------------------------------------------*
*& Module SCREEN_MODIFY OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE screen_modify OUTPUT.

  "+BOC added by Rajesh_Rathod 12/09/2023

  DATA lv_edbka(25) TYPE c.
  DATA lv_scra1(25) TYPE c.
  DATA lv_scra2(25) TYPE c.
  DATA lv_scra3(25) TYPE c.
  DATA lv_bdbk1(25) TYPE c.
  DATA lv_bdbk2(25) TYPE c.
  DATA lv_bdbk3(25) TYPE c.
  DATA lv_dbksb(25) TYPE c.

  LOOP AT SCREEN.
    IF zadvmuth-zlity = 'DBK'.
      lv_EDBKA = 'Eligible DBK Amount'.
      lv_scra1 = 'DKB.Scroll Amount 1'.
      lv_scra2 = 'DKB.Scroll_Amount_2'.
      lv_scra3 = 'DKB.Scroll_Amount_3'.
      lv_bdbk1 = 'Balance DBK Amount 1'.
      lv_bdbk2 = 'Balance DBK Amount 2'.
      lv_bdbk3 = 'Balance DBK Amount 3'.
      lv_dbksb = 'DBK_Amount_Asper_SB'.

    ELSEIF zadvmuth-zlity = 'RODT'.
      lv_EDBKA = 'Eligible RODTEP Amount'.
      lv_scra1 = 'RODTEP.Scroll Amount 1'.
      lv_scra2 = 'RODTEP.Scroll_Amount_2'.
      lv_scra3 = 'RODTEP.Scroll_Amount_3'.
      lv_bdbk1 = 'Balance RODTEP Amount 1'.
      lv_bdbk2 = 'Balance RODTEP Amount 2'.
      lv_bdbk3 = 'Balance RODTEP Amount 3'.
      lv_dbksb = 'RODTEP_Amount_Asper_SB'.
    ENDIF.



  ENDLOOP.
  "+EOC added by Rajesh_Rathod 12/09/2023
* SET PF-STATUS 'xxxxxxxx'.
* SET TITLEBAR 'xxx'.
ENDMODULE.
*}   INSERT
