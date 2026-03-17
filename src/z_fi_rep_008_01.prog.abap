
*&---------------------------------------------------------------------*
*& Report  Z_FI_REP_008                                           *
*&---------------------------------------------------------------------*
REPORT  Z_FI_REP_008_01                       .
*include for declarations
INCLUDE z_data_declare01.
DATA v_hkont TYPE bseg-hkont.
*----------------------------------------------------------------------*
*---  Load of program
*----------------------------------------------------------------------*
LOAD-OF-PROGRAM.
*to check whether the program is executed throught tcode
  PERFORM tcode_check.

*----------------------------------------------------------------------*
*---  Initialization
*----------------------------------------------------------------------*
INITIALIZATION.
*to clear all internal tables, work areas and work variables
  PERFORM clear_data.

*----------------------------------------------------------------------*
*---  At selection screen
*----------------------------------------------------------------------*
*to validate document number
AT SELECTION-SCREEN ON p_belnr.
  PERFORM docu_check.

*to validata the fiscal year
AT SELECTION-SCREEN ON p_gjahr.
  PERFORM year_check.

*to display f4 help for document number
AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_belnr.
  PERFORM docu_help.


*----------------------------------------------------------------------*
*---  Start of selection
*----------------------------------------------------------------------*
START-OF-SELECTION.
*to retreive all the data required
  PERFORM get_data.

*----------------------------------------------------------------------*
*---  End of selection
*----------------------------------------------------------------------*
END-OF-SELECTION.
*to process the data
  PERFORM process_data.

*to display the data
  PERFORM display_form.


*&---------------------------------------------------------------------*
*&      Form  tcode_check
*&---------------------------------------------------------------------*
*Subroutine to check whether is program is executed using tcode or not
FORM tcode_check .
  IF sy-tcode NE text-t07 .            "checking tcode
    MESSAGE e007(zfimc).
  ENDIF.                               "IF sy-tcode NE text-t07

ENDFORM.                                              " tcode_check

*&---------------------------------------------------------------------*
*&      Form  CLEAR_DATA
*&---------------------------------------------------------------------*
*Subroutine to clear all internal tables,variables,work areas
FORM clear_data .
  CLEAR    :  wa_bkpf,
              wa_bseg,
              w_repid,
              w_dynum.

  REFRESH  :  it_bkpf,
              it_bseg,
              it_skat.

  w_repid = sy-repid.
  w_dynum = sy-dynnr.

ENDFORM.                                              " CLEAR_DATA


*&---------------------------------------------------------------------*
*&      Form  DOCU_CHECK
*&---------------------------------------------------------------------*
*subroutine to check valid document number
FORM docu_check .
*selecting document number to check whether entered one is a valid one
*or not
  SELECT belnr
    INTO wa_bkpf-belnr
      UP TO 1 ROWS
    FROM bkpf
   WHERE bukrs EQ p_bukrs
     AND belnr EQ p_belnr
     AND blart IN (c_blart_dr, c_blart_kg,
                   c_blart_dg, c_blart_kr,
                   c_blart_re,c_blart_rv).
  ENDSELECT.

  CHECK NOT sy-subrc IS INITIAL.
  MESSAGE e008(zfimc).

ENDFORM.                                              " DOCU_CHECK

*&---------------------------------------------------------------------*
*&      Form  YEAR_CHECK
*&---------------------------------------------------------------------*
*subroutine to provide f4 help for fiscal year, based on the document
*number entered in selection screen
FORM year_check .

*to check whether entered document number is with in the fiscal year
*entered.
  SELECT belnr
    INTO wa_bkpf-belnr
    FROM bkpf
      UP TO 1 ROWS
   WHERE bukrs = p_bukrs
     AND belnr = p_belnr
     AND gjahr = p_gjahr.
  ENDSELECT.                "end of select

  IF NOT sy-subrc IS INITIAL.        "checking for success
    MESSAGE e009(zfimc).             "document not in fiscal year
  ENDIF.                              "IF NOT sy-subrc IS INITIAL.
  CLEAR w_belnr.

ENDFORM.                                              " YEAR_CHECK


*&---------------------------------------------------------------------*
*&      Form  DOCU_HELP
*&---------------------------------------------------------------------*
*subroutine for f4 help for document number.
FORM docu_help .

*selecting document number and fiscal year to provide f4 help
  SELECT belnr
         gjahr
    FROM bkpf
    INTO TABLE it_docu_help
   WHERE bukrs EQ p_bukrs
     AND blart IN (c_blart_dg, c_blart_kr,
                   c_blart_kg, c_blart_dr,
                   c_blart_re, c_blart_rv).

