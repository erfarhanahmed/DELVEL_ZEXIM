REPORT  z_ems_dbk.

*DECLARING STRUCTURES .

TABLES : zadvmuth , zadvmuth1 .

*DECLARING TYPE-POOLS.

TYPE-POOLS slis .

*DECLARING VARIABLE

DATA v_repid TYPE sy-repid .
v_repid = sy-repid .

*DECLARING Type Structures.

TYPES : BEGIN OF ty_zadu,
          vbeln     TYPE zadvmuth-vbeln , " INVOCE NUMBER
          bukrs     TYPE zadvmuth-bukrs, "COMPANY CODE
          fkdat     TYPE zadvmuth-fkdat , " INVOCE DATE
          posnr     TYPE zadvmuth-posnr,
          zload     TYPE zadvmuth-zload , " LOADING PALCE
          bezei     TYPE t173t-bezei, " MODE OF SHIPPMENT
          zsbno     TYPE zadvmuth-zsbno , " SHIPPING BILL NO
          zsbdat    TYPE zadvmuth-zsbdat , " SHIPPING BILL DATE
          edbka     TYPE zadvmuth1-edbka , " ELGIBLE DRAW BACK AMOUNT
          dbksb     TYPE zadvmuth1-dbksb , " DRAW AS PER SHIPPING BILL
          scr1      TYPE zadvmuth1-scr1 , " SCROLL NUMBER1
          scrd1     TYPE zadvmuth1-scrd1 , "SCROLL DATE1
          scra1     TYPE zadvmuth1-scra1 , " DRAWN BACK SCROLL AMOUNT1
          dtc1      TYPE zadvmuth1-dtc1 , " Date of credit in special current account
          ddno1     TYPE zadvmuth1-ddno1 , " CHEQUE AND DD NUMBER1
          dddt1     TYPE zadvmuth1-dddt1 , " CHEQUE AND DD DATE1
          bdbk1     TYPE zadvmuth1-bdbk1 , " BALANCE DRAW BACK AMOUNT1
          suca1     TYPE zadvmuth1-suca1 , " SUPPLIMENTRY CLAIM AMOUNT
          sucd      TYPE zadvmuth1-sucd , "  SUPPLIMENTRY CLAIM DATE
          sucfn     TYPE  zadvmuth1-sucfn , " SUPPLIMENTRY CLAIM FILE NO
          sucfd     TYPE  zadvmuth1-sucfd , " SUPPLIMENTRY CLAIM FILE DATE
          scr2      TYPE  zadvmuth1-scr2 , "SCROLL NUMBER2
          scrd2     TYPE zadvmuth1-scrd2 , "SCROLL DATE2
          scra2     TYPE zadvmuth1-scra2 , " DRAWN BACK SCROLL AMOUNT2
          dtc2      TYPE zadvmuth1-dtc2 , " Date of credit in special current account 2
          ddno2     TYPE zadvmuth1-ddno2 , " CHEQUE AND DD NUMBER2
          dddt2     TYPE zadvmuth1-dddt2 , " CHEQUE AND DD DATE2
          bdbk2     TYPE zadvmuth1-bdbk2 , " BALANCE DRAW BACK AMOUNT2
          scr3      TYPE  zadvmuth1-scr3 , "SCROLL NUMBER3
          scrd3     TYPE zadvmuth1-scrd3 , "SCROLL DATE3
          scra3     TYPE zadvmuth1-scra3 , " DRAWN BACK SCROLL AMOUNT3
          dtc3      TYPE zadvmuth1-dtc3 , " Date of credit in special current account3
          ddno3     TYPE zadvmuth1-ddno3 , " CHEQUE AND DD NUMBER3
          dddt3     TYPE zadvmuth1-dddt3 , " CHEQUE AND DD DATE3
          bdbk3     TYPE zadvmuth1-bdbk3 , " BALANCE DRAW BACK AMOUNT3
          zairno1   TYPE zadvmuth1-zairno1,
          zairdat1  TYPE  zadvmuth1-zairdat1,
          text_chrg TYPE  zadvmuth1-text_chrg, "Added By Teja
          lrno      TYPE zadvmuth-lrno,
          lrdt      TYPE zadvmuth-lrdt,
          zspex     TYPE zadvmuth-zspex, "Added By Teja
          bal       TYPE p DECIMALS 2, "Added By Teja
          v_rate    TYPE konv-kwert, "Added By Teja
          ntgew     TYPE zadvmuth-ntgew, "Billing QTY Added by Nagashree
          zspfob    TYPE zadvmuth-zspfob, "FOB value Added by Nagashree
          modbdate  TYPE zadvmuth1-modbdate, "Mod. Bill Date Added by Nagashree
          arktx     TYPE zadvitm-arktx,
          zdbrate   TYPE zdbksr-zdbrate,  "DBK Rate
          zlity     TYPE zadvmuth-zlity,  "+ Added By Rajesh_Rathod 03.09.23
        END OF ty_zadu,

        BEGIN OF ty_st,
          vbeln TYPE c LENGTH 16,
          bukrs TYPE bukrs,
        END OF ty_st,

        BEGIN OF ty_bkpf,
          bukrs TYPE bukrs,
          belnr TYPE belnr_d,
          bldat TYPE bldat,
          xblnr TYPE zadvmuth-vbeln,
        END OF ty_bkpf,

        BEGIN OF ty_bseg,
          bukrs TYPE bukrs,
          belnr TYPE belnr_d,
          bldat TYPE bldat,
          xblnr TYPE zadvmuth-vbeln,
          augbl TYPE augbl,
          bschl TYPE bschl,
          shkzg TYPE shkzg,
          dmbtr TYPE dmbtr,
          hkont TYPE hkont,
        END OF ty_bseg,

        BEGIN OF ty_advitm,
          vbeln TYPE vbeln_vf,
          matnr TYPE matnr,
          arktx TYPE zarktx,
        END OF ty_advitm,

