*----------------------------------------------------------------------*
***INCLUDE Z_MM_REP_007_01_F4_PLANTF01.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Form  F4_PLANT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f4_plant .

SELECT werks
        FROM t001w
         INTO TABLE it_plant.

  DELETE ADJACENT DUPLICATES FROM it_plant.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'WERKS'
      dynpprog        = sy-repid
      dynpnr          = sy-dynnr
      dynprofield     = 'S_WERKS-LOW'
      value_org       = 'S'
      multiple_choice = ' '
    TABLES
      value_tab       = it_PLANT.

ENDFORM.                    " F4_PLANT
*&---------------------------------------------------------------------*
*&      Form  F4_PLANT_HIGH
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f4_plant_high .
SELECT werks
        FROM t001w
         INTO TABLE it_plant.

  DELETE ADJACENT DUPLICATES FROM it_plant.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'WERKS'
      dynpprog        = sy-repid
      dynpnr          = sy-dynnr
      dynprofield     = 'S_WERKS-HIGH'
      value_org       = 'S'
      multiple_choice = ' '
    TABLES
      value_tab       = it_PLANT.


ENDFORM.                    " F4_PLANT_HIGH
*&---------------------------------------------------------------------*
*&      Form  F4_LGORT_LOW
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f4_lgort_low .
select werks
       lgort
       into table it_lgort
       from mchb
       where werks in s_werks.

  DELETE ADJACENT DUPLICATES FROM it_lgort.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'LGORT'
      dynpprog        = sy-repid
      dynpnr          = sy-dynnr
      dynprofield     = 'S_LGORT-LOW'
      value_org       = 'S'
      multiple_choice = ' '
    TABLES
      value_tab       = it_lgort.


ENDFORM.                    " F4_LGORT_LOW
*&---------------------------------------------------------------------*
*&      Form  F4_LGORT_HIGH
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f4_lgort_high .
select werks
       lgort
       into table it_lgort
       from mchb
       where werks in s_werks.

  DELETE ADJACENT DUPLICATES FROM it_lgort.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'LGORT'
      dynpprog        = sy-repid
      dynpnr          = sy-dynnr
      dynprofield     = 'S_LGORT-HIGH'
      value_org       = 'S'
      multiple_choice = ' '
    TABLES
      value_tab       = it_lgort.

ENDFORM.                    " F4_LGORT_HIGH
