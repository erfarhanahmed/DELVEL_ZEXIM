*&---------------------------------------------------------------------*
*&  Include           Z_L_MM_PURCHASE_ORDER_F02_GST
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&  Include           Z_L_MM_PURCHASE_ORDER_F02
*&---------------------------------------------------------------------*
*----------------------------------------------------------------------*
***INCLUDE Z_L_MM_PURCHASE_ORDER_F01 .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Form  DOMESTIC_TAX_PROCEDURE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM domestic_tax_procedure .

ENDFORM.                    " DOMESTIC_TAX_PROCEDURE
*&---------------------------------------------------------------------*
*&      Form  SEZ_TAX_PROCEDURE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM sez_tax_procedure .

  LOOP AT it_komv INTO wa_komv.
    CASE wa_komv-kschl.
      WHEN 'JMOP' OR 'JMIP'."BED
        MOVE :  '2' TO wa_tax-kposn.
        wa_tax-vtext = 'Basic Excise Duty'.
        PERFORM build_tax_stru.

      WHEN 'JSRT' OR 'JES5' OR 'JSER' OR 'JSV2'."service Tax
        MOVE :  '2' TO wa_tax-kposn.
        wa_tax-vtext = 'Service Tax'.
        PERFORM build_tax_stru.

      WHEN 'JAOP' OR 'JAIP'. " AED
        MOVE :  '3' TO wa_tax-kposn.
        wa_tax-vtext = 'Add. Excise Duty'.
        PERFORM build_tax_stru.

      WHEN 'JEC1' OR 'JEC3' OR 'JES6' OR 'JEC2' OR 'JSTE' OR 'JEC4'."ecess
        MOVE :  '4' TO wa_tax-kposn.
        wa_tax-vtext = 'Edu. Cess'.
        PERFORM build_tax_stru.

      WHEN 'JSEP' OR 'JES3' OR 'JES7' OR 'JSEI' OR 'JSHC' OR 'JSE2'."secss
        MOVE :  '5' TO wa_tax-kposn.
        wa_tax-vtext = 'S&H Cess'.
        PERFORM build_tax_stru.

      WHEN 'JVRD' OR 'JVCD' OR 'JVRN' OR 'JVCN'. "VAT
        MOVE :  '6' TO wa_tax-kposn.
        wa_tax-vtext = 'VAT'.

        PERFORM build_tax_stru.

      WHEN 'JVCS'. "CST
        MOVE : '7' TO wa_tax-kposn.
        wa_tax-vtext = 'CST'.
        PERFORM build_tax_stru.

    ENDCASE.
    COLLECT wa_tax INTO it_tax.
    CLEAR : wa_tax.
  ENDLOOP.
ENDFORM.                    " SEZ_TAX_PROCEDURE
*&---------------------------------------------------------------------*
*&      Form  EOU_TAX_PROCEDURE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM eou_tax_procedure .
  LOOP AT it_komv INTO wa_komv.
    CASE wa_komv-kschl.
      WHEN 'JMOP' OR 'JMIP'."BED
        MOVE :  '2' TO wa_tax-kposn.
        wa_tax-vtext = 'Basic Excise Duty'.
        PERFORM build_tax_stru.

      WHEN 'JSRT' OR 'JES5' OR 'JSER' OR 'JSV2'."service Tax
        MOVE :  '2' TO wa_tax-kposn.
        wa_tax-vtext = 'Service Tax'.
        PERFORM build_tax_stru.

      WHEN 'JAOP' OR 'JAIP'. " AED
        MOVE :  '3' TO wa_tax-kposn.
        wa_tax-vtext = 'Add. Excise Duty'.
        PERFORM build_tax_stru.

      WHEN 'JEC1' OR 'JEC3' OR 'JES6' OR 'JEC2' OR 'JSTE' OR 'JEC4'."ecess
        MOVE :  '4' TO wa_tax-kposn.
        wa_tax-vtext = 'Edu. Cess'.
        PERFORM build_tax_stru.

      WHEN 'JSEP' OR 'JES3' OR 'JES7' OR 'JSEI' OR 'JSHC' OR 'JSE2'."secss
        MOVE :  '5' TO wa_tax-kposn.
        wa_tax-vtext = 'S&H Cess'.
        PERFORM build_tax_stru.

      WHEN 'JVRD' OR 'JVCD' OR 'JVRN' OR 'JVCN'. "VAT
        MOVE :  '6' TO wa_tax-kposn.
        wa_tax-vtext = 'VAT'.
        PERFORM build_tax_stru.

      WHEN 'JVCS'. "CST
        MOVE : '7' TO wa_tax-kposn.
        wa_tax-vtext = 'CST'.
        PERFORM build_tax_stru.

    ENDCASE.
    COLLECT wa_tax INTO it_tax.
    CLEAR : wa_tax.
  ENDLOOP.
