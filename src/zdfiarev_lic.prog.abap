*&---------------------------------------------------------------------*
*& Report  ZREV_LIC                                                    *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*

REPORT  ZDFIAREV_LIC.

************************************************************************
* Program                : ZREV_LIC                                    *
* Creation Date          : 06-AUG-2004                                 *
* Program Title          : Application Form for LICENCE REVALIDATION   *
* Program Author         : Rajeswara Rao                               *
* Program Type           : Form                                        *
************************************************************************
* Technical Specification:                                             *
* Unit Test Case         :                                             *
* Source Code Review     :                                             *
* Transport No.          :                                             *
************************************************************************
* Program Description    : Application Form for LICENCE REVALIDATION   *
*                                                                      *
*                                                                      *
************************************************************************
* Inputs                                                               *
*    Tables              :                                             *
*    Parameters          : Company Code,                               *
*                          Application Number                          *
*                                                                      *
*    External files      : N/A                                         *
* Outputs                                                              *
*    Reports             : N/A                                         *
*    Tables:             : N/A                                         *
*    Databases           : N/A                                         *
*    Screens             : N/A                                         *
*    Parameters          : N/A                                         *
*    External files      : N/A                                         *
*    Other objects       : N/A                                         *
* Return code set by ABAP: N/A                                         *
************************************************************************
* Modification ID        : N/A                                         *
* Date                   : DD-MMM-YYYY                                 *
* Author                 : N/A                                         *
* Description            : N/A                                         *
* Transport No.          : N/A                                         *
************************************************************************
* Include Name           : N/A                                         *
* Description            : N/A                                         *
* Where called from      : N/A                                         *
************************************************************************


*----------------------------------------------------------------------*
* Table Declaration                                                    *
*----------------------------------------------------------------------*
TABLES : zprofile,      " Company Profile
         zadvmrh,
         zadlr.

*----------------------------------------------------------------------*
* TYPES Declaration                                                    *
*----------------------------------------------------------------------*
*--Types for Company Profile and Contact Person Information
TYPES : BEGIN OF t_zprofile,
           bukrs    TYPE  zprofile-bukrs,  " Company Code
           butxt    TYPE  zprofile-butxt,  " Company Name
           ort01    TYPE  zprofile-ort01,  " City
           city1    TYPE  zprofile-city1,  " City
           po_box   TYPE  zprofile-po_box, " Post Box
           land1    TYPE  zprofile-land1,  " Country Code
           zcode    TYPE  zprofile-zcode,  " IMP, EXP Code No.
           zsign    TYPE  zprofile-zsign,  " Authorized Signatory
           zdesg    TYPE  zprofile-zdesg,  " Designation
           zort01   TYPE  zprofile-zort01, " City
           zland1   TYPE  zprofile-zland1, " Country
           zcity1   TYPE  zprofile-zcity1, " City
           zpo_box  TYPE  zprofile-zpo_box," Post Box
           zemail   TYPE  zprofile-zemail, " Email Address
           ztel     TYPE  zprofile-ztel,   " Tel Number
        END OF t_zprofile,
*--Types for Application Number
        BEGIN OF t_zAlno,
           zAlno    TYPE      zadvmrh-zAlno,
        END OF t_zAlno,
*--Types for Advance Licence Receive Header
        BEGIN OF t_zadvmrh,
           bukrs    TYPE  zadvmrh-bukrs,
           zalno    TYPE  zadvmrh-zalno,
           zapno    TYPE  zadvmrh-zapno,
           zlsdt    TYPE  zadvmrh-zlsdt,
           zcifinr  TYPE  zadvmrh-zcifinr,
           zflno    TYPE  zadvmrh-zflno,
           zfldt    TYPE  zadvmrh-zfldt,
           zexdat   TYPE  zadvmrh-zexdat,
           maktx    TYPE  zadvmrh-maktx,
           fkimg    TYPE  zadvmrh-fkimg,
           zfobusd  TYPE  zadvmrh-zfobusd,
        END OF t_zadvmrh,
