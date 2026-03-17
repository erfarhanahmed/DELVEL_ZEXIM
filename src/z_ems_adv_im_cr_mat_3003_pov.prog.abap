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
break pmg-abap02.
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
*--if benefit shceme selected is DEPB
*------------------------------------------------------*
        ELSEIF wa_imtab-zlity = 'DEPB'.
          PERFORM depb_help.
*        ENDIF.    "   IF zimlic = 'depb'

*-----------------FMS Licence-------------------------*
*--if benefit shceme selected is FMS
*------------------------------------------------------*
        ELSEIF wa_imtab-zlity = 'FMS'.
          PERFORM fms_help.

*-----------------SFIS Licence-------------------------*
*--if benefit shceme selected is FMS
*------------------------------------------------------*

        ELSEIF wa_imtab-zlity = 'SFIS'.
          PERFORM sfis_help.

*-----------------EPCG Licence-------------------------*
*--if benefit shceme selected is EPCG
*------------------------------------------------------*
        ELSEIF wa_imtab-zlity = 'EPCG'.
          PERFORM epcg_help.
*        ENDIF.    "   IF zimlic = 'EPCG'

*-----------------DFCE Licence-------------------------*
*--if benefit shceme selected is DFCE
*------------------------------------------------------*
        ELSEIF wa_imtab-zlity = 'DFCE'.
          PERFORM dfce_help.
*        ENDIF.    "   IF zimlic = 'DFCE'
*-----------------EPC Licence-------------------------*
*--if benefit shceme selected is EPC
*------------------------------------------------------*
        ELSEIF wa_imtab-zlity = 'EPC'.
          PERFORM epc_help.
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
break pmg-abap02.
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
         zradat
    FROM zadvmrh
    INTO TABLE i_lichead
     FOR ALL ENTRIES IN i_lic
   WHERE zalno EQ i_lic-zalno
     AND zradat EQ '00000000'.
*--DELETING

***  LOOP AT i_lichead INTO wa_lichead.
***    DELETE i_lichead WHERE zradat NE '00000000'.
***  ENDLOOP.


*--modifying the internal table with advance licence header
*--details
  LOOP AT i_lic INTO wa_lic.
    READ TABLE i_lichead INTO wa_lichead WITH KEY
                              zalno = wa_lic-zalno.
    IF sy-subrc IS INITIAL.
      IF wa_lichead-zradat IS INITIAL.
        MOVE wa_lichead-zlsdt TO wa_lic-zlsdt.
        MODIFY i_lic FROM wa_lic.
        CLEAR: wa_lic,
               wa_lichead.
      ELSE.
        DELETE i_lic.
      ENDIF.
    ELSE.
      DELETE i_lic.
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


**** Code added on 24.06.2013
*data : v_bukrs type ekko-bukrs.
*if not ZADVIMH-EBELN is initial.
*
*types : begin of t_lic1,
*        zalno  type zadvmri-zalno,
*        fkimg  type zadvmri-fkimg,
*        zmeins type zadvmri-zmeins,
*        end of t_lic1.
*
*data : i_lic1 type table of t_lic1,
*       w_lic1 type t_lic1.
*
*select single bukrs
*         from ekko
*         into v_bukrs
*        where ebeln eq ZADVIMH-EBELN.
*endif.
*
*  SELECT zalno
*         fkimg
*         zmeins
*    FROM zadvmrh
*    INTO TABLE i_lic1
*   WHERE bukrs EQ v_bukrs
*     and zlity eq 'ADVL'
*     AND ZALNO NE ' '.
**** Code ended on 24.06.2013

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
   WHERE  zalno NE ' '
     AND  zlity EQ space.