ENDFORM.                    " EOU_TAX_PROCEDURE
*&---------------------------------------------------------------------*
*&      Form  IMPORT_TAX_PROCEDURE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM import_tax_procedure .
  LOOP AT it_komv INTO wa_komv.
    CASE wa_komv-kschl.
      WHEN 'JMOP' OR 'JMIP'."BED
        MOVE :  '2' TO wa_tax-kposn.
        wa_tax-vtext = 'Basic Excise Duty'.
        PERFORM build_tax_stru.

      WHEN 'JSRT' OR 'JES5' OR 'JSER' OR 'JSV2'."service Tax
        MOVE :  '2' TO wa_tax-kposn.
        wa_tax-vtext = 'Service Tax'.
        PERFORM build_tax_stru.

      WHEN 'JAOP' OR 'JAIP'. " AED
        MOVE :  '3' TO wa_tax-kposn.
        wa_tax-vtext = 'Add. Excise Duty'.
        PERFORM build_tax_stru.

      WHEN 'JEC1' OR 'JEC3' OR 'JES6' OR 'JEC2' OR 'JSTE' OR 'JEC4'."ecess
        MOVE :  '4' TO wa_tax-kposn.
        wa_tax-vtext = 'Edu. Cess'.
        PERFORM build_tax_stru.

      WHEN 'JSEP' OR 'JES3' OR 'JES7' OR 'JSEI' OR 'JSHC' OR 'JSE2'."secss
        MOVE :  '5' TO wa_tax-kposn.
        wa_tax-vtext = 'S&H Cess'.
        PERFORM build_tax_stru.

      WHEN 'JVRD' OR 'JVCD' OR 'JVRN' OR 'JVCN'. "VAT
        MOVE :  '6' TO wa_tax-kposn.
        wa_tax-vtext = 'VAT'.
        PERFORM build_tax_stru.

      WHEN 'JVCS'. "CST
        MOVE : '7' TO wa_tax-kposn.
        wa_tax-vtext = 'CST'.
        PERFORM build_tax_stru.

    ENDCASE.
    COLLECT wa_tax INTO it_tax.
    CLEAR : wa_tax.
  ENDLOOP.
ENDFORM.                    " IMPORT_TAX_PROCEDURE
*&---------------------------------------------------------------------*
*&      Form  BUILD_PO_COMPONENTS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM build_po_components .
  DATA : it_mdpm TYPE TABLE OF mdpm,
         it_mdsb TYPE TABLE OF mdsb,
         w_mdpa  TYPE mdpa,
         wa_mdpm TYPE mdpm,
         wa_mdsb TYPE mdsb.

  w_mdpa-rsnum = wa_eket-rsnum.
  w_mdpa-matnr = wa_ekpo-matnr.
  w_mdpa-pwwrk = wa_ekpo-werks.
  REFRESH: it_mdpm, it_mdsb.
  CALL FUNCTION 'MD_LESEN_KOMPONENTEN'
    EXPORTING
      emdpa = w_mdpa
    IMPORTING
      imdpa = w_mdpa
    TABLES
      mdpmx = it_mdpm
      mdsbx = it_mdsb.
  LOOP AT it_mdpm INTO wa_mdpm.
    MOVE : wa_ekpo-ebeln TO wa_comp-ebeln,
           wa_ekpo-ebelp TO wa_comp-ebelp,
           wa_mdpm-matnr TO wa_comp-matnr,
           wa_mdpm-bdmng TO wa_comp-menge,
           wa_mdpm-lagme TO wa_comp-meins,
           wa_mdpm-bdter TO wa_comp-eindt.
    SELECT SINGLE maktx FROM makt INTO wa_comp-txz01
                     WHERE matnr = wa_comp-matnr
                       AND spras = sy-langu.
    APPEND wa_comp TO it_comp.
    CLEAR : wa_comp.
  ENDLOOP.