*--Types for F4 Help
        BEGIN OF t_help,
           zalno    TYPE  zadvmrh-zalno,
           zexdat   TYPE  zadvmrh-zexdat,
           maktx    TYPE  zadvmrh-maktx,
           fkimg    TYPE  zadvmrh-fkimg,
        END OF t_help,
*--Types for Advance Licence Receive Item
        BEGIN OF t_zadvmri,
           bukrs    TYPE  zadvmri-bukrs,
           zalno    TYPE  zadvmri-zalno,
           maktx    TYPE  zadvmri-maktx,
           matgrp   TYPE  zadvmri-matgrp,
           zrate    TYPE  zadvmri-zrate,
           zcifusd  TYPE  zadvmri-zcifinr,
           fkimg    TYPE  zadvmri-fkimg,
        END OF t_zadvmri,
*--Types for Advance Licence Revalidation Information
        BEGIN OF t_zadlr,
           zalno    TYPE  zadlr-zalno,
           zexpdat  TYPE  zadlr-zexpdat,
           zddno    TYPE  zadlr-zddno,
           zddat    TYPE  zadlr-zddat,
           zfee     TYPE  zadlr-zfee,
           zissue   TYPE  zadlr-zissue,
           zreason  TYPE  zadlr-zreason,
           znomo    TYPE  zadlr-znomo,
        END OF t_zadlr,
*--Types for Licence Utilization
*--(Imports)
        BEGIN OF t_zimlic,
           zalno    TYPE  zimlic-zalno,
           matgrp   TYPE  zimlic-matgrp,
           fkimg    TYPE  zimlic-fkimg,
        END OF t_zimlic,
*--Types for Advance Licence Utilization Item Details
*--(Exports)
        BEGIN OF t_zadvmuti,
           vbeln    TYPE  zadvmuti-vbeln,
           posnr    TYPE  zadvmuti-posnr,
           zalno    TYPE  zadvmuti-zalno,
           fkimg    TYPE  zadvmuti-fkimg,
           netwr    TYPE  zadvmuti-netwr,
        END OF t_zadvmuti,
*--Types for Advance Licence Utilization Header Details
*--(Exports)
        BEGIN OF t_zadvmuth,
           vbeln    TYPE  zadvmuth-vbeln,
           fkdat    TYPE  zadvmuth-fkdat,
           fkimg    TYPE  zadvmuth-fkimg,
           zbfob    TYPE  zadvmuth-zbfob,
           meins    TYPE  zadvmuth-meins,
        END OF t_zadvmuth,
*--Types for data Processing
        BEGIN OF t_local,
           meins    TYPE  zadvmuth-meins,
           fkdat    TYPE  zadvmuth-fkdat,
           zalno    TYPE  zadvmuti-zalno,
           fkimg    TYPE  zadvmuti-fkimg,
           netwr    TYPE  zadvmuti-netwr,
        END OF t_local,
*--Types for data Processing
        BEGIN OF t_iexp,
           zalno    TYPE  zadvmuti-zalno,
           fkimg    TYPE  zadvmuti-fkimg,
           netwr    TYPE  zadvmuti-netwr,
        END OF t_iexp,
*--Types for data Processing
        BEGIN OF t_zimlic1,
           zalno    TYPE  zimlic-zalno,
           zapno    TYPE  zadvmrh-zapno,
           matgrp   TYPE  zimlic-matgrp,
           fkimg    TYPE  zimlic-fkimg,
        END OF t_zimlic1.