*BEGIN OF ty_dbksr,
*    matnr TYPE matnr,
*    zdbrate TYPE zdbrate,
*END OF ty_dbksr,

        BEGIN OF ty_final,
          vbeln     TYPE zadvmuth-vbeln , " INVOCE NUMBER
          bukrs     TYPE zadvmuth-bukrs, "COMPANY CODE
          fkdat     TYPE zadvmuth-fkdat , " INVOCE DATE
          posnr     TYPE zadvmuth-posnr,
          zload     TYPE zadvmuth-zload , " LOADING PALCE
          bezei     TYPE t173t-bezei, " MODE OF SHIPPMENT
          zsbno     TYPE zadvmuth-zsbno , " SHIPPING BILL NO
          zsbdat    TYPE zadvmuth-zsbdat , " SHIPPING BILL DATE
          edbka     TYPE zadvmuth1-edbka , " ELGIBLE DRAW BACK AMOUNT
          dbksb     TYPE zadvmuth1-dbksb , " DRAW AS PER SHIPPING BILL
          scr1      TYPE zadvmuth1-scr1 , " SCROLL NUMBER1
          scrd1     TYPE zadvmuth1-scrd1 , "SCROLL DATE1
          scra1     TYPE zadvmuth1-scra1 , " DRAWN BACK SCROLL AMOUNT1
          dtc1      TYPE zadvmuth1-dtc1 , " Date of credit in special current account
          ddno1     TYPE zadvmuth1-ddno1 , " CHEQUE AND DD NUMBER1
          dddt1     TYPE zadvmuth1-dddt1 , " CHEQUE AND DD DATE1
          bdbk1     TYPE zadvmuth1-bdbk1 , " BALANCE DRAW BACK AMOUNT1
          suca1     TYPE zadvmuth1-suca1 , " SUPPLIMENTRY CLAIM AMOUNT
          sucd      TYPE zadvmuth1-sucd , "  SUPPLIMENTRY CLAIM DATE
          sucfn     TYPE  zadvmuth1-sucfn , " SUPPLIMENTRY CLAIM FILE NO
          sucfd     TYPE  zadvmuth1-sucfd , " SUPPLIMENTRY CLAIM FILE DATE
          scr2      TYPE  zadvmuth1-scr2 , "SCROLL NUMBER2
          scrd2     TYPE zadvmuth1-scrd2 , "SCROLL DATE2
          scra2     TYPE zadvmuth1-scra2 , " DRAWN BACK SCROLL AMOUNT2
          dtc2      TYPE zadvmuth1-dtc2 , " Date of credit in special current account 2
          ddno2     TYPE zadvmuth1-ddno2 , " CHEQUE AND DD NUMBER2
          dddt2     TYPE zadvmuth1-dddt2 , " CHEQUE AND DD DATE2
          bdbk2     TYPE zadvmuth1-bdbk2 , " BALANCE DRAW BACK AMOUNT2
          scr3      TYPE  zadvmuth1-scr3 , "SCROLL NUMBER3
          scrd3     TYPE zadvmuth1-scrd3 , "SCROLL DATE3
          scra3     TYPE zadvmuth1-scra3 , " DRAWN BACK SCROLL AMOUNT3
          dtc3      TYPE zadvmuth1-dtc3 , " Date of credit in special current account3
          ddno3     TYPE zadvmuth1-ddno3 , " CHEQUE AND DD NUMBER3
          dddt3     TYPE zadvmuth1-dddt3 , " CHEQUE AND DD DATE3
          bdbk3     TYPE zadvmuth1-bdbk3 , " BALANCE DRAW BACK AMOUNT3
          zairno1   TYPE zadvmuth1-zairno1,
          zairdat1  TYPE  zadvmuth1-zairdat1,
          text_chrg TYPE  zadvmuth1-text_chrg, "Added By Teja
          lrno      TYPE zadvmuth-lrno,
          lrdt      TYPE zadvmuth-lrdt,
          zspex     TYPE zadvmuth-zspex, "Added By Teja
          bal       TYPE p DECIMALS 2, "Added By Teja
          v_rate    TYPE konv-kwert, "Added By Teja
          rdoc_num  TYPE bseg-belnr,
          rdoc_date TYPE bkpf-bldat,
          rdoc_amt  TYPE bseg-dmbtr,
