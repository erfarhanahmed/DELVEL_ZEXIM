*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CH_MAT1_3003_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_303  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_303 INPUT.
*  v_amtinr1 = zadvmuth-netwr * zadvmuth-zspex.
*  v_frtinr1 = zadvmuth-zspfrt * zadvmuth-zspex.
*  v_insinr1 = zadvmuth-zspin * zadvmuth-zspex.
*  v_cominr1 = zadvmuth-zspcom * zadvmuth-zspex.
*  v_disinr1 = zadvmuth-zspdis * zadvmuth-zspex.
*  v_fobinr1 = zadvmuth-zspfob * zadvmuth-zspex.

* code added by ravi kiran
  IF ok_code = 'CONV1'.
    BREAK pmg-abap.
    CLEAR ok_code.
    v_inr1 = zadvmuth1-modinvamt * zadvmuth-zspex.
    v_inr2 = zadvmuth-netwr * zadvmuth-zspex.
    v_inr3 = zadvmuth-zspfrt * zadvmuth-zspex.
    v_inr4 = zadvmuth-zspin * zadvmuth-zspex.
    v_inr5 = zadvmuth-zspcom * zadvmuth-zspex.
    v_inr6 = zadvmuth-zspdis * zadvmuth-zspex.

    v_inr7  = zadvmuth-tstchg * zadvmuth-zspex.
    v_inr8  = zadvmuth-fincst * zadvmuth-zspex.
    v_inr9  = zadvmuth-pckchg * zadvmuth-zspex.
    v_inr10 = zadvmuth-ddelchg * zadvmuth-zspex.
    v_inr11 = zadvmuth-regchg  * zadvmuth-zspex.
    v_inr12 = zadvmuth-zduty * zadvmuth-zspex.
    v_inr13 = zadvmuth1-text_chrg  * zadvmuth-zspex.
    v_inr14 = zadvmuth-zspfob * zadvmuth-zspex.

**SOC BY SS ON DATED 27-02-21
*DBK Received
  ELSEIF ok_code =  'DBKR'.
    DATA:li_gl_item    TYPE STANDARD TABLE OF bapiacgl09,
         li_curr_item  TYPE STANDARD TABLE OF bapiaccr09,
         li_return     TYPE STANDARD TABLE OF bapiret2,
         li_msg_log    TYPE STANDARD TABLE OF esp1_message_wa_type,
         lwa_msg_log   TYPE esp1_message_wa_type,
         lwa_header    TYPE bapiache09,
         lwa_gl_item   TYPE bapiacgl09,
         lwa_curr_item TYPE bapiaccr09,
         lwa_return    TYPE bapiret2,
         wa_return1    TYPE bapiret2,
         lv_line_no    TYPE i,
         lv_no_commit  TYPE flag,
         lv_inv_no     TYPE vbeln,
         lv_hkont      TYPE hkont.

*Get invoice number in internal format
    CLEAR:lv_inv_no,lv_hkont.
    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
      EXPORTING
        input  = zadvmuth-vbeln
      IMPORTING
        output = lv_inv_no.

*Fill Document Header
    CLEAR:lwa_header.
    lwa_header-obj_type   = 'BKPFF'.
    lwa_header-username   = sy-uname.
    lwa_header-comp_code  = '1000'.
    lwa_header-doc_date   = zadvmuth1-zairdat1.
    lwa_header-pstng_date = zadvmuth1-zairdat1.
*Get Fiscal year
    PERFORM get_fiscal_year  USING    lv_inv_no
                             CHANGING lwa_header
                                      lv_hkont.
    lwa_header-fis_period = '00'.
*Prepare header text as per fiscal year
    PERFORM prepare_header_text CHANGING lwa_header.
    lwa_header-ref_doc_no = lv_inv_no.
    lwa_header-doc_type   = 'SA'.

*Fill ITEM 1
    CLEAR:lwa_gl_item.
    REFRESH:li_gl_item.
    lwa_gl_item-itemno_acc = '0000000001'.

    IF lv_hkont IS NOT INITIAL.
      lwa_gl_item-gl_account = lv_hkont.

    ELSE.
*****************************      commented by surabhi 20.04.2023
*      IF lwa_header-fisc_year = '2018'.
*        lwa_gl_item-gl_account = '0024540100'.
*      ELSEIF lwa_header-fisc_year = '2019'.
*        lwa_gl_item-gl_account = '0024540110'.
*      ELSEIF lwa_header-fisc_year = '2020'.
*        lwa_gl_item-gl_account = '0024540111'.
*      ELSEIF lwa_header-fisc_year = '2021'.
*        lwa_gl_item-gl_account = '0024540112'.
*      ELSEIF lwa_header-fisc_year = '2022'.    "Added by Chakradhar on 11-04-2022
*        lwa_gl_item-gl_account = '0024540113'. "Added by Chakradhar on 11-04-2022
*      ENDIF.
********************************************************
      lwa_gl_item-gl_account = '0024540113'. "added by surabhi 20.04.2023
    ENDIF.

    lwa_gl_item-comp_code  = zadvmuth-bukrs.
    lwa_gl_item-fis_period = '00'.
    lwa_gl_item-fisc_year  = lwa_header-fisc_year.
    lwa_gl_item-alloc_nmbr = lv_inv_no.