*----------------------------------------------------------------------*
* INTERNAL TABLES Declaration                                          *
*----------------------------------------------------------------------*
DATA : i_zprofile   TYPE  STANDARD TABLE OF t_zprofile,
       i_zAlno      TYPE TABLE OF t_zAlno,
       i_zadvmrh    TYPE  STANDARD TABLE OF t_zadvmrh,
       i_zadvmri    TYPE  STANDARD TABLE OF t_zadvmri,
       i_zadlr      TYPE  STANDARD TABLE OF t_zadlr,
       i_zimlic     TYPE  STANDARD TABLE OF t_zimlic,
       i_zimlic1    TYPE  STANDARD TABLE OF t_zimlic,
       i_zimlic2    TYPE  STANDARD TABLE OF t_zimlic1,
       i_zadvmuth   TYPE  STANDARD TABLE OF t_zadvmuth,
       i_zadvmuti   TYPE  STANDARD TABLE OF t_zadvmuti,
       i_local      TYPE  STANDARD TABLE OF t_local,
       i_iexp       TYPE  STANDARD TABLE OF t_iexp,
       i_iexp1      TYPE  STANDARD TABLE OF t_iexp,
       i_eexp       TYPE  STANDARD TABLE OF t_iexp,
       i_eexp1      TYPE  STANDARD TABLE OF t_iexp,
       i_help       TYPE  STANDARD TABLE OF t_help,
       i_final      TYPE  STANDARD TABLE OF zrev_lic.
*----------------------------------------------------------------------*
* WORK AREAS Declaration                                               *
*----------------------------------------------------------------------*
DATA : wa_zprofile  TYPE  t_zprofile,
       wa_zadvmrh   TYPE  t_zadvmrh,
       wa_zadvmri   TYPE  t_zadvmri,
       wa_zadlr     TYPE  t_zadlr,
       wa_zimlic    TYPE  t_zimlic,
       wa_zimlic1   TYPE  t_zimlic,
       wa_zimlic2   TYPE  t_zimlic1,
       wa_zadvmuti  TYPE  t_zadvmuti,
       wa_zadvmuth  TYPE  t_zadvmuth,
       wa_local     TYPE  t_local,
       wa_iexp      TYPE  t_iexp,
       wa_iexp1     TYPE  t_iexp,
       wa_eexp      TYPE  t_iexp,
       wa_eexp1     TYPE  t_iexp,
       wa_help      TYPE  t_help,
       wa_final     TYPE  zrev_lic.

*---------------------------------------------------------------------*
* DATA Declarations                                                   *
*---------------------------------------------------------------------*
DATA : v_item    TYPE  zadlr-item.
DATA : v_netwr   TYPE  zadvmuth-netwr.
DATA : v_zexpdat TYPE  zadlr-zexpdat.
DATA : v_iexdat  TYPE  zadvmrh-zexdat.
DATA : v_zalno   TYPE  zadvmrh-zalno.
DATA : v_bukrs   TYPE  zadvmrh-bukrs.
*---------------------------------------------------------------------*
* DECLARATION OF GLOBAL DATA                                          *
*---------------------------------------------------------------------*
DATA: v_fm_name   TYPE   RS38L_FNAM,
      W_REPID     TYPE   sy-repid,
      P_REPID     TYPE   tdsfname VALUE 'ZREV_SF',
      w_dynnr     LIKE   sy-dynnr.
*--------------------------------------------------------------------*
* DECLARATION OF SELECTION SCREEN                                    *
*--------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-001.

PARAMETERS: p_bukrs LIKE zadvmh-bukrs OBLIGATORY.
PARAMETERS: p_zalno LIKE zadvmrh-zalno OBLIGATORY.

SELECTION-SCREEN END OF BLOCK blk.
*--For obtaining F4 help on Licence Number
AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_zalno.
   w_repid = sy-repid.
   w_dynnr = sy-dynnr.
   SELECT DISTINCT zAlno
     FROM zadlr
     INTO CORRESPONDING FIELDS OF TABLE i_zalno
     WHERE zAlno NE ' '.
   IF NOT i_zalno IS INITIAL.
      SELECT zalno
             zexdat
             maktx
             fkimg
        FROM zadvmrh
        INTO CORRESPONDING FIELDS OF TABLE i_help
         FOR ALL ENTRIES IN i_zalno
       WHERE zalno  = i_zalno-zalno
       and   zlity  = 'DFIA'.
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
*--For obtaining F4 help on Company Code
  AT SELECTION-SCREEN ON p_bukrs.
  CLEAR v_bukrs.
     SELECT SINGLE bukrs
              FROM zadvmrh
              INTO v_bukrs
             WHERE bukrs = p_bukrs.
     IF v_bukrs IS INITIAL.
        MESSAGE 'Enter a valid Company Code' TYPE 'E'.
     ENDIF.

  AT SELECTION-SCREEN ON p_zalno.
  CLEAR v_zalno.
     condense p_zalno.
     SELECT SINGLE zalno
              FROM zadvmrh
              INTO v_zalno
             WHERE zalno = p_zalno
             and   zlity = 'DFIA'.
     IF v_zalno IS INITIAL.
        MESSAGE 'Enter a valid Licence Number' TYPE 'E'.
     ENDIF.