*      pdoc_amt TYPE bseg-dmbtr,
          pdoc_num  TYPE bseg-belnr,
*      pdoc_date TYPE bkpf-bldat,
          modbdate  TYPE zadvmuth1-modbdate,
          arktx     TYPE zadvitm-arktx,
          ntgew     TYPE zadvmuth-ntgew,
          zspfob    TYPE zadvmuth-zspfob,
          zdbrate   TYPE zdbksr-zdbrate,
          zlity     TYPE zadvmuth-zlity,            "+ Added By Rajesh_Rathod on 03.10.2023
          zrodtep   TYPE zrodtep-zdbrate,           "+ Added By Rajesh_Rathod on 05.10.2023
        END OF ty_final .

*******Declaring Internal Tables***********************

DATA: it_zadu    TYPE TABLE OF ty_zadu,
      ls_zadu    TYPE ty_zadu,
      itab       TYPE TABLE OF ty_st,
      ls_tab     TYPE ty_st,
      it_bkpf    TYPE TABLE OF ty_bkpf,
      ls_bkpf    TYPE ty_bkpf,
      it_bseg    TYPE TABLE OF ty_bseg,
      ls_bseg    TYPE ty_bseg,
      it_bseg1   TYPE TABLE OF ty_bseg,
      ls_bseg1   TYPE ty_bseg,
      it_bseg_40 TYPE TABLE OF ty_bseg,
      ls_bseg_40 TYPE ty_bseg,
      it_bseg_50 TYPE TABLE OF ty_bseg,
      ls_bseg_50 TYPE ty_bseg,
      it_final   TYPE TABLE OF ty_final,
      ls_final   TYPE ty_final,
      ls_final1  TYPE ty_final.

*DECLARING FIELD CATLOG.

DATA: it_fcat  TYPE slis_t_fieldcat_alv,
      wa_fcat  LIKE LINE OF it_fcat,
      v_bal1   TYPE zadvmuth1-zairno1, "p DECIMALS 3,
      v_bal2   TYPE zadvmuth1-zairno1, "p DECIMALS 2,
      v_dbstk  TYPE zadvmuth1-zairno1, "p DECIMALS 2,
      lv_hkont TYPE bseg-hkont,
      lv_fvar  TYPE c LENGTH 4,
      lv_flag  TYPE c VALUE 0.

*DECLARING SELECTION SCREEN.

SELECTION-SCREEN BEGIN OF BLOCK blc WITH FRAME TITLE TEXT-001.
  SELECT-OPTIONS : s_fkdat FOR zadvmuth-fkdat .
SELECTION-SCREEN END OF BLOCK blc .

