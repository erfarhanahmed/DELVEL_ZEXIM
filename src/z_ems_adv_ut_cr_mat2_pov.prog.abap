*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  DOCUMENT_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE document_help INPUT.
  SELECT vbeln
         fkdat
         kunag
         netwr
         waerk
     FROM vbrk
     INTO CORRESPONDING FIELDS OF TABLE i_vbeln
    WHERE fkart IN ('ZF50','ZF51','ZF52','ZF53','ZMSF','ZMWF','ZSCW',
                     'ZPRE','ZPRO','ZPST','ZF8E').
*--DELETED THE BELOW 2 CONDITIONS REQUESTED BY DURGA ON 13.01.2005
*--,'ZF55','ZF56'


  IF NOT i_vbeln IS INITIAL.
    SELECT vbeln
           arktx
           fkimg
           vrkme
           aubel
      FROM vbrp
      INTO CORRESPONDING FIELDS OF TABLE it_vbrp
       FOR ALL ENTRIES IN i_vbeln
     WHERE vbeln EQ i_vbeln-vbeln
       AND posnr EQ '10'.

    SELECT kunnr
           name1
      INTO TABLE it_kna1
      FROM kna1
       FOR ALL ENTRIES IN i_vbeln
     WHERE kunnr EQ i_vbeln-kunag.

  ENDIF.

  LOOP AT i_vbeln INTO wa_vbeln.
    READ TABLE it_vbrp INTO wa_vbrp WITH KEY vbeln = wa_vbeln-vbeln.
    IF sy-subrc IS INITIAL.
*      MOVE wa_vbrp-arktx TO wa_vbeln-arktx.
*      MOVE wa_vbrp-fkimg TO wa_vbeln-fkimg.
*      MOVE wa_vbrp-vrkme TO wa_vbeln-vrkme.
    ENDIF.
    READ TABLE it_kna1 INTO wa_kna1 WITH KEY kunnr = wa_vbeln-kunag.
    IF sy-subrc IS INITIAL.
      MOVE wa_kna1-name1 TO wa_vbeln-name1.
    ENDIF.
    MODIFY i_vbeln FROM wa_vbeln.
  ENDLOOP.
*--Obtaining already assigned Billing Document Numbers
  SELECT vbeln
         fkdat
    FROM zadvmuth
    INTO TABLE i_del.
*--Deleting already assigned billing documents from i_vbeln
*--to display only un attached billing Documents
  LOOP AT i_vbeln INTO wa_vbeln.
    READ TABLE i_del INTO wa_del WITH KEY vbeln = wa_vbeln-vbeln.
    IF sy-subrc IS INITIAL.
      DELETE i_vbeln.
    ENDIF.
  ENDLOOP.
*delete ADJACENT DUPLICATES FROM  i_vbeln COMPARING vbeln.
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'VBELN'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_ADVMUTH-VBELN'
      window_title    = 'Billing Documents Numbers'
      value_org       = 'S'
    TABLES
      value_tab       = i_vbeln
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDMODULE.                 " DOCUMENT_HELP  INPUT
*&---------------------------------------------------------------------*
*&      Module  zterm_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE zterm_help INPUT.
  SELECT zterm
         vtext
    FROM tvzbt
    INTO TABLE i_zterm
   WHERE spras EQ 'EN'.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZTERM'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_ADVUTH-ZTERM'
      window_title    = 'C'
      value_org       = 'S'
    TABLES
      value_tab       = i_zterm
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDMODULE.                 " zterm_help  INPUT
*&---------------------------------------------------------------------*
*&      Module  F4_NAME  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE f4_name INPUT.

  REFRESH : i_zbank,
            i_return,
            i_dyn.

  CLEAR :  wa_return,
             wa_bank,
             wa_dynn1.


  SELECT  banks
          bankl
          banka
          stras
          ort01
          swift
          bnklz
          brnch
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
     return_tab             = i_return