*--------------------------------------------------------------------*
*---START-OF-SELECTION EVENT                                       --*
*--------------------------------------------------------------------*
START-OF-SELECTION.
  CLEAR v_zalno.
  CLEAR v_bukrs.
  PERFORM get_data.
*--------------------------------------------------------------------*
* END OF SELECTION event                                             *
*--------------------------------------------------------------------*
END-OF-SELECTION.

*--------------------------------------------------------------------*
* For Passing the data to the SMARTFORMS Layout                      *
*--------------------------------------------------------------------*
  PERFORM form_display.

*--------------------------------------------------------------------*
*  FORM get_data                                                     *
*--------------------------------------------------------------------*
FORM get_data.

*--Obtaining Expiry Date from ZADVMRH table
   SELECT SINGLE zexdat
            FROM zadvmrh
            INTO v_iexdat
           WHERE zalno = p_zalno.
*-- Getting data from ZPROFILE table
   SELECT bukrs
          zalno
          zapno
          zlsdt
          zcifinr
          zflno
          zfldt
          zexdat
          maktx
          fkimg
          zfobusd
     FROM zadvmrh
     INTO CORRESPONDING FIELDS OF TABLE i_zadvmrh
    WHERE bukrs = p_bukrs
      AND zalno = p_zalno.
*--If Company Profile is Found
    IF sy-subrc IS INITIAL.
*--Obtaining Data from Advance Licence Utilization Item Details
*--(Exports)
       SELECT vbeln
              posnr
              zalno
              fkimg
              netwr
         FROM zadvmuti
         INTO CORRESPONDING FIELDS OF TABLE i_zadvmuti
          FOR ALL ENTRIES IN i_zadvmrh
        WHERE zalno = i_zadvmrh-zalno
          AND zflno = i_zadvmrh-zflno.
*--If Advance Licence Utilization Item Details exists
       IF NOT i_zadvmuti IS INITIAL.
*--Obtaining Advance Licence Utilization Header Details
*--(Exports)
          SELECT vbeln
                 fkdat
                 fkimg
                 zbfob
                 meins
            FROM zadvmuth
            INTO CORRESPONDING FIELDS OF TABLE i_zadvmuth
             FOR ALL ENTRIES IN i_zadvmuti
           WHERE vbeln = i_zadvmuti-vbeln.
       ENDIF.
*--Obtaining Data from Licence Utilization (Imports)
       SELECT zalno
              fkimg
              matgrp
         FROM zimlic
         INTO CORRESPONDING FIELDS OF TABLE i_zimlic
        WHERE zalno = p_zalno.
*--Clearing the Internal table i_local
      REFRESH i_local.
*--Looping Advance Licence Utilization Item Details
      LOOP AT i_zadvmuti INTO wa_zadvmuti.
*--Reading Advance Licence Utilization Header Details
         READ TABLE i_zadvmuth INTO wa_zadvmuth WITH KEY
                                       vbeln = wa_zadvmuti-vbeln.
         IF sy-subrc IS INITIAL.
*--Calculating the Net Value in Document Currency
            v_netwr =  (  wa_zadvmuth-zbfob / wa_zadvmuth-fkimg ) *
            wa_zadvmuti-fkimg.