*Prepare item text as per fiscal year
    PERFORM prepare_item_text CHANGING lwa_gl_item.
    APPEND lwa_gl_item TO li_gl_item.

*Fill curreny for ITEM 1
    CLEAR:lwa_curr_item.
    REFRESH:li_curr_item.
    lwa_curr_item-itemno_acc = '0000000001'.
    lwa_curr_item-currency   = 'INR'.
    lwa_curr_item-amt_doccur = zadvmuth1-zairno1 * -1.
    APPEND lwa_curr_item TO li_curr_item.

*Log warning message
    CLEAR:lwa_msg_log,lv_line_no.
    REFRESH:li_msg_log.
    lwa_msg_log-msgid = 'E4'.
    lwa_msg_log-msgno = '00'.
    IF zadvmuth1-edbka NE zadvmuth1-zairno1.
      lwa_msg_log-msgty = 'W'.
      lwa_msg_log-msgv1 = TEXT-003.
      lwa_msg_log-lineno = lv_line_no + 1.
      APPEND lwa_msg_log TO li_msg_log.
    ENDIF.

*Fill ITEM 2
    CLEAR:lwa_gl_item.
    lwa_gl_item-itemno_acc = '0000000002'.
    IF zadvmuth-zload CS 'axis' OR zadvmuth-zload CS 'mumbai'.
      lwa_gl_item-gl_account = '0012400031'.
    ELSE.
      lwa_gl_item-gl_account = '0023410110'.
    ENDIF.
    lwa_gl_item-comp_code  = zadvmuth-bukrs.
    lwa_gl_item-fis_period = '00'.
    lwa_gl_item-fisc_year  = lwa_header-fisc_year.
    lwa_gl_item-alloc_nmbr = lv_inv_no.
*Prepare item text as per fiscal year
    PERFORM prepare_item_text CHANGING lwa_gl_item.
    APPEND lwa_gl_item TO li_gl_item.

*Fill curreny for ITEM 2
    CLEAR:lwa_curr_item.
    lwa_curr_item-itemno_acc = '0000000002'.
    lwa_curr_item-currency   = 'INR'.
    lwa_curr_item-amt_doccur = zadvmuth1-zairno1.
    APPEND lwa_curr_item TO li_curr_item.

*Modify tcode from ZUTCR3 to F-02
    sy-tcode = 'F-02'.

*Call BAPI for Document posting
    CALL FUNCTION 'BAPI_ACC_DOCUMENT_POST'
      EXPORTING
        documentheader = lwa_header
      TABLES
        accountgl      = li_gl_item
        currencyamount = li_curr_item
        return         = li_return.
    CLEAR:lwa_return,lv_no_commit.
    LOOP AT li_return INTO lwa_return WHERE type = 'E' OR
                                            type = 'A' .
      lv_no_commit = 'X'.
      EXIT.
    ENDLOOP.

    IF lv_no_commit IS INITIAL.
      CLEAR:wa_return1.
      CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
        EXPORTING
          wait   = 'X'
        IMPORTING
          return = wa_return1.
    ENDIF.

*Display logs
    LOOP AT li_return INTO lwa_return.
      lwa_msg_log-msgty = lwa_return-type.
      lwa_msg_log-msgv1 = lwa_return-message+0(50).
      lwa_msg_log-msgv2 = lwa_return-message+50(50).
      lwa_msg_log-lineno = lv_line_no + 1.
      APPEND lwa_msg_log TO li_msg_log.
    ENDLOOP.

    CALL FUNCTION 'C14Z_MESSAGES_SHOW_AS_POPUP'
      TABLES
        i_message_tab = li_msg_log.
**EOC BY SS ON DATED 27-02-21

  ENDIF.
* end of addition
ENDMODULE.                 " USER_COMMAND_303  INPUT
*&---------------------------------------------------------------------*
*&      Module  check_landx  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_landx INPUT.
  DATA v_landx TYPE t005t-landx.
  SELECT SINGLE landx
         FROM t005t
         INTO v_landx
         WHERE landx = zadvmuth-zdest.
  IF sy-subrc IS NOT INITIAL.
    MESSAGE e001(zems) WITH 'Invalid Destination Country'.
  ENDIF.
ENDMODULE.                 " check_landx  INPUT
*&---------------------------------------------------------------------*
*&      Module  get_ship_desc  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_ship_desc INPUT.
  READ TABLE it_shiptyp INTO wa_shiptyp WITH KEY vsart = zadvmuth-zshtyp.
  IF sy-subrc IS INITIAL.
    MOVE wa_shiptyp-bezei TO t173t-bezei.
  ELSE.
    CLEAR t173t.
  ENDIF.

ENDMODULE.                 " get_ship_desc  INPUT
*&---------------------------------------------------------------------*
*&      Module  ZSHYTYP_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE zshytyp_help INPUT.

  REFRESH it_shiptyp1.
