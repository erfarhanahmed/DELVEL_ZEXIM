TYPES:BEGIN OF ST_MHND_AMT,
KUNNR TYPE KUNNR,
SHKZG TYPE SHKZG,
DMSHB TYPE DMSHB,
END OF ST_MHND_AMT,

BEGIN OF ST_KNA1,
  KUNNR TYPE KUNNR,
  NAME1 TYPE NAME1_GP,
  END OF ST_KNA1,

  BEGIN OF st_po,
    bukrs TYPE bukrs,
    kunnr TYPE kunnr,
    belnr TYPE bkpf-belnr,
    bstnk TYPE vbak-bstnk,
    END OF st_po,

    BEGIN OF st_temp,
      bukrs TYPE bukrs,
      belnr TYPE bkpf-belnr,
      END OF st_temp
  .

 TYPES:BEGIN OF st_mhnd_amt2,
belnr TYPE belnr,
bukrs TYPE bukrs,
kunnr TYPE kunnr,
shkzg TYPE shkzg,
dmbtr  TYPE dmbtr,
END OF st_mhnd_amt2.


*
*
*
*
*
*
*

