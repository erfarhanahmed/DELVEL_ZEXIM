*&---------------------------------------------------------------------*
*& Report  Z_ADVL_SUMMARY                                              *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  z_advl_summary .

TABLES : zadvmrh,
         zadvmri,
         zimlic,
         zadvimh,
         zadvimi,
         ekko,
         lfa1,
         zadvmuth,
         zadvmuti,
         zadlr.
*--------------------------------------------------------------------*
*--        TYPE DECLARATIONS                                       --*
*--------------------------------------------------------------------*
*--To Obtain the Advance Licence Header Details(Export)
TYPES : BEGIN OF t_zadvmrh,
          bukrs    TYPE  zadvmrh-bukrs,
          zalno    TYPE  zadvmrh-zalno,
          zlsdt    TYPE  zadvmrh-zlsdt,
          zexdat   TYPE  zadvmrh-zexdat,
          maktx    TYPE  zadvmrh-maktx,
          fkimg    TYPE  zadvmrh-fkimg,
          zfobusd  TYPE  zadvmrh-zfobusd,
          zmeins   TYPE  zadvmrh-zmeins,
          matnr    TYPE  zadvmrh-matnr,
        END OF t_zadvmrh,
*--To Obtain the Advance Licence Item Details(Import)
        BEGIN OF t_zadvmri,
          bukrs    TYPE  zadvmri-bukrs,
          zalno    TYPE  zadvmri-zalno,
          matgrp   TYPE  zadvmri-matgrp,
          maktx    TYPE  zadvmri-maktx,
          fkimg    TYPE  zadvmri-fkimg,
          zcifusd  TYPE  zadvmri-zcifusd,
          zmeins   TYPE  zadvmri-zmeins,
        END OF t_zadvmri,
*--To Obtain the Import Quantities
        BEGIN OF t_zimlic,
          zlitno   TYPE  zimlic-zlitno,
          posnr    TYPE  zimlic-posnr,
          vbeln    TYPE  zimlic-vbeln,
          zinboe   TYPE  zimlic-zinboe,
          zalno    TYPE  zimlic-zalno,
          fkimg    TYPE  zimlic-fkimg,
          zmeins   TYPE  zimlic-zmeins,
          matgrp   TYPE  zimlic-matgrp,
        END OF t_zimlic,
*--To Obtain the BOE Number and BOE Date
        BEGIN OF t_zadvimh,
          zinboe   TYPE  zadvimh-zinboe,
          ebeln    TYPE  zadvimh-ebeln,
          vbeln    TYPE  zadvimh-vbeln,
          zexboe   TYPE  zadvimh-zexboe,
          zboedt   TYPE  zadvimh-zboedt,
        END OF t_zadvimh,
*--Advance Licence Fulfillment Item
        BEGIN OF t_zadvimi,
          vbeln      TYPE  zadvimi-vbeln,
          zinboe     TYPE  zadvimi-zinboe,
          posnr      TYPE  zadvimi-posnr,
          netwr      TYPE  zadvimi-netwr,
          zrqty      TYPE  zadvimi-zrqty,
        END OF t_zadvimi,
*--To Obtain The Supplier Details(Supplier Code)
        BEGIN OF t_ekko,
          ebeln    TYPE  ekko-ebeln,
          lifnr    TYPE  ekko-lifnr,
        END OF t_ekko,
*--To Obtain The Supplier Details(Supplier Name)
        BEGIN OF t_lfa1,
          lifnr    TYPE  lfa1-lifnr,
          name1    TYPE  lfa1-name1,
        END OF t_lfa1,
*--To Obtain the Exported Material Header Details
        BEGIN OF t_zadvmuth,
          bukrs    TYPE  zadvmuth-bukrs,
          vbeln    TYPE  zadvmuth-vbeln,
          fkdat    TYPE  zadvmuth-fkdat,
          posnr    TYPE  zadvmuth-posnr,
          matnr    TYPE  zadvmuth-matnr,
          maktx    TYPE  zadvmuth-maktx,
          meins    TYPE  zadvmuth-meins,
          zsname   TYPE  zadvmuth-zsname,
          zbfob    TYPE  zadvmuth-zbfob,
          fkimg    TYPE  zadvmuth-fkimg,
        END OF t_zadvmuth,