*used to display f4 help by passing the internal table with values to it
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = text-t02                      "belnr
      dynpprog        = w_repid
      dynpnr          = w_dynum
      dynprofield     = text-t03                      "p_belnr
      window_title    = text-t04                      "document numbers
      value_org       = text-t05                      "s
    TABLES
      value_tab       = it_docu_help
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.

  IF sy-subrc <> 0.                        "checking success
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.                                   "  IF sy-subrc <> 0

ENDFORM.                                              " DOCU_HELP


*&---------------------------------------------------------------------*
*&      Form  get_data
*&---------------------------------------------------------------------*
FORM get_data .
*selecting details required based on values in selection screen and on
*the document type (ie) of type credit note or debit note
  SELECT bukrs
         belnr
         gjahr
         blart
         bldat
         waers
    FROM bkpf
    INTO TABLE it_bkpf
   WHERE bukrs EQ p_bukrs
     AND belnr EQ p_belnr
     AND gjahr EQ p_gjahr
     AND blart IN (c_blart_dg, c_blart_dr,
                   c_blart_kg, c_blart_kr,
                   c_blart_re, c_blart_rv).

  CHECK NOT it_bkpf IS INITIAL.
*selecting all line item details based on the details from header table
  SELECT bukrs
         belnr
         gjahr
         bschl
         wrbtr
         sgtxt
         hkont
         kunnr
         lifnr
         prctr
*********Code added for Display of Credit/Debit Values on 14.08.2007
         shkzg
*********Code added end for Display of Credit/Debit Values on 14.08.2007
    FROM bseg
    INTO TABLE it_bseg
     FOR ALL ENTRIES IN it_bkpf
   WHERE belnr EQ it_bkpf-belnr
     AND gjahr EQ it_bkpf-gjahr
     AND bukrs EQ p_bukrs.

  CHECK sy-subrc IS INITIAL.      "checking sy-subrc
  READ TABLE it_bkpf INTO wa_bkpf INDEX c_ind.
  IF sy-subrc IS INITIAL.        "checking for success
*selecting the company code details
    SELECT SINGLE adrnr
                  butxt
             INTO (w_adrnr,w_butxt)
             FROM t001
            WHERE bukrs EQ wa_bkpf-bukrs.

    CASE wa_bkpf-blart.          "start of case

      WHEN c_blart_dg OR c_blart_dr OR c_blart_rv.
*if document type is of customer credit or debit than details of that
*particular customer is retreived
        SORT it_bseg BY kunnr DESCENDING.
        READ TABLE it_bseg INTO wa_bseg INDEX c_ind.

        CHECK sy-subrc IS INITIAL.   "checking for success
*selecting customer address number
        SELECT SINGLE adrnr
                 FROM kna1
                 INTO w_adrnr1
                WHERE kunnr EQ wa_bseg-kunnr.

        CHECK sy-subrc IS INITIAL.
        DELETE it_bseg INDEX sy-tabix.

      WHEN c_blart_kr OR c_blart_kg OR c_blart_re .
*if document type is of vendor credi or debit note than details of that
*particular vendor is retreived
        SORT it_bseg BY lifnr DESCENDING.
        READ TABLE it_bseg INTO wa_bseg INDEX c_ind.

        CHECK sy-subrc IS INITIAL.  "checking for success
*selecting vendor address number
        SELECT SINGLE adrnr
          FROM lfa1
          INTO w_adrnr1
         WHERE lifnr EQ wa_bseg-lifnr.

        CHECK sy-subrc IS INITIAL.
        DELETE it_bseg INDEX sy-tabix.

    ENDCASE.                        "end of case

  ENDIF.                            "IF sy-subrc IS INITIAL

*selecting GL Account details for all line items in it_bseg
  SELECT saknr
         txt50
    FROM skat
    INTO TABLE it_skat
         BYPASSING BUFFER
     FOR ALL ENTRIES IN it_bseg
   WHERE saknr EQ it_bseg-hkont
     AND ktopl EQ c_1000
     AND spras EQ c_spras.
  CHECK sy-subrc IS INITIAL.

ENDFORM.                                              " get_data

*&---------------------------------------------------------------------*
*&      Form  PROCESS_DATA
*&---------------------------------------------------------------------*
FORM process_data .

