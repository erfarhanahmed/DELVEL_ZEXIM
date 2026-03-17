

*BREAK pmg-bp.
READ TABLE it_adr2 INTO wa_adr2 INDEX 1.
MOVE : wa_adr2-TELNR_LONG to v_tel1.
CLEAR wa_adr2-TELNR_LONG.

READ TABLE it_adr2 INTO wa_adr2 INDEX 2.
if wa_adr2-TELNR_LONG is not INITIAL.
MOVE : wa_adr2-TELNR_LONG to v_tel2.
ENDIF.
CLEAR wa_adr2-TELNR_LONG.

READ TABLE it_adr2 INTO wa_adr2 INDEX 3.
if wa_adr2-TELNR_LONG is not INITIAL.
MOVE : wa_adr2-TELNR_LONG to v_tel3.
ENDIF.
CLEAR wa_adr2-TELNR_LONG.

READ TABLE it_adr2 INTO wa_adr2 INDEX 4.
if wa_adr2-TELNR_LONG is not INITIAL.
MOVE : wa_adr2-TELNR_LONG to v_tel4.
ENDIF.
CLEAR wa_adr2-TELNR_LONG.

CONCATENATE v_tel1 v_tel2 v_tel3 v_tel4 INTO v_tel
                    SEPARATED BY ','.


