AT SELECTION-SCREEN ON BLOCK blc .
  IF s_fkdat-high IS INITIAL .

    s_fkdat-high = sy-datum .
    s_fkdat-option = 'BT' .
    MODIFY s_fkdat INDEX sy-tabix .
  ENDIF .

  CALL FUNCTION 'GM_GET_FISCAL_YEAR'
    EXPORTING
      i_date                     = s_fkdat-high
      i_fyv                      = 'V3'
    IMPORTING
      e_fy                       = lv_fvar
    EXCEPTIONS
      fiscal_year_does_not_exist = 1
      not_defined_for_date       = 2
      OTHERS                     = 3.
  IF sy-subrc <> 0.
    MESSAGE 'invalid date' TYPE 'E'.
  ENDIF.


  IF lv_fvar = '2018'.
    lv_hkont = '24540100'.
  ELSEIF lv_fvar = '2019'.
    lv_hkont = '24540110'.
  ELSEIF lv_fvar = '2020'.
    lv_hkont = '24540111'.
  ELSEIF lv_fvar = '2021'.
    lv_hkont = '24540112'.
  ENDIF.

*DECLARING START-OF-SELECTION .
START-OF-SELECTION .
  PERFORM get_data.
  PERFORM disp_data.

*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_data .

  SELECT a~vbeln,
           a~bukrs,
           a~fkdat ,
           a~posnr,
           a~zload,
           c~bezei,
           a~zsbno,
           a~zsbdat,
           b~edbka,
           b~dbksb,
           b~scr1,
           b~scrd1,
           b~scra1,
           b~dtc1,
           b~ddno1,
           b~dddt1,
           b~bdbk1,
           b~suca1,
           b~sucd,
           b~sucfn,
           b~sucfd,
           b~scr2,
           b~scrd2,
           b~scra2,
           b~dtc2,
           b~ddno2,
           b~dddt2,
           b~bdbk2,
           b~scr3,
           b~scrd3,
           b~scra3,
           b~dtc3,
           b~ddno3,
           b~dddt3,
           b~bdbk3,
           b~zairno1,
           b~zairdat1,
           b~text_chrg,
           a~lrno,
           a~lrdt,
           a~zspex,
           a~ntgew,
           a~zspfob,
           b~modbdate,
           d~zdbrate,
           e~arktx,
          a~zlity                 "+ Added By Rajesh_Rathod 03.09.23
*          b~zlity as zadvmuth1
        FROM zadvmuth AS a
        LEFT OUTER JOIN zadvmuth1 AS b ON a~vbeln EQ b~vbeln
        LEFT OUTER JOIN t173t AS c ON a~zshtyp EQ c~vsart AND  c~spras EQ 'EN'
        LEFT OUTER JOIN zdbksr AS d ON a~bukrs EQ d~bukrs AND a~matnr EQ d~matnr
        LEFT OUTER JOIN zadvitm AS e ON a~vbeln EQ e~vbeln AND a~matnr EQ e~matnr
        INTO CORRESPONDING FIELDS OF TABLE  @it_zadu
        WHERE a~fkdat IN @s_fkdat
              AND a~zlity EQ 'DBK'
              AND b~zlity EQ 'DBK'.   "+ Added By Rajesh_Rathod 03.09.23
*              AND a~zlity in ( 'DBK', 'RODT' ).

  "+ BOC Added By Rajesh_Rathod 05.10.2023

  SELECT a~zdbrate,
         b~fkdat,
         b~matnr,
         b~vbeln
    FROM zrodtep AS a
    INNER JOIN zadvmuth AS b  ON a~matnr EQ b~matnr
    INTO TABLE  @DATA(it_rodtep) WHERE zlity EQ 'RODT' AND b~fkdat IN @s_fkdat.
  "+ EOC Added By Rajesh_Rathod 05.10.2023

  "+ BOC Added By Rajesh_Rathod 07.10.2023
  SELECT
          bukrs,
          vbeln,
          zlity,
          bdbk1,
          EDBKA
    FROM zadvmuth1
    INTO TABLE @DATA(it_rodtep_amt)
    FOR ALL ENTRIES IN @it_rodtep
    WHERE vbeln = @it_rodtep-vbeln
    AND zlity EQ 'RODT'.
  "+ EOC Added By Rajesh_Rathod 07.10.2023