*--Unit of Measure
            MOVE wa_zadvmuth-meins  TO  wa_local-meins.
*--Billing Date
            MOVE wa_zadvmuth-fkdat  TO  wa_local-fkdat.
*--Licence Number
            MOVE wa_zadvmuti-zalno  TO  wa_local-zalno.
*--Invoice Quantity
            MOVE wa_zadvmuti-fkimg  TO  wa_local-fkimg.
*--Net Value in Document Currency
            MOVE v_netwr            TO  wa_local-netwr.
*--Appending Work Area to Internal Table
            APPEND wa_local TO i_local.
*--Clear Work areas
            CLEAR wa_local.
            CLEAR wa_zadvmuth.
            CLEAR wa_zadvmuti.
         ENDIF.
      ENDLOOP.

*--To find the Licence Utilized details at the time of Revalidaion
       LOOP AT i_local INTO wa_local.
         IF wa_local-fkdat LE v_iexdat.
             MOVE-CORRESPONDING wa_local TO wa_iexp.
         ENDIF.
         APPEND wa_iexp TO i_iexp.
         CLEAR wa_iexp.
         CLEAR wa_local.
       ENDLOOP.

*--Finding the Total Utilization of licence at the time of
*--applying for Revalidation
       LOOP AT i_iexp INTO wa_iexp.
          COLLECT wa_iexp INTO i_iexp1.
       ENDLOOP.
*--Finding the Total Licence Utilization
       LOOP AT i_zimlic INTO wa_zimlic.
          COLLECT wa_zimlic INTO i_zimlic1.
       ENDLOOP.


       LOOP AT i_zimlic1 INTO wa_zimlic1.
          READ TABLE i_zadvmrh INTO wa_zadvmrh WITH KEY
                                            zalno = wa_zimlic1-zalno.
          IF sy-subrc IS INITIAL.
*--Application Number
             MOVE wa_zadvmrh-zapno TO wa_zimlic2-zapno.
*--Licence Number
             MOVE wa_zadvmrh-zalno TO wa_zimlic2-zalno.
          ENDIF.
*--Invoice Quantity
          MOVE wa_zimlic1-fkimg  TO  wa_zimlic2-fkimg.
          MOVE wa_zimlic1-matgrp TO  wa_zimlic2-matgrp.
          APPEND wa_zimlic2 TO i_zimlic2.
          CLEAR wa_zimlic1.
          CLEAR wa_zimlic2.
          CLEAR wa_zadvmrh.
       ENDLOOP.
*--Obtaining Data from Advance Licence Receive Item
       SELECT bukrs
              zalno
              matgrp
              maktx
              zrate
              zcifusd
              fkimg
         FROM zadvmri
         INTO CORRESPONDING FIELDS OF TABLE i_zadvmri
          FOR ALL ENTRIES IN i_zadvmrh
        WHERE bukrs = i_zadvmrh-bukrs
          AND zalno = i_zadvmrh-zalno.
*--Obtaining Revalidation Details from zadlr Table
       SELECT item
         FROM zadlr
         INTO v_item
        WHERE zalno = p_zalno.
       ENDSELECT.

       IF v_item EQ '1'.
*--If Revalidation is done Only Once (6 or 12 monthd)
*--Obtaining the First Revalidation details
         SELECT zalno
                zexpdat
                zddno
                zddat
                zfee
                zissue
                zreason
                znomo
           FROM zadlr
           INTO CORRESPONDING FIELDS OF TABLE i_zadlr
            FOR ALL ENTRIES IN i_zadvmrh
          WHERE zalno = i_zadvmrh-zalno
            AND item = '1'.

       ELSEIF v_item EQ '2'.
