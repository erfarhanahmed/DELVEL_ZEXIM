*----------------------------------------------------------------------*
*   INCLUDE ZMRPURTOP                                                  *
*----------------------------------------------------------------------*
IF r1 = 'X' or r3 = 'X'.

*    w_keyinfo-header01 = 'BELNR'.
*    w_keyinfo-item01   = 'BELNR'.

  CLEAR fcat.
  fcat-fieldname = 'SAKNR'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'G/L'.
  fcat-seltext_m = 'G/L'.
  fcat-seltext_l = 'G/L'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'BELNR'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'INVOICE NO'.
  fcat-seltext_m = 'INVOICE NO'.
  fcat-seltext_l = 'INVOICE NO'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
*  fcat-key = 'X'.
  fcat-hotspot = 'X'.
  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'GJAHR'.
*  fcat-outputlen = 4.
*  fcat-seltext_s = 'FISCAL YEAR'.
*  fcat-seltext_m = 'FISCAL YEAR'.
*  fcat-seltext_l = 'FISCAL YEAR'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'NUMC'.
**  fcat-key = 'X'.
*  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'LIFNR'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'VENDOR'.
  fcat-seltext_m = 'VENDOR'.
  fcat-seltext_l = 'VENDOR'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-no_zero  = 'X'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'NAME1'.
  fcat-outputlen = 40.
  fcat-seltext_s = 'VENDOR NAME'.
  fcat-seltext_m = 'VENDOR NAME'.
  fcat-seltext_l = 'VENDOR NAME'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'V_TYPE'.
*  fcat-outputlen = 30.
*  fcat-seltext_s = 'VENDOR TYPE'.
*  fcat-seltext_m = 'VENDOR TYPE'.
*  fcat-seltext_l = 'VENDOR TYPE'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'CHAR'.
*  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'STREET'.
*  fcat-outputlen = 30.
*  fcat-seltext_s = 'STREET'.
*  fcat-seltext_m = 'STREET'.
*  fcat-seltext_l = 'STREET'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'CHAR'.
*  APPEND fcat.
*
*  CLEAR fcat.
*  fcat-fieldname = 'STREET1'.
*  fcat-outputlen = 30.
*  fcat-seltext_s = 'STREET1'.
*  fcat-seltext_m = 'STREET1'.
*  fcat-seltext_l = 'STREET1'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'CHAR'.
*  APPEND fcat.
*
*  CLEAR fcat.
*  fcat-fieldname = 'STREET2'.
*  fcat-outputlen = 30.
*  fcat-seltext_s = 'STREET2'.
*  fcat-seltext_m = 'STREET2'.
*  fcat-seltext_l = 'STREET2'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'CHAR'.
*  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'CITY1'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'CITY1'.
  fcat-seltext_m = 'CITY1'.
  fcat-seltext_l = 'CITY1'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'CITY2'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'DISTRICT'.
  fcat-seltext_m = 'DISTRICT'.
  fcat-seltext_l = 'DISTRICT'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'REGION'.
  fcat-outputlen = 20.
  fcat-seltext_s = 'REGION'.
  fcat-seltext_m = 'REGION'.
  fcat-seltext_l = 'REGION'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'TEL_NUMBER'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'MOBILE NUMBER'.
  fcat-seltext_m = 'MOBILE NUMBER'.
  fcat-seltext_l = 'MOBILE NUMBER'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'SMTP_ADDR'.
  fcat-outputlen = 30.
  fcat-seltext_s = 'Vendor E-Mail Id'.
  fcat-seltext_m = 'Vendor E-Mail Id'.
  fcat-seltext_l = 'Vendor E-Mail Id'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'BUDAT'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'POSTING DATE'.
  fcat-seltext_m = 'POSTING DATE'.
  fcat-seltext_l = 'POSTING DATE'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'D'.
  fcat-datatype = 'DATS'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'XBLNR'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'REF DOC NO'.
  fcat-seltext_m = 'REF DOC NO'.
  fcat-seltext_l = 'REF DOC NO'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'BLDAT'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'DOC DATE'.
  fcat-seltext_m = 'DOC DATE'.
  fcat-seltext_l = 'DOC DATE'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'D'.
  fcat-datatype = 'DATS'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'WAERS'.
  fcat-outputlen = 5.
  fcat-seltext_s = 'CURRENCY'.
  fcat-seltext_m = 'CURRENCY'.
  fcat-seltext_l = 'CURRENCY'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CUKY'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'MWSKZ1'.
  fcat-outputlen = 2.
  fcat-seltext_s = 'TAX CODE'.
  fcat-seltext_m = 'TAX CODE'.
  fcat-seltext_l = 'TAX CODE'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'KURSF'.