*--To Obtain the Exported Material Item Details
        BEGIN OF t_zadvmuti,
          vbeln    TYPE  zadvmuti-vbeln,
          posnr    TYPE  zadvmuti-posnr,
          zalno    TYPE  zadvmuti-zalno,
          fkimg    TYPE  zadvmuti-fkimg,
*          netwr    TYPE  zadvmuti-netwr,
        END OF t_zadvmuti,
*--Local Internal table To calculate the Totals of
*--Already Imported Material Details
        BEGIN OF t_total,
          zalno  TYPE  zimlic-zalno,
          matgrp TYPE  zimlic-matgrp,
          fkimg  TYPE  zimlic-fkimg,
          netwr  TYPE  zimlic-zcdamt,
        END OF t_total,

*--To Display the Licence Number Help
        BEGIN OF t_help,
          zalno    TYPE  zadvmrh-zalno,
          zapno    TYPE  zadvmrh-zapno,
          zflno    TYPE  zadvmrh-zflno,
          maktx    TYPE  zadvmrh-maktx,
          fkimg    TYPE  zadvmrh-fkimg,
        END OF t_help.

*--------------------------------------------------------------------*
*--        INTERNAL TABLE DECLARATIONS                             --*
*--------------------------------------------------------------------*
*--To Obtain the Advance Licence Header Details(Export)
DATA : i_zadvmrh    TYPE STANDARD TABLE OF t_zadvmrh,
*--To Obtain the Advance Licence Item Details(Import)
       i_zadvmri    TYPE STANDARD TABLE OF t_zadvmri,
*--To Obtain the Import Quantity and Amount Details
       i_zimlic     TYPE STANDARD TABLE OF t_zimlic,
*--To Obtain the BOE number and BOE date Details
       i_zadvimh    TYPE STANDARD TABLE OF t_zadvimh,
*--To Obtain the Amount Details
       i_zadvimi    TYPE STANDARD TABLE OF t_zadvimi,
*--To Obtain the Supplier Code
       i_ekko       TYPE STANDARD TABLE OF t_ekko,
*--To Obtain the Supplier Name
       i_lfa1       TYPE STANDARD TABLE OF t_lfa1,
*--To Obtain the Exported Material Header Details
       i_zadvmuth   TYPE STANDARD TABLE OF t_zadvmuth,
*--To Obtain the Exported Material Item Details
       i_zadvmuti   TYPE STANDARD TABLE OF t_zadvmuti,
*--To Obtain the Exported Material Item Details
       i_total      TYPE STANDARD TABLE OF t_total,
*--To Obtain the Exported Material Item Details
       i_gtotal     TYPE STANDARD TABLE OF t_total,
*--To Display the Licence Number Help
       i_help       TYPE  TABLE OF t_help,
*--Final Export Internal Table Passed to Smartform
       i_expfinal   TYPE  STANDARD TABLE OF zadvlexport,
*--Final Import Internal Table Passed to Smartform
       i_impfinal   TYPE  STANDARD TABLE OF zadvlimport,
*--Import header Internal Table
*--(Carrying Imports header Data Alone to Smartform)
       i_imphead    TYPE  STANDARD TABLE OF zadvlimportheader.
*--------------------------------------------------------------------*
*--        WORKAREA DECLARATIONS                                   --*
*--------------------------------------------------------------------*
DATA : wa_zadvmrh    TYPE  t_zadvmrh,
       wa_zadvmri    TYPE  t_zadvmri,
       wa_zimlic     TYPE  t_zimlic,
       wa_zadvimh    TYPE  t_zadvimh,
       wa_zadvimi    TYPE  t_zadvimi,
       wa_ekko       TYPE  t_ekko,
       wa_lfa1       TYPE  t_lfa1,
       wa_zadvmuth   TYPE  t_zadvmuth,
       wa_zadvmuti   TYPE  t_zadvmuti,
       wa_total      TYPE  t_total,
       wa_gtotal     TYPE  t_total,
       wa_expfinal   TYPE  zadvlexport,
       wa_impfinal   TYPE  zadvlimport,
       wa_imphead    TYPE  zadvlimportheader.