*  BREAK pmg-bp.
  LOOP AT it_zadu INTO ls_zadu.
    v_bal1 = ls_zadu-zairno1.
    v_bal2 = ls_zadu-lrno.
    v_dbstk = v_bal1 + v_bal2.
    ls_zadu-bal = v_dbstk.
    ls_zadu-v_rate = ls_zadu-text_chrg  * ls_zadu-zspex.
    MODIFY it_zadu FROM ls_zadu INDEX sy-tabix.
  ENDLOOP.
***************************adding additonal fields*****************************************
  LOOP AT it_zadu INTO ls_zadu.
    ls_tab-vbeln = ls_zadu-vbeln.
    ls_tab-bukrs = ls_zadu-bukrs.
    APPEND ls_tab TO itab.
  ENDLOOP.

  SORT itab BY vbeln.

  IF NOT itab[] IS INITIAL.
    SELECT bukrs belnr bldat xblnr
      FROM bkpf INTO CORRESPONDING FIELDS OF TABLE it_bkpf
      FOR ALL ENTRIES IN itab
      WHERE xblnr = itab-vbeln
      AND bukrs = itab-bukrs.
  ENDIF.

  IF NOT it_bkpf[] IS INITIAL.
    SELECT bukrs belnr augbl bschl shkzg dmbtr hkont
      FROM bseg AS a
*      LEFT OUTER JOIN bkpf as b on a~belnr = b~belnr AND a~bukrs = b~bukrs
      INTO CORRESPONDING FIELDS OF TABLE it_bseg
      FOR ALL ENTRIES IN it_bkpf
      WHERE
      bukrs = it_bkpf-bukrs
      AND belnr = it_bkpf-belnr
*      AND hkont eq lv_hkont.
      AND
      bschl IN ('40','50')
      AND shkzg IN ('S','H').
  ENDIF.

*  SELECT a~bukrs a~belnr b~bldat b~xblnr a~augbl a~bschl a~shkzg a~dmbtr a~hkont
*    FROM it_bseg[] as a
*    INNER JOIN bkpf as b on a~belnr = b~belnr AND a~bukrs = b~bukrs
*    INTO CORRESPONDING FIELDS OF TABLE it_bseg1
*    WHERE bschl IN ('40','50')
*      AND shkzg IN ('S','H').

  LOOP AT it_bkpf INTO ls_bkpf.
    READ TABLE it_bseg INTO ls_bseg WITH KEY belnr = ls_bkpf-belnr bukrs = ls_bkpf-bukrs.
    IF sy-subrc = 0.
      ls_bseg-xblnr = ls_bkpf-xblnr.
      ls_bseg-bldat = ls_bkpf-bldat.
      MODIFY it_bseg FROM ls_bseg TRANSPORTING xblnr bldat WHERE belnr = ls_bkpf-belnr AND bukrs = ls_bkpf-bukrs.
    ENDIF.
  ENDLOOP.

  SORT it_bkpf BY xblnr.
  SORT it_bseg BY belnr.


  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = lv_hkont
    IMPORTING
      output = lv_hkont.

  DELETE it_bseg WHERE hkont <> lv_hkont.

  it_bseg_40[] = it_bseg_50[] = it_bseg[].

  DELETE it_bseg_40 WHERE bschl = '50' AND shkzg = 'H'.
  DELETE it_bseg_50 WHERE bschl = '40' AND shkzg = 'S'.



  LOOP AT it_zadu INTO ls_zadu.
    ls_final-vbeln    = ls_zadu-vbeln.
    ls_final-bukrs    = ls_zadu-bukrs.
    ls_final-fkdat    = ls_zadu-fkdat.
    ls_final-zload    = ls_zadu-zload.
    ls_final-bezei    = ls_zadu-bezei.
    ls_final-zsbno    = ls_zadu-zsbno.
    ls_final-zsbdat   = ls_zadu-zsbdat.
    ls_final-edbka    = ls_zadu-edbka.
**    ls_final-edbka = ls_zadu-LRNO.
    ls_final-dbksb    = ls_zadu-dbksb.
    ls_final-scr1     = ls_zadu-scr1.
    ls_final-scrd1    = ls_zadu-scrd1.
    ls_final-scra1    = ls_zadu-scra1.
    ls_final-dtc1     = ls_zadu-dtc1.
    ls_final-ddno1    = ls_zadu-ddno1.
    ls_final-dddt1    = ls_zadu-dddt1.
    ls_final-bdbk1    = ls_zadu-bdbk1.