*  fcat-outputlen = 15.
*  fcat-seltext_s = 'EXCHANGE RATE'.
*  fcat-seltext_m = 'EXCHANGE RATE'.
*  fcat-seltext_l = 'EXCHANGE RATE'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'P'.
*  fcat-datatype = 'DEC'.
*  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'ACCDOC'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'ACC DOC NO'.
  fcat-seltext_m = 'ACC DOC NO'.
  fcat-seltext_l = 'ACC DOC NO'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  fcat-hotspot = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'EBELN'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'PO NO'.
  fcat-seltext_m = 'PO NO'.
  fcat-seltext_l = 'PO NO'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  fcat-hotspot = 'X'.
  APPEND fcat.

  IF r3 IS NOT INITIAL.
  CLEAR fcat.
  fcat-fieldname = 'EBELP'.
  fcat-outputlen = 5.
  fcat-seltext_s = 'PO ITEM NO'.
  fcat-seltext_m = 'PO ITEM NO'.
  fcat-seltext_l = 'PO ITEM NO'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'NUMC'.
  APPEND fcat.
  ENDIF.

*  CLEAR fcat.
*  fcat-fieldname = 'AEDAT'.
*  fcat-outputlen = 10.
*  fcat-seltext_s = 'PO DATE'.
*  fcat-seltext_m = 'PO DATE'.
*  fcat-seltext_l = 'PO DATE'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'D'.
*  fcat-datatype = 'DATS'.
*  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'BATXT'.
  fcat-outputlen = 20.
  fcat-seltext_s = 'PO TYPE'.
  fcat-seltext_m = 'PO TYPE'.
  fcat-seltext_l = 'PO TYPE'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-lowercase = 'X'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  IF r3 IS NOT INITIAL.
  CLEAR fcat.
  fcat-fieldname = 'MATNR'.
  fcat-outputlen = 18.
  fcat-seltext_s = 'MATERIAL'.
  fcat-seltext_m = 'MATERIAL'.
  fcat-seltext_l = 'MATERIAL'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'MAKTX'.
  fcat-outputlen = 40.
  fcat-seltext_s = 'MATERIAL DESCRIPTION'.
  fcat-seltext_m = 'MATERIAL DESCRIPTION'.
  fcat-seltext_l = 'MATERIAL DESCRIPTION'.
  fcat-ddictxt = 'L'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'MTBEZ'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'MATERIAL TYPE'.
  fcat-seltext_m = 'MATERIAL TYPE'.
  fcat-seltext_l = 'MATERIAL TYPE'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'WGBEZ'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'MATERIAL GROUP'.
  fcat-seltext_m = 'MATERIAL GROUP'.
  fcat-seltext_l = 'MATERIAL GROUP'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.
  ENDIF.

  CLEAR fcat.
  fcat-fieldname = 'J_1ILSTNO'.
  fcat-outputlen = 40.
  fcat-seltext_s = 'LST NO'.
  fcat-seltext_m = 'LST NO'.
  fcat-seltext_l = 'LST NO'.
  fcat-ddictxt = 'L'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'J_1ICSTNO'.
  fcat-outputlen = 40.
  fcat-seltext_s = 'CST NO'.
  fcat-seltext_m = 'CST NO'.
  fcat-seltext_l = 'CST NO'.
  fcat-ddictxt = 'L'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.


  CLEAR fcat.
  fcat-fieldname = 'J_1IPANNO'.
  fcat-outputlen = 40.
  fcat-seltext_s = 'PAN NO'.
  fcat-seltext_m = 'PAN NO'.
  fcat-seltext_l = 'PAN NO'.
  fcat-ddictxt = 'L'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'TINNO'.
  fcat-outputlen = 40.
  fcat-seltext_s = 'Servie Tax NO'.
  fcat-seltext_m = 'Servie Tax NO'.
  fcat-seltext_l = 'Servie Tax NO'.
  fcat-ddictxt = 'L'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'BANFN'.
*  fcat-outputlen = 10.
*  fcat-seltext_s = 'PR NUMBER'.
*  fcat-seltext_m = 'PR NUMBER'.
*  fcat-seltext_l = 'PR NUMBER'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'CHAR'.
*  APPEND fcat.
*
*  CLEAR fcat.
*  fcat-fieldname = 'FRGDT'.
*  fcat-outputlen = 10.
*  fcat-seltext_s = 'PR DATE'.
*  fcat-seltext_m = 'PR DATE'.
*  fcat-seltext_l = 'PR DATE'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'D'.
*  fcat-datatype = 'DATS'.
*  APPEND fcat.
*
*  CLEAR fcat.
*  fcat-fieldname = 'ZRGSINO'.
*  fcat-outputlen = 10.
*  fcat-seltext_s = 'INWARD REF NO'.
*  fcat-seltext_m = 'INWARD REF NO'.
*  fcat-seltext_l = 'INWARD REF NO'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'CHAR'.
*  fcat-hotspot = 'X'.
*  APPEND fcat.
*
*  CLEAR fcat.
*  fcat-fieldname = 'ZRGDATE1'.
*  fcat-outputlen = 10.
*  fcat-seltext_s = 'INWARD REF DATE'.
*  fcat-seltext_m = 'INWARD REF DATE'.
*  fcat-seltext_l = 'INWARD REF DATE'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'D'.
*  fcat-datatype = 'CHAR'.
*  fcat-hotspot = 'X'.
*  APPEND fcat.

  IF r3 IS NOT INITIAL.
  CLEAR fcat.
  fcat-fieldname = 'LFBNR'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'GR NO'.
  fcat-seltext_m = 'GR NO'.
  fcat-seltext_l = 'GR NO'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  fcat-hotspot = 'X'.
  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'LFPOS'.
