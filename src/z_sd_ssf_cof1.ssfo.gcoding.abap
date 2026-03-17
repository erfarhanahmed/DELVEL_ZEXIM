V_COUNT = 0.
v_fkimg = 0.

loop at it_item into wa_item.
  v_fkimg = v_fkimg + wa_item-fkimg.
ENDLOOP.

IF wa_header-zstras IS NOT INITIAL.
  CONCATENATE wa_header-zstras '' INTO v_consignee.
ENDIF.

IF wa_header-zstreet3 IS NOT INITIAL.
  IF v_consignee IS NOT INITIAL.
    CONCATENATE v_consignee ', ' INTO v_consignee.
  ENDIF.

  CONCATENATE v_consignee wa_header-zstreet3 INTO v_consignee.
ENDIF.

IF wa_header-zchnst IS NOT INITIAL.
  IF v_consignee IS NOT INITIAL.
    CONCATENATE v_consignee ', ' INTO v_consignee.
  ENDIF.

  CONCATENATE v_consignee wa_header-zchnst INTO v_consignee.
ENDIF.

IF wa_header-zsort IS NOT INITIAL.
  IF v_consignee IS NOT INITIAL.
    CONCATENATE v_consignee ', ' INTO v_consignee.
  ENDIF.

  CONCATENATE v_consignee wa_header-zsort INTO v_consignee.
ENDIF.

IF wa_header-zsstate IS NOT INITIAL.
  IF v_consignee IS NOT INITIAL.
    CONCATENATE v_consignee ', ' INTO v_consignee.
  ENDIF.

  CONCATENATE v_consignee wa_header-zsstate INTO v_consignee.
ENDIF.

IF wa_header-zslandx IS NOT INITIAL.
  IF v_consignee IS NOT INITIAL.
    CONCATENATE v_consignee ', ' INTO v_consignee.
  ENDIF.

  CONCATENATE v_consignee wa_header-zslandx INTO v_consignee.
ENDIF.

*******************************************************

IF wa_header-znname IS NOT INITIAL.
  CONCATENATE wa_header-znname '' INTO v_notify1.
ENDIF.

IF wa_header-znstras IS NOT INITIAL.
  IF v_notify1 IS NOT INITIAL.
    CONCATENATE v_notify1 ', ' INTO v_notify1.
  ENDIF.

  CONCATENATE v_notify1 wa_header-znstras INTO v_notify1.
ENDIF.

IF wa_header-znstreet3 IS NOT INITIAL.
  IF v_notify1 IS NOT INITIAL.
    CONCATENATE v_notify1 ', ' INTO v_notify1.
  ENDIF.

  CONCATENATE v_notify1 wa_header-znstreet3 INTO v_notify1.
ENDIF.

IF wa_header-znhnst IS NOT INITIAL.
  IF v_notify1 IS NOT INITIAL.
    CONCATENATE v_notify1 ', ' INTO v_notify1.
  ENDIF.

  CONCATENATE v_notify1 wa_header-znhnst INTO v_notify1.
ENDIF.

IF wa_header-zncity IS NOT INITIAL.
  IF v_notify1 IS NOT INITIAL.
    CONCATENATE v_notify1 ', ' INTO v_notify1.
  ENDIF.

  CONCATENATE v_notify1 wa_header-zncity INTO v_notify1.
ENDIF.

IF wa_header-znstate IS NOT INITIAL.
  IF v_notify1 IS NOT INITIAL.
    CONCATENATE v_notify1 ', ' INTO v_notify1.
  ENDIF.

  CONCATENATE v_notify1 wa_header-znstate INTO v_notify1.
ENDIF.

IF wa_header-znlandx IS NOT INITIAL.
  IF v_notify1 IS NOT INITIAL.
    CONCATENATE v_notify1 ', ' INTO v_notify1.
  ENDIF.

  CONCATENATE v_notify1 wa_header-znlandx INTO v_notify1.
ENDIF.

IF wa_header-znpcod IS NOT INITIAL.
  IF v_notify1 IS NOT INITIAL.
    CONCATENATE v_notify1 ', ' INTO v_notify1.
  ENDIF.

  CONCATENATE v_notify1 wa_header-znpcod INTO v_notify1.
ENDIF.

***********************************************************

IF wa_header-zianame IS NOT INITIAL.
  CONCATENATE wa_header-zianame '' INTO v_notify2.
ENDIF.

IF wa_header-ziastreet2 IS NOT INITIAL.
  IF v_notify2 IS NOT INITIAL.
    CONCATENATE v_notify2 ', ' INTO v_notify2.
  ENDIF.

  CONCATENATE v_notify2 wa_header-ziastreet2 INTO v_notify2.
ENDIF.

IF wa_header-ziastreet3 IS NOT INITIAL.
  IF v_notify2 IS NOT INITIAL.
    CONCATENATE v_notify2 ', ' INTO v_notify2.
  ENDIF.

  CONCATENATE v_notify2 wa_header-ziastreet3 INTO v_notify2.
ENDIF.

IF wa_header-ziastras IS NOT INITIAL.
  IF v_notify2 IS NOT INITIAL.
    CONCATENATE v_notify2 ', ' INTO v_notify2.
  ENDIF.

  CONCATENATE v_notify2 wa_header-ziastras INTO v_notify2.
ENDIF.

IF wa_header-ziaort IS NOT INITIAL.
  IF v_notify2 IS NOT INITIAL.
    CONCATENATE v_notify2 ', ' INTO v_notify2.
  ENDIF.

  CONCATENATE v_notify2 wa_header-ziaort INTO v_notify2.
ENDIF.

IF wa_header-ziastate IS NOT INITIAL.
  IF v_notify2 IS NOT INITIAL.
    CONCATENATE v_notify2 ', ' INTO v_notify2.
  ENDIF.

  CONCATENATE v_notify2 wa_header-ziastate INTO v_notify2.
ENDIF.

IF wa_header-zialandx IS NOT INITIAL.
  IF v_notify2 IS NOT INITIAL.
    CONCATENATE v_notify2 ', ' INTO v_notify2.
  ENDIF.

  CONCATENATE v_notify2 wa_header-zialandx INTO v_notify2.
ENDIF.

IF wa_header-ziapstl IS NOT INITIAL.
  IF v_notify2 IS NOT INITIAL.
    CONCATENATE v_notify2 ', ' INTO v_notify2.
  ENDIF.

  CONCATENATE v_notify2 wa_header-ziapstl INTO v_notify2.
ENDIF.





break pmg-abap01.

SELECT SINGLE bukrs
from ZADVMUTH
INTO c_code
where vbeln = wa_header-vbeln.










