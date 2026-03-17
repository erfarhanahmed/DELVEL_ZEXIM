*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_3004_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0110  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0110 INPUT.

*  zadvmuth-zspfob = zadvmuth-netwr - ( zadvmuth-zspfrt +
*                           zadvmuth-zspin + zadvmuth-zspcom +
*                           zadvmuth-zspdis )
*                           - ( zadvmuth-tstchg + zadvmuth-fincst +
*                           zadvmuth-pckchg + zadvmuth-ddelchg +
*                           zadvmuth-regchg + zadvmuth-zduty ).

**  v_amtinr1 = zadvmuth-netwr * zadvmuth-zspex.
**  v_frtinr1 = zadvmuth-zspfrt * zadvmuth-zspex.
**  v_insinr1 = zadvmuth-zspin * zadvmuth-zspex.
**  v_cominr1 = zadvmuth-zspcom * zadvmuth-zspex.
**  v_disinr1 = zadvmuth-zspdis * zadvmuth-zspex.
**  v_fobinr1 = zadvmuth-zspfob * zadvmuth-zspex.
*
*  v_tstchg  = zadvmuth-tstchg  * zadvmuth-zspex.
*  v_fincst  = zadvmuth-fincst  * zadvmuth-zspex.
*  v_pckchg  = zadvmuth-pckchg  * zadvmuth-zspex.
*  v_delchg  = zadvmuth-ddelchg  * zadvmuth-zspex.
*  v_regchg  = zadvmuth-regchg  * zadvmuth-zspex.
*  v_duty    = zadvmuth-zduty   * zadvmuth-zspex.
  CLEAR check_quantity.

**SOC BY SS ON DATED 27-02-21
*DBK Received
  IF sy-ucomm = 'DBKR'.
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
    PERFORM get_fiscal_year USING    lv_inv_no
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
      IF lwa_header-fisc_year = '2018'.
        lwa_gl_item-gl_account = '0024540100'.
      ELSEIF lwa_header-fisc_year = '2019'.
        lwa_gl_item-gl_account = '0024540110'.
      ELSEIF lwa_header-fisc_year = '2020'.
        lwa_gl_item-gl_account = '0024540111'.
      ELSEIF lwa_header-fisc_year = '2021'.
        lwa_gl_item-gl_account = '0024540112'.

        "+ BOC added by Rajesh_Rathod on 26.09.23
     ELSEIF lwa_header-fisc_year = '2023'.
        lwa_gl_item-gl_account = '0024540150'.

     ELSEIF lwa_header-fisc_year = '2023'.
        lwa_gl_item-gl_account = '0032010151'.
        "+ EOC added by Rajesh_Rathod on 26.09.23

      ENDIF.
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

*Log warnig message
    CLEAR:lwa_msg_log,lv_line_no.
    REFRESH:li_msg_log.
    lwa_msg_log-msgid = 'E4'.
    lwa_msg_log-msgno = '00'.
    IF zadvmuth1-edbka NE zadvmuth1-zairno1.
      lwa_msg_log-msgty = 'W'.
      lwa_msg_log-msgv1 = text-002.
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
  ENDIF.
**EOC BY SS ON DATED 27-02-21
ENDMODULE.                 " USER_COMMAND_0110  INPUT
*&---------------------------------------------------------------------*
*&      Module  CHECK_TOTAL  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_total INPUT.
  DATA : total TYPE zadvmuth-netwr.
  CLEAR total.
  total = zadvmuth-zbinv + zadvmuth-zbinv2 +
          zadvmuth-zbinv3 + zadvmuth-zbinv4.
  IF total GT zadvmuth-netwr.
    MESSAGE 'Amount is Greater than Invoice Amount' TYPE 'E'.
  ENDIF.
ENDMODULE.                 " CHECK_TOTAL  INPUT

*&---------------------------------------------------------------------*
*&      Module  modify_attributes  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE modify_attributes INPUT.
  MODIFY i_brcdet FROM zsbrcdet INDEX tc_brc-current_line.
ENDMODULE.                 " modify_attributes  INPUT
*&---------------------------------------------------------------------*
*&      Form  GET_FISCAL_YEAR
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_LWA_HEADER  text
*----------------------------------------------------------------------*
FORM get_fiscal_year USING    pv_inv_no  TYPE vbeln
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
        READ TABLE li_hkont INTO wa_hkont INDEX 1.
        IF sy-subrc = 0.
          pv_hkont = wa_hkont-hkont.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.
ENDFORM.                    " GET_FISCAL_YEAR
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
  CONCATENATE 'Duty Draw Back for inv. no. ' zadvmuth-vbeln
                                             INTO pwa_gl_item-item_text
                                             SEPARATED BY space.
ENDFORM.                    " PREPARE_ITEM_TEXT