*--Selecting the Licence Sold Amount or purchased
  SELECT zalno
         zfobso
         zdepbamt
         zamtpaid
         zpurind
    FROM zdepbrvh
    INTO TABLE i_sold
     FOR ALL ENTRIES IN i_depb_help
   WHERE zalno EQ i_depb_help-zalno
     AND zsold EQ 'X'
     OR  zpurind EQ 'X'  .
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
*--Calculating the Balance Value
*--Deducting the Already Imported Amount
      wa_depb_help-zfobrv = wa_depb_help-zfobrv - l_depbval.

      MODIFY i_depb_help FROM wa_depb_help INDEX sy-tabix.
      CLEAR : wa_depb_help,
              wa_temp,
              wa_sold,
              l_depbval.
    ENDIF.
  ENDLOOP.

*--Considering the Sale Amounts of DEPB Licence
  LOOP AT i_sold INTO wa_sold.
    READ TABLE i_depb_help INTO wa_depb_help WITH KEY
                                 zalno = wa_sold-zalno.
    IF sy-subrc IS INITIAL.
*--Calculating the Balance Value
*--Considering the Sale Amount of DEPB Licence
      wa_depb_help-zfobrv = wa_depb_help-zfobrv - wa_sold-zfobso.
*--Considering the Purchase Amount of DEPB Licence
* NOTE--> used sold itab for depb purchase also---may require some chang
      IF wa_sold-zpurind = 'X'.
        wa_depb_help-zfobrv = wa_sold-zdepbamt.
      ENDIF.
      MODIFY i_depb_help FROM wa_depb_help INDEX sy-tabix.
    ENDIF.
  ENDLOOP.

*--If the Balance Amount Is Less Than 0 then
*--Dont Display the Licences in the F4 Help
  LOOP AT i_depb_help INTO wa_depb_help.
    DELETE i_depb_help WHERE zfobrv LE 0.
    CLEAR wa_depb_help.
  ENDLOOP.

*
*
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
*&      Form  FMS_help
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM fms_help .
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
   WHERE  zalno NE ' '
     AND  zlity EQ 'FMS'.
*--Selecting the Licence Sold Amount or purchased
  SELECT zalno
         zfobso
         zdepbamt
         zamtpaid
         zpurind
    FROM zdepbrvh
    INTO TABLE i_sold
     FOR ALL ENTRIES IN i_depb_help
   WHERE zalno EQ i_depb_help-zalno
     AND zsold EQ 'X'
     OR  zpurind EQ 'X'  .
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
*--Calculating the Balance Value
*--Deducting the Already Imported Amount
      wa_depb_help-zfobrv = wa_depb_help-zfobrv - l_depbval.

      MODIFY i_depb_help FROM wa_depb_help INDEX sy-tabix.
      CLEAR : wa_depb_help,
              wa_temp,
              wa_sold,
              l_depbval.
    ENDIF.
  ENDLOOP.

*--Considering the Sale Amounts of DEPB Licence
  LOOP AT i_sold INTO wa_sold.
    READ TABLE i_depb_help INTO wa_depb_help WITH KEY
                                 zalno = wa_sold-zalno.
    IF sy-subrc IS INITIAL.
*--Calculating the Balance Value
*--Considering the Sale Amount of DEPB Licence
      wa_depb_help-zfobrv = wa_depb_help-zfobrv - wa_sold-zfobso.
*--Considering the Purchase Amount of DEPB Licence
* NOTE--> used sold itab for depb purchase also---may require some chang
      IF wa_sold-zpurind = 'X'.
        wa_depb_help-zfobrv = wa_sold-zdepbamt.
      ENDIF.
      MODIFY i_depb_help FROM wa_depb_help INDEX sy-tabix.
    ENDIF.
  ENDLOOP.

*--If the Balance Amount Is Less Than 0 then
*--Dont Display the Licences in the F4 Help
  LOOP AT i_depb_help INTO wa_depb_help.
    DELETE i_depb_help WHERE zfobrv LE 0.
    CLEAR wa_depb_help.
  ENDLOOP.