*--If Revalidation is done Twice (12 monthd)
*--Obtaining the First Expiry Date
         SELECT zexpdat
           FROM zadlr
           INTO v_zexpdat
          WHERE zalno = p_zalno
            AND item = '1'.
         ENDSELECT.

         LOOP AT i_local INTO wa_local.
         IF wa_local-fkdat GT v_iexdat AND wa_local-fkdat LE v_zexpdat.
             MOVE-CORRESPONDING wa_local TO wa_eexp.
         ENDIF.
         APPEND wa_eexp TO i_eexp.
         CLEAR wa_eexp.
         CLEAR wa_local.
       ENDLOOP.

       CLEAR v_iexdat.

       LOOP AT i_eexp INTO wa_eexp.
          COLLECT wa_eexp INTO i_eexp1.
       ENDLOOP.
*--Obtaining the Second Revalidation details
         SELECT zalno
                zexpdat
                zddno
                zddat
                zfee
                zissue
                zreason
                znomo
           FROM zadlr
           INTO CORRESPONDING FIELDS OF TABLE i_zadlr
            FOR ALL ENTRIES IN i_zadvmrh
          WHERE zalno = i_zadvmrh-zalno
            AND item = '2'.
       ENDIF.
*--Obtaining the Company Profile and Contace Person Details
       SELECT bukrs
              butxt
              ort01
              city1
              po_box
              land1
              zcode
              zsign
              zdesg
              zort01
              zland1
              zcity1
              zpo_box
              zemail
              ztel
         FROM zprofile
         INTO CORRESPONDING FIELDS OF TABLE i_zprofile
          FOR ALL ENTRIES IN i_zadvmrh
        WHERE bukrs = i_zadvmrh-bukrs.
    ENDIF.

    LOOP AT i_zadvmri INTO wa_zadvmri.
*--Material Group
       MOVE wa_zadvmri-matgrp TO wa_final-matgrp.
*--Material Desription
       MOVE wa_zadvmri-maktx TO wa_final-imaktx.
*--Condition Amount
       MOVE wa_zadvmri-zrate TO wa_final-zrate.
*--CIF in USD
       MOVE wa_zadvmri-zcifusd TO wa_final-zicifusd.
*--Quantity
       MOVE wa_zadvmri-fkimg TO wa_final-ifkimg.

       READ TABLE i_zadvmrh INTO wa_zadvmrh WITH KEY
                                     bukrs = wa_zadvmri-bukrs
                                     zalno = wa_zadvmri-zalno.
       IF sy-subrc IS INITIAL.
*--Company Code
          MOVE wa_zadvmrh-bukrs  TO wa_final-bukrs.
*--Licence Number
          MOVE wa_zadvmrh-zalno TO wa_final-zalno.
*--Application Number
          MOVE wa_zadvmrh-zapno TO wa_final-zapno.
*--Licence Date
          MOVE wa_zadvmrh-zlsdt TO wa_final-zlsdt.
*--File Number
          MOVE wa_zadvmrh-zflno TO wa_final-zflno.
*--File Date
          MOVE wa_zadvmrh-zfldt TO wa_final-zfldt.

          IF v_item EQ '1'.
*--Expiry Date (If Enhanced only once)
             MOVE wa_zadvmrh-zexdat  TO wa_final-zexdat.
          ELSEIF v_item EQ '2'.
*--Expiry Date (If Enhanced Twice)
             MOVE v_zexpdat  TO wa_final-zexdat.
          ENDIF.
*--CIF Value in INR
          MOVE wa_zadvmrh-zcifinr TO wa_final-zhcifinr.
*--Material Description
          MOVE wa_zadvmrh-maktx  TO wa_final-hmaktx.
*--Quantity
          MOVE wa_zadvmrh-fkimg TO wa_final-hfkimg.
*--FOB in USD
          MOVE wa_zadvmrh-zfobusd TO wa_final-zhfobusd.
       ENDIF.

       READ TABLE i_zadlr INTO wa_zadlr WITH KEY
                                            zalno = wa_zadvmri-zalno.
       IF sy-subrc IS INITIAL.
*--Expiry Date
          MOVE wa_zadlr-zexpdat TO wa_final-zexpdat.
*--DD Number
          MOVE wa_zadlr-zddno   TO wa_final-zddno.
*--DD Date
          MOVE wa_zadlr-zddat   TO wa_final-zddat.