* End
  LOOP AT it_shiptyp INTO wa_shiptyp.
    MOVE :
           wa_shiptyp-vsart TO it_shiptyp1-vsart,
           wa_shiptyp-bezei TO it_shiptyp1-bezei.
    APPEND it_shiptyp1.
    CLEAR it_shiptyp1.
  ENDLOOP.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'BEZEI'
      dynpprog        = sy-repid
      dynpnr          = sy-dynnr
      dynprofield     = 'ZADVMUTH1-MODEOFTR'
      window_title    = 'Shiping Type'
      value_org       = 'S'
    TABLES
      value_tab       = it_shiptyp1[]
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.



ENDMODULE.                 " ZSHYTYP_HELP  INPUT
*&---------------------------------------------------------------------*
*&      Form  GET_FISCAL_YEAR
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_LWA_HEADER  text
*----------------------------------------------------------------------*
FORM get_fiscal_year  USING    pv_inv_no  TYPE vbeln
                      CHANGING pwa_header TYPE bapiache09
                               pv_hkont   TYPE hkont.
  TYPES:BEGIN OF ts_belnr,
          belnr TYPE bkpf-belnr,
        END OF ts_belnr,

        BEGIN OF ts_hkont,
          hkont TYPE bseg-hkont,
        END OF ts_hkont.

  DATA:li_belnr TYPE STANDARD TABLE OF ts_belnr,
       li_hkont TYPE STANDARD TABLE OF ts_hkont,
       wa_hkont TYPE ts_hkont,
       lv_gjahr TYPE gjahr.

*Get fiscal year on DBK Rec date
  CALL FUNCTION 'GET_CURRENT_YEAR'
    EXPORTING
      bukrs = '1000'
      date  = zadvmuth1-zairdat1
    IMPORTING
      curry = pwa_header-fisc_year.

*Get fiscal year on Mod bill date
  CALL FUNCTION 'GET_CURRENT_YEAR'
    EXPORTING
      bukrs = '1000'
      date  = zadvmuth1-modbdate
    IMPORTING
      curry = lv_gjahr.

*if there is a differnce of fiscal year between DBK Rec and Post to accounting
  IF pwa_header-fisc_year NE lv_gjahr.
    SELECT belnr
           FROM bkpf
           INTO TABLE li_belnr
           WHERE budat = zadvmuth1-modbdate
           AND   xblnr = pv_inv_no.
    IF sy-subrc = 0.
      SELECT hkont
             FROM bseg
             INTO TABLE li_hkont
             FOR ALL ENTRIES IN li_belnr
             WHERE belnr = li_belnr-belnr.
      IF sy-subrc = 0.
        SORT li_hkont ASCENDING BY hkont.
        READ TABLE li_hkont INTO wa_hkont INDEX 1.
        IF sy-subrc = 0.
          pv_hkont = wa_hkont-hkont.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.
ENDFORM.                    " GET_FISCAL_YEAR
" GET_FISCAL_YEAR
*&---------------------------------------------------------------------*
*&      Form  PREPARE_HEADER_TEXT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_LWA_HEADER  text
*----------------------------------------------------------------------*
FORM prepare_header_text CHANGING pwa_header TYPE bapiache09.

  DATA:lv_year TYPE char4.

  lv_year = pwa_header-fisc_year + 1.

  CONCATENATE 'DBK for f.y. ' pwa_header-fisc_year INTO
                                                 pwa_header-header_txt
                                                 SEPARATED BY space.
  CONCATENATE pwa_header-header_txt '-' lv_year+2(2) INTO
                                                 pwa_header-header_txt.

ENDFORM.                    " PREPARE_HEADER_TEXT
*&---------------------------------------------------------------------*
*&      Form  PREPARE_ITEM_TEXT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_LWA_GL_ITEM  text
*----------------------------------------------------------------------*
FORM prepare_item_text  CHANGING pwa_gl_item TYPE bapiacgl09.
*  IF zadvmuth-zlity = 'DBK'.                      "+ BOC added by Rajesh_Rathod on 03.10.2023
**  if LWA_GL_ITEM1-GL_ACCOUNT = '0032010150'.
    CONCATENATE 'Duty Draw Back for inv. no. ' zadvmuth-vbeln
                                               INTO pwa_gl_item-item_text
                                               SEPARATED BY space.
*  ENDIF.

  "+ BOC added by Rajesh_Rathod on 03.10.2023
*  if LWA_GL_ITEM1-GL_ACCOUNT = '0032010151'.
*  IF zadvmuth-zlity = 'RODT'.
    if PWA_GL_ITEM-GL_ACCOUNT = '0032010151'.     "+ BOC added by Rajesh_Rathod on 04.10.2023
    CONCATENATE 'RODTEP for inv. no. ' zadvmuth-vbeln
                                               INTO pwa_gl_item-item_text
                                               SEPARATED BY space.
*
  ENDIF.
    "+ EOC added by Rajesh_Rathod on 03.10.2023

ENDFORM.                    " PREPARE_ITEM_TEXT