*  fcat-outputlen = 4.
*  fcat-seltext_s = 'GR ITEM NO'.
*  fcat-seltext_m = 'GR ITEM NO'.
*  fcat-seltext_l = 'GR ITEM NO'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'NUMC'.
*  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'BUDAT2'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'GR DATE'.
  fcat-seltext_m = 'GR DATE'.
  fcat-seltext_l = 'GR DATE'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'D'.
  fcat-datatype = 'DATS'.
  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'LFGJA'.
*  fcat-outputlen = 4.
*  fcat-seltext_s = 'GR FISCAL YEAR'.
*  fcat-seltext_m = 'GR FISCAL YEAR'.
*  fcat-seltext_l = 'GR FISCAL YEAR'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'NUMC'.
*  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'KOSTL1'.
*  fcat-outputlen = 10.
*  fcat-seltext_s = 'Cost Centre'.
*  fcat-seltext_m = 'Cost Centre'.
*  fcat-seltext_l = 'Cost Centre'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'CHAR'.
*  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'KOSTL2'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'Internal Order'.
  fcat-seltext_m = 'Internal Order'.
  fcat-seltext_l = 'Internal Order'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'NETPR'.
*  fcat-outputlen = 12.
*  fcat-seltext_s = 'Rate Per UOM'.
*  fcat-seltext_m = 'Rate Per UOM'.
*  fcat-seltext_l = 'Rate Per UOM'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'P'.
*  fcat-datatype = 'CURR'.
*  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'MEINS'.
  fcat-outputlen = 3.
  fcat-seltext_s = 'UOM'.
  fcat-seltext_m = 'UOM'.
  fcat-seltext_l = 'UOM'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'UNIT'.
  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'BPMNG'.
*  fcat-outputlen = 17.
*  fcat-seltext_s = 'GR QTY'.
*  fcat-seltext_m = 'GR QTY'.
*  fcat-seltext_l = 'GR QTY'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'P'.
*  fcat-datatype = 'QUAN'.
*  fcat-qfieldname = 'MEINS'.
*  fcat-do_sum = 'X'.
*  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'MENGE'.
  fcat-outputlen = 17.
  fcat-seltext_s = 'INV QTY'.
  fcat-seltext_m = 'INV QTY'.
  fcat-seltext_l = 'INV QTY'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'QUAN'.
  fcat-qfieldname = 'MEINS'.
  fcat-do_sum = 'X'.
  APPEND fcat.
  ENDIF.

  CLEAR fcat.
  fcat-fieldname = 'WERKS'.
  fcat-outputlen = 4.
  fcat-seltext_s = 'PLANT'.
  fcat-seltext_m = 'PLANT'.
  fcat-seltext_l = 'PLANT'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'WRBTR'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'AMOUNT'.
  fcat-seltext_m = 'AMOUNT'.
  fcat-seltext_l = 'AMOUNT'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'EXDUTY'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'EXCISE DUTY'.
  fcat-seltext_m = 'EXCISE DUTY'.
  fcat-seltext_l = 'EXCISE DITY'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'TAX_AMT'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'TAX BASE AMOUNT'.
  fcat-seltext_m = 'TAX BASE AMOUNT'.
  fcat-seltext_l = 'TAX BASE AMOUNT'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  IF r3 IS NOT INITIAL.
  CLEAR fcat.
  fcat-fieldname = 'PER'.
  fcat-outputlen = 11.
  fcat-seltext_s = 'PERCENTAGE'.
  fcat-seltext_m = 'PERCENTAGE'.
  fcat-seltext_l = 'PERCENTAGE'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-just    = 'R'.
  APPEND fcat.


  CLEAR fcat.
  fcat-fieldname = 'KSCHL'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'CONDITION'.
  fcat-seltext_m = 'CONDITION'.
  fcat-seltext_l = 'CONDITION'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