*
*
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
FORM epcg_help .
  TYPES : BEGIN OF t_epcgi,
            zapno    TYPE  zepcgi-zapno,
            matnr    TYPE  zepcgi-matnr,
            fkimg    TYPE  zepcgi-fkimg,
            zmeins   TYPE  zepcgi-zmeins,
            zalno    TYPE  zepcgh-zalno,
          END OF t_epcgi,

          BEGIN OF t_epcgh,
            zalno    TYPE  zepcgh-zalno,
            zapno    TYPE  zepcgh-zapno,
            zlsdt    TYPE  zepcgh-zlsdt,
            reddt    TYPE  zepcgh-reddt,
          END OF t_epcgh.

  DATA : i_epcgh  TYPE TABLE OF t_epcgh,
         i_epcgi  TYPE TABLE OF t_epcgi,
         i_epcgi1 TYPE TABLE OF t_epcgi,
         wa_epcgh TYPE t_epcgh,
         wa_epcgi TYPE t_epcgi,
         v_index  TYPE sy-tabix.

  REFRESH i_temp.

  SELECT zapno
         matnr
         fkimg
         zmeins
    FROM zepcgi
    INTO CORRESPONDING FIELDS OF TABLE i_epcgi
   WHERE matnr = zadvimi-matnr.

  IF NOT i_epcgi IS INITIAL.
    SELECT zalno
           zapno
           zlsdt
           aprdt
      FROM zepcgh
      INTO TABLE i_epcgh
       FOR ALL ENTRIES IN i_epcgi
     WHERE zapno = i_epcgi-zapno.

    LOOP AT i_epcgi INTO wa_epcgi.
      MOVE sy-tabix TO v_index.
      READ TABLE i_epcgh INTO wa_epcgh WITH KEY zapno = wa_epcgi-zapno.
      IF sy-subrc IS INITIAL.
        IF wa_epcgh-reddt IS INITIAL.
          MOVE wa_epcgh-zalno TO wa_epcgi-zalno.
          MODIFY i_epcgi FROM wa_epcgi.
        ELSE.
          DELETE i_epcgi INDEX v_index..
        ENDIF.
      ELSE.
        DELETE i_epcgi INDEX v_index.
      ENDIF.
      CLEAR : v_index,
              wa_epcgh,
              wa_epcgi.
    ENDLOOP.

    LOOP AT i_epcgi INTO wa_epcgi.
      COLLECT wa_epcgi INTO i_epcgi1.
      CLEAR wa_epcgi.
    ENDLOOP.
  ENDIF.

*--getting the details of the EPCG licence already utilized
  SELECT *
    FROM zimlic
    INTO TABLE i_temp
     FOR ALL ENTRIES IN i_epcgh
   WHERE zalno EQ i_epcgh-zalno.

*--deducting the utilized quantity from the actual quantity
  LOOP AT i_temp INTO wa_temp.
    READ TABLE i_epcgi1 INTO wa_epcgi WITH KEY
                                 zalno = wa_temp-zalno.
    IF sy-subrc IS INITIAL.
      wa_epcgi-fkimg = wa_epcgi-fkimg - wa_temp-fkimg.

      MODIFY i_epcgi1 FROM wa_epcgi INDEX sy-tabix.
      CLEAR : wa_epcgi,
              wa_temp.
    ENDIF.
  ENDLOOP.

  DELETE i_epcgi1 WHERE fkimg LE 0.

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
      value_tab       = i_epcgi1
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
ENDFORM.                    " EPCG_help
*&---------------------------------------------------------------------*
*&      Form  DFCE_help
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM dfce_help .
  TYPES : BEGIN OF t_dfceh,
            zalno  TYPE zdfceh-zalno,
            zlsdt  TYPE zdfceh-zlsdt,
            ztins  TYPE zdfceh-ztins,
          END OF t_dfceh.
  DATA : it_dfceh TYPE TABLE OF t_dfceh,
         wa_dfceh TYPE t_dfceh.

  REFRESH i_temp.
  SELECT zalno
         zlsdt
         ztins
    FROM zdfceh
    INTO TABLE it_dfceh
   WHERE zalno NE space.

*--getting the details of the DFCE licence already utilized
  SELECT *
    FROM zimlic
    INTO TABLE i_temp
     FOR ALL ENTRIES IN it_dfceh
   WHERE zalno EQ it_dfceh-zalno.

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
      value_tab       = it_dfceh
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " DFCE_help