*    ls_final-suca1 = ls_zadu-suca1.
*    ls_final-suca1 = ls_zadu-lrno.   "+ added By Rajesh_Rathod on 30.09.23  " Commited on 07.10.23
    ls_final-sucd      = ls_zadu-sucd.
    ls_final-sucfn     = ls_zadu-sucfn.
    ls_final-sucfd     = ls_zadu-sucfd.

    ls_final-scr2      = ls_zadu-scr2.
    ls_final-scrd2     = ls_zadu-scrd2.
    ls_final-scra2     = ls_zadu-scra2.
    ls_final-dtc2      = ls_zadu-dtc2.
    ls_final-ddno2     = ls_zadu-ddno2.
    ls_final-dddt2     = ls_zadu-dddt2.
    ls_final-bdbk2     = ls_zadu-bdbk2.
    ls_final-scr3      = ls_zadu-scr3.
    ls_final-scrd3     = ls_zadu-scrd3.
    ls_final-scra3     = ls_zadu-scra3.
    ls_final-dtc3      = ls_zadu-dtc3.
    ls_final-ddno3     = ls_zadu-ddno3.
    ls_final-dddt3     = ls_zadu-dddt3.
    ls_final-bdbk3     = ls_zadu-bdbk3.
    ls_final-zairno1   = ls_zadu-zairno1.
    ls_final-zairdat1  = ls_zadu-zairdat1.
    ls_final-text_chrg = ls_zadu-text_chrg.
    ls_final-lrno      = ls_zadu-lrno.
    ls_final-lrdt      = ls_zadu-lrdt.
    ls_final-zspex     = ls_zadu-zspex.
    ls_final-modbdate  = ls_zadu-modbdate.
    ls_final-arktx     = ls_zadu-arktx.
    ls_final-ntgew     = ls_zadu-ntgew.
    ls_final-zspfob    = ls_zadu-zspfob * ls_zadu-zspex.
    ls_final-zdbrate   = ls_zadu-zdbrate.
    ls_final-zlity     = ls_zadu-zlity.

    "+ BOC Added By Rajesh_Rathod on 05.10.2023
    READ TABLE it_rodtep INTO DATA(wa_rodtep)
                         WITH KEY vbeln = ls_zadu-vbeln.
    IF sy-subrc = 0.
      ls_final-zrodtep = wa_rodtep-zdbrate.
    ENDIF.
    "+ EOC Added By Rajesh_Rathod on 05.10.2023

    "+ BOC Added By Rajesh_Rathod on 07.10.2023
    READ TABLE it_rodtep_amt INTO DATA(wa_rodtep_amt)
                             WITH KEY vbeln = ls_zadu-vbeln.
    IF sy-subrc = 0.
*      ls_final-suca1 = wa_rodtep_amt-bdbk1.
      ls_final-suca1 = wa_rodtep_amt-EDBKA.             "+ BOC changes on 16.03.2024 by Rajesh_Rathod
    ENDIF.
    "+ EOC Added By Rajesh_Rathod on 07.10.2023

    APPEND ls_final TO it_final.
    CLEAR: ls_zadu, ls_final.
  ENDLOOP.



  LOOP AT it_zadu INTO ls_zadu.
    READ TABLE itab INTO ls_tab WITH KEY vbeln = ls_zadu-vbeln bukrs = ls_zadu-bukrs.
    IF sy-subrc = 0.
      LOOP AT it_bkpf INTO ls_bkpf WHERE xblnr = ls_tab-vbeln AND bukrs = ls_tab-bukrs.
        READ TABLE it_bseg_40 INTO ls_bseg_40 WITH KEY xblnr = ls_bkpf-xblnr belnr = ls_bkpf-belnr
                                                                             hkont = lv_hkont."belnr = ls_bkpf-belnr
        IF sy-subrc = 0 .
          ls_final-rdoc_num = ls_bseg_40-belnr.
          ls_final-rdoc_amt = ls_bseg_40-dmbtr.
          ls_final-rdoc_date = ls_bkpf-bldat.

          IF ls_bseg_40-augbl <> ' '.
            ls_final-pdoc_num = ls_bseg_40-augbl.
          ENDIF.
        ENDIF.
        IF ls_final IS NOT INITIAL.
          MODIFY it_final FROM ls_final TRANSPORTING rdoc_num rdoc_amt rdoc_date pdoc_num WHERE vbeln = ls_bkpf-xblnr.
          CLEAR: ls_final.
        ENDIF.

      ENDLOOP.


      READ TABLE it_final INTO ls_final1 WITH KEY vbeln = ls_tab-vbeln.
      IF sy-subrc = 0.
        IF ls_final1-pdoc_num = ' '.

          LOOP AT it_bkpf INTO ls_bkpf WHERE xblnr = ls_tab-vbeln AND bukrs = ls_tab-bukrs.
            READ TABLE it_bseg_50 INTO ls_bseg_50 WITH KEY xblnr = ls_bkpf-xblnr belnr = ls_bkpf-belnr hkont = lv_hkont."belnr = ls_bkpf-belnr
            IF sy-subrc = 0.
              ls_final-pdoc_num = ls_bseg_50-belnr.
            ENDIF.


            IF ls_final IS NOT INITIAL.
              MODIFY it_final FROM ls_final TRANSPORTING pdoc_num WHERE vbeln = ls_bkpf-xblnr."INDEX sy-tabix.
              CLEAR: ls_final.
            ENDIF.

          ENDLOOP.
        ENDIF.
      ENDIF.
    ENDIF.


  ENDLOOP.


  "+ added By Rajesh_Rathod on 30.09.23