ENDFORM.                    " BUILD_PO_COMPONENTS
*&---------------------------------------------------------------------*
*&      Form  BUILD_SERVICE_DETAILS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM build_service_details .
  READ TABLE it_eslh INTO wa_eslh WITH KEY
                                           ebeln  = wa_ekpo-ebeln
                                           ebelp  = wa_ekpo-ebelp
                                           packno = wa_ekpo-packno.
  IF sy-subrc EQ 0.

    LOOP AT it_esll INTO wa_esll WHERE packno = wa_eslh-packno.
      IF wa_esll-sub_packno IS INITIAL.
        MOVE :  wa_ekpo-ebeln  TO wa_comp-ebeln,
                wa_ekpo-ebelp  TO wa_comp-ebelp,
                wa_esll-srvpos TO wa_comp-matnr,
                wa_esll-ktext1 TO wa_comp-txz01,
                wa_esll-menge  TO wa_comp-menge,
                wa_esll-meins  TO wa_comp-meins,
                wa_esll-tbtwr  TO wa_comp-tbtwr,
                wa_esll-netwr  TO wa_comp-netwr.
        APPEND wa_comp TO it_comp.
        CLEAR : wa_comp.
      ELSE.
        LOOP AT i_esll INTO w_esll WHERE packno = wa_esll-sub_packno.
          MOVE :  wa_ekpo-ebeln  TO wa_comp-ebeln,
                wa_ekpo-ebelp  TO wa_comp-ebelp,
                w_esll-srvpos TO wa_comp-matnr,
                w_esll-ktext1 TO wa_comp-txz01,
                w_esll-menge  TO wa_comp-menge,
                w_esll-meins  TO wa_comp-meins,
                w_esll-tbtwr  TO wa_comp-tbtwr,
                w_esll-netwr  TO wa_comp-netwr.

          APPEND wa_comp TO it_comp.
          CLEAR : wa_comp.
        ENDLOOP.
      ENDIF.
    ENDLOOP.
  ENDIF.
