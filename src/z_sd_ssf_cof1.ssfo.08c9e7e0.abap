
IF wa_header-zstras is not INITIAL.
 CONCATENATE wa_header-zstras ',' INTO v_zstras
 SEPARATED BY space.
ENDIF.

IF wa_header-zstreet3 is not INITIAL.
 CONCATENATE wa_header-zstreet3 ',' INTO v_zstreet3
 SEPARATED BY space.
ENDIF.

IF wa_header-zsort is not INITIAL.
 CONCATENATE wa_header-zsort ',' INTO v_zsort
 SEPARATED BY space.
ENDIF.

IF wa_header-znstras is not INITIAL.
 CONCATENATE wa_header-znstras ',' INTO v_znstras
 SEPARATED BY space.
ENDIF.

IF wa_header-znstreet3 is not INITIAL.
 CONCATENATE wa_header-znstreet3 ',' INTO v_znstreet3
 SEPARATED BY space.
ENDIF.

CONDENSE v_znstras.
CONDENSE v_znstreet3.

IF wa_header-ziastreet2 is not INITIAL.
 CONCATENATE wa_header-ziastreet2 ',' INTO v_ziastreet2
 SEPARATED BY space.
ENDIF.

IF wa_header-ziastreet3 is not INITIAL.
 CONCATENATE wa_header-ziastreet3 ',' INTO v_ziastreet3
 SEPARATED BY space.
ENDIF.

IF wa_header-ziaort is not INITIAL.
 CONCATENATE wa_header-ziaort ',' INTO v_ziaort
 SEPARATED BY space.
ENDIF.














