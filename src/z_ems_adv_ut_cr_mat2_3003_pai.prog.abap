*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT2_3003_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  check_landx  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_landx INPUT.
  DATA v_landx TYPE t005t-landx.
  SELECT SINGLE landx
         FROM t005t
         INTO v_landx
         WHERE landx = zadvmuth-zdest.
  IF sy-subrc IS NOT INITIAL.
    MESSAGE e001(zems) WITH 'Invalid Destination Country'.
  ENDIF.

ENDMODULE.                 " check_landx  INPUT
*&---------------------------------------------------------------------*
*&      Module  get_ship_desc  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_ship_desc INPUT.

  READ TABLE it_shiptyp INTO wa_shiptyp WITH KEY vsart = zadvmuth-zshtyp.
  IF sy-subrc IS INITIAL.
    MOVE wa_shiptyp-bezei TO t173t-bezei.
  ELSE.
    CLEAR t173t.
  ENDIF.
ENDMODULE.                 " get_ship_desc  INPUT