*--------------------------------------------------------------------*
*--        VARIABLE DECLARATIONS                                   --*
*--------------------------------------------------------------------*
DATA : w_repid     LIKE   sy-repid,
       w_dynnr     LIKE   sy-dynnr,
*--For Licence Number Input Check
       v_zalno     TYPE   zadvmrh-zalno,
*--For Company Code Input Check
       v_bukrs     TYPE   zadvmrh-bukrs,
*--To Obtain the Revalidation Expiry Date
       v_revdat    TYPE   zadlr-zexpdat,
*--To Find the Exported Amount (Value)
       v_expamt    TYPE   zadvmuti-netwr,
*--To Find the Imports balance Quantity
       v_bfkimg    TYPE   zimlic-fkimg,
*--To Find the Imports Balance Amount
       v_bcifusd   TYPE   zimlic-zcdamt,
*--To Contain the Function Module Name Generated by Smartform
       v_fm_name   TYPE   rs38l_fnam,
*--For Passing the Smartform name to get the Function Module Name
*--Generated by Smartform
       p_repid     TYPE   tdsfname VALUE 'ZADVL_SUMMARY'.

*----------------------------------------------------------------------*
*--        SELECTION SCREEN                                          --*
*----------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-001.
PARAMETERS: p_bukrs LIKE zadvmrh-bukrs OBLIGATORY.
PARAMETERS: p_zalno LIKE zadvmrh-zalno OBLIGATORY.
SELECTION-SCREEN END OF BLOCK blk.

*----------------------------------------------------------------------*
*--        INITIALIZATION EVENT                                      --*
*----------------------------------------------------------------------*
INITIALIZATION.
*--Moving the Program Name And Screen Number to Corresponding Variable
  MOVE sy-repid TO w_repid.
  MOVE sy-dynnr TO w_dynnr.

*----------------------------------------------------------------------*
*--        AT SELECTION-SCREEN EVENTS                                --*
*----------------------------------------------------------------------*
AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_zalno.

  IF sy-subrc IS INITIAL.
    SELECT zalno
           zapno
           zflno
           maktx
           fkimg
      FROM zadvmrh
      INTO CORRESPONDING FIELDS OF TABLE i_help
      where zlity = 'ADVL'.
  ENDIF.

*  Function Module
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield     = 'ZALNO'
      dynpprog     = w_repid
      dynpnr       = w_dynnr
      dynprofield  = 'P_ZALNO'
      window_title = 'Select Specification'
      value_org    = 'S'
    TABLES
      value_tab    = i_help.
  IF sy-subrc <> 0.
  ENDIF.

AT SELECTION-SCREEN ON p_bukrs.
  CLEAR v_bukrs.
  SELECT SINGLE bukrs
           FROM zadvmrh
           INTO v_bukrs
          WHERE bukrs = p_bukrs
          and zlity = 'ADVL'.
  IF v_bukrs IS INITIAL.
    MESSAGE 'Enter a valid Company Code' TYPE 'E'.
  ENDIF.

AT SELECTION-SCREEN ON p_zalno.
  CLEAR v_zalno.
  SELECT SINGLE zalno
           FROM zadvmrh
           INTO v_zalno
          WHERE zalno = p_zalno
          and zlity = 'ADVL'.
  IF v_zalno IS INITIAL.
    MESSAGE 'Enter a valid Licence Number' TYPE 'E'.
  ENDIF.


START-OF-SELECTION.
  PERFORM get_data.

END-OF-SELECTION.
  PERFORM form_display.

*&---------------------------------------------------------------------*
*&      Form  get_data
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_data .
*--Obtaining the Licence Export Details from ZADVMRH
  SELECT bukrs
         zalno
         zlsdt
         zexdat
         maktx
         fkimg
         zfobusd
         zmeins
         matnr
    FROM zadvmrh
    INTO CORRESPONDING FIELDS OF TABLE i_zadvmrh
   WHERE bukrs EQ p_bukrs
     and zlity eq 'ADVL'
     AND zalno EQ p_zalno.
  IF NOT i_zadvmrh IS INITIAL.
