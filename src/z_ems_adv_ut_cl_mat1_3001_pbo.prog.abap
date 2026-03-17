*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_3001_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0110  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0110 OUTPUT.
*  SET PF-STATUS 'xxxxxxxx'.
*  SET TITLEBAR 'xxx'.
*LOOP AT SCREEN.
* IF SCREEN-GROUP1 = 'GP'.
*   IF V_FLAG = C_1.
*     SCREEN-INPUT = C_ONE.
*     MODIFY SCREEN.
*   ENDIF.
* ENDIF.      " IF SCREEN-GROUP1 = 'GP'.


*ENDLOOP.
ENDMODULE.                 " STATUS_0110  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  GET_COUNTRY_DESC  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_country_desc OUTPUT.
  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zsregio.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl1.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zsland1.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl2.
  ELSE.
    MOVE '' TO v_landl2.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zbregio.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl3.
  ELSE.
    MOVE '' TO v_landl3.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zbland1.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl4.
  ELSE.
    MOVE '' TO v_landl4.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-znregio.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl5.
  ELSE.
    MOVE '' TO v_landl5.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-znland1.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl6.
  ELSE.
    MOVE '' TO v_landl6.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zcregio.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl7.
  ELSE.
    MOVE '' TO v_landl7.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zcland1.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl8.
  ELSE.
    MOVE '' TO v_landl8.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zaregio.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl9.
  ELSE.
    MOVE '' TO v_landl9.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zaland1.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl10.
  ELSE.
    MOVE '' TO v_landl10.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth1-znbregio.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_nblandl1.
  ELSE.
    MOVE '' TO v_nblandl1.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth1-znbland1.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_nblandl2.
  ELSE.
    MOVE '' TO v_nblandl2.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth1-ziaregio.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_ialandl1.
  ELSE.
    MOVE '' TO v_ialandl1.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth1-zialand1.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_ialandl2.
  ELSE.
    MOVE '' TO v_ialandl2.
  ENDIF.


ENDMODULE.                 " GET_COUNTRY_DESC  OUTPUT