ENDFORM.                    " BUILD_SERVICE_DETAILS
*&---------------------------------------------------------------------*
*&      Form  get_cond_desc
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_V_KSCHL      text
*      -->PW_CDOC_FTEXT  text
*----------------------------------------------------------------------*
FORM get_cond_desc  USING    p_v_kschl TYPE prcd_elements-kschl "konv-kschl
                    CHANGING pw_cdoc_ftext TYPE mecdgrid-ftext .
  CASE p_v_kschl.
    WHEN 'JMOP' OR 'JMIP'."BED
      pw_cdoc_ftext  = 'Basic Excise Duty'.
    WHEN 'JSRT' OR 'JES5' OR 'JSER' OR 'JSV2'."service Tax
      pw_cdoc_ftext  = 'Service Tax'.
    WHEN 'JAOP' OR 'JAIP'. " AED
      pw_cdoc_ftext  = 'Add. Excise Duty'.
    WHEN 'JEC1' OR 'JEC3' OR 'JES6' OR 'JEC2' OR 'JSTE' OR 'JEC4'."ecess
      pw_cdoc_ftext  = 'Edu. Cess'.
    WHEN 'JSEP' OR 'JES3' OR 'JES7' OR 'JSEI' OR 'JSHC' OR 'JSE2'."secss
      pw_cdoc_ftext  = 'S&H Cess'.
    WHEN 'JVRD' OR 'JVCD' OR 'JVRN' OR 'JVCN'. "VAT
      pw_cdoc_ftext  = 'VAT'.

    WHEN 'JVCS'. "CST
      pw_cdoc_ftext  = 'CST'.
    WHEN 'JCDB' OR 'ZCDB'.
      pw_cdoc_ftext  = 'Basic Customs Duty'.
    WHEN 'JCV1'.
      pw_cdoc_ftext  = 'CVD'.
    WHEN 'JECV'.
      pw_cdoc_ftext  = 'Edu Cess on CVD'.
    WHEN 'J1CV'.
      pw_cdoc_ftext  = 'Sec ECESS ON CVD'.
    WHEN 'JEDB' OR 'ZEDB'.
      pw_cdoc_ftext  = 'E Cess on Tot.Duties'.
    WHEN 'JSDB' OR 'ZSDB'.
      pw_cdoc_ftext  = 'H&S Edu. Cess on Duties'.
    WHEN 'JADC'.
      pw_cdoc_ftext  = 'Addl. Duty'.
    WHEN 'ZD40'.
      pw_cdoc_ftext  = 'Trade Val Disc Bfr ED'.
    WHEN 'ZD41'.
      pw_cdoc_ftext  = 'Trade Dis/qt Befr ED'.
    WHEN 'ZD42'.
      pw_cdoc_ftext  = 'TRD%Dis basic Bfr ED'.
    WHEN 'ZD45'.
      pw_cdoc_ftext  = 'Loc/RegVal Dis Bf ED'.
    WHEN 'ZD46'.
      pw_cdoc_ftext  = 'Loc/RgDis%Basi bfr ED'.
    WHEN 'ZD47'.
      pw_cdoc_ftext  = 'Loc/Rg DisQTY bfr ED'.
    WHEN 'ZD65'.
      pw_cdoc_ftext  = 'CashDis %basic bfr ED'.
    WHEN 'ZD66'.
      pw_cdoc_ftext  = 'Cash Dis val bfr ED'.
    WHEN 'ZD67'.
      pw_cdoc_ftext  = 'Cash Dis/quant.bfr ED'.
    WHEN 'ZD50'.
      pw_cdoc_ftext  = 'CashDis%basic aftED'.
    WHEN 'ZD55'.
      pw_cdoc_ftext  = 'Cash Dis qty aftr ED'.
    WHEN 'ZD60'.
      pw_cdoc_ftext  = 'Cash Dis Val aftr ED'.
    WHEN 'ZD70'.
      pw_cdoc_ftext  = 'TrdDis% Basic aftED'.
    WHEN 'ZD75'.
      pw_cdoc_ftext  = 'Trade Dis qty aft ED'.
    WHEN 'ZD80'.
      pw_cdoc_ftext  = 'Trade Dis Val aft ED'.
    WHEN 'ZD85'.
      pw_cdoc_ftext  = 'L/Reg Dis Val aft ED'.
    WHEN 'ZD90'.
      pw_cdoc_ftext  = 'L/RegDis% Bas aftED'.
    WHEN 'ZD95'.
      pw_cdoc_ftext  = 'L/RegDis% Bas aftED'.
    WHEN 'ZD36'.
      pw_cdoc_ftext  = 'Disc Value aft ED'.
    WHEN 'ZD37'.
      pw_cdoc_ftext  = 'Disc/Quant aft ED'.
    WHEN 'ZD38'.
      pw_cdoc_ftext  = 'Dis % onBasic aft ED'.
    WHEN 'ZP10' OR 'ZP15' OR 'ZP20' OR 'ZP30' OR 'ZP35' OR 'ZP40'.
      pw_cdoc_ftext  = 'P&F Charges'.
    WHEN 'ZF60' OR 'ZF65' OR 'ZF70'.
      pw_cdoc_ftext  = 'Agent Commision'.
    WHEN 'ZF10' OR 'ZF11' OR 'ZF12' OR 'ZF15' OR 'ZF20' OR 'ZF21' OR
         'ZF22' OR 'ZF30' OR 'ZF31' OR 'ZF32' OR 'ZF35'.
      pw_cdoc_ftext  = 'Freight'.
    WHEN 'ZI10' OR 'ZI11' OR 'ZI15' OR 'ZI30' OR 'ZI31' OR 'ZI35'.
      pw_cdoc_ftext  = 'Insurance'.
    WHEN 'ZO11'.
      pw_cdoc_ftext  = 'Other Charges'.
    WHEN 'ZO12'.
      pw_cdoc_ftext  = 'Load/Unload'.
    WHEN 'ZO10' OR 'ZO13' OR 'ZO14' OR 'ZO16' OR 'ZO17' OR 'ZO18' OR
         'ZO19' OR 'ZO1A' OR 'ZO30' OR 'ZOA1' OR 'ZOB1'.
      pw_cdoc_ftext  = 'CHA Charges'.
    WHEN 'ZB40' OR 'ZB20' OR 'ZB30' OR 'Z012'. " BASIC PRICE
      pw_cdoc_ftext  = 'Basic Price'.
    WHEN 'ZD10' OR 'ZD15' OR 'ZD20' OR 'ZD30' OR 'ZD31' OR
             'ZD32' OR 'ZD33' OR 'ZD35'.
      pw_cdoc_ftext  = 'Discount'.
  ENDCASE.

ENDFORM.                    " GET_COND_DESC
