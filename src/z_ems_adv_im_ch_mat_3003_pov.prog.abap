*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_IM_CR_MAT_3003_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  LICENCE_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE licence_help INPUT.
  CLEAR wa_imtab.
*--getting the cursor position
  GET CURSOR FIELD tc_cursor-field
             LINE  tc_cursor-line
             AREA  tc_cursor-area.

  READ TABLE i_imtab INTO wa_imtab INDEX tc_cursor-line.
  IF wa_imtab-zlity NE ' '.

*--checking whether the material imported as been assigned with
*--any material group ...if it is not assigned than an error
*--message is displayed
    SELECT SINGLE matgrp
             INTO v_matgrp
             FROM zmmast
            WHERE matnr EQ zadvimi-matnr.

    IF sy-subrc IS INITIAL.
      IF v_matgrp EQ ' '.
        MESSAGE s037 WITH
          'Material Group Not Assigned to the Material'(010).
      ELSE.
*--------------Advance licence-------------------------*
*--if benefit scheme selected is advance licence
*------------------------------------------------------*
        IF wa_imtab-zlity = 'ADVL'.
          PERFORM advance_licence_help.
*        ENDIF.    "   IF zimlic = 'ADVL'

*-----------------DFRC Licence-------------------------*
*--if benefit shceme selected is DFRC
*------------------------------------------------------*
        ELSEIF wa_imtab-zlity = 'DFRC'.
          PERFORM dfrc_help.
*        ENDIF.    "   IF zimlic = 'dfrc'

*-----------------DEPB Licence-------------------------*
*--if benefit shceme selected is DFRC
*------------------------------------------------------*
        ELSEIF wa_imtab-zlity = 'DEPB'.
          PERFORM depb_help.
*        ENDIF.    "   IF zimlic = 'depb'

*-----------------EPCG Licence-------------------------*
*--if benefit shceme selected is EPCG
*------------------------------------------------------*
        ELSEIF wa_imtab-zlity = 'EPCG'.
          PERFORM EPCG_help.
*        ENDIF.    "   IF zimlic = 'EPCG'

*-----------------DFCE Licence-------------------------*
*--if benefit shceme selected is DFCE
*------------------------------------------------------*
        ELSEIF wa_imtab-zlity = 'DFCE'.
          PERFORM DFCE_help.
*        ENDIF.    "   IF zimlic = 'DFCE'
*-----------------EPC Licence-------------------------*
*--if benefit shceme selected is EPC
*------------------------------------------------------*
        ELSEIF wa_imtab-zlity = 'EPC'.
          PERFORM EPC_help.
        ENDIF.    "   IF zimlic = 'EPC'
      ENDIF.        "IF V_MATGRP EQ ' '.
    ELSE.
*--if material is not defined in the material master for this
*--add on package than an error message is displayed
      MESSAGE s037 WITH
      'Material Not Defined'(011).
    ENDIF.
  ELSE.

    MESSAGE s037 WITH
      'Select Beneficiary Class'(012).
  ENDIF.                        "IF zimtab-zlity NE ' '
ENDMODULE.                 " LICENCE_HELP  INPUT
*&---------------------------------------------------------------------*
*&      Form  ADVANCE_LICENCE_HELP
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM advance_licence_help .
*--getting the advance licence details for that material group
  SELECT zalno
         fkimg
         zmeins
    FROM zadvmri
    INTO CORRESPONDING FIELDS OF TABLE i_lic
   WHERE matgrp EQ v_matgrp
     AND zalno NE ' '.
  SORT i_lic BY zalno.
*--getting the advance licence header details
  SELECT zalno
         zlsdt
         ZRADAT
    FROM zadvmrh
    INTO TABLE i_lichead
     FOR ALL ENTRIES IN i_lic
   WHERE zalno EQ i_lic-zalno
     AND zradat EQ '00000000'.

*--modifying the internal table with advance licence header
*--details
  LOOP AT i_lic INTO wa_lic.
    READ TABLE i_lichead INTO wa_lichead WITH KEY
                              zalno = wa_lic-zalno.
    IF SY-SUBRC IS INITIAL.
      IF WA_LICHEAD-ZRADAT IS INITIAL.
        MOVE WA_LICHEAD-ZLSDT TO WA_LIC-ZLSDT.
        MODIFY I_LIC FROM WA_LIC.
        CLEAR: WA_LIC,
               WA_LICHEAD.
      ELSE.
        DELETE I_LIC.
      ENDIF.
    ELSE.
      DELETE I_LIC.
    ENDIF.
  ENDLOOP.

