*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  DOCUMENT_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE document_help INPUT.
  SELECT a~vbeln
         b~fkdat
         b~kunag
         b~netwr
         b~waerk
      FROM zadvmuth AS a
      INNER JOIN vbrk AS b
      ON a~vbeln = b~vbeln
      INTO CORRESPONDING FIELDS OF TABLE i_vbeln.
*      WHERE vbeln = zadvmuth-vbeln.
*    WHERE fkart IN ('ZF50','ZF51', 'ZF52', 'ZF53').

  IF NOT i_vbeln IS INITIAL.
    SELECT vbeln
           arktx
           fkimg
           vrkme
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
*    READ TABLE it_vbrp INTO wa_vbrp WITH KEY vbeln = wa_vbeln-vbeln.
*    IF sy-subrc IS INITIAL.
*      MOVE wa_vbrp-arktx TO wa_vbeln-arktx.
*      MOVE wa_vbrp-fkimg TO wa_vbeln-fkimg.
*      MOVE wa_vbrp-vrkme TO wa_vbeln-vrkme.
*    ENDIF.
    READ TABLE it_kna1 INTO wa_kna1 WITH KEY kunnr = wa_vbeln-kunag.
    IF sy-subrc IS INITIAL.
      MOVE wa_kna1-name1 TO wa_vbeln-name1.
    ENDIF.
    MODIFY i_vbeln FROM wa_vbeln.
  ENDLOOP.
**--Obtaining already assigned Billing Document Numbers
  SELECT vbeln
         fkdat
    FROM zadvmuth
    INTO TABLE i_del.
**--Deleting NOT assigned billing documents from i_vbeln
**--to display only attached billing Documents
  LOOP AT i_vbeln INTO wa_vbeln.
    READ TABLE i_del INTO wa_del WITH KEY vbeln = wa_vbeln-vbeln.
    IF sy-subrc IS NOT INITIAL.
      DELETE i_vbeln.
    ENDIF.
  ENDLOOP.
DELETE ADJACENT DUPLICATES FROM i_vbeln COMPARING vbeln.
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
*&      Module  F4_BRADD  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
module F4_BRADD input.

 DATA : BEGIN OF it_bradd OCCURS 0,
          bradd TYPE zadvmuth1-bradd,
          desc(25)  type c, "/BEV1/TSBEZ,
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

endmodule.                 " F4_BRADD  INPUT

*{   INSERT         EBDK900335                                        1
*&---------------------------------------------------------------------*
*&      Module  HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE help INPUT.
DATA : BEGIN OF it_ZALNO OCCURS 0,
         ZALNO TYPE ZADVMUTH-ZALNO,
         END OF it_ZALNO.

  REFRESH : it_ZALNO.

  it_ZALNO-ZALNO = 'FMS'.
  APPEND it_ZALNO.
  CLEAR it_ZALNO.

  it_ZALNO-ZALNO = 'FPS'.

  APPEND it_ZALNO.
  CLEAR it_ZALNO.


  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZALNO'
      dynpprog        = sy-cprog
      dynpnr          = sy-dynnr
      dynprofield     = 'ZADVMUTH-ZALNO'
*      window_title    = 'C'
      value_org       = 'S'
    TABLES
      value_tab       = it_ZALNO
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.
ENDMODULE.                 " HELP  INPUT

*}   INSERT