*FCAT-DATATYPE = 'CURR'.
*FCAT-DO_SUM = 'X'.
  APPEND fcat.
  ENDIF.

  CLEAR fcat.
  fcat-fieldname = 'VATDED'.
  fcat-outputlen = 17.
  fcat-seltext_s = 'VAT DED'.
  fcat-seltext_m = 'VAT DED'.
  fcat-seltext_l = 'VAT DED'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'QUAN'.
  fcat-qfieldname = 'FTUNIT'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'VATND'.
  fcat-outputlen = 17.
  fcat-seltext_s = 'VAT ND'.
  fcat-seltext_m = 'VAT ND'.
  fcat-seltext_l = 'VAT ND'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'QUAN'.
  fcat-qfieldname = 'FTUNIT'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'CST'.
  fcat-outputlen = 17.
  fcat-seltext_s = 'CST'.
  fcat-seltext_m = 'CST'.
  fcat-seltext_l = 'CST'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'QUAN'.
  fcat-qfieldname = 'FTUNIT'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'STAX'.
  fcat-outputlen = 17.
  fcat-seltext_s = 'SERVICE TAX'.
  fcat-seltext_m = 'SERVICE TAX'.
  fcat-seltext_l = 'SERVICE TAX'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'QUAN'.
  fcat-qfieldname = 'FTUNIT'.
  fcat-do_sum = 'X'.
  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'FTQTY'.
*  fcat-outputlen = 17.
*  fcat-seltext_s = 'FREIGHT QTY'.
*  fcat-seltext_m = 'FREIGHT QTY'.
*  fcat-seltext_l = 'FREIGHT QTY'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'P'.
*  fcat-datatype = 'QUAN'.
*  fcat-qfieldname = 'FTUNIT'.
*  fcat-do_sum = 'X'.
*  APPEND fcat.
*
*  CLEAR fcat.
*  fcat-fieldname = 'FTUNIT'.
*  fcat-outputlen = 3.
*  fcat-seltext_s = 'UNITS'.
*  fcat-seltext_m = 'UNITS'.
*  fcat-seltext_l = 'UNITS'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'UNIT'.
*  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'FREIGHT'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'FREIGHT AMT'.
  fcat-seltext_m = 'FREIGHT AMT'.
  fcat-seltext_l = 'FREIGHT AMT'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'INQTY'.
*  fcat-outputlen = 17.
*  fcat-seltext_s = 'INSURANCE QTY'.
*  fcat-seltext_m = 'INSURANCE QTY'.
*  fcat-seltext_l = 'INSURANCE QTY'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'P'.
*  fcat-datatype = 'QUAN'.
*  fcat-qfieldname = 'INUNIT'.
*  fcat-do_sum = 'X'.
*  APPEND fcat.
*
*
*  CLEAR fcat.
*  fcat-fieldname = 'INUNIT'.
*  fcat-outputlen = 3.
*  fcat-seltext_s = 'UNITS'.
*  fcat-seltext_m = 'UNITS'.
*  fcat-seltext_l = 'UNITS'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'UNIT'.
*  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'INS'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'INSURANCE AMT'.
  fcat-seltext_m = 'INSURANCE AMT'.
  fcat-seltext_l = 'INSURANCE AMT'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'OCQTY'.
*  fcat-outputlen = 17.
*  fcat-seltext_s = 'OCTRAI QTY'.
*  fcat-seltext_m = 'OCTRAI QTY'.
*  fcat-seltext_l = 'OCTRAI QTY'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'P'.
*  fcat-datatype = 'QUAN'.
*  fcat-qfieldname = 'OCUNIT'.
*  fcat-do_sum = 'X'.
*  APPEND fcat.
*
*  CLEAR fcat.
*  fcat-fieldname = 'OCUNIT'.
*  fcat-outputlen = 3.
*  fcat-seltext_s = 'UNITS'.
*  fcat-seltext_m = 'UNITS'.
*  fcat-seltext_l = 'UNITS'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'UNIT'.
*  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'OCT'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'OCTRAI AMT'.
  fcat-seltext_m = 'OCTRAI AMT'.
  fcat-seltext_l = 'OCTRAI AMT'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'OTQTY'.