*--getting the details of the licence already utilized
  SELECT *
    FROM zimlic
    INTO TABLE i_temp
     FOR ALL ENTRIES IN i_lic
   WHERE zalno EQ i_lic-zalno.

*--deducting the licence quantity if utlized from the actual
*--quantity
  LOOP AT i_temp INTO wa_temp.
    READ TABLE i_lic INTO wa_lic WITH KEY
                                 zalno = wa_temp-zalno.
    IF sy-subrc IS INITIAL.
      wa_lic-fkimg = wa_lic-fkimg - wa_temp-fkimg.
      MODIFY i_lic FROM wa_lic INDEX sy-tabix.
      CLEAR : wa_lic,
              wa_temp.
    ENDIF.
  ENDLOOP.

*--function module to display the advance licence
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZALNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZIMLIC-ZALNO'
      window_title    = 'LICENCES'
      value_org       = 'S'
    TABLES
      value_tab       = i_lic
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " ADVANCE_LICENCE_HELP
*&---------------------------------------------------------------------*
*&      Form  dfrc_help
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM dfrc_help .
  REFRESH i_temp.
*--getting the dfrc licence for the material group
  SELECT zalno
         fkimg
         zmeins
    FROM zdfrvi
    INTO CORRESPONDING FIELDS OF TABLE i_lic
   WHERE matgrp EQ v_matgrp
     AND zalno NE ' '.

*--getting dfrc header details
  SELECT zalno
         zlsdt
    FROM zdfrvh
    INTO TABLE i_lichead
     FOR ALL ENTRIES IN i_lic
   WHERE zalno EQ i_lic-zalno.

*--modifying the internal table with header details
  LOOP AT i_lic INTO wa_lic.
    READ TABLE i_lichead INTO wa_lichead WITH KEY
                              zalno = wa_lic-zalno.
    IF sy-subrc IS INITIAL.
      MOVE wa_lichead-zlsdt TO wa_lic-zlsdt.
      MODIFY i_lic FROM wa_lic.
      CLEAR: wa_lic,
             wa_lichead.
    ENDIF.
  ENDLOOP.

*--getting the details of the dfrc licence already utilized
  SELECT *
    FROM zimlic
    INTO TABLE i_temp
     FOR ALL ENTRIES IN i_lic
   WHERE zalno EQ i_lic-zalno.

*--deducting the utilized quantity from the actual quantity
  LOOP AT i_temp INTO wa_temp.
    READ TABLE i_lic INTO wa_lic WITH KEY
                                 zalno = wa_temp-zalno.
    IF sy-subrc IS INITIAL.
      wa_lic-fkimg = wa_lic-fkimg - wa_temp-fkimg.
      MODIFY i_lic FROM wa_lic INDEX sy-tabix.
      CLEAR : wa_lic,
              wa_temp.
    ENDIF.
  ENDLOOP.


*--function module to display the f4 help
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZALNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZIMLIC-ZALNO'
      window_title    = 'LICENCES'
      value_org       = 'S'
    TABLES
      value_tab       = i_lic
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " dfrc_help
*&---------------------------------------------------------------------*
*&      Form  depb_help
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM depb_help .
  REFRESH i_temp.
  REFRESH i_sold.
*--local variable
  DATA : l_depbval  TYPE  zdepbrvh-zfobrv.
  CLEAR l_depbval.

*--gettting the licences present for that material group
  SELECT zalno
         zlsdt
         zfobrv
         FROM zdepbrvh
    INTO CORRESPONDING FIELDS OF TABLE i_depb_help
   WHERE  zalno NE ' '.

*--Selecting the Licence Sold Amount
  SELECT zalno
         zfobso
    FROM zdepbrvh
    INTO TABLE i_sold
     FOR ALL ENTRIES IN i_depb_help
   WHERE zalno EQ i_depb_help-zalno
     AND zsold EQ 'X'.

*--selecting licences already utilized
  SELECT *
    FROM zimlic
    INTO TABLE i_temp
     FOR ALL ENTRIES IN i_depb_help
   WHERE zalno EQ i_depb_help-zalno.
