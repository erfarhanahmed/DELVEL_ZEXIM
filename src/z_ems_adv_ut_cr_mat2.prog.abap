*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_ADV_UT_CR_MAT1                              *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE Z_EMS_ADV_UT_CR_MAT2_TOP.
* necessary to flush the automation queue
CLASS cl_gui_cfw DEFINITION LOAD.


INCLUDE Z_EMS_ADV_UT_CR_MAT2_PBO.

INCLUDE Z_EMS_ADV_UT_CR_MAT2_PAI.

INCLUDE Z_EMS_ADV_UT_CR_MAT2_POV.

INCLUDE Z_EMS_ADV_UT_CR_MAT2_3001_PBO.

INCLUDE Z_EMS_ADV_UT_CR_MAT2_3002_PBO.

INCLUDE Z_EMS_ADV_UT_CR_MAT2_3003_PBO.

INCLUDE Z_EMS_ADV_UT_CR_MAT2_3005_PBO.



*--LOAD OF PROGRAM--*
LOAD-OF-PROGRAM.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.

  SELECT LAND1
         LANDX
    FROM T005T
    INTO TABLE I_LAND
    WHERE SPRAS = 'E'.

*-- selecting country regions
  select LAND1
         BLAND
         BEZEI
    from T005U
    INTO TABLE i_region
    where SPRAS = 'E'.
*-- selecting Shipment types
  select * from t173t
           into table it_shiptyp
           where SPRAS = 'E'.


INCLUDE Z_EMS_ADV_UT_CR_MAT2_3004_PBO.

INCLUDE Z_EMS_ADV_UT_CR_MAT2_3006_PBO.

INCLUDE Z_EMS_ADV_UT_CR_MAT2_3010_PBO.

INCLUDE Z_EMS_ADV_UT_CR_MAT2_3010_PAI.

INCLUDE Z_EMS_ADV_UT_CR_MAT2_3006_PAI.

INCLUDE Z_EMS_ADV_UT_CR_MAT2_3004_PAI.

INCLUDE Z_EMS_ADV_UT_CR_MAT2_3002_PAI.

INCLUDE Z_EMS_ADV_UT_CR_MAT2_3001_PAI.

INCLUDE Z_EMS_ADV_UT_CR_MAT2_3003_PAI.

INCLUDE Z_EMS_ADV_UT_CR_MAT2_3000_F4H.

INCLUDE Z_EMS_ADV_UT_CR_HELP.

INCLUDE Z_EMS_ADV_UT_CR_MAT2_3011_PAI.
*{   INSERT         APDK903130                                        1
*
INCLUDE Z_EMS_ADV_UT_CR_MAT2_3007_PAI.
*}   INSERT
