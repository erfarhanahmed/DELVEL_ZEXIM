*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CH_MAT1_3001_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  F4_NAME  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE  f4_name INPUT.
 REFRESH : i_zbank,
           i_return,
           i_dyn.

clear :  wa_return,
           wa_bank,
           wa_dynn1.


 SELECT  banks
         BANKL
         banka
         stras
         ORT01
         swift
         BNKLZ
         BRNCH
    FROM bnka
    INTO TABLE i_zbank.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
     retfield              = 'BANKL'
     dynpprog               = sy-repid
     dynpnr                 = sy-dynnr
     dynprofield            = 'ZADVMUTH1-ZNBNAME'
     value_org              = 'S'
    TABLES
     value_tab              = i_zbank
*     FIELD_TAB              = it_field
     RETURN_TAB             = i_return
*   DYNPFLD_MAPPING        =
  .
READ TABLE i_return INTO wa_return INDEX 1.
CHECK sy-subrc = 0.
READ TABLE i_zbank INTO wa_bank WITH KEY BANKL = wa_return-fieldval.
  CHECK sy-subrc = 0.

  MOVE 'ZADVMUTH1-ZNBNAME' TO wa_dynn1-fieldname.
  MOVE wa_BANK-banka TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZNBSTREET2' TO wa_dynn1-fieldname.
  MOVE wa_bank-STRAS TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZNBSTREET3' TO wa_dynn1-fieldname.
  MOVE wa_bank-BRNCH TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZNBORT' TO wa_dynn1-fieldname.
  MOVE wa_bank-ORT01 TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZNBSWIFT' TO wa_dynn1-fieldname.
  MOVE wa_bank-SWIFT TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZNBACNO' TO wa_dynn1-fieldname.
  MOVE wa_bank-BNKLZ TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

CALL FUNCTION 'DYNP_VALUES_UPDATE'
  EXPORTING
    dyname                     = sy-repid
    dynumb                     = sy-dynnr
  tables
    dynpfields                 = i_dyn[]
* EXCEPTIONS
*   INVALID_ABAPWORKAREA       = 1
*   INVALID_DYNPROFIELD        = 2
*   INVALID_DYNPRONAME         = 3
*   INVALID_DYNPRONUMMER       = 4
*   INVALID_REQUEST            = 5
*   NO_FIELDDESCRIPTION        = 6
*   UNDEFIND_ERROR             = 7
*   OTHERS                     = 8
          .
IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.
ENDMODULE.                 " F4_NAME  INPUT
*&---------------------------------------------------------------------*
*&      Module  F4_NAM  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE f4_nam INPUT.
 REFRESH : i_zbank,
           i_return,
           i_dyn.

clear :  wa_return,
           wa_bank,
           wa_dynn1.

 SELECT  banks
         BANKL
         banka
         stras
         ORT01
         swift
         BNKLZ
         BRNCH
    FROM bnka
    INTO TABLE i_zbank.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
     retfield              = 'BANKL'
     dynpprog               = sy-repid
     dynpnr                 = sy-dynnr
     dynprofield            = 'ZADVMUTH1-ZINBNAME'
     value_org              = 'S'
    TABLES
     value_tab              = i_zbank
*     FIELD_TAB              = it_field
     RETURN_TAB             = i_return
*   DYNPFLD_MAPPING        =
  .
READ TABLE i_return INTO wa_return INDEX 1.
CHECK sy-subrc = 0.
READ TABLE i_zbank INTO wa_bank WITH KEY BANKL = wa_return-fieldval.
  CHECK sy-subrc = 0.

  MOVE 'ZADVMUTH1-ZINBNAME' TO wa_dynn1-fieldname.
  MOVE wa_BANK-banka TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZINBSTREET2' TO wa_dynn1-fieldname.
  MOVE wa_bank-STRAS TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZINBSTREET3' TO wa_dynn1-fieldname.
  MOVE wa_bank-BRNCH TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZINBORT' TO wa_dynn1-fieldname.
  MOVE wa_bank-ORT01 TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZINBSWIFT' TO wa_dynn1-fieldname.
  MOVE wa_bank-SWIFT TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZINBACNO' TO wa_dynn1-fieldname.
  MOVE wa_bank-BNKLZ TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

CALL FUNCTION 'DYNP_VALUES_UPDATE'
  EXPORTING
    dyname                     = sy-repid
    dynumb                     = sy-dynnr
  tables
    dynpfields                 = i_dyn[]
* EXCEPTIONS
*   INVALID_ABAPWORKAREA       = 1
*   INVALID_DYNPROFIELD        = 2
*   INVALID_DYNPRONAME         = 3
*   INVALID_DYNPRONUMMER       = 4
*   INVALID_REQUEST            = 5
*   NO_FIELDDESCRIPTION        = 6
*   UNDEFIND_ERROR             = 7
*   OTHERS                     = 8
          .
IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.

ENDMODULE.                 " F4_NAM  INPUT
