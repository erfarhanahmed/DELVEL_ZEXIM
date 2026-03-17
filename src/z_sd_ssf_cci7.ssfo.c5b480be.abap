DATA: V_TEMP TYPE STRING,
V_TEMP1 TYPE STRING.
v_amount = v_amount + wa_matdesc1-value.
V_QTY = V_QTY + WA_matdesc1-FKIMG.
read table it_matdesc into wa_matdesc with key stlno = wa_matdesc1-stlno
bstkd = wa_matdesc1-bstkd.
move wa_matdesc-rate to wa_matdesc1-rate.

modify it_matdesc1 from wa_matdesc1 transporting rate
where stlno = wa_matdesc-stlno
and bstkd = wa_matdesc-bstkd.

*********PCS CODE(UOM)*************
select single mseHl from t006a into V_MSEHL where MSEHI = WA_MATDESC1-VRKME
and spras = 'EN'.

*******Unit of measure in kg's the decimals will be printed********

CLEAR  V_FKIMG1.
IF V_VRKME NE 'KG'.
MOVE WA_MATDESC1-FKIMG TO V_TEMP1.
SPLIT V_TEMP1 AT '.' INTO V_TEMP1 V_TEMP.
CONDENSE V_TEMP1.
MOVE V_TEMP1 TO V_FKIMG1.
ELSE.
MOVE WA_MATDESC1-FKIMG TO V_FKIMG1.
ENDIF.

CONDENSE V_FKIMG1 .






















