*&---------------------------------------------------------------------*
*&  Include           Z_EMS_ADV_UT_CH_MAT1_3011_PAI
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3011  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3011 INPUT.
  CASE ok_code.
    WHEN 'ENTER'.
      zadvmuth1-bdbk1 = zadvmuth1-edbka - zadvmuth1-scra1.
      zadvmuth1-bdbk2 = zadvmuth1-bdbk1 - zadvmuth1-scra2.
      zadvmuth1-bdbk3 = zadvmuth1-bdbk2 - zadvmuth1-scra3.
      IF aval = 'X'.
        zadvmuth1-cvat = 'X'.
      ELSEIF naval = 'X'.
        zadvmuth1-cvat = ''.
      ENDIF.
  ENDCASE.
ENDMODULE.                 " USER_COMMAND_3011  INPUT

*{   INSERT         EBDK904536                                        1
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3011_ACC_POST  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3011_acc_post INPUT.

**SOC BY SS ON DATED 27-02-21
*Post To Accounting
  IF ok_code = 'PTAC'.
    DATA:li_gl_item1    TYPE STANDARD TABLE OF bapiacgl09,
         li_curr_item1  TYPE STANDARD TABLE OF bapiaccr09,
         li_return1     TYPE STANDARD TABLE OF bapiret2,
         li_msg_log1    TYPE STANDARD TABLE OF esp1_message_wa_type,
         lwa_msg_log1   TYPE esp1_message_wa_type,
         lwa_header1    TYPE bapiache09,
         lwa_gl_item1   TYPE bapiacgl09,
         lwa_curr_item1 TYPE bapiaccr09,
         lwa_return1    TYPE bapiret2,
         lv_line_no1    TYPE i,
         lv_no_commit1  TYPE flag,
         lv_inv_no1     TYPE vbeln.

*Get invoice number in internal format
    CLEAR:lv_inv_no1.
    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
      EXPORTING
        input  = zadvmuth-vbeln
      IMPORTING
        output = lv_inv_no1.

*Fill Document Header
    CLEAR:lwa_header1.
    lwa_header1-obj_type   = 'BKPFF'.
    lwa_header1-username   = sy-uname.
    lwa_header1-comp_code  = '1000'.
    lwa_header1-doc_date   = zadvmuth1-modbdate.
    lwa_header1-pstng_date = zadvmuth1-modbdate.

   "+ BOC added By Rajesh_Rathod on 05.12.2023

    IF zadvmuth-zlity = 'RODT'.
       select SINGLE MODBDATE from ZADVMUTH1 INTO ZADVMUTH1-MODBDATE WHERE  vbeln = zadvmuth-vbeln
          and  MODBDATE NE '00000000'.

         lwa_header1-doc_date   = zadvmuth1-modbdate.
         lwa_header1-pstng_date = zadvmuth1-modbdate.

    ENDIF.

     "+ EOC added By Rajesh_Rathod on 05.12.2023
*Get Fiscal year
    PERFORM get_fiscal_year1 CHANGING lwa_header1.
    lwa_header1-fis_period = '00'.
*Prepare header text as per fiscal year
    PERFORM prepare_header_text1 CHANGING lwa_header1.
    lwa_header1-ref_doc_no = lv_inv_no1.
    lwa_header1-doc_type   = 'SA'.

*Fill ITEM 1
    CLEAR:lwa_gl_item1.
    REFRESH:li_gl_item1.
    lwa_gl_item1-itemno_acc = '0000000001'.
*********************    commented by surabhi 11.04.2023
*    IF lwa_header1-fisc_year = '2018'.
*      lwa_gl_item1-gl_account = '0024540100'.
*    ELSEIF lwa_header1-fisc_year = '2019'.
*      lwa_gl_item1-gl_account = '0024540110'.
*    ELSEIF lwa_header1-fisc_year = '2020'.
*      lwa_gl_item1-gl_account = '0024540111'.
*    ELSEIF lwa_header1-fisc_year = '2021'.
*      lwa_gl_item1-gl_account = '0024540112'.
*    ELSEIF lwa_header1-fisc_year = '2022'.    "Added by Chakradhar on 11-04-2022
*      lwa_gl_item1-gl_account = '0024540113'. "Added by Chakradhar on 11-04-2022
*    ENDIF.
    "

    IF zadvmuth-zlity = 'RODT'.
      " ++BOC By Rajesh_Rathod 21.09.23
*    IF lwa_header1-fisc_year = '2023'.
      lwa_gl_item1-gl_account = '0024540150'.
*    ENDIF.

*   ELSEIF lwa_header1-fisc_year = '2023'.
*     lwa_gl_item1-gl_account = '0032010151'.
*    ENDIF.
      " ++BOC By Rajesh_Rathod 21.09.23
    ENDIF.

    IF zadvmuth-zlity = 'DBK'.
*******************************************************
      lwa_gl_item1-gl_account = '0024540113'. "added by surabhi 11.04.2023
    ENDIF.

    lwa_gl_item1-comp_code  = zadvmuth-bukrs.
    lwa_gl_item1-fis_period = '00'.
    lwa_gl_item1-fisc_year  = lwa_header1-fisc_year.
    lwa_gl_item1-alloc_nmbr = lv_inv_no1.
    lwa_gl_item1-profit_ctr = '0000001000'.
*Prepare item text as per fiscal year
    PERFORM prepare_item_text1 CHANGING lwa_gl_item1.
    APPEND lwa_gl_item1 TO li_gl_item1.

*Fill curreny for ITEM 1
    CLEAR:lwa_curr_item1.
    REFRESH:li_curr_item1.
    lwa_curr_item1-itemno_acc = '0000000001'.
    lwa_curr_item1-currency   = 'INR'.
    lwa_curr_item1-amt_doccur = zadvmuth1-edbka.
    APPEND lwa_curr_item1 TO li_curr_item1.

*Fill ITEM 2
    CLEAR:lwa_gl_item1.
    lwa_gl_item1-itemno_acc = '0000000002'.

    "+BOC added by rajesh_rathod on 26.09.23
    IF zadvmuth-zlity = 'DBK'.
      lwa_gl_item1-gl_account = '0032010150'.
    ENDIF.

    IF zadvmuth-zlity = 'RODT'.
      lwa_gl_item1-gl_account = '0032010151'.
    ENDIF.
    "+EOC added by rajesh_rathod on 26.09.23
    lwa_gl_item1-comp_code  = zadvmuth-bukrs.
    lwa_gl_item1-fis_period = '00'.
    lwa_gl_item1-fisc_year  = lwa_header1-fisc_year.
    lwa_gl_item1-alloc_nmbr = lv_inv_no1.
    lwa_gl_item1-profit_ctr = '0000001000'.
*Prepare item text as per fiscal year
    PERFORM prepare_item_text CHANGING lwa_gl_item1.
    APPEND lwa_gl_item1 TO li_gl_item1.

*Fill curreny for ITEM 2
    CLEAR:lwa_curr_item1.
    lwa_curr_item1-itemno_acc = '0000000002'.
    lwa_curr_item1-currency   = 'INR'.
    lwa_curr_item1-amt_doccur = zadvmuth1-edbka * -1.
    APPEND lwa_curr_item1 TO li_curr_item1.

*Modify tcode from ZUTCR3 to F-02
    sy-tcode = 'F-02'.

*Call BAPI for Document posting
    CALL FUNCTION 'BAPI_ACC_DOCUMENT_POST'
      EXPORTING
        documentheader = lwa_header1
      TABLES
        accountgl      = li_gl_item1
        currencyamount = li_curr_item1
        return         = li_return1.
    CLEAR:lwa_return1,lv_no_commit1.
    LOOP AT li_return1 INTO lwa_return1 WHERE type = 'E' OR
    type = 'A' .
      lv_no_commit1 = 'X'.
      EXIT.
    ENDLOOP.

    IF lv_no_commit1 IS INITIAL.
      CLEAR:lwa_return1.
      CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
        EXPORTING
          wait   = 'X'
        IMPORTING
          return = lwa_return1.
    ENDIF.

*Display logs
    CLEAR:lwa_msg_log1,lv_line_no1.
    REFRESH:li_msg_log1.
    lwa_msg_log1-msgid = 'E4'.
    lwa_msg_log1-msgno = '00'.

    LOOP AT li_return1 INTO lwa_return1.
      lwa_msg_log1-msgty = lwa_return1-type.
      lwa_msg_log1-msgv1 = lwa_return1-message+0(50).
      lwa_msg_log1-msgv2 = lwa_return1-message+50(50).
      lwa_msg_log1-lineno = lv_line_no1 + 1.
      APPEND lwa_msg_log1 TO li_msg_log1.
    ENDLOOP.

    CALL FUNCTION 'C14Z_MESSAGES_SHOW_AS_POPUP'
      TABLES
        i_message_tab = li_msg_log1.
  ENDIF.
**EOC BY SS ON DATED 27-02-21
ENDMODULE.                 " USER_COMMAND_3011_ACC_POST  INPUT
*&---------------------------------------------------------------------*
*&      Form  GET_FISCAL_YEAR1
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_LWA_HEADER  text
*----------------------------------------------------------------------*
FORM get_fiscal_year1 CHANGING pwa_header1 TYPE bapiache09.
  CALL FUNCTION 'GET_CURRENT_YEAR'
    EXPORTING
      bukrs = '1000'
      date  = pwa_header1-pstng_date
    IMPORTING
      curry = pwa_header1-fisc_year.
ENDFORM.                    " GET_FISCAL_YEAR1
*&---------------------------------------------------------------------*
*&      Form  PREPARE_HEADER_TEXT1
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_LWA_HEADER  text
*----------------------------------------------------------------------*
FORM prepare_header_text1 CHANGING pwa_header1 TYPE bapiache09.
  DATA:lv_year TYPE char4.
  lv_year = pwa_header1-fisc_year + 1.

  CONCATENATE 'DBK for f.y. ' pwa_header1-fisc_year INTO
  pwa_header1-header_txt
  SEPARATED BY space.
  CONCATENATE pwa_header1-header_txt '-' lv_year+2(2) INTO
  pwa_header1-header_txt.

ENDFORM.                    " PREPARE_HEADER_TEXT1
*&---------------------------------------------------------------------*
*&      Form  PREPARE_ITEM_TEXT1
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_LWA_GL_ITEM  text
*----------------------------------------------------------------------*
FORM prepare_item_text1  CHANGING pwa_gl_item1 TYPE bapiacgl09.

*   IF zadvmuth-zlity = 'DBK'.                      "+ BOC added by Rajesh_Rathod on 03.10.2023
  IF lwa_gl_item1-gl_account =  '0024540113'  .     "+ BOC added by Rajesh_Rathod on 04.10.2023
    CONCATENATE 'Duty Draw Back for inv. no. ' zadvmuth-vbeln
                  INTO pwa_gl_item1-item_text
                  SEPARATED BY space.
  ENDIF.


  "+BOC added By Rajesh_Rathod on 03.10.2023
*  IF zadvmuth-zlity = 'RODT'.
  IF lwa_gl_item1-gl_account = '0024540150'.        "+ BOC added by Rajesh_Rathod on 04.10.2023
    CONCATENATE 'RODTEP for inv. no. ' zadvmuth-vbeln
                  INTO pwa_gl_item1-item_text
                  SEPARATED BY space.

  ENDIF.
  "+EOC added By Rajesh_Rathod on 03.10.2023

ENDFORM.                    " PREPARE_ITEM_TEXT1

*}   INSERT