*  fcat-outputlen = 17.
*  fcat-seltext_s = 'OTHERS QTY'.
*  fcat-seltext_m = 'OTHERS QTY'.
*  fcat-seltext_l = 'OTHERS QTY'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'P'.
*  fcat-datatype = 'QUAN'.
*  fcat-qfieldname = 'OTUNIT'.
*  fcat-do_sum = 'X'.
*  APPEND fcat.
*
*  CLEAR fcat.
*  fcat-fieldname = 'OTUNIT'.
*  fcat-outputlen = 3.
*  fcat-seltext_s = 'UNITS'.
*  fcat-seltext_m = 'UNITS'.
*  fcat-seltext_l = 'UNITS'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'UNIT'.
*  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'OTHRS'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'OTHER CHARGES'.
  fcat-seltext_m = 'OTHER CHARGES'.
  fcat-seltext_l = 'OTHER CHARGES'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'MISC'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'Miscellaneous'.
  fcat-seltext_m = 'Miscellaneous'.
  fcat-seltext_l = 'Miscellaneous'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'GLAMT'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'G/L Tab Amt.'.
  fcat-seltext_m = 'G/L Tab Amt.'.
  fcat-seltext_l = 'G/L Tab Amt.'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'MATAMT'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'Material Tab Amt.'.
  fcat-seltext_m = 'Material Tab Amt.'.
  fcat-seltext_l = 'Material Tab Amt.'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'TOT'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'TOTAL'.
  fcat-seltext_m = 'TOTAL'.
  fcat-seltext_l = 'TOTAL'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'NET'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'NET AMOUNT'.
  fcat-seltext_m = 'NET AMOUNT'.
  fcat-seltext_l = 'NET AMOUNT'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'TDS'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'TDS'.
  fcat-seltext_m = 'TDS'.
  fcat-seltext_l = 'TDS'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'WCT'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'WCT'.
  fcat-seltext_m = 'WCT'.
  fcat-seltext_l = 'WCT'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'ACT'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'INV GROSS AMT'.
  fcat-seltext_m = 'INV GROSS AMT'.
  fcat-seltext_l = 'INV GROSS AMT'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'VARI'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'VAR AMOUNT'.
  fcat-seltext_m = 'VAR AMOUNT'.
  fcat-seltext_l = 'VAR AMOUNT'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'BEZNK'.
*  fcat-outputlen = 16.
*  fcat-seltext_s = 'Unplanned Cost'.
*  fcat-seltext_m = 'Unplanned Cost'.
*  fcat-seltext_l = 'Unplanned Cost'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'P'.
*  fcat-datatype = 'CURR'.
*  fcat-do_sum = 'X'.
*  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'TEXT1'.
  fcat-outputlen = 50.
  fcat-seltext_s = 'Tax Code Desc'.
  fcat-seltext_m = 'Tax Code Desc'.
  fcat-seltext_l = 'Tax Code Desc'.
  fcat-ddictxt = 'L'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'BELNR1'.
*  fcat-outputlen = 10.
*  fcat-seltext_s = 'FI DOC NO'.
*  fcat-seltext_m = 'FI DOC NO'.
*  fcat-seltext_l = 'FI DOC NO'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'CHAR'.
**  fcat-key = 'X'.
*  fcat-hotspot = 'X'.
*  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'BUDAT1'.
*  fcat-outputlen = 10.
*  fcat-seltext_s = 'FI DOC DATE'.
*  fcat-seltext_m = 'FI DOC DATE'.
*  fcat-seltext_l = 'FI DOC DATE'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'D'.
*  fcat-datatype = 'DATS'.
*  APPEND fcat.
*
*  CLEAR fcat.
*  fcat-fieldname = 'WRBTR1'.
*  fcat-outputlen = 16.
*  fcat-seltext_s = 'FI DOC AMT'.
*  fcat-seltext_m = 'FI DOC AMT'.
*  fcat-seltext_l = 'FI DOC AMT'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'P'.
*  fcat-datatype = 'CURR'.
*  fcat-do_sum = 'X'.
*  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'AKONT'.
*  fcat-outputlen = 10.
**  fcat-seltext_s = 'STOCK GL CODE'.
**  fcat-seltext_m = 'STOCK GL CODE'.
**  fcat-seltext_l = 'STOCK GL CODE'.
*   fcat-seltext_s = 'CONTROL GL CODE'.
*   fcat-seltext_m = 'CONTROL GL CODE'.
*   fcat-seltext_l = 'CONTROL GL CODE'.
*  fcat-ddictxt = 'L'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'CHAR'.
*  APPEND fcat.
*
*  CLEAR fcat.
*  fcat-fieldname = 'SNAME'.
*  fcat-outputlen = 20.
**  fcat-seltext_s = 'STOCK GL NAME'.
**  fcat-seltext_m = 'STOCK GL NAME'.
**  fcat-seltext_l = 'STOCK GL NAME'.
*  fcat-seltext_s = 'CONTROL GL NAME'.
*  fcat-seltext_m = 'CONTROL GL NAME'.
*  fcat-seltext_l = 'CONTROL GL NAME'.
*  fcat-ddictxt = 'L'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'CHAR'.
*  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'HKONT'.
*  fcat-outputlen = 10.
*  fcat-seltext_s = 'STOCK GL CODE'.
*  fcat-seltext_m = 'STOCK GL CODE'.
*  fcat-seltext_l = 'STOCK GL CODE'.
*  fcat-ddictxt = 'L'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'CHAR'.
*  APPEND fcat.
*
*  CLEAR fcat.
*  fcat-fieldname = 'CNAME'.
*  fcat-outputlen = 20.
*  fcat-seltext_s = 'STOCK GL NAME'.
*  fcat-seltext_m = 'STOCK GL NAME'.
*  fcat-seltext_l = 'STOCK GL NAME'.
*  fcat-ddictxt = 'L'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'CHAR'.
*  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'BED'.
*  fcat-outputlen = 10.
*  fcat-seltext_s = 'BED %'.
*  fcat-seltext_m = 'BED %'.
*  fcat-seltext_l = 'BED %'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'CHAR'.
*  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'BED_V'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'BED VALUE'.
  fcat-seltext_m = 'BED VALUE'.
  fcat-seltext_l = 'BED VALUE'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'AED'.
