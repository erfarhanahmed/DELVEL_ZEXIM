*&---------------------------------------------------------------------*
*& Include ZEMS_APPLICATION_TOP                              Module poo*
*&                                                                     *
*&---------------------------------------------------------------------*

PROGRAM  zems_application                                            .
*--declaraion of work variables--*

DATA : ok_code         TYPE sy-ucomm,
       v_bukrs         TYPE zadvh-bukrs value '1000',
       v_bukrs1        TYPE zadvh-bukrs value '1000',
       v_lity          TYPE zadvh-zlity, " VALUE 'ADVL',
       v_repid         TYPE sy-repid,
       v_dynum         TYPE sy-dynnr,
       v_tempcode      TYPE sy-ucomm,
       box1(20)        type c value 'Application Creation'.

TYPES : BEGIN OF t_bukrs,
          bukrs    TYPE      zprofile-bukrs,
          butxt    TYPE      zprofile-butxt,
        END OF t_bukrs.

DATA : i_bukrs   TYPE STANDARD TABLE OF t_bukrs.

DATA : V_FLAG(3) TYPE C.
