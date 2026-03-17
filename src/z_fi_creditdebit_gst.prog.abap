*&---------------------------------------------------------------------*
*& Report  Z_FI_CREDITDEBIT_GST
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT z_fi_creditdebit_gst.

DATA : i_bseg   TYPE TABLE OF bseg,
       i_bset   TYPE TABLE OF bset,
       i_fin    TYPE TABLE OF zrcmii,
       w_bkpf   TYPE bkpf,
       w_bseg   TYPE bseg,
       wa_bseg   TYPE bseg,
       w_bset   TYPE bset,
       w_fin    TYPE zrcmii,
       w_padrc  TYPE zstadrc,
       w_badrc  TYPE zstadrc,
       w_vadrc  TYPE zstadrc,
       w_adrc   TYPE adrc.

 data: v_tnote TYPE TLINE-TDLINE,
      v_note TYPE TABLE OF TLINE.                                    "added by surabhi
DATA : v_bupla    TYPE bseg-bupla,
       v_werks    TYPE t001w-werks,
       v_lifnr    TYPE lfa1-lifnr,
***********************       added by surabhi
       v_BUKRS TYPE bseg-BUKRS,
       v_BELNR TYPE bseg-BELNR,
       v_GJAHR TYPE bseg-GJAHR,
       v_BUZEI TYPE bseg-BUZEI,
       v_name1 TYPE char30,
****************************
       v_adrnr    TYPE adrc-addrnumber,
       v_name     TYPE t001-butxt,
       v_pan      TYPE lfa1-j_1ipanno,
       v_formname TYPE tdsfname VALUE 'Z_FI_SSF_CREDITDEBIT',
       v_fm_name  TYPE rs38l_fnam,
       w_op       TYPE ssfcompop.

*&---------------------------------------------------------------------*
*& Declaration of Selection screen
*&---------------------------------------------------------------------*
SELECTION-SCREEN : BEGIN OF BLOCK b1 WITH FRAME.
PARAMETERS : p_bukrs TYPE bkpf-bukrs OBLIGATORY,
             p_belnr TYPE bkpf-belnr OBLIGATORY,
             p_gjahr TYPE bkpf-gjahr OBLIGATORY.
SELECTION-SCREEN : END OF BLOCK b1.

*&---------------------------------------------------------------------*
*&  Start of Selection Event
*&---------------------------------------------------------------------*
START-OF-SELECTION.
  PERFORM get_data.
  PERFORM prepare_final_data.
  PERFORM display_data.
*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM get_data .
  SELECT SINGLE * FROM bkpf INTO w_bkpf
    WHERE bukrs = p_bukrs
      AND belnr = p_belnr
      AND gjahr = p_gjahr.
  IF w_bkpf IS NOT INITIAL.
    SELECT * FROM bseg INTO TABLE i_bseg
      WHERE bukrs = p_bukrs
        AND belnr = p_belnr
        AND gjahr = p_gjahr.

    SELECT * FROM bset INTO TABLE i_bset
      WHERE bukrs = p_bukrs
        AND belnr = p_belnr
        AND gjahr = p_gjahr.

* Read vendor line item
    READ TABLE i_bseg INTO w_bseg WITH KEY koart = 'K'.
    IF sy-subrc EQ 0.
      v_lifnr = w_bseg-lifnr.
**************************************** added by surabhi
      v_bukrs = w_bseg-bukrs.
      v_belnr = w_bseg-belnr.
      v_buzei = w_bseg-buzei.
      v_gjahr = w_bseg-gjahr.
      CONCATENATE v_bukrs v_BELNR v_gjahr v_buzei INTO v_name1.
      data: v_fmname TYPE THEAD-TDNAME.
      v_fmname = v_name1.
*      data: v_note TYPE TABLE OF TLINE.

      CALL FUNCTION 'READ_TEXT'
        EXPORTING
*         CLIENT                        = SY-MANDT
          id                            = '0001'
          language                      = 'E'
          NAME                          = v_fmname
          OBJECT                        = 'DOC_ITEM'
         ARCHIVE_HANDLE                = 0
         LOCAL_CAT                     = ' '
*       IMPORTING
*         HEADER                        =
*         OLD_LINE_COUNTER              =
        TABLES
          lines                         = v_note
       EXCEPTIONS
         ID                            = 1
         LANGUAGE                      = 2
         NAME                          = 3
         NOT_FOUND                     = 4
         OBJECT                        = 5
         REFERENCE_CHECK               = 6
         WRONG_ACCESS_TO_ARCHIVE       = 7
         OTHERS                        = 8
                .
      IF sy-subrc <> 0.
* Implement suitable error handling here
      ENDIF.

      IF v_note is NOT INITIAL.
        LOOP AT v_note INTO DATA(wa_note).
          v_tnote = wa_note-TDLINE.
        ENDLOOP.
      ENDIF.
*************************************************************************
    ENDIF.
  ELSE.
    MESSAGE 'No data exist for the given seleciton' TYPE 'I'.
    LEAVE TO SCREEN 0.
  ENDIF.
ENDFORM.                    " GET_DATA
*&---------------------------------------------------------------------*
*&      Form  PREPARE_FINAL_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*

