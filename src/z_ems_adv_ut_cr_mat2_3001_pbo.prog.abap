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
  LOOP AT SCREEN.
    IF screen-group1 = 'GP'.
      IF v_flag = c_1.
        screen-input = c_one.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.      " IF SCREEN-GROUP1 = 'GP'.
    IF screen-group1 = 'GP1'.
*      IF zadvmuth-to_bank = 'X'.
        screen-input = 1.
        MODIFY SCREEN.
*      ELSE.
*        CLEAR : zadvmuth-zcname, zadvmuth-zcadd1, zadvmuth-zcadd2,
*        zadvmuth-zcadd3, zadvmuth-zctel, zadvmuth-zcfax, zadvmuth-zcswift,
*        zadvmuth-zcattn_per.
*        screen-input = 0.
*        MODIFY SCREEN.
*      ENDIF.
    ENDIF.
    IF zadvmuth-to_bank = 'X'.
*    Commented on 18.02.2009
*      IF screen-name = 'ZADVMUTH-ZCNAME' OR screen-name = 'ZADVMUTH-ZCADD1'
*         OR screen-name = 'ZADVMUTH-ZCADD2' OR screen-name = 'ZADVMUTH-ZCADD3'.
*        screen-required = 1.
*        MODIFY SCREEN.
*      ENDIF.
*    End Comment on 18.02.2009
    ELSE.
      IF screen-name = 'ZADVMUTH-ZCNAME' OR screen-name = 'ZADVMUTH-ZCADD1'
         OR screen-name = 'ZADVMUTH-ZCADD2' OR screen-name = 'ZADVMUTH-ZCADD3'.
        screen-required = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.
  ENDLOOP.

ENDMODULE.                 " STATUS_0110  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  GET_COUNTRY_DESC  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_country_desc OUTPUT.
  READ TABLE i_region INTO wa_region WITH KEY land1 = zadvmuth-zsland1
                                              bland = zadvmuth-zsregio.
  IF sy-subrc EQ 0.
    MOVE wa_region-bezei TO v_landl1.
  ELSE.
    MOVE '' TO v_landl1.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zsland1.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl2.
  ELSE.
    MOVE '' TO v_landl2.
  ENDIF.

  READ TABLE i_region INTO wa_region WITH KEY land1 = zadvmuth-zbland1
                                              bland = zadvmuth-zbregio.
  IF sy-subrc EQ 0.
    MOVE wa_region-bezei TO v_landl3.
  ELSE.
    MOVE '' TO v_landl3.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zbland1.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl4.
  ELSE.
    MOVE '' TO v_landl4.
  ENDIF.

  READ TABLE i_region INTO wa_region WITH KEY land1 = zadvmuth-znland1
                                              bland = zadvmuth-znregio.
  IF sy-subrc EQ 0.
    MOVE wa_region-bezei TO v_landl5.
  ELSE.
    MOVE '' TO v_landl5.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-znland1.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl6.
  ELSE.
    MOVE '' TO v_landl6.
  ENDIF.

  READ TABLE i_region INTO wa_region WITH KEY land1 = zadvmuth-zcland1
                                              bland = zadvmuth-zcregio.
  IF sy-subrc EQ 0.
    MOVE wa_region-bezei TO v_landl7.
  ELSE.
    MOVE '' TO v_landl7.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zcland1.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl8.
  ELSE.
    MOVE '' TO v_landl8.
  ENDIF.

  READ TABLE i_region INTO wa_region WITH KEY land1 = zadvmuth-zaland1
                                              bland = zadvmuth-zaregio.
  IF sy-subrc EQ 0.
    MOVE wa_region-bezei TO v_landl9.
  ELSE.
    MOVE '' TO v_landl9.
  ENDIF.

  READ TABLE i_land INTO wa_land WITH KEY land1 = zadvmuth-zaland1.
  IF sy-subrc EQ 0.
    MOVE wa_land-landx TO v_landl10.
  ELSE.
    MOVE '' TO v_landl10.
  ENDIF.


ENDMODULE.                 " GET_COUNTRY_DESC  OUTPUT
