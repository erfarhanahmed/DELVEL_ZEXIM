CLEAR: v_exporter,
       v_consignee.
*BREAK pmg-bp.
IF wa_header-zstras is NOT initial.
CONCATENATE wa_header-zstras '' INTO v_consignee.
ENDIF.

IF wa_header-zstreet3 is NOT initial.

CONCATENATE v_consignee wa_header-zstreet3 INTO v_consignee
SEPARATED BY ', '.
ENDIF.

IF wa_header-zchnst is NOT initial.

CONCATENATE v_consignee wa_header-zchnst INTO v_consignee
SEPARATED BY ', '.
ENDIF.

IF wa_header-zsort is NOT initial.
CONCATENATE  v_consignee wa_header-zsort INTO v_consignee
SEPARATED BY ' '.
CONCATENATE v_consignee '.' INTO v_consignee.
ENDIF.

IF wa_header-str_suppl1 is NOT initial.
CONCATENATE   v_exporter wa_header-str_suppl1 INTO v_exporter
SEPARATED BY ', '.
ENDIF.

IF wa_header-city1 is NOT initial.
CONCATENATE v_exporter wa_header-city1 INTO v_exporter
SEPARATED BY ', '.
ENDIF.

IF wa_header-city2 is NOT initial.
CONCATENATE wa_header-city2 v_exporter  INTO v_exporter.
ENDIF.

IF wa_header-bezei is NOT initial.
CONCATENATE v_exporter wa_header-bezei INTO v_exporter
SEPARATED BY ', '.
ENDIF.

IF wa_header-landx is NOT initial.
CONCATENATE v_exporter wa_header-landx  INTO v_exporter
SEPARATED BY ' '.
CONCATENATE v_exporter '.' INTO v_exporter.
ENDIF.

v_box_no = wa_header-zcbm.
v_palno  = wa_header-palno.

SHIFT v_palno LEFT DELETING LEADING space.

DATA: v1(13),
      v2(3).

SPLIT v_box_no at '.' INTO v1 v2.

CLEAR:v_box_no .
v_box_no = v1.
CONDENSE v_box_no.

v_name = wa_header-name1.
TRANSLATE v_name TO UPPER CASE.
TRANSLATE v_exporter TO UPPER CASE.
TRANSLATE v_consignee TO UPPER CASE.