*&---------------------------------------------------------------------*
*&      Form  DFCE_help
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM epc_help .
  TYPES : BEGIN OF t_epch,
            zalno  TYPE zepch-zalno,
            zlsdt  TYPE zepch-zlsdt,
            tepcr  TYPE zepch-tepcr,
          END OF t_epch.
  DATA : it_epch TYPE TABLE OF t_epch,
         wa_epch TYPE t_epch.

  REFRESH i_temp.

  SELECT zalno
         zlsdt
         tepcr
    FROM zepch
    INTO TABLE it_epch
   WHERE zalno NE space.
*--getting the details of the DFCE licence already utilized
  SELECT *
    FROM zimlic
    INTO TABLE i_temp
     FOR ALL ENTRIES IN it_epch
   WHERE zalno EQ it_epch-zalno.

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
      value_tab       = it_epch
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDFORM.                    " EPC_help

*&---------------------------------------------------------------------*
*&      Form  sfis_help
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM sfis_help .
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
   WHERE  zalno NE ' '
     AND  zlity EQ wa_imtab-zlity.
*--Selecting the Licence Sold Amount or purchased
  SELECT zalno
         zfobso
         zdepbamt
         zamtpaid
         zpurind
    FROM zdepbrvh
    INTO TABLE i_sold
     FOR ALL ENTRIES IN i_depb_help
   WHERE zalno EQ i_depb_help-zalno
     AND zsold EQ 'X'
     OR  zpurind EQ 'X'  .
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
*--Calculating the Balance Value
*--Deducting the Already Imported Amount
      wa_depb_help-zfobrv = wa_depb_help-zfobrv - l_depbval.

      MODIFY i_depb_help FROM wa_depb_help INDEX sy-tabix.
      CLEAR : wa_depb_help,
              wa_temp,
              wa_sold,
              l_depbval.
    ENDIF.
  ENDLOOP.

*--Considering the Sale Amounts of DEPB Licence
  LOOP AT i_sold INTO wa_sold.
    READ TABLE i_depb_help INTO wa_depb_help WITH KEY
                                 zalno = wa_sold-zalno.
    IF sy-subrc IS INITIAL.
*--Calculating the Balance Value
*--Considering the Sale Amount of DEPB Licence
      wa_depb_help-zfobrv = wa_depb_help-zfobrv - wa_sold-zfobso.
*--Considering the Purchase Amount of DEPB Licence
* NOTE--> used sold itab for depb purchase also---may require some chang
      IF wa_sold-zpurind = 'X'.
        wa_depb_help-zfobrv = wa_sold-zdepbamt.
      ENDIF.
      MODIFY i_depb_help FROM wa_depb_help INDEX sy-tabix.
    ENDIF.
  ENDLOOP.

*--If the Balance Amount Is Less Than 0 then
*--Dont Display the Licences in the F4 Help
  LOOP AT i_depb_help INTO wa_depb_help.
    DELETE i_depb_help WHERE zfobrv LE 0.
    CLEAR wa_depb_help.
  ENDLOOP.

*
*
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


*{   INSERT         &$&$&$&$                                          1
*&---------------------------------------------------------------------*
*&      Module  ZLICTY_F4  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE zlicty_f4 INPUT.
  TYPES: BEGIN OF ty_zlicty,
           zlicty TYPE zlicmast-zlicty,
         END OF ty_zlicty.
  DATA: i_zlicty TYPE TABLE OF ty_zlicty.
  v_repid = sy-repid.
  v_dynum = sy-dynnr.
  SELECT zlicty
    FROM zlicmast
    INTO TABLE i_zlicty.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZLITY'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZIMTAB-ZLITY'
      value_org       = 'S'
    TABLES
      value_tab       = i_zlicty
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
* Implement suitable error handling here
  ENDIF.
ENDMODULE.                 " ZLICTY_F4  INPUT

*}   INSERT