*--Obtainin the Revalidation Expiry Date from ZADLR
    SELECT zexpdat
      FROM zadlr
      INTO v_revdat
     WHERE zalno = p_zalno.
    ENDSELECT.
*-------------------------------------------------------------------*
*--            EXPORT MATERIAL DETAILS                            --*
*-------------------------------------------------------------------*
*--Obtaining the Exported Material(Item) Details from ZADVMUTI
    SELECT vbeln
           posnr
           zalno
           fkimg
*           netwr
      FROM zadvmuti
      INTO CORRESPONDING FIELDS OF TABLE i_zadvmuti
       FOR ALL ENTRIES IN i_zadvmrh
     WHERE zalno EQ i_zadvmrh-zalno.


    IF NOT i_zadvmuti IS INITIAL.
*--Obtaining the Exported Material(Header) Details from ZADVMUTH
      SELECT bukrs
             vbeln
             fkdat
             posnr
             matnr
             maktx
             meins
             zsname
             zbfob
             fkimg
        FROM zadvmuth
        INTO CORRESPONDING FIELDS OF TABLE i_zadvmuth
         FOR ALL ENTRIES IN i_zadvmuti
       WHERE vbeln EQ i_zadvmuti-vbeln.
*         AND posnr EQ i_zadvmuti-posnr.
    ENDIF.

*-------------------------------------------------------------------*
*--            IMPORT MATERIAL DETAILS                            --*
*-------------------------------------------------------------------*
*--Obtaining the Licence Import Quantity
*--and Amount Details From ZADVMRI
    SELECT bukrs
           zalno
           matgrp
           maktx
           fkimg
           zcifusd
           zmeins
      FROM zadvmri
      INTO CORRESPONDING FIELDS OF TABLE i_zadvmri
       FOR ALL ENTRIES IN i_zadvmrh
     WHERE bukrs EQ i_zadvmrh-bukrs
       AND zalno EQ i_zadvmrh-zalno.
    IF NOT i_zadvmri IS INITIAL.
*--Obtaining the Already Imported Quantity
*--and Amount Details From ZIMLIC
      SELECT zlitno
             posnr
             vbeln
             zinboe
             zalno
             fkimg
             zmeins
             matgrp
        FROM zimlic
        INTO CORRESPONDING FIELDS OF TABLE i_zimlic
         FOR ALL ENTRIES IN i_zadvmri
       WHERE zalno  EQ i_zadvmri-zalno
         AND matgrp EQ i_zadvmri-matgrp
         AND zlity  EQ 'ADVL'.

      IF NOT i_zimlic IS INITIAL.
*--Obtaining the BOE Number, BOE Date from ZADVIMH
        SELECT zinboe
               ebeln
               vbeln
               zexboe
               zboedt
          FROM zadvimh
          INTO CORRESPONDING FIELDS OF TABLE i_zadvimh
           FOR ALL ENTRIES IN i_zimlic
         WHERE zinboe EQ i_zimlic-zinboe
           AND vbeln  EQ i_zimlic-vbeln.
        IF NOT i_zadvimh IS INITIAL.
          SELECT vbeln
                 zinboe
                 posnr
                 netwr
                 zrqty
            FROM zadvimi
            INTO CORRESPONDING FIELDS OF TABLE i_zadvimi
             FOR ALL ENTRIES IN i_zadvimh
           WHERE vbeln  EQ i_zadvimh-vbeln
             AND zinboe EQ i_zadvimh-zinboe.

*--Obtaining the Supplier Code from EKKO
          SELECT ebeln
                 lifnr
            FROM ekko
            INTO CORRESPONDING FIELDS OF TABLE i_ekko
             FOR ALL ENTRIES IN i_zadvimh
           WHERE ebeln EQ i_zadvimh-ebeln.
          IF NOT i_ekko IS INITIAL.
*--Obtaining the Supplier Name from LFA1
            SELECT lifnr
                   name1
              FROM lfa1
              INTO CORRESPONDING FIELDS OF TABLE i_lfa1
               FOR ALL ENTRIES IN i_ekko
             WHERE lifnr EQ i_ekko-lifnr.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.