*  fcat-outputlen = 10.
*  fcat-seltext_s = 'AED %'.
*  fcat-seltext_m = 'AED %'.
*  fcat-seltext_l = 'AED %'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'CHAR'.
*  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'AED_V'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'AED VALUE'.
  fcat-seltext_m = 'AED VALUE'.
  fcat-seltext_l = 'AED VALUE'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'EDCESS'.
*  fcat-outputlen = 10.
*  fcat-seltext_s = 'EDCESS %'.
*  fcat-seltext_m = 'EDCESS %'.
*  fcat-seltext_l = 'EDCESS %'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'CHAR'.
*  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'EDCESS_V'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'EDCESS VALUE'.
  fcat-seltext_m = 'EDCESS VALUE'.
  fcat-seltext_l = 'EDCESS VALUE'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

*  CLEAR fcat.
*  fcat-fieldname = 'HSCESS'.
*  fcat-outputlen = 10.
*  fcat-seltext_s = 'HSCESS %'.
*  fcat-seltext_m = 'HSCESS %'.
*  fcat-seltext_l = 'HSCESS %'.
*  fcat-ddictxt = 'M'.
*  fcat-inttype = 'C'.
*  fcat-datatype = 'CHAR'.
*  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'HSCESS_V'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'HSCESS VALUE'.
  fcat-seltext_m = 'HSCESS VALUE'.
  fcat-seltext_l = 'HSCESS VALUE'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.
