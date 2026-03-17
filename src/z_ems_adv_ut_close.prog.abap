*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_ADV_UT_CR_MAT1                              *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE Z_EMS_ADV_UT_CL_MAT1_TOP.
* necessary to flush the automation queue
CLASS cl_gui_cfw DEFINITION LOAD.


INCLUDE Z_EMS_ADV_UT_CL_MAT1_PBO.
INCLUDE Z_EMS_ADV_UT_CL_MAT1_PAI.
INCLUDE Z_EMS_ADV_UT_CL_MAT1_POV.
INCLUDE Z_EMS_ADV_UT_CL_MAT1_3001_PBO.
INCLUDE Z_EMS_ADV_UT_CL_MAT1_3002_PBO.
INCLUDE Z_EMS_ADV_UT_CL_MAT1_3003_PBO.
INCLUDE Z_EMS_ADV_UT_CL_MAT1_3005_PBO.

*--LOAD OF PROGRAM--*
LOAD-OF-PROGRAM.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.

  SELECT LAND1
         LANDX
    FROM T005T
    INTO TABLE I_LAND
    WHERE SPRAS = 'E'.

*-- selecting Shipment types
  select * from t173t
           into table it_shiptyp
           where SPRAS = 'E'.

INCLUDE Z_EMS_ADV_UT_CL_MAT1_3004_PBO.
INCLUDE Z_EMS_ADV_UT_CL_MAT1_3006_PBO.
INCLUDE Z_EMS_ADV_UT_CL_MAT1_3010_PBO.
INCLUDE Z_EMS_ADV_UT_CL_MAT1_3010_PAI.
INCLUDE Z_EMS_ADV_UT_CL_MAT1_3006_PAI.
INCLUDE Z_EMS_ADV_UT_CL_MAT1_3004_PAI.

INCLUDE Z_EMS_ADV_UT_CL_MAT1_3001_PAI.