FORM prepare_final_data .

  LOOP AT i_bseg INTO w_bseg WHERE koart EQ 'S'
                               AND kostl NE space.
    IF w_bseg-bupla IS NOT INITIAL.
      v_bupla = w_bseg-bupla.
    ENDIF.
    MOVE : w_bseg-belnr   TO w_fin-belnr,
           w_bseg-gjahr   TO w_fin-gjahr,
           w_bseg-hsn_sac TO w_fin-hsn_sac,
           w_bseg-dmbtr   TO w_fin-dmbtr,
           w_bseg-dmbtr   TO w_fin-hwbas,
           w_bseg-buzei   TO w_fin-buzei.
    CLEAR:wa_bseg.
    READ TABLE i_bseg INTO wa_bseg WITH KEY belnr = w_bseg-belnr
                                            bschl = '21'.
    IF sy-subrc EQ 0.

      MOVE :wa_bseg-sgtxt   TO w_fin-kobez,
           wa_bseg-sgtxt   TO w_fin-sgtxt.

    ENDIF.
      READ TABLE i_bseg INTO wa_bseg WITH KEY belnr = w_bseg-belnr
                                            bschl = '31'.
    IF sy-subrc EQ 0.

      MOVE :wa_bseg-sgtxt   TO w_fin-kobez,
           wa_bseg-sgtxt   TO w_fin-sgtxt.

    ENDIF.
*    select single txt20 from skat into w_fin-kobez
*                                        where spras = sy-langu
*                                          and ktopl = '1000'
*                                          and saknr = w_bseg-hkont.

    LOOP AT i_bset INTO w_bset WHERE bukrs = w_bseg-bukrs
                                 AND belnr = w_bseg-belnr
                                 AND gjahr = w_bseg-gjahr
                                 AND taxps = w_bseg-taxps.
      CASE w_bset-kschl.
        WHEN 'JICG' OR 'ZCRN'.
          w_fin-cgstr = w_bset-kbetr / 10.
          w_fin-cgstv = w_bset-hwste.
        WHEN 'JISG' OR 'JIUG' OR 'ZSRN' OR 'ZURN'.
          w_fin-sgstr = w_bset-kbetr / 10.
          w_fin-sgstv = w_bset-hwste.
        WHEN 'JIIG' OR 'ZIRN' .
          w_fin-igstr = w_bset-kbetr / 10.
          w_fin-igstv = w_bset-hwste.
      ENDCASE.
    ENDLOOP.
    w_fin-wrbtr = w_fin-hwbas + w_fin-cgstv + w_fin-sgstv + w_fin-igstv .
    APPEND w_fin TO i_fin.
    CLEAR : w_fin.
  ENDLOOP.
* Get Plant Address
  SELECT SINGLE werks adrnr FROM t001w INTO (v_werks, v_adrnr)
    WHERE j_1bbranch = v_bupla.

  SELECT SINGLE * FROM adrc INTO w_adrc WHERE addrnumber = v_adrnr.
  MOVE-CORRESPONDING : w_adrc TO w_padrc.

  SELECT SINGLE landx FROM t005t
    INTO w_padrc-landx WHERE spras = sy-langu
                         AND land1 = w_padrc-country.
  SELECT SINGLE bezei FROM t005u
    INTO w_padrc-bezei WHERE spras = sy-langu
                         AND land1 = w_padrc-country
                         AND bland = w_padrc-region.

* Get Business Place Address J_1BBRANCH
  CLEAR : v_adrnr.

  SELECT SINGLE adrnr gstin FROM j_1bbranch INTO (v_adrnr, w_badrc-gstin)
    WHERE bukrs = p_bukrs
      AND branch = v_bupla.

  SELECT SINGLE * FROM adrc INTO w_adrc WHERE addrnumber = v_adrnr.
  MOVE-CORRESPONDING : w_adrc TO w_badrc.

  SELECT SINGLE landx FROM t005t
    INTO w_badrc-landx WHERE spras = sy-langu
                         AND land1 = w_badrc-country.

  SELECT SINGLE bezei FROM t005u
    INTO w_badrc-bezei WHERE spras = sy-langu
                         AND land1 = w_badrc-country
                         AND bland = w_badrc-region.

  SELECT SINGLE gregio FROM zgstr
    INTO w_badrc-gregio
  WHERE sregio = w_badrc-region.

* Get Vendor address
  CLEAR : v_adrnr.

  SELECT SINGLE adrnr stcd3 j_1ipanno FROM lfa1 INTO (v_adrnr, w_vadrc-gstin,v_pan)
    WHERE lifnr = v_lifnr.

  SELECT SINGLE * FROM adrc INTO w_adrc WHERE addrnumber = v_adrnr.
  MOVE-CORRESPONDING : w_adrc TO w_vadrc.

  SELECT SINGLE landx FROM t005t
    INTO w_badrc-landx WHERE spras = sy-langu
                         AND land1 = w_vadrc-country.

  SELECT SINGLE bezei FROM t005u
    INTO w_vadrc-bezei WHERE spras = sy-langu
                         AND land1 = w_vadrc-country
                         AND bland = w_vadrc-region.

  SELECT SINGLE gregio FROM zgstr
    INTO w_vadrc-gregio
  WHERE sregio = w_vadrc-region.


  SELECT SINGLE butxt FROM t001 INTO v_name WHERE bukrs = p_bukrs.
ENDFORM.                    " PREPARE_FINAL_DATA
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM display_data .
  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname           = v_formname
    IMPORTING
      fm_name            = v_fm_name
    EXCEPTIONS
      no_form            = 1
      no_function_module = 2
      OTHERS             = 3.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.
  w_op-tdcopies = 003.
  CALL FUNCTION v_fm_name "'/1BCDWB/SF00000112'
    EXPORTING
      output_options = w_op
      gv_bukrs       = p_bukrs
      gv_name        = v_name
      w_bkpf         = w_bkpf
      w_padrc        = w_padrc
      w_badrc        = w_badrc
      w_vadrc        = w_vadrc
      v_tnote         = v_tnote                                                         "added by surabhi
      v_pan           = v_pan

    TABLES
      i_item         = i_fin[]
      v_note1         = v_note[].
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.

ENDFORM.                    " DISPLAY_DATA