*--Appending ZADVMUTH & ZADVMUTI data to Final Exports Internal table
*--These are the Details of Exports Already Done
  LOOP AT i_zadvmuti INTO wa_zadvmuti.
    READ TABLE i_zadvmuth INTO wa_zadvmuth WITH KEY
                                      vbeln = wa_zadvmuti-vbeln.
*                                      posnr = wa_zadvmuti-posnr.
    IF sy-subrc IS INITIAL.
      MOVE wa_zadvmuti-vbeln  TO wa_expfinal-vbeln.
      MOVE wa_zadvmuti-posnr  TO wa_expfinal-posnr.
      MOVE wa_zadvmuti-zalno  TO wa_expfinal-zalno.
      MOVE wa_zadvmuti-fkimg  TO wa_expfinal-efkimg.
      v_expamt = wa_zadvmuth-zbfob *
          ( wa_zadvmuti-fkimg / wa_zadvmuth-fkimg ).
*      MOVE wa_zadvmuti-netwr  TO wa_expfinal-netwr.
      MOVE v_expamt           TO wa_expfinal-netwr.
      MOVE wa_zadvmuth-bukrs  TO wa_expfinal-bukrs.
      MOVE wa_zadvmuth-fkdat  TO wa_expfinal-fkdat.
      MOVE wa_zadvmuth-matnr  TO wa_expfinal-matnr.
      MOVE wa_zadvmuth-maktx  TO wa_expfinal-maktx.
      MOVE wa_zadvmuth-meins  TO wa_expfinal-meins.
      MOVE wa_zadvmuth-zsname TO wa_expfinal-zsname.
      APPEND wa_expfinal TO i_expfinal.
      CLEAR : wa_expfinal,
              wa_zadvmuti,
              wa_zadvmuth.
    ENDIF.
  ENDLOOP.
*--Modifying the Final Exports Internal Table
*--To add the Data of ZADVMRH (Licence Export header)
  IF NOT i_expfinal IS INITIAL.
    LOOP AT i_expfinal INTO wa_expfinal.
      READ TABLE i_zadvmrh INTO wa_zadvmrh WITH KEY
                                  zalno = wa_expfinal-zalno.
      IF sy-subrc IS INITIAL.
        MOVE wa_zadvmrh-zlsdt   TO wa_expfinal-zlsdt.
        MOVE wa_zadvmrh-zexdat  TO wa_expfinal-zexdat.
        MOVE v_revdat           TO wa_expfinal-zexpdat.
        MOVE wa_zadvmrh-fkimg   TO wa_expfinal-lfkimg.
        MOVE wa_zadvmrh-zfobusd TO wa_expfinal-zfobusd.
        MODIFY i_expfinal FROM wa_expfinal.
        CLEAR : wa_expfinal,
                wa_zadvmrh.
      ENDIF.
    ENDLOOP.
  ELSE.
    LOOP AT i_zadvmrh INTO wa_zadvmrh.
      MOVE wa_zadvmrh-bukrs   TO wa_expfinal-bukrs.
      MOVE wa_zadvmrh-zalno   TO wa_expfinal-zalno.
      MOVE wa_zadvmrh-zlsdt   TO wa_expfinal-zlsdt.
      MOVE wa_zadvmrh-zexdat  TO wa_expfinal-zexdat.
      MOVE v_revdat           TO wa_expfinal-zexpdat.
      MOVE wa_zadvmrh-maktx   TO wa_expfinal-maktx.
      MOVE wa_zadvmrh-fkimg   TO wa_expfinal-lfkimg.
      MOVE wa_zadvmrh-matnr   TO wa_expfinal-matnr.
      MOVE wa_zadvmrh-zfobusd TO wa_expfinal-zfobusd.
      MOVE wa_zadvmrh-zmeins  TO wa_expfinal-meins.
      APPEND wa_expfinal TO i_expfinal.
      CLEAR : wa_expfinal,
              wa_zadvmrh.
    ENDLOOP.
  ENDIF.

*--Imports Part
  LOOP AT i_zimlic INTO wa_zimlic.
    MOVE wa_zimlic-zalno  TO wa_impfinal-zalno.
    MOVE wa_zimlic-vbeln  TO wa_impfinal-vbeln.
    MOVE wa_zimlic-fkimg  TO wa_impfinal-ifkimg.
    MOVE wa_zimlic-zmeins TO wa_impfinal-zmeins.
    MOVE wa_zimlic-matgrp TO wa_impfinal-matgrp.