*   DYNPFLD_MAPPING        =
  .
  READ TABLE i_return INTO wa_return INDEX 1.
  CHECK sy-subrc = 0.
  READ TABLE i_zbank INTO wa_bank WITH KEY bankl = wa_return-fieldval.
  CHECK sy-subrc = 0.

  MOVE 'ZADVMUTH1-ZNBNAME' TO wa_dynn1-fieldname.
  MOVE wa_bank-banka TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZNBSTREET2' TO wa_dynn1-fieldname.
  MOVE wa_bank-stras TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZNBSTREET3' TO wa_dynn1-fieldname.
  MOVE wa_bank-brnch TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZNBORT' TO wa_dynn1-fieldname.
  MOVE wa_bank-ort01 TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZNBSWIFT' TO wa_dynn1-fieldname.
  MOVE wa_bank-swift TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZNBACNO' TO wa_dynn1-fieldname.
  MOVE wa_bank-bnklz TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  CALL FUNCTION 'DYNP_VALUES_UPDATE'
    EXPORTING
      dyname                     = sy-repid
      dynumb                     = sy-dynnr
    TABLES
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

  CLEAR :  wa_return,
             wa_bank,
             wa_dynn1.

  SELECT  banks
          bankl
          banka
          stras
          ort01
          swift
          bnklz
          brnch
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
     return_tab             = i_return
*   DYNPFLD_MAPPING        =
  .
  READ TABLE i_return INTO wa_return INDEX 1.
  CHECK sy-subrc = 0.
  READ TABLE i_zbank INTO wa_bank WITH KEY bankl = wa_return-fieldval.
  CHECK sy-subrc = 0.

  MOVE 'ZADVMUTH1-ZINBNAME' TO wa_dynn1-fieldname.
  MOVE wa_bank-banka TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZINBSTREET2' TO wa_dynn1-fieldname.
  MOVE wa_bank-stras TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZINBSTREET3' TO wa_dynn1-fieldname.
  MOVE wa_bank-brnch TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZINBORT' TO wa_dynn1-fieldname.
  MOVE wa_bank-ort01 TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZINBSWIFT' TO wa_dynn1-fieldname.
  MOVE wa_bank-swift TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  MOVE 'ZADVMUTH1-ZINBACNO' TO wa_dynn1-fieldname.
  MOVE wa_bank-bnklz TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.

  CALL FUNCTION 'DYNP_VALUES_UPDATE'
    EXPORTING
      dyname                     = sy-repid
      dynumb                     = sy-dynnr
    TABLES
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
*&---------------------------------------------------------------------*
*&      Module  F4_BRADD  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE f4_bradd INPUT.

  DATA : BEGIN OF it_bradd OCCURS 0,
          bradd TYPE zadvmuth1-bradd,
         desc(25)  type  c ,"/BEV1/TSBEZ,
         END OF it_bradd.

  REFRESH : it_bradd.

  it_bradd-bradd = '01'.
  it_bradd-desc  = 'ANAND SHIRALI'.
  APPEND it_bradd.
  CLEAR it_bradd.

  it_bradd-bradd = '02'.
  it_bradd-desc  = 'RAVI KAPOOR'.
  APPEND it_bradd.
  CLEAR it_bradd.

  it_bradd-bradd = '03'.
  it_bradd-desc  = 'BABJEE'.
  APPEND it_bradd.
  CLEAR it_bradd.

  it_bradd-bradd = '04'.
  it_bradd-desc  = 'V S SOMA'.
  APPEND it_bradd.
  CLEAR it_bradd.

  it_bradd-bradd = '05'.
  it_bradd-desc  = 'V S SOMA'.
  APPEND it_bradd.
  CLEAR it_bradd.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'BRADD'
      dynpprog        = sy-cprog
      dynpnr          = sy-dynnr
      dynprofield     = 'ZADVMUTH1-BRADD'
*      window_title    = 'C'
      value_org       = 'S'
    TABLES
      value_tab       = it_bradd
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.


ENDMODULE.                 " F4_BRADD  INPUT
