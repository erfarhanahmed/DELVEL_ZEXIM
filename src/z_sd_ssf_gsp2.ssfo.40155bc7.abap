

IF wa_header-name1 is NOT INITIAL.
 CONCATENATE wa_header-name1 v_exporter INTO v_exporter
                               SEPARATED BY ' '.
ENDIF.
TRANSLATE v_exporter TO UPPER CASE.





