ELSE.

  CLEAR fcat.
  fcat-fieldname = 'BELNR'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'INVOICE NO'.
  fcat-seltext_m = 'INVOICE NO'.
  fcat-seltext_l = 'INVOICE NO'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  fcat-key = 'X'.
  fcat-hotspot = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'GJAHR'.
  fcat-outputlen = 4.
  fcat-seltext_s = 'FISCAL YEAR'.
  fcat-seltext_m = 'FISCAL YEAR'.
  fcat-seltext_l = 'FISCAL YEAR'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'NUMC'.
  fcat-key = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'LIFNR'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'VENDOR'.
  fcat-seltext_m = 'VENDOR'.
  fcat-seltext_l = 'VENDOR'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'NAME1'.
  fcat-outputlen = 40.
  fcat-seltext_s = 'VENDOR NAME'.
  fcat-seltext_m = 'VENDOR NAME'.
  fcat-seltext_l = 'VENDOR NAME'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'BUDAT'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'POSTING DATE'.
  fcat-seltext_m = 'POSTING DATE'.
  fcat-seltext_l = 'POSTING DATE'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'D'.
  fcat-datatype = 'DATS'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'XBLNR'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'REF DOC NO'.
  fcat-seltext_m = 'REF DOC NO'.
  fcat-seltext_l = 'REF DOC NO'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'BLDAT'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'DOC DATE'.
  fcat-seltext_m = 'DOC DATE'.
  fcat-seltext_l = 'DOC DATE'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'D'.
  fcat-datatype = 'DATS'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'WAERS'.
  fcat-outputlen = 5.
  fcat-seltext_s = 'CURRENCY'.
  fcat-seltext_m = 'CURRENCY'.
  fcat-seltext_l = 'CURRENCY'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CUKY'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'MWSKZ1'.
  fcat-outputlen = 2.
  fcat-seltext_s = 'TAX CODE'.
  fcat-seltext_m = 'TAX CODE'.
  fcat-seltext_l = 'TAX CODE'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'KURSF'.
  fcat-outputlen = 15.
  fcat-seltext_s = 'EXCHANGE RATE'.
  fcat-seltext_m = 'EXCHANGE RATE'.
  fcat-seltext_l = 'EXCHANGE RATE'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'DEC'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'ACCDOC'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'ACC DOC NO'.
  fcat-seltext_m = 'ACC DOC NO'.
  fcat-seltext_l = 'ACC DOC NO'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  fcat-hotspot = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'EBELN'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'PO NO'.
  fcat-seltext_m = 'PO NO'.
  fcat-seltext_l = 'PO NO'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  fcat-hotspot = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'EBELP'.
  fcat-outputlen = 5.
  fcat-seltext_s = 'PO ITEM NO'.
  fcat-seltext_m = 'PO ITEM NO'.
  fcat-seltext_l = 'PO ITEM NO'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'NUMC'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'MATNR'.
  fcat-outputlen = 18.
  fcat-seltext_s = 'MATERIAL'.
  fcat-seltext_m = 'MATERIAL'.
  fcat-seltext_l = 'MATERIAL'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'MAKTX'.
  fcat-outputlen = 40.
  fcat-seltext_s = 'MATERIAL DESCRIPTION'.
  fcat-seltext_m = 'MATERIAL DESCRIPTION'.
  fcat-seltext_l = 'MATERIAL DESCRIPTION'.
  fcat-ddictxt = 'L'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'LFBNR'.
  fcat-outputlen = 10.
  fcat-seltext_s = 'GR NO'.
  fcat-seltext_m = 'GR NO'.
  fcat-seltext_l = 'GR NO'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  fcat-hotspot = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'LFGJA'.
  fcat-outputlen = 4.
  fcat-seltext_s = 'GR FISCAL YEAR'.
  fcat-seltext_m = 'GR FISCAL YEAR'.
  fcat-seltext_l = 'GR FISCAL YEAR'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'NUMC'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'LFPOS'.
  fcat-outputlen = 4.
  fcat-seltext_s = 'GR ITEM NO'.
  fcat-seltext_m = 'GR ITEM NO'.
  fcat-seltext_l = 'GR ITEM NO'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'NUMC'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'WERKS'.
  fcat-outputlen = 4.
  fcat-seltext_s = 'PLANT'.
  fcat-seltext_m = 'PLANT'.
  fcat-seltext_l = 'PLANT'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'MEINS'.
  fcat-outputlen = 3.
  fcat-seltext_s = 'UOM'.
  fcat-seltext_m = 'UOM'.
  fcat-seltext_l = 'UOM'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'UNIT'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'BPMNG'.
  fcat-outputlen = 17.
  fcat-seltext_s = 'GR QTY'.
  fcat-seltext_m = 'GR QTY'.
  fcat-seltext_l = 'GR QTY'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'QUAN'.
  fcat-qfieldname = 'MEINS'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'MENGE'.
  fcat-outputlen = 17.
  fcat-seltext_s = 'INV QTY'.
  fcat-seltext_m = 'INV QTY'.
  fcat-seltext_l = 'INV QTY'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'QUAN'.
  fcat-qfieldname = 'MEINS'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'WRBTR'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'AMOUNT(DC)'.
  fcat-seltext_m = 'AMOUNT(DC)'.
  fcat-seltext_l = 'AMOUNT(DC)'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-cfieldname = 'WAERS'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'IWRBTR'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'AMOUNT(LC)'.
  fcat-seltext_m = 'AMOUNT(LC)'.
  fcat-seltext_l = 'AMOUNT(LC)'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'FTQTY'.
  fcat-outputlen = 17.
  fcat-seltext_s = 'FREIGHT QTY'.
  fcat-seltext_m = 'FREIGHT QTY'.
  fcat-seltext_l = 'FREIGHT QTY'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'QUAN'.
  fcat-qfieldname = 'FTUNIT'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'FTUNIT'.
  fcat-outputlen = 3.
  fcat-seltext_s = 'UNITS'.
  fcat-seltext_m = 'UNITS'.
  fcat-seltext_l = 'UNITS'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'UNIT'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'FREIGHT'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'FREIGHT AMT(DC)'.
  fcat-seltext_m = 'FREIGHT AMT(DC)'.
  fcat-seltext_l = 'FREIGHT AMT(DC)'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-cfieldname = 'WAERS'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'IFREIGHT'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'FREIGHT AMT(LC)'.
  fcat-seltext_m = 'FREIGHT AMT(LC)'.
  fcat-seltext_l = 'FREIGHT AMT(LC)'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'CQTY'.
  fcat-outputlen = 17.
  fcat-seltext_s = 'CVD QTY'.
  fcat-seltext_m = 'CVD QTY'.
  fcat-seltext_l = 'CVD QTY'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'QUAN'.
  fcat-qfieldname = 'CUNIT'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'CUNIT'.
  fcat-outputlen = 3.
  fcat-seltext_s = 'UNITS'.
  fcat-seltext_m = 'UNITS'.
  fcat-seltext_l = 'UNITS'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'UNIT'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'CVD'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'CVD AMT(DC)'.
  fcat-seltext_m = 'CVD AMT(DC)'.
  fcat-seltext_l = 'CVD AMT(DC)'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-cfieldname = 'WAERS'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'ICVD'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'CVD AMT(LC)'.
  fcat-seltext_m = 'CVD AMT(LC)'.
  fcat-seltext_l = 'CVD AMT(LC)'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'INQTY'.
  fcat-outputlen = 17.
  fcat-seltext_s = 'INSURANCE QTY'.
  fcat-seltext_m = 'INSURANCE QTY'.
  fcat-seltext_l = 'INSURANCE QTY'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'QUAN'.
  fcat-qfieldname = 'INUNIT'.
  fcat-do_sum = 'X'.
  APPEND fcat.


  CLEAR fcat.
  fcat-fieldname = 'INUNIT'.
  fcat-outputlen = 3.
  fcat-seltext_s = 'UNITS'.
  fcat-seltext_m = 'UNITS'.
  fcat-seltext_l = 'UNITS'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'UNIT'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'INS'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'INSURANCE AMT(DC)'.
  fcat-seltext_m = 'INSURANCE AMT(DC)'.
  fcat-seltext_l = 'INSURANCE AMT(DC)'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-cfieldname = 'WAERS'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'IINS'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'INSURANCE AMT(LC)'.
  fcat-seltext_m = 'INSURANCE AMT(LC)'.
  fcat-seltext_l = 'INSURANCE AMT(LC)'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.


  CLEAR fcat.
  fcat-fieldname = 'OTQTY'.
  fcat-outputlen = 17.
  fcat-seltext_s = 'OTHERS QTY'.
  fcat-seltext_m = 'OTHERS QTY'.
  fcat-seltext_l = 'OTHERS QTY'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'QUAN'.
  fcat-qfieldname = 'OTUNIT'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'OTUNIT'.
  fcat-outputlen = 3.
  fcat-seltext_s = 'UNITS'.
  fcat-seltext_m = 'UNITS'.
  fcat-seltext_l = 'UNITS'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'C'.
  fcat-datatype = 'UNIT'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'OTHRS'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'OTHER CHARGES(DC)'.
  fcat-seltext_m = 'OTHER CHARGES(DC)'.
  fcat-seltext_l = 'OTHER CHARGES(DC)'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-cfieldname = 'WAERS'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'IOTHRS'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'OTHER CHARGES(LC)'.
  fcat-seltext_m = 'OTHER CHARGES(LC)'.
  fcat-seltext_l = 'OTHER CHARGES(LC)'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.


  CLEAR fcat.
  fcat-fieldname = 'TOT'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'TOTAL(DC)'.
  fcat-seltext_m = 'TOTAL(DC)'.
  fcat-seltext_l = 'TOTAL(DC)'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-cfieldname = 'WAERS'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'ITOT'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'TOTAL(LC)'.
  fcat-seltext_m = 'TOTAL(LC)'.
  fcat-seltext_l = 'TOTAL(LC)'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'NET'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'NET AMOUNT(LC)'.
  fcat-seltext_m = 'NET AMOUNT(LC)'.
  fcat-seltext_l = 'NET AMOUNT(LC)'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'TDS'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'TDS(LC)'.
  fcat-seltext_m = 'TDS(LC)'.
  fcat-seltext_l = 'TDS(LC)'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'DACT'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'INV GROSS AMT(DC)'.
  fcat-seltext_m = 'INV GROSS AMT(DC)'.
  fcat-seltext_l = 'INV GROSS AMT(DC)'.
  fcat-ddictxt = 'L'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-cfieldname = 'WAERS'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'ACT'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'INV GROSS AMT(LC)'.
  fcat-seltext_m = 'INV GROSS AMT(LC)'.
  fcat-seltext_l = 'INV GROSS AMT(LC)'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.

  CLEAR fcat.
  fcat-fieldname = 'VARI'.
  fcat-outputlen = 16.
  fcat-seltext_s = 'VAR AMOUNT(LC)'.
  fcat-seltext_m = 'VAR AMOUNT(LC)'.
  fcat-seltext_l = 'VAR AMOUNT(LC)'.
  fcat-ddictxt = 'M'.
  fcat-inttype = 'P'.
  fcat-datatype = 'CURR'.
  fcat-do_sum = 'X'.
  APPEND fcat.


  CLEAR fcat.
  fcat-fieldname = 'TEXT1'.
  fcat-outputlen = 50.
  fcat-seltext_s = 'Tax Code Desc'.
  fcat-seltext_m = 'Tax Code Desc'.
  fcat-seltext_l = 'Tax Code Desc'.
  fcat-ddictxt = 'L'.
  fcat-inttype = 'C'.
  fcat-datatype = 'CHAR'.
  APPEND fcat.
*BREAK pmg-bp.
*BREAK-POINT.

ENDIF.