*    MOVE wa_zimlic-ztotal TO wa_impfinal-netwr.
    READ TABLE i_zadvmri INTO wa_zadvmri WITH KEY
                                  zalno = wa_zimlic-zalno
                                  matgrp = wa_zimlic-matgrp.
    IF sy-subrc IS INITIAL.
      MOVE wa_zadvmri-maktx TO wa_impfinal-maktx.
    ENDIF.
    READ TABLE i_zadvimh INTO wa_zadvimh WITH KEY
                                   zinboe = wa_zimlic-zinboe
                                   vbeln  = wa_zimlic-vbeln.

    IF sy-subrc IS INITIAL.
      READ TABLE i_zadvimi INTO wa_zadvimi WITH KEY
                                   zinboe = wa_zadvimh-zinboe
                                   vbeln  = wa_zadvimh-vbeln.
      IF sy-subrc IS INITIAL.
        wa_impfinal-netwr = wa_zadvimi-netwr *
            ( wa_zimlic-fkimg / wa_zadvimi-zrqty ).
      ENDIF.
      MOVE wa_zadvimh-zexboe TO wa_impfinal-zexboe.
      MOVE wa_zadvimh-zboedt TO wa_impfinal-zboedt.
      READ TABLE i_ekko INTO wa_ekko WITH KEY
                                    ebeln = wa_zadvimh-ebeln.
      IF sy-subrc IS INITIAL.
        READ TABLE i_lfa1 INTO wa_lfa1 WITH KEY
                                    lifnr = wa_ekko-lifnr.
        IF sy-subrc IS INITIAL.
          MOVE wa_lfa1-name1 TO wa_impfinal-name1.
        ENDIF.
      ENDIF.
    ENDIF.
    APPEND wa_impfinal TO i_impfinal.
    CLEAR : wa_impfinal,
            wa_zadvimh,
            wa_zadvimi,
            wa_zadvmri,
            wa_zimlic,
            wa_ekko,
            wa_lfa1.
  ENDLOOP.
*--To Calculate The Total Imports (Quantity & Amount)
  LOOP AT i_impfinal INTO wa_impfinal.
    MOVE wa_impfinal-zalno   TO wa_total-zalno.
    MOVE wa_impfinal-matgrp  TO wa_total-matgrp.
    MOVE wa_impfinal-ifkimg  TO wa_total-fkimg.
    MOVE wa_impfinal-netwr   TO wa_total-netwr.
    APPEND wa_total TO i_total.
    CLEAR : wa_total,
            wa_impfinal.
  ENDLOOP.

  LOOP AT i_total INTO wa_total.
    COLLECT wa_total INTO i_gtotal.
    CLEAR wa_total.
  ENDLOOP.

  LOOP AT i_zadvmri INTO wa_zadvmri.
    MOVE wa_zadvmri-bukrs   TO wa_imphead-bukrs.
    MOVE wa_zadvmri-zalno   TO wa_imphead-zalno.
    MOVE wa_zadvmri-matgrp  TO wa_imphead-matgrp.
    MOVE wa_zadvmri-maktx   TO wa_imphead-maktx.
    MOVE wa_zadvmri-fkimg   TO wa_imphead-lfkimg.
    MOVE wa_zadvmri-zcifusd TO wa_imphead-zcifusd.
    MOVE wa_zadvmri-zmeins  TO wa_imphead-zmeins.
    READ TABLE i_gtotal INTO wa_gtotal WITH KEY
                                  zalno  = wa_zadvmri-zalno
                                  matgrp = wa_zadvmri-matgrp.
    IF sy-subrc IS INITIAL.
      MOVE wa_gtotal-fkimg TO wa_imphead-ifkimg.
      MOVE wa_gtotal-netwr TO wa_imphead-izcifusd.
    ENDIF.
*--Calculating the Balance Quantity and Amounts
    v_bfkimg  = wa_zadvmri-fkimg   - wa_gtotal-fkimg.
    v_bcifusd = wa_zadvmri-zcifusd - wa_gtotal-netwr.