*DELETE it_final WHERE ZAIRNO1 IS INITIAL.

  SORT it_final BY vbeln.
  DELETE ADJACENT DUPLICATES FROM it_final COMPARING vbeln.
  "+ added By Rajesh_Rathod on 30.09.23


ENDFORM.                    " GET_DATA
*&---------------------------------------------------------------------*
*&      Form  DISP_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM disp_data .

  IF NOT it_final IS INITIAL.

    PERFORM fcat USING '1'  'VBELN'     'Invoice Number' '8'.
    PERFORM fcat USING '2'  'BUKRS'     'Company Code' '13'.
    PERFORM fcat USING '3'  'FKDAT'     'Invoice Date' '10'.
    PERFORM fcat USING '4'  'POSNR'     'LORRY agent' '8'.
    PERFORM fcat USING '5'  'ZLOAD'     'Loading Place' '8'.
    PERFORM fcat USING '6'  'BEZEI'     'Ship.Type' '6'.
    PERFORM fcat USING '7'  'ZSBNO'     'Ship.bill no' '10'.
    PERFORM fcat USING '8'  'ZSBDAT'    'Ship.bill date' '10'.
    PERFORM fcat USING '9'  'EDBKA'     'Eligible Draw Back Amount' '10'.
    PERFORM fcat USING '10' 'DBKSB'     'Draw as per Ship.Bill' '10'.
    PERFORM fcat USING '11' 'SCR1'      'Scroll number1' '10'.
    PERFORM fcat USING '12' 'SCRD1'     'Scroll date1' '10'.
    PERFORM fcat USING '13' 'SCRA1'     'Draw Back Scroll Amount' '10'.
    PERFORM fcat USING '14' 'DTC1'      'Dt.of Credit in special Current Account' '10'.
    PERFORM fcat USING '15' 'DDNO1'     'Cheque/DD Number' '10'.
    PERFORM fcat USING '16' 'DDDT1'     'Cheque/DD Date' '10'.
    PERFORM fcat USING '17' 'BDBK1'     'Balance Draw Back Amount1' '10'.