*
*--if the licence is already attached than the quantity utilized
*--is dedicted from the actual licence quantity
  LOOP AT i_temp INTO wa_temp.
    READ TABLE i_depb_help INTO wa_depb_help WITH KEY
                                 zalno = wa_temp-zalno.
    IF sy-subrc IS INITIAL.
      IF wa_temp-zcvdcash = c_x.
        l_depbval = wa_temp-zcdamt + wa_temp-zsadamt + wa_temp-zedamt.
      ELSE.
        l_depbval = wa_temp-zcdamt + wa_temp-zsadamt +
                    wa_temp-zedamt + wa_temp-zcvdamt.

      ENDIF.        "wa_temp-zcvdcash = c_x.
      wa_depb_help-zfobrv = wa_depb_help-zfobrv - l_depbval.
      MODIFY i_depb_help FROM wa_depb_help INDEX sy-tabix.
      CLEAR : wa_depb_help,
              wa_temp,
              l_depbval.
    ENDIF.
  ENDLOOP.
*
*--Considering the Sale Amounts of DEPB Licence
  LOOP AT i_sold INTO wa_sold.
    READ TABLE i_depb_help INTO wa_depb_help WITH KEY
                                 zalno = wa_sold-zalno.
    IF sy-subrc IS INITIAL.
*--Calculating the Balance Value
*--Considering the Sale Amount of DEPB Licence
      wa_depb_help-zfobrv = wa_depb_help-zfobrv - wa_sold-zfobso.
      MODIFY i_depb_help FROM wa_depb_help INDEX sy-tabix.
    ENDIF.
  ENDLOOP.

*--If the Balance Amount Is Less Than 0 then
*--Dont Display the Licences in the F4 Help
  LOOP AT i_depb_help INTO wa_depb_help.
    DELETE i_depb_help WHERE zfobrv LE 0.
    CLEAR wa_depb_help.
  ENDLOOP.
*--displaying the f4 help--
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZALNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZIMLIC-ZALNO'
      window_title    = 'LICENCES'
      value_org       = 'S'
    TABLES
      value_tab       = i_depb_help
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.


ENDFORM.                    " depb_help

*&---------------------------------------------------------------------*
*&      Form  EPCG_help
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form EPCG_help .
  TYPES : BEGIN OF T_EPCGI,
            ZAPNO    TYPE  ZEPCGI-ZAPNO,
            MATNR    TYPE  ZEPCGI-MATNR,
            FKIMG    TYPE  ZEPCGI-FKIMG,
            ZMEINS   TYPE  ZEPCGI-ZMEINS,
            ZALNO    TYPE  ZEPCGH-ZALNO,
          END OF T_EPCGI,

          BEGIN OF T_EPCGH,
            ZALNO    TYPE  ZEPCGH-ZALNO,
            ZAPNO    TYPE  ZEPCGH-ZAPNO,
            ZLSDT    TYPE  ZEPCGH-ZLSDT,
            REDDT    TYPE  ZEPCGH-REDDT,
          END OF T_EPCGH.

  DATA : I_EPCGH  TYPE TABLE OF T_EPCGH,
         I_EPCGI  TYPE TABLE OF T_EPCGI,
         I_EPCGI1 TYPE TABLE OF T_EPCGI,
         WA_EPCGH TYPE T_EPCGH,
         WA_EPCGI TYPE T_EPCGI,
         V_INDEX  TYPE SY-TABIX.

  REFRESH i_temp.

  SELECT ZAPNO
         MATNR
         FKIMG
         ZMEINS
    FROM ZEPCGI
    INTO CORRESPONDING FIELDS OF TABLE I_EPCGI
   WHERE MATNR = ZADVIMI-MATNR.

  IF NOT I_EPCGI IS INITIAL.
    SELECT ZALNO
           ZAPNO
           ZLSDT
           APRDT
      FROM ZEPCGH
      INTO TABLE I_EPCGH
       FOR ALL ENTRIES IN I_EPCGI
     WHERE ZAPNO = I_EPCGI-ZAPNO.


    LOOP AT I_EPCGI INTO WA_EPCGI.
      MOVE SY-TABIX TO V_INDEX.
      READ TABLE I_EPCGH INTO WA_EPCGH WITH KEY ZAPNO = WA_EPCGI-ZAPNO.
      IF SY-SUBRC IS INITIAL.
        IF WA_EPCGH-REDDT IS INITIAL.
          MOVE WA_EPCGH-ZALNO TO WA_EPCGI-ZALNO.
          MODIFY I_EPCGI FROM WA_EPCGI.
        ELSE.
          DELETE I_EPCGI INDEX V_INDEX..
        ENDIF.
      ELSE.
        DELETE I_EPCGI INDEX V_INDEX.  .
      ENDIF.
      CLEAR : V_INDEX,
              WA_EPCGH,
              WA_EPCGI.
    ENDLOOP.

    LOOP AT I_EPCGI INTO WA_EPCGI.
      COLLECT WA_EPCGI INTO I_EPCGI1.
      CLEAR WA_EPCGI.
    ENDLOOP.
  ENDIF.