*looping internal table to process data and append required fields to
*final internal table and to different variable which have to be passed
*to smartform
  LOOP AT it_bseg INTO wa_bseg.

*********Code added for Display of Credit/Debit Values on 14.08.2007
    IF wa_bseg-shkzg EQ 'H'.
      wa_bseg-wrbtr = wa_bseg-wrbtr * -1.
    ENDIF.
********Code added for Display of Credit/Debit Values on 14.08.2007

*to move details of header details to final internal table
    READ TABLE it_bkpf INTO wa_bkpf WITH KEY belnr = wa_bseg-belnr.

    IF sy-subrc IS INITIAL.  "to check success of read

      MOVE:   wa_bkpf-belnr   TO   w_belnr,
              wa_bkpf-bldat   TO   w_bldat,
              wa_bkpf-blart   TO   w_blart,
              wa_bseg-wrbtr   TO   wa_final-wrbtr,
              wa_bseg-sgtxt   TO   wa_final-sgtxt,
              wa_bseg-prctr   TO   w_prctr,
              wa_bseg-hkont   TO   wa_final-hkont.

*              wa_bseg-hkont   TO   w_hkont.

      SELECT SINGLE hkont INTO v_hkont FROM bseg
      WHERE bukrs = wa_bseg-bukrs AND
            belnr = wa_bseg-belnr AND
            gjahr = wa_bseg-gjahr AND
            bschl IN ('11' , '21' ).

    ENDIF.                  "IF sy-subrc IS INITIAL

*to move G/L Account details to final internal table
    READ TABLE it_skat INTO wa_skat WITH KEY saknr = wa_bseg-hkont.

    IF sy-subrc IS INITIAL.  "to check success of read

      MOVE   wa_skat-txt50   TO   wa_final-txt50.

    ENDIF.                   "IF sy-subrc IS INITIAL


    wa_final-slno = wa_final-slno + c_ind.          "incrementing slno
    w_total       = w_total       + wa_bseg-wrbtr.  "calculating total
    APPEND   wa_final   TO   it_final.

  ENDLOOP.                  "end of loop

*to get the total amount in words
*INPUT----->AMOUNT
*OUTPUT---->AMOUNT IN WORDS
  CALL FUNCTION 'ZSPELL_AMOUNT'
    EXPORTING
      amount = w_total
    IMPORTING
      words  = w_words
    EXCEPTIONS
      exceed = 1
      OTHERS = 2.

  IF sy-subrc <> 0.      "checking subrc
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.                 "IF sy-subrc <> 0
  TRANSLATE w_words TO LOWER CASE.

ENDFORM.                    " PROCESS_DATA

*&---------------------------------------------------------------------*
*&      Form  display_form
*&---------------------------------------------------------------------*
FORM display_form .
  w_formname   =  'Z_FI_SMF_008_01'.
*  MOVE text-t06 TO w_formname.
*this function module returns the name of the function module generated
*by smartforms at run time.
*INPUT----->FORMNAME
*OUTPUT---->FUNCTION MODULE NAME


  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname           = w_formname
    IMPORTING
      fm_name            = w_fm_name
    EXCEPTIONS
      no_form            = 1
      no_function_module = 2
      OTHERS             = 3.

  IF sy-subrc <> 0.          "checking subrc
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.                     "IF sy-subrc <> 0

*to display the smartform



  READ TABLE it_bkpf INTO wa_bkpf INDEX 1.
  SELECT SINGLE prctr
         FROM faglflexa INTO w_prctr
         WHERE  ryear  EQ wa_bkpf-gjahr
         AND    docnr  EQ wa_bkpf-belnr
         AND    rldnr  EQ '0L'
         AND    rbukrs EQ wa_bkpf-bukrs
         AND    bschl  GE '01'
         AND    bschl  LE '39'.


  CALL FUNCTION  w_fm_name                   " '/1BCDWB/SF00000045'
    EXPORTING
      w_adrnr          = w_adrnr
      w_adrnr1         = w_adrnr1
      w_belnr          = w_belnr
      w_bldat          = w_bldat
      w_blart          = w_blart
      w_words          = w_words
      w_total          = w_total
      w_butxt          = w_butxt
      w_prctr          = w_prctr
      w_hkont          = w_hkont
      v_hkont          = v_hkont
    TABLES
      it_final         = it_final
    EXCEPTIONS
      formatting_error = 1
      internal_error   = 2
      send_error       = 3
      user_canceled    = 4
      OTHERS           = 5.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.  "






ENDFORM.                                              " display_form