*    PERFORM fcat USING '18' 'SUCA1'     'Suppli.Claim Amount1' '10'.        "+ Commited By Rajesh_Rathod on 03.10.2023
    PERFORM fcat USING '18' 'SUCA1'     'RODTEP.Claim Amount1' '10'.          "+ Added by Rajesh_Rathod on 03.10.2023
    PERFORM fcat USING '19' 'SUCD'      'Suppli.Claim Date' '10'.
    PERFORM fcat USING '20' 'SUCFN'     'Suppli.Claim File.No' '10'.
    PERFORM fcat USING '21' 'SUCFD'     'Suppli.Claim Date' '10'.
    PERFORM fcat USING '22' 'SCR2'      'Scroll number2' '10'.
    PERFORM fcat USING '23' 'SCRD2'     'Scroll date2' '10'.
    PERFORM fcat USING '24' 'SCRA2'     'Draw Back Scroll Amount2' '10'.
    PERFORM fcat USING '25' 'DTC2'      'Dt.of Credit in special Current Account2' '10'.
    PERFORM fcat USING '26' 'DDNO2'     'Cheque/DD Number2' '10'.
    PERFORM fcat USING '27' 'DDDT2'     'Cheque/DD Date2' '10'.
    PERFORM fcat USING '28' 'BDBK2'     'Balance Draw Back Amount2' '10'.
    PERFORM fcat USING '29' 'SCR3'      'Scroll number3' '10'.
    PERFORM fcat USING '30' 'SCRD3'     'Scroll date3' '10'.
    PERFORM fcat USING '31' 'SCRA3'     'Draw Back Scroll Amount3' '10'.
    PERFORM fcat USING '32' 'DTC3'      'Dt.of Credit in special Current Account3' '10'.
    PERFORM fcat USING '33' 'DDNO3'     'Cheque/DD Number' '10'.
    PERFORM fcat USING '34' 'DDDT3'     'Cheque and DD Date3' '10'.
    PERFORM fcat USING '35' 'BDBK3'     'Balance Draw Back Amount3' '10'.
    PERFORM fcat USING '36' 'ZAIRNO1'   'DBK Amt Recived' '14'.
    PERFORM fcat USING '37' 'ZAIRDAT1'  'DBK Amt Recived date' '14'.
*    PERFORM fcat USING '38' 'LRNO'     'Stax Amt Recived' '14'.                      "+ Commited By Rajesh_Rathod on 03.10.2023
    PERFORM fcat USING '38' 'LRNO'      'RODTEP Amt Recived' '14'.                    "+ Added by Rajesh_Rathod on 03.10.2023
    PERFORM fcat USING '39' 'LRDT'      'Stax Amt Recived date' '14'.
    PERFORM fcat USING '40' 'BAL'       'Total DBK+ST' '14'.
    PERFORM fcat USING '41' 'V_RATE'    'Service Tax INR' '14'.
    PERFORM fcat USING '42' 'RDOC_NUM'  'Doc Num for DBK Receivable' '14'.
    PERFORM fcat USING '43' 'RDOC_DATE' 'Date of Doc Num for DBK Receivable' '14'.
    PERFORM fcat USING '44' 'RDOC_AMT'  'DBK Amt Receivable' '14'.
    PERFORM fcat USING '45' 'PDOC_NUM'  'Doc Num for DBK Received' '14'.
    PERFORM fcat USING '46' 'MODBDATE'  'Mod. Bill Date' '15'.
    PERFORM fcat USING '47' 'ARKTX'     'Material Description' '21'.
    PERFORM fcat USING '48' 'NTGEW'     'Quantity' '9'.
    PERFORM fcat USING '49' 'ZSPFOB'    'FOB as per S/Bill' '18'.
    PERFORM fcat USING '50' 'ZDBRATE'   'DBK Rate' '9'.
    PERFORM fcat USING '51' 'ZRODTEP'   'RODTEP Rate' '13'.                           "+ Added By Rajesh_Rathod on 05.10.2023

    CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
      EXPORTING
*
        i_callback_program = sy-repid
        i_grid_title       = 'DUTY DRAW BACK REGISTER'
        it_fieldcat        = it_fcat
        i_default          = 'X'
        i_save             = 'X'
      TABLES
        t_outtab           = it_final
      EXCEPTIONS
        program_error      = 1
        OTHERS             = 2.
    IF sy-subrc <> 0.
      MESSAGE 'Data Error' TYPE 'E'.
    ENDIF.


  ENDIF.

ENDFORM.                    " DISP_DATA
*&---------------------------------------------------------------------*
*&      Form  FCAT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_1542   text
*      -->P_1543   text
*      -->P_1544   text
*      -->P_1545   text
*----------------------------------------------------------------------*
FORM fcat  USING    col_pos
                  s_fieldname
                  s_seltext
                  outputlen.

  wa_fcat-col_pos = col_pos.
  wa_fcat-fieldname = s_fieldname.
  wa_fcat-tabname = 'IT_FINAL'.
  wa_fcat-seltext_m = s_seltext.
  wa_fcat-outputlen = outputlen.

  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat.


ENDFORM.                    " FCAT