*--getting the details of the EPCG licence already utilized
  SELECT *
    FROM zimlic
    INTO TABLE i_temp
     FOR ALL ENTRIES IN i_EPCGH
   WHERE zalno EQ i_EPCGH-zalno.

*--deducting the utilized quantity from the actual quantity
  LOOP AT i_temp INTO wa_temp.
    READ TABLE i_EPCGI1 INTO wa_EPCGI WITH KEY
                                 zalno = wa_temp-zalno.
    IF sy-subrc IS INITIAL.
      wa_EPCGI-fkimg = wa_EPCGI-fkimg - wa_temp-fkimg.

        MODIFY I_EPCGI1 FROM wa_EPCGI INDEX sy-tabix.
        CLEAR : wa_EPCGI,
                wa_temp.
    ENDIF.
  ENDLOOP.

  DELETE I_EPCGI1 WHERE FKIMG LE 0.

*--displaying the f4 help--
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZALNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZIMLIC-ZALNO'
      window_title    = 'LICENCES'
      value_org       = 'S'
    TABLES
      value_tab       = I_EPCGI1
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
endform.                    " EPCG_help
*&---------------------------------------------------------------------*
*&      Form  DFCE_help
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form DFCE_help .
  TYPES : BEGIN OF T_DFCEH,
            ZALNO  TYPE ZDFCEH-ZALNO,
            ZLSDT  TYPE ZDFCEH-ZLSDT,
            ZTINS  TYPE ZDFCEH-ZTINS,
          END OF T_DFCEH.
  DATA : IT_DFCEH TYPE TABLE OF T_DFCEH,
         WA_DFCEH TYPE T_DFCEH.

  REFRESH i_temp.
  SELECT ZALNO
         ZLSDT
         ZTINS
    FROM ZDFCEH
    INTO TABLE IT_DFCEH.
*--getting the details of the EPCG licence already utilized
  SELECT *
    FROM zimlic
    INTO TABLE i_temp
     FOR ALL ENTRIES IN IT_DFCEH
   WHERE zalno EQ IT_DFCEH-zalno.
*--displaying the f4 help--
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZALNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZIMLIC-ZALNO'
      window_title    = 'LICENCES'
      value_org       = 'S'
    TABLES
      value_tab       = IT_DFCEH
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

endform.                    " DFCE_help

*&---------------------------------------------------------------------*
*&      Form  DFCE_help
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
form EPC_help .
  TYPES : BEGIN OF T_EPCH,
            ZALNO  TYPE ZEPCH-ZALNO,
            ZLSDT  TYPE ZEPCH-ZLSDT,
            TEPCR  TYPE ZEPCH-TEPCR,
          END OF T_EPCH.
  DATA : IT_EPCH TYPE TABLE OF T_EPCH,
         WA_EPCH TYPE T_EPCH.

  REFRESH i_temp.

  SELECT ZALNO
         ZLSDT
         TEPCR
    FROM ZEPCH
    INTO TABLE IT_EPCH
   WHERE ZALNO NE SPACE.
*--getting the details of the DFCE licence already utilized
  SELECT *
    FROM zimlic
    INTO TABLE i_temp
     FOR ALL ENTRIES IN IT_EPCH
   WHERE zalno EQ IT_EPCH-zalno.

*--displaying the f4 help--
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZALNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZIMLIC-ZALNO'
      window_title    = 'LICENCES'
      value_org       = 'S'
    TABLES
      value_tab       = IT_EPCH
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

endform.                    " EPC_help