*--DD Amount
          MOVE wa_zadlr-zfee    TO wa_final-zfee.
*--DD Issued By
          MOVE wa_zadlr-zissue  TO wa_final-zissue.
*--Reason for Revalidation
          MOVE wa_zadlr-zreason TO wa_final-zreason.
*--Number of Months (Revalidation Months)
          MOVE wa_zadlr-znomo   TO wa_final-znomo.
       ENDIF.
       READ TABLE i_zprofile INTO wa_zprofile WITH KEY
                                            bukrs = wa_zadvmri-bukrs.
       IF sy-subrc IS INITIAL.
*--Company Name
          MOVE wa_zprofile-butxt TO wa_final-butxt.
*--Reagion
          MOVE wa_zprofile-ort01 TO wa_final-ort01.
*--City
          MOVE wa_zprofile-city1 TO wa_final-city1.
*--Post Box Number
          MOVE wa_zprofile-po_box TO wa_final-po_box.
*--Country
          MOVE wa_zprofile-land1 TO wa_final-land1.
*--Import Export Code Number
          MOVE wa_zprofile-zcode TO wa_final-zcode.
*--Authorized Person
          MOVE wa_zprofile-zsign TO wa_final-zsign.
*--Authorized Person Designation
          MOVE wa_zprofile-zdesg TO wa_final-zdesg.
*--Authorized Person Address
          MOVE wa_zprofile-zort01 TO wa_final-zort01.
          MOVE wa_zprofile-zland1 TO wa_final-zland1.
          MOVE wa_zprofile-zcity1 TO wa_final-zcity1.
          MOVE wa_zprofile-zpo_box TO wa_final-zpo_box.
*--Authorized Person Email ID
          MOVE wa_zprofile-zemail TO wa_final-zemail.
*--Authorized Person Tel Number
          MOVE wa_zprofile-ztel   TO wa_final-ztel.
       ENDIF.
       APPEND wa_final TO i_final.
       CLEAR wa_final.
       CLEAR wa_zprofile.
       CLEAR wa_zadvmri.
       CLEAR wa_zadvmrh.
       CLEAR wa_zadlr.
    ENDLOOP.
*--Export Obligation Completed During the Initial Period.
    LOOP AT i_final INTO wa_final.
       READ TABLE i_iexp1 INTO wa_iexp1 WITH KEY
                                     zalno = wa_final-zalno.
       IF sy-subrc IS INITIAL.
*--Quantity During the Initial Period
          MOVE wa_iexp1-fkimg TO wa_final-befkimg.
*--Amount During the Initial Period
          MOVE wa_iexp1-netwr TO wa_final-benetwr.
       ENDIF.
*--Export Obligation Completed During the Extended Period.
       READ TABLE i_eexp1 INTO wa_eexp1 WITH KEY
                                     zalno = wa_final-zalno.
       IF sy-subrc IS INITIAL.
*--Quantity After Revalidation
          MOVE wa_eexp1-fkimg TO wa_final-affkimg.
*--Amount After Revalidation
          MOVE wa_eexp1-netwr TO wa_final-afnetwr.
       ENDIF.
       READ TABLE i_zimlic2 INTO wa_zimlic2 WITH KEY
                                     zapno = wa_final-zapno
                                     matgrp = wa_final-matgrp.
       IF sy-subrc IS INITIAL.
          MOVE wa_zimlic2-fkimg TO wa_final-alfkimg.
       ENDIF.
       MODIFY i_final FROM wa_final.
       CLEAR wa_final.
       CLEAR wa_zimlic2.
    ENDLOOP.
ENDFORM.

*--------------------------------------------------------------------*
*  FORM form_display                                                 *
*--------------------------------------------------------------------*
FORM form_display.
CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
  EXPORTING
    formname                 = P_REPID
 IMPORTING
   FM_NAME                  = V_FM_NAME
          .
IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.

CALL FUNCTION V_FM_NAME
     TABLES
       i_final                    = i_final
            .
   IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
   ENDIF.

ENDFORM.
