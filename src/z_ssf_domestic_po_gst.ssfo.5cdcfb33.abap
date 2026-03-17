DATA: BEGIN OF it_banfn OCCURS 0,
        banfn TYPE ekpo-banfn,
      END OF it_banfn,

      v_lines type i.

clear v_banfn.
*BREAK pmg-bp.
SELECT banfn
  FROM ekpo
  INTO TABLE it_banfn
  WHERE ebeln EQ wa_head-ebeln.
*  AND   ebelp EQ wa_item-ebelp.

sort it_banfn[].
DELETE ADJACENT DUPLICATES FROM it_banfn.

DESCRIBE TABLE it_banfn LINES v_lines.

LOOP AT it_banfn.

  IF v_lines > 1.
    CONCATENATE it_banfn-banfn v_banfn INTO v_banfn
                SEPARATED BY '/'.
  ELSEIF v_lines = 1.
    v_banfn = it_banfn-banfn.
  ENDIF.
ENDLOOP.

if v_banfn is not INITIAL.
    select single AFNAM
              FROM EBAN
         INTO V_AFNAM
      WHERE BANFN = v_banfn.

ENDIF.

          .







