*--Passing the Values to Inports Header Internal Table
*--This will be taken to Smartform to Display Inports Header
    MOVE v_bfkimg  TO wa_imphead-bfkimg.
    MOVE v_bcifusd TO wa_imphead-bzcifusd.

    APPEND wa_imphead TO i_imphead.
    CLEAR : wa_imphead,
            wa_zadvmri.
  ENDLOOP.

****--Modifying the Final Imports Internal Table
****--To add the Data of ZADVMRI (Licence Import Header)
***  IF NOT i_impfinal IS INITIAL.
***    LOOP AT i_zadvmri INTO wa_zadvmri.
***      LOOP AT i_impfinal INTO wa_impfinal WHERE
***                                  zalno = wa_zadvmri-zalno
***                             and matgrp = wa_zadvmri-matgrp.
****--If Import Details Exist then Modifying the
****--Final Import Internal Table
***        MOVE wa_zadvmri-zalno   TO wa_impfinal-zalno.
***        MOVE wa_zadvmri-bukrs   TO wa_impfinal-bukrs.
***        MOVE wa_zadvmri-maktx   TO wa_impfinal-maktx.
***        MOVE wa_zadvmri-fkimg   TO wa_impfinal-lfkimg.
***        MOVE wa_zadvmri-zcifusd TO wa_impfinal-zcifusd.
***        MODIFY i_impfinal FROM wa_impfinal.
***        CLEAR : wa_impfinal.
***      ENDLOOP.
***      CLEAR wa_zadvmri.
***    ENDLOOP.
***  ELSE.
****--If Import Details Dose not Exist then Appending the
****--Final Import Internal Table
***    LOOP AT i_zadvmri INTO wa_zadvmri.
***      MOVE wa_zadvmri-bukrs   TO wa_impfinal-bukrs.
***      MOVE wa_zadvmri-zalno   TO wa_impfinal-zalno.
***      MOVE wa_zadvmri-matgrp  TO wa_impfinal-matgrp.
***      MOVE wa_zadvmri-maktx   TO wa_impfinal-maktx.
***      MOVE wa_zadvmri-fkimg   TO wa_impfinal-lfkimg.
***      MOVE wa_zadvmri-zcifusd TO wa_impfinal-zcifusd.
***      MOVE wa_zadvmri-zmeins  TO wa_impfinal-zmeins.
***      APPEND wa_impfinal TO i_impfinal.
***      CLEAR : wa_impfinal,
***              wa_zadvmri.
***    ENDLOOP.
***  ENDIF.
ENDFORM.                    " get_data

*&---------------------------------------------------------------------*
*&      Form  form_display
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM form_display .
*--TO GET THE FUNCTION MODULE NAME GENERATED BY SMARTFORM
  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
    EXPORTING
      formname                 = p_repid
*   VARIANT                  = ' '
*   DIRECT_CALL              = ' '
    IMPORTING
      fm_name                  = v_fm_name
* EXCEPTIONS
*   NO_FORM                  = 1
*   NO_FUNCTION_MODULE       = 2
*   OTHERS                   = 3
            .
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

*--Calling the Smartform Function Module

  CALL FUNCTION v_fm_name
* EXPORTING
*   ARCHIVE_INDEX              =
*   ARCHIVE_INDEX_TAB          =
*   ARCHIVE_PARAMETERS         =
*   CONTROL_PARAMETERS         =
*   MAIL_APPL_OBJ              =
*   MAIL_RECIPIENT             =
*   MAIL_SENDER                =
*   OUTPUT_OPTIONS             =
*   USER_SETTINGS              = 'X'
* IMPORTING
*   DOCUMENT_OUTPUT_INFO       =
*   JOB_OUTPUT_INFO            =
*   JOB_OUTPUT_OPTIONS         =
    TABLES
      i_expfinal                 = i_expfinal
      i_imphead                  = i_imphead
      i_impfinal                 = i_impfinal
* EXCEPTIONS
*   FORMATTING_ERROR           = 1
*   INTERNAL_ERROR             = 2
*   SEND_ERROR                 = 3
*   USER_CANCELED              = 4
*   OTHERS                     = 5
            .
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.


ENDFORM.                    " form_display
