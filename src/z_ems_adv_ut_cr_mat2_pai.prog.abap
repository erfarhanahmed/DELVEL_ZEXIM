*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3000 INPUT.

  DATA : v_exleo TYPE zexmast-exleo.
  DATA : v_waerk TYPE vbrk-waerk.


  TYPES : BEGIN OF ty_zexmast,
            curr  TYPE zexmast-curr,
            exleo TYPE zexmast-exleo,
          END OF ty_zexmast.
  DATA : it_zexmast TYPE TABLE OF ty_zexmast  .
  DATA : wa_zexmast TYPE    ty_zexmast.


*BREAK  PMG-BP.

  SELECT SINGLE waerk FROM vbrk INTO v_waerk WHERE vbeln = zadvmuth-vbeln.
  SELECT  SINGLE curr exleo
                FROM   zexmast
                INTO wa_zexmast WHERE curr = v_waerk.

  MOVE wa_zexmast-exleo TO zadvmuth-zspex.


**************************************added on 21.01.2014

  DATA : v_kwert TYPE prcd_elements-kwert, "konv-kwert,
         v_knumv TYPE vbrk-knumv.

  SELECT SINGLE knumv FROM vbrk INTO v_knumv WHERE vbeln = v_vbeln.
  SELECT SINGLE kwert FROM prcd_elements "konv
               INTO v_kwert WHERE
               knumv = v_knumv AND kschl = 'ZP11'.

  zadvmuth1-text_chrg = v_kwert .

*****************************************END ADDED
  DATA : v_augbl   TYPE bsad-augbl,
         v_augbl1  TYPE bsad-augbl,
         v_belnr   TYPE bsid-belnr,
         v_belnr_e TYPE bsid-belnr,
         v_wrbtr   TYPE bseg-wrbtr,
         v_bldat   TYPE bkpf-bldat,
         v_kursf   TYPE bkpf-kursf,
         v_gjahr   TYPE bsad-gjahr.
  TYPES : BEGIN OF ty_bsid,
            bukrs TYPE bsid-bukrs,
            gjahr TYPE bsid-gjahr,
            belnr TYPE bsid-belnr,
            wrbtr TYPE bsid-wrbtr,
            budat TYPE bsid-budat,
          END OF ty_bsid.
  DATA : it_bsid  TYPE TABLE OF ty_bsid,
         it_bseg1 TYPE TABLE OF ty_bsid,
         wa_bsid  TYPE ty_bsid.

  DATA : lv_belnr TYPE bsid-belnr,
         lv_amt   TYPE bsid-wrbtr,
         lv_gjahr TYPE bsid-gjahr.

  SELECT SINGLE augbl gjahr  INTO (v_augbl, v_gjahr) FROM bsad WHERE belnr = zadvmuth-vbeln
                                               AND bukrs = zadvmuth-bukrs.
  IF v_augbl IS NOT INITIAL.
    SELECT SINGLE augbl INTO (v_augbl1) FROM bsad WHERE belnr = v_augbl
                                                    AND bukrs = zadvmuth-bukrs
                                                    AND umsks = 'W'.
    IF v_augbl1 IS NOT INITIAL.
      CLEAR : lv_belnr, lv_gjahr.
      SELECT SINGLE belnr gjahr INTO (lv_belnr, lv_gjahr) FROM bsad WHERE belnr = v_augbl1
                                                                      AND bukrs = zadvmuth-bukrs
                                                                      AND umsks = 'W'
                                                                      AND blart = 'DA'.
      IF sy-subrc = 0.
        CLEAR : v_wrbtr, v_bldat, v_kursf.
        SELECT SINGLE bldat kursf INTO (v_bldat, v_kursf) FROM bkpf WHERE belnr = lv_belnr
                                                                    AND bukrs = zadvmuth-bukrs
                                                                    AND blart = 'DA'
                                                                    AND gjahr = lv_gjahr.

        SELECT SINGLE wrbtr INTO (v_wrbtr) FROM bseg WHERE belnr     = lv_belnr
                                                       AND bukrs     = zadvmuth-bukrs
                                                       AND gjahr     = lv_gjahr
*                                                 and buzei     = '001'
                                                       AND bschl     = '40'.
        zadvmuth-zbramt   = v_wrbtr.
        zadvmuth-zrvdat2  = v_bldat.
        zadvmuth-zbr_rate = v_kursf.

      ENDIF.

    ELSE.
      CLEAR : v_belnr_e.
      SELECT SINGLE belnr INTO (v_belnr_e) FROM bsad WHERE belnr = v_augbl
                                                   AND bukrs = zadvmuth-bukrs
                                                   AND gjahr = v_gjahr
                                                   AND hkont = '0023430010'.
      IF v_belnr_e IS INITIAL.
        SELECT SINGLE bldat kursf INTO (v_bldat, v_kursf) FROM bkpf WHERE belnr = v_augbl
                                                                      AND bukrs = zadvmuth-bukrs
                                                                      AND blart = 'DZ'
                                                                      AND gjahr = v_gjahr.
        IF sy-subrc = 0.
          SELECT SINGLE wrbtr INTO (v_wrbtr) FROM bseg     WHERE belnr = v_augbl
                                                            AND bukrs = zadvmuth-bukrs
                                                            AND gjahr = v_gjahr
                                                            AND buzei = '001'
                                                            AND bschl = '40'.
          zadvmuth-zbramt   = V_wrbtr.
          zadvmuth-zrvdat2  = V_bldat.
          zadvmuth-zbr_rate = V_kursf.
        ELSE.
          SELECT bukrs gjahr belnr wrbtr budat FROM bsad  INTO CORRESPONDING FIELDS OF TABLE
                                                         it_bsid WHERE augbl = v_augbl
                                                                   AND bukrs = zadvmuth-bukrs
*                                                          and gjahr = v_gjahr
                                                                   AND blart = 'DZ'
                                                                   AND umsks = 'A'.
*                                               and wrbtr = v_wrbtr.
          IF it_bsid IS NOT INITIAL.
            SELECT bukrs gjahr belnr wrbtr FROM bseg  INTO CORRESPONDING FIELDS OF TABLE it_bseg1
                                       FOR ALL ENTRIES IN it_bsid WHERE belnr = it_bsid-belnr
                                                                    AND bukrs = it_bsid-bukrs
                                                                    AND gjahr = it_bsid-gjahr
                                                                    AND buzei = '001'
                                                                    AND bschl = '40'.
          ENDIF.
          IF sy-subrc = 0.
            SORT it_bsid BY budat.
            LOOP AT it_bseg1 INTO wa_bsid.
              zadvmuth-zbramt   =  zadvmuth-zbramt + wa_bsid-wrbtr.

              CLEAR : wa_bsid, lv_belnr, lv_gjahr.
            ENDLOOP.
            LOOP AT it_bsid INTO wa_bsid.
              zadvmuth-zbramt   =  zadvmuth-zbramt + wa_bsid-wrbtr.
              lv_belnr = wa_bsid-belnr.
              lv_gjahr = wa_bsid-gjahr.

              AT LAST.
                SELECT SINGLE bldat kursf INTO (v_bldat, v_kursf) FROM bkpf WHERE belnr = lv_belnr
                                                                              AND bukrs = zadvmuth-bukrs
                                                                              AND blart = 'DZ'
                                                                              AND gjahr = lv_gjahr.
                zadvmuth-zrvdat2  = V_bldat.
                zadvmuth-zbr_rate = V_kursf.
                CLEAR : v_bldat , v_kursf.
              ENDAT.
              CLEAR : wa_bsid, lv_belnr, lv_gjahr.
            ENDLOOP.
          ENDIF.

        ENDIF.
      ENDIF.
    ENDIF.
  ELSE.
    SELECT SINGLE belnr INTO (v_belnr) FROM bsid WHERE belnr = zadvmuth-vbeln
                                                    AND bukrs = zadvmuth-bukrs
                                                    AND blart = 'DZ'.
    CLEAR : v_belnr_e.
    SELECT SINGLE belnr INTO (v_belnr_e) FROM bseg
                                                  WHERE vbeln = zadvmuth-vbeln
                                                  AND bukrs = zadvmuth-bukrs
                                                  AND hkont = '0023430010'.
    IF v_belnr_e IS INITIAL.
      SELECT bukrs gjahr belnr wrbtr FROM bsid INTO CORRESPONDING FIELDS OF TABLE it_bsid
                                                      WHERE vbeln = zadvmuth-vbeln
                                                       AND bukrs  = zadvmuth-bukrs
                                                       AND blart  = 'DZ'.
      IF sy-subrc = 0.

        LOOP AT it_bsid INTO wa_bsid.
          lv_belnr = wa_bsid-belnr.
          lv_amt   = wa_bsid-wrbtr.
          lv_gjahr = wa_bsid-gjahr.
          AT LAST.
            zadvmuth-zbramt   = lv_amt.
            v_augbl = lv_belnr.
            v_gjahr = lv_gjahr.
          ENDAT.
          CLEAR : wa_bsid, lv_belnr, lv_amt, lv_gjahr.
        ENDLOOP.
        SELECT SINGLE bldat kursf INTO (v_bldat, v_kursf) FROM bkpf WHERE belnr = v_augbl
                                                                    AND bukrs = zadvmuth-bukrs
                                                                    AND gjahr = v_gjahr
                                                                    AND blart = 'DZ'.
        zadvmuth-zrvdat2  = V_bldat.
        zadvmuth-zbr_rate = V_kursf.
      ENDIF.
    ENDIF.
  ENDIF.


  TYPES : BEGIN OF ty_adrc,
            addrnumber TYPE adrc-addrnumber,
            name1      TYPE adrc-name1,
          END OF ty_adrc,

          BEGIN OF ty_vbpa,
            vbeln TYPE vbpa-vbeln,
            parvw TYPE vbpa-parvw,
            adrnr TYPE vbpa-adrnr,
          END OF ty_vbpa.

  DATA : wa_adrc TYPE ty_adrc,
         wa_vbpa TYPE ty_vbpa,
         v_aub   TYPE vbrp-aubel.


  SELECT SINGLE aubel FROM vbrp INTO v_aub WHERE vbeln = zadvmuth-vbeln.

  SELECT       vbeln
                parvw
                adrnr
                FROM vbpa
                INTO wa_vbpa
                WHERE vbeln = v_aub
                AND parvw EQ 'ZH'.
  ENDSELECT.


  SELECT  addrnumber name1
         FROM
         adrc
         INTO  wa_adrc
         WHERE addrnumber EQ wa_vbpa-adrnr.
  ENDSELECT.

  MOVE wa_adrc-name1 TO zadvmuth-zcontno2.

****************************************************21.02.2014
  CASE ok_code.
    WHEN 'PICK'.
      CLEAR ok_code.
      IF tc_cursor-field = 'ZADVMUTH-VBELN'.
        SET PARAMETER ID 'VF' FIELD zadvmuth-vbeln.
        CALL TRANSACTION 'VF03' AND SKIP FIRST SCREEN.
      ENDIF.


*--when 5th tab is pressed than flag is set
*--for Long Text
    WHEN 'ZTABSTRIP_FC5'.
      v_tflag = c_1.

*--when 3rd tab is pressed than flag is set
*--for Long Text
    WHEN 'ZTABSTRIP_FC3'.
      v_tflag1 = c_1.
*----------------------------------------------------------------------*
*--Delete
*----------------------------------------------------------------------*
    WHEN 'DEL'.
      LOOP AT i_advmuti WHERE sel = 'X'.
        DELETE i_advmuti.
      ENDLOOP.

*----------------------------------------------------------------------*
*--save
*----------------------------------------------------------------------*
    WHEN 'SAVE'.
 IF ZADVMUTH-ZLITY IS INITIAL.
MESSAGE 'Please Select License Type' type 'S' DISPLAY LIKE 'E'.
CLEAR:v_answer.
ELSEIF ZADVMUTH-ZLITY IS NOT INITIAL.
v_answer = 1.
ENDIF.

*** Added On 17/01/2011
      CALL FUNCTION 'DEQUEUE_EZADVMUTH'
        EXPORTING
          mode_zadvmuth = 'E'
          mandt         = sy-mandt
          vbeln         = zadvmuth-vbeln.
*** Ended.

      CLEAR   ok_code.


      IF  zadvmuth-zlity = 'FMS'.
        IF NOT zadvmuth-zairdat IS INITIAL.
          SELECT *
          FROM zcnty
          INTO wa_zcnty
          UP TO 1 ROWS
          WHERE land1 = zadvmuth-zsland1
          AND datab <= zadvmuth-zairdat
          AND datbi >= zadvmuth-zairdat.
          ENDSELECT.
          IF NOT sy-subrc IS INITIAL.
            MESSAGE e076(zems) WITH zadvmuth-zsland1.
          ENDIF.

        ELSEIF zadvmuth-zbldat1 IS NOT INITIAL.
          SELECT *
          FROM zcnty
          INTO wa_zcnty
          UP TO 1 ROWS
          WHERE land1 = zadvmuth-zsland1
          AND datab <= zadvmuth-zbldat1
          AND datbi >= zadvmuth-zbldat1.
          ENDSELECT.
          IF NOT sy-subrc IS INITIAL.
            MESSAGE e076(zems) WITH zadvmuth-zsland1.
          ENDIF.
        ENDIF.
      ENDIF.


      PERFORM chk_tobank.
      BREAK obtdev1.
      CLEAR : v_qty,
              v_qty1.
      CLEAR   ok_code.
***aded on 09-Apr-05
      v_question = TEXT-001.
*--function module to get the confirmation whether to
*--update the application or not
*      CALL FUNCTION 'POPUP_TO_CONFIRM'
*        EXPORTING
*          titlebar       = 'Confirmation'
*          text_question  = v_question
*          text_button_1  = 'Yes'(002)
*          text_button_2  = 'No'(003)
*          default_button = '1'
*          start_column   = 25
*          start_row      = 6
*          popup_type     = 'ICON_MESSAGE_QUESTION'
*        IMPORTING
*          answer         = v_answer
*        EXCEPTIONS
*          text_not_found = 1
*          OTHERS         = 2.
*      IF sy-subrc <> 0.
*        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
*      ENDIF.

      IF v_answer = c_one.
*--when ever save button is pressed then insert the values
*--into the database.
*        IF NOT zadvmuth-zlity IS INITIAL.
**----FRESH CODE-----
*--Saving EPCG Licence attachment--*

        PERFORM save_data.

      ELSE.

*          g_ztabstrip-pressed_tab  = 'ZTABSTRIP_FC5'.
*          MESSAGE s036(zems) WITH
*            'Please Select Export Incentive Scheme'.
*
*        ENDIF.    "IF NOT zadvmuth-zlity IS INITIAL.

      ENDIF . " end of if v_answer = c_one.

*----------------------------------------------------------------------*
*--enter
*----------------------------------------------------------------------*
    WHEN 'ENTER'.
      CLEAR ok_code.
      IF v_flag = 0.
        v_flag = 1.
*--MOVING INVOICE DETAILS TO ITS CORRESPONDING
*--SCREEEN FIELDS
        MOVE wa_head-bukrs TO zadvmuth-bukrs.
        MOVE wa_head-matnr TO zadvmuth-matnr.
        MOVE wa_head-fkimg TO zadvmuth-fkimg.
        MOVE wa_head-vrkme TO zadvmuth-meins.
        MOVE wa_head-arktx TO zadvmuth-maktx.
        IF wa_head-waerk = 'USDN'.
          wa_head-netwr = wa_head-netwr / 1000.
        ENDIF.
        MOVE wa_head-netwr TO zadvmuth-netwr.
        MOVE wa_head-netwr TO zadvmuth-zbinv.
*        MOVE wa_head-inco1 TO zadvmuth-inco1.
        MOVE wa_head-zterm TO zadvmuth-zterm.
        MOVE wa_head-fkdat TO zadvmuth-fkdat.
        MOVE wa_head-posnr TO zadvmuth-posnr.
*** Commented On 17/01/2011
*        MOVE wa_head-ntgew TO zadvmuth-ntgew.
*** Ended.
        MOVE wa_head-stceg TO zadvmuth-stceg.
*--Document Date
        MOVE sy-datum TO zadvmuth-zdocdt.
*--MOVING CURRENCY TO SCREEN FIELDS OF 3004
        MOVE : wa_head-waerk TO v_waerk1,
               wa_head-waerk TO v_waerk2,
               wa_head-waerk TO v_waerk3,
               wa_head-waerk TO v_waerk4,
               wa_head-waerk TO v_waerk5,
               wa_head-waerk TO v_waerk6,
               wa_head-waerk TO v_waerk7,
               wa_head-waerk TO v_waerk8,
               'USD' TO v_usd.

        MOVE wa_head-waerk TO: v_1waerk,
                               v_2waerk,
                               v_3waerk,
                               v_4waerk,
                               v_5waerk,
                               v_6waerk.

        CLEAR wa_partner.
        READ TABLE i_partner INTO wa_partner WITH KEY parvw = 'WE'.
        SELECT SINGLE inco1 inco2 FROM knvv INTO (zadvmuth-inco1, zadvmuth-bezei)
                                              WHERE kunnr = wa_partner-kunnr
                                                AND vkorg = wa_head-vkorg
                                                AND vtweg = wa_head-vtweg
                                                AND spart = wa_head-spart.
*--FETCHING THE PAYMENT TERMS TEXT
        SELECT SINGLE text1
                 INTO zadvmuth1-vtext
                 FROM t052u
                WHERE zterm EQ zadvmuth-zterm
                  AND spras = 'EN'.

        CLEAR wa_partner.
        SELECT SINGLE vbeln
                      parvw
                      adrnr
          INTO CORRESPONDING FIELDS OF wa_partner
          FROM vbpa
         WHERE vbeln EQ v_aubel
           AND parvw EQ 'ZT'.

        IF sy-subrc IS INITIAL.
          SELECT SINGLE name1
                   FROM adrc
                   INTO zadvmuth-trsp1
                  WHERE addrnumber = wa_partner-adrnr.
        ENDIF.

        CLEAR wa_partner.
        SELECT SINGLE vbeln
                      parvw
                      adrnr
          INTO CORRESPONDING FIELDS OF wa_partner
          FROM vbpa
         WHERE vbeln EQ v_aubel
*           AND parvw EQ 'ZC'.
           AND parvw IN ('ZC', 'ZA' , 'ZD').

        IF sy-subrc IS INITIAL.
          SELECT SINGLE name1
                   FROM adrc
                   INTO zadvmuth-zcontno2
                  WHERE addrnumber = wa_partner-adrnr.
        ENDIF.

*--OVERSEAS AGENT FROM BILLING DOCUMENT
*--PARTNER FUNCTION 'ZE'
*BREAK pmg-bp.
        CLEAR wa_partner.
        SELECT SINGLE vbeln
                      parvw
                      adrnr
          INTO CORRESPONDING FIELDS OF wa_partner
          FROM vbpa
         WHERE vbeln EQ zadvmuth-vbeln
*           AND parvw = 'ZC'.
           AND parvw IN ('ZC', 'ZA' , 'ZD').

        IF sy-subrc IS INITIAL.
          CLEAR wa_bkadd.
          SELECT SINGLE name1
                        str_suppl1
                        str_suppl2
                        street
                        city1
                        country
                        post_code1
                        region
                   FROM adrc
                   INTO wa_bkadd
                  WHERE addrnumber = wa_partner-adrnr.
          IF sy-subrc IS INITIAL.
            MOVE wa_bkadd-name1        TO  zadvmuth-zaname.
            MOVE wa_bkadd-str_suppl1   TO  zadvmuth-zastreet2.
            MOVE wa_bkadd-str_suppl2   TO  zadvmuth-zastreet3.
            MOVE wa_bkadd-street       TO  zadvmuth-zastras.
            MOVE wa_bkadd-city1        TO  zadvmuth-zaort.
            MOVE wa_bkadd-post_code1   TO  zadvmuth-zapstl.
            MOVE wa_bkadd-region       TO  zadvmuth-zaregio.
            MOVE wa_bkadd-country      TO  zadvmuth-zaland1.
          ENDIF.
        ENDIF.

*--INLAND AGENT FROM BILLING DOCUMENT
*--PARTNER FUNCTION 'ZC'
        CLEAR wa_partner.
        SELECT SINGLE vbeln
                      parvw
                      adrnr
          INTO CORRESPONDING FIELDS OF wa_partner
          FROM vbpa
         WHERE vbeln EQ zadvmuth-vbeln
           AND parvw = 'ZE'.

        IF sy-subrc IS INITIAL.
          CLEAR wa_bkadd.
          SELECT SINGLE name1
                        str_suppl1
                        str_suppl2
                        street
                        city1
                        country
                        post_code1
                        region
                   FROM adrc
                   INTO wa_bkadd
                  WHERE addrnumber = wa_partner-adrnr.
          IF sy-subrc IS INITIAL.
            MOVE wa_bkadd-name1        TO  zadvmuth1-zianame.
            MOVE wa_bkadd-str_suppl1   TO  zadvmuth1-ziastreet2.
            MOVE wa_bkadd-str_suppl2   TO  zadvmuth1-ziastreet3.
            MOVE wa_bkadd-street       TO  zadvmuth1-ziastras.
            MOVE wa_bkadd-city1        TO  zadvmuth1-ziaort.
            MOVE wa_bkadd-post_code1   TO  zadvmuth1-ziapstl.
            MOVE wa_bkadd-region       TO  zadvmuth1-ziaregio.
            MOVE wa_bkadd-country      TO  zadvmuth1-zialand1.
          ENDIF.
        ENDIF.

        IF NOT v_lcnum IS INITIAL.
**       Added on 04.06.2008
          SELECT SINGLE lcnum
                        axdat
                        aidat
                 FROM akkp
                 INTO wa_akkp
                 WHERE lcnum = v_lcnum.
          IF sy-subrc = 0.
            MOVE: wa_akkp-axdat+0(8) TO zadvmuth1-lcvdt,
                  wa_akkp-aidat+0(8) TO zadvmuth1-lcodt.
          ENDIF.

**       End of addition.
*--PICKING OPENING BANK DETAILS BASED ON LCNUM
          SELECT SINGLE cadnr
                   FROM akkb
                   INTO v_cadnr
                  WHERE lcnum = v_lcnum
                    AND bafkt = 'O'.
          IF sy-subrc IS INITIAL.
            SELECT SINGLE name1
                          str_suppl1
                          str_suppl2
                          street
                          city1
                          country
                          post_code1
                          region
                     FROM adrc
                     INTO wa_bkadd
                    WHERE addrnumber = v_cadnr.
            IF sy-subrc IS INITIAL.
*              MOVE wa_bkadd-name1        TO  zadvmuth-zcname.
              MOVE wa_bkadd-str_suppl1   TO  zadvmuth-zcstreet2.
              MOVE wa_bkadd-str_suppl2   TO  zadvmuth-zcstreet3.
              MOVE wa_bkadd-street       TO  zadvmuth-zcstras.
              MOVE wa_bkadd-city1        TO  zadvmuth-zcort.
              MOVE wa_bkadd-post_code1   TO  zadvmuth-zcpstl.
              MOVE wa_bkadd-region       TO  zadvmuth-zcregio.
              MOVE wa_bkadd-country      TO  zadvmuth-zcland1.
            ENDIF.
          ENDIF.
*--PICKING NEGOTIATING BANK DETAILS BASED ON LCNUM
          CLEAR : wa_bkadd,
                  v_cadnr,
                  v_bankl,
                  v_banks.

          SELECT SINGLE cadnr
                        bankl
                        banks
                   FROM akkb
                   INTO (v_cadnr, v_bankl, v_banks)
                  WHERE lcnum = v_lcnum
                    AND bafkt = 'N'.

          IF sy-subrc IS INITIAL.
*--TELX NUMBER
            SELECT SINGLE tlx_number
              FROM adr5
              INTO zadvmuth1-znbtlx
             WHERE addrnumber = v_cadnr.

*--FOR SWIFT CODE
            SELECT SINGLE swift
              FROM bnka
              INTO zadvmuth1-znbswift
             WHERE bankl = v_bankl
               AND banks = v_banks.

            IF NOT v_cadnr IS INITIAL.
              SELECT SINGLE name1
                            str_suppl1
                            str_suppl2
                            street
                            city1
                            country
                            post_code1
                            region
                            fax_number
                       FROM adrc
                       INTO wa_bkadd
                      WHERE addrnumber = v_cadnr.
              IF sy-subrc IS INITIAL.
*                MOVE wa_bkadd-name1        TO  zadvmuth1-znbname.
*                MOVE wa_bkadd-str_suppl1   TO  zadvmuth1-znbstreet2.
*                MOVE wa_bkadd-str_suppl2   TO  zadvmuth1-znbstreet3.
*                MOVE wa_bkadd-street       TO  zadvmuth1-znbstras.
                MOVE wa_bkadd-city1        TO  zadvmuth1-znbort.
                MOVE wa_bkadd-post_code1   TO  zadvmuth1-znbpstl.
                MOVE wa_bkadd-region       TO  zadvmuth1-znbregio.
                MOVE wa_bkadd-country      TO  zadvmuth1-znbland1.
                MOVE wa_bkadd-fax_number   TO  zadvmuth1-znbfax.
              ENDIF.
            ENDIF.
          ENDIF.

          SELECT SINGLE cadnr_we
                        cadnr
            FROM akkp
            INTO (v_consad, v_re)
           WHERE lcnum = v_lcnum.
*--CONSIGNEE ADDRESS
*          break pmg-abap02.
          IF NOT v_consad IS INITIAL.
            SELECT SINGLE name1
                          str_suppl1
                          str_suppl2
                          street
                          city1
                          post_code1
                          country
                          region
              FROM adrc
              INTO wa_conadr
             WHERE addrnumber = v_consad.
            IF sy-subrc IS INITIAL.
              MOVE wa_conadr-name1      TO zadvmuth-zsname.
              MOVE wa_conadr-str_suppl1 TO zadvmuth-zstras.
              MOVE wa_conadr-str_suppl2 TO zadvmuth-zstreet3.
              MOVE wa_conadr-street     TO zadvmuth-zchnst.
              MOVE wa_conadr-city1      TO zadvmuth-zsort.
              MOVE wa_conadr-post_code1 TO zadvmuth-zspstl.
              MOVE wa_conadr-country    TO zadvmuth-zsland1.
              MOVE wa_conadr-region     TO zadvmuth-zsregio.
            ENDIF.
          ENDIF.
          IF NOT v_re IS INITIAL.
            CLEAR wa_conadr.
            SELECT SINGLE name1
                          str_suppl1
                          str_suppl2
                          street
                          city1
                          post_code1
                          country
                          region
              FROM adrc
              INTO wa_conadr
             WHERE addrnumber = v_re.
            IF sy-subrc IS INITIAL.
              MOVE wa_conadr-name1      TO zadvmuth-zbname.
              MOVE wa_conadr-str_suppl1 TO zadvmuth-zbstras.
              MOVE wa_conadr-str_suppl2 TO zadvmuth-zbstreet3.
              MOVE wa_conadr-street     TO zadvmuth-zbhnst.
              MOVE wa_conadr-city1      TO zadvmuth-zbort.
              MOVE wa_conadr-post_code1 TO zadvmuth-zbpstl.
              MOVE wa_conadr-country    TO zadvmuth-zbland1.
              MOVE wa_conadr-region     TO zadvmuth-zbregio.
            ENDIF.
          ENDIF.
        ENDIF.

*        ELSE.
        READ TABLE i_partner INTO wa_partner
                              WITH KEY vbeln = zadvmuth-vbeln
                                       parvw = 'WE'.
*  --MOVING CONSIGNEE DETAILS
*  -- moving street 2 and street3
*          break pmg-abap02.
        CLEAR v_consig.
        v_consig  =  wa_partner-adrnr.
        SELECT SINGLE str_suppl1
                      str_suppl2
                      street
                      city1
                 FROM adrc
                 INTO (zadvmuth-zstras,
                       zadvmuth-zstreet3,
                       zadvmuth-zchnst,
                       zadvmuth-zsort)
                 WHERE addrnumber = wa_partner-adrnr.

        IF sy-subrc IS INITIAL.
          MOVE wa_partner-kunnr      TO zadvmuth-zship.
          MOVE wa_partner-name1      TO zadvmuth-zsname.
          MOVE wa_partner-pstlz      TO zadvmuth-zspstl.
          MOVE wa_partner-land1      TO zadvmuth-zsland1.
          MOVE wa_partner-regio      TO zadvmuth-zsregio.
        ENDIF.

        READ TABLE i_partner INTO wa_partner
                          WITH KEY vbeln = zadvmuth-vbeln
*** Added On 13/01/2011
*                                       parvw = 'RE'.
                                     parvw = 'AG'.
*** Ended
*-- MOVING (Sold)BILL TO PARTY DETAILS
*-- moving street 2 and street3
*          IF v_consig NE wa_partner-adrnr.
        SELECT SINGLE str_suppl1
                      str_suppl2
                      street
                      city1
                 FROM adrc
                 INTO (zadvmuth-zbstras,
                       zadvmuth-zbstreet3,
                       zadvmuth-zbhnst,
                       zadvmuth-zbort)
                 WHERE addrnumber = wa_partner-adrnr.

        IF sy-subrc IS INITIAL.
          MOVE wa_partner-kunnr      TO zadvmuth-zbill.
          MOVE wa_partner-name1      TO zadvmuth-zbname.
          MOVE wa_partner-pstlz      TO zadvmuth-zbpstl.
          MOVE wa_partner-land1      TO zadvmuth-zbland1.
          MOVE wa_partner-regio      TO zadvmuth-zbregio.
        ENDIF.
*        ENDIF.
*        ENDIF.

*--TO GET THE SHIPPING MODE AUTOMATICALLY
        SELECT SINGLE vbeln
                      posnr
                      aubel
                      aupos
                 FROM vbrp
                 INTO wa_ship
                WHERE vbeln = zadvmuth-vbeln.
*        IF sy-subrc IS INITIAL.
*          SELECT SINGLE vsart
*                   FROM vbkd
*                   INTO zadvmuth-zshtyp
*                  WHERE vbeln = wa_ship-aubel
*                    AND posnr = wa_ship-aupos.
*        ENDIF.

*--TO GET TOTAL CUBIC METERS
        IF NOT zadvmuth-vbeln IS INITIAL.
          CLEAR zadvmuth-zcbm.
          SELECT vbeln
                 totvol
            FROM zqdr
            INTO TABLE it_zqdr
           WHERE invoice = zadvmuth-vbeln.
          IF NOT it_zqdr IS INITIAL.
            LOOP AT it_zqdr INTO wa_zqdr.
              zadvmuth-zcbm = zadvmuth-zcbm + wa_zqdr-totvol.
              CLEAR wa_zqdr.
            ENDLOOP.
          ENDIF.
        ENDIF.
      ENDIF.      "IF v_flag = 0.

      IF v_flag = c_1.
        zadvmuth-total = zadvmuth-brgew * zadvmuth-rate.
        zadvmuth-zbfob = ( zadvmuth-zbinv + zadvmuth-zbinv2 +
                           zadvmuth-zbinv3 + zadvmuth-zbinv4 )
                       - ( zadvmuth-zbfrt + zadvmuth-zbins +
                           zadvmuth-zbcomm + zadvmuth-zbdis )
                       .
        IF zadvmuth1-modinvamt IS NOT INITIAL.
          zadvmuth-zspfob = zadvmuth1-modinvamt - ( zadvmuth-zspfrt +
                             zadvmuth-zspin + zadvmuth-zspcom +
                             zadvmuth-zspdis )
                             - ( zadvmuth-tstchg + zadvmuth-fincst +
                             zadvmuth-pckchg + zadvmuth-ddelchg +
                             zadvmuth-regchg + zadvmuth-zduty ). "+ zadvmuth1-text_chrg ).
        ELSE.
          zadvmuth-zspfob = zadvmuth-netwr - ( zadvmuth-zspfrt +
                             zadvmuth-zspin + zadvmuth-zspcom +
                             zadvmuth-zspdis )
                             - ( zadvmuth-tstchg + zadvmuth-fincst +
                             zadvmuth-pckchg + zadvmuth-ddelchg +
                             zadvmuth-regchg + zadvmuth-zduty ). "+ zadvmuth1-text_chrg ).
        ENDIF.
*        zadvmuth-zspfob = zadvmuth-netwr - ( zadvmuth-zspfrt +
*                           zadvmuth-zspin + zadvmuth-zspcom +
*                           zadvmuth-zspdis )
*                           - ( zadvmuth-tstchg + zadvmuth-fincst +
*                           zadvmuth-pckchg + zadvmuth-ddelchg +
*                           zadvmuth-regchg + zadvmuth-zduty ).
      ENDIF.
*--TO GET THE EXCHANGE RATE FROM MASTER(SHIPPING DETAILS)
      IF NOT zadvmuth-lexpdt IS INITIAL.
        IF v_ledt = 0.
          CLEAR : it_exch,
                  wa_exch.
          v_ledt = 1.
          SELECT vfrdt
                 exleo
            FROM zexmast
            INTO TABLE it_exch
           WHERE curr = wa_head-waerk
             AND vfrdt LE zadvmuth-lexpdt.
          IF sy-subrc IS INITIAL.
            IF NOT it_exch IS INITIAL.
              SORT it_exch BY vfrdt DESCENDING.
              READ TABLE it_exch INTO wa_exch INDEX 1.
              MOVE wa_exch-exleo TO zadvmuth-zspex.
            ENDIF.
          ELSE.
*--TO GET EXCHANGE RATE FROM STANDARD SAP
            CLEAR : it_exch,
                    wa_exch,
                    v_date1,
                    v_fin.

            SELECT gdatu
                   ukurs
              FROM tcurr
              INTO TABLE it_exch_t
             WHERE kurst = 'EXP'
               AND fcurr = wa_head-waerk
               AND tcurr = 'INR'.
*               AND GDATU EQ V_DATE.

            LOOP AT it_exch_t INTO wa_exch_t.

              CALL FUNCTION 'CONVERSION_EXIT_INVDT_OUTPUT'
                EXPORTING
                  input  = wa_exch_t-gdatu
                IMPORTING
                  output = v_date1.

              CONCATENATE v_date1+6(4) v_date1+3(2) v_date1+0(2)
              INTO v_fin.
              MOVE v_fin TO wa_exch-vfrdt.
              MOVE wa_exch_t-ukurs TO wa_exch-exleo.
              APPEND wa_exch TO it_exch.
              CLEAR wa_exch.
            ENDLOOP.

            IF NOT it_exch IS INITIAL.
              DELETE it_exch WHERE vfrdt GT zadvmuth-lexpdt.
              SORT it_exch BY vfrdt DESCENDING.
              READ TABLE it_exch INTO wa_exch INDEX 1.
              MOVE wa_exch-exleo TO zadvmuth-zspex.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.

*--TO GET THE EXCHANGE RATE FROM MASTER(BRC EXCHANGE RATE)
      IF NOT zadvmuth-zbrcdt IS INITIAL.
        IF v_brdt = 0.
          CLEAR : it_exch,
                  wa_exch.
          v_brdt = 1.
          SELECT vfrdt
                 exbank
            FROM zexmast
            INTO TABLE it_exch
           WHERE curr = wa_head-waerk
             AND vfrdt LE zadvmuth-zbrcdt.
          IF sy-subrc IS INITIAL.
            IF NOT it_exch IS INITIAL.
              SORT it_exch BY vfrdt DESCENDING.
              READ TABLE it_exch INTO wa_exch INDEX 1.
              MOVE wa_exch-exleo TO zadvmuth-zbex.
            ENDIF.
          ELSE.
*--TO GET EXCHANGE RATE FROM STANDARD SAP
            CLEAR : it_exch,
                    wa_exch,
                    v_date1,
                    v_fin.

            SELECT gdatu
                   ukurs
              FROM tcurr
              INTO TABLE it_exch_t
             WHERE kurst = 'M'
               AND fcurr = wa_head-waerk
               AND tcurr = 'INR'.
*               AND GDATU EQ V_DATE.

            LOOP AT it_exch_t INTO wa_exch_t.

              CALL FUNCTION 'CONVERSION_EXIT_INVDT_OUTPUT'
                EXPORTING
                  input  = wa_exch_t-gdatu
                IMPORTING
                  output = v_date1.

              CONCATENATE v_date1+6(4) v_date1+3(2) v_date1+0(2)
              INTO v_fin.
              MOVE v_fin TO wa_exch-vfrdt.
              MOVE wa_exch_t-ukurs TO wa_exch-exleo.
              APPEND wa_exch TO it_exch.
              CLEAR wa_exch.
            ENDLOOP.

            IF NOT it_exch IS INITIAL.
              DELETE it_exch WHERE vfrdt GT zadvmuth-zbrcdt.
              SORT it_exch BY vfrdt DESCENDING.
              READ TABLE it_exch INTO wa_exch INDEX 1.
              MOVE wa_exch-exleo TO zadvmuth-zbex.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.

*--TO GET THE EXCHANGE RATE FROM MASTER
*--(BRC EXCHANGE RATE OTHER TAHN USD)
      IF wa_head-waerk NE 'USD'.
        IF NOT zadvmuth-zbrcdt IS INITIAL.
*--TO GET EXCHANGE RATE FROM STANDARD SAP
          IF v_otdt = 0.
            CLEAR : it_exch,
                    wa_exch.
            v_otdt = 1.

            CLEAR : it_exch,
                    wa_exch,
                    v_date1,
                    v_fin.

            SELECT gdatu
                   ukurs
              FROM tcurr
              INTO TABLE it_exch_t
             WHERE kurst = 'M'
               AND fcurr = wa_head-waerk
               AND tcurr = 'USD'.
*               AND GDATU EQ V_DATE.

            LOOP AT it_exch_t INTO wa_exch_t.

              CALL FUNCTION 'CONVERSION_EXIT_INVDT_OUTPUT'
                EXPORTING
                  input  = wa_exch_t-gdatu
                IMPORTING
                  output = v_date1.

              CONCATENATE v_date1+6(4) v_date1+3(2) v_date1+0(2)
              INTO v_fin.
              MOVE v_fin TO wa_exch-vfrdt.
              MOVE wa_exch_t-ukurs TO wa_exch-exleo.
              APPEND wa_exch TO it_exch.
              CLEAR wa_exch.
            ENDLOOP.

            IF NOT it_exch IS INITIAL.
              DELETE it_exch WHERE vfrdt GT zadvmuth-zbrcdt.
              SORT it_exch BY vfrdt DESCENDING.
              READ TABLE it_exch INTO wa_exch INDEX 1.
              MOVE wa_exch-exleo TO zadvmuth-usexrt.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.
      zadvmuth-zbfobusd = zadvmuth-usexrt * zadvmuth-zbfob.
      v_amtinr  = zadvmuth-zbinv * zadvmuth-zbex.
*--Added for multiple currencies in BRC Tab
      v_amtinr2 = zadvmuth-zbinv2 * zadvmuth-zbex2.
      v_amtinr3 = zadvmuth-zbinv3 * zadvmuth-zbex3.
      v_amtinr4 = zadvmuth-zbinv4 * zadvmuth-zbex4.
*--end of addition
*      v_frtinr  = zadvmuth-zbfrt * zadvmuth-zbfrt1.
*      v_insinr  = zadvmuth-zbins * zadvmuth-zbins1.
*      v_cominr  = zadvmuth-zbcomm * zadvmuth-zbcomm1.
*      v_disinr  = zadvmuth-zbdis * zadvmuth-zbdis1.
*      v_fobinr  = ( v_amtinr + v_amtinr2 + v_amtinr3 + v_amtinr4 ) -
*                  ( v_frtinr + v_insinr + v_cominr + v_disinr ) .
**                  ( V_TSTCHG + V_FINCST + V_DELCHG + V_REGCHG +
**                  V_PCKCHG + V_DUTY ).

*--- New Code Added on 07-07-2014 by Santosh
      IF zadvmuth-zbfrt IS NOT INITIAL AND
         zadvmuth-zbfrt1 IS NOT INITIAL.
        v_frtinr  = zadvmuth-zbfrt * zadvmuth-zbfrt1.
      ENDIF.
      IF zadvmuth-zbins IS NOT INITIAL AND
             zadvmuth-zbins1 IS NOT INITIAL.
        v_insinr  = zadvmuth-zbins * zadvmuth-zbins1.
      ENDIF.
      IF zadvmuth-zbcomm  IS NOT INITIAL AND
             zadvmuth-zbcomm1 IS NOT INITIAL .
        v_cominr  = zadvmuth-zbcomm * zadvmuth-zbcomm1.
      ENDIF.
      IF zadvmuth-zbdis  IS NOT INITIAL AND
             zadvmuth-zbdis1 IS NOT INITIAL .
        v_disinr  = zadvmuth-zbdis * zadvmuth-zbdis1.
      ENDIF.
      v_fobinr  = ( v_amtinr + v_amtinr2 + v_amtinr3 + v_amtinr4 ) -
                  ( v_frtinr + v_insinr + v_cominr + v_disinr ) .
*                  ( V_TSTCHG + V_FINCST + V_DELCHG + V_REGCHG +
*                  V_PCKCHG + V_DUTY ).

*--- New Code Ended on 07-07-2014 by Santosh

      v_amtinr1 = zadvmuth-netwr * zadvmuth-zspex.
      v_frtinr1 = zadvmuth-zspfrt * zadvmuth-zspex.
      v_insinr1 = zadvmuth-zspin * zadvmuth-zspex.
      v_cominr1 = zadvmuth-zspcom * zadvmuth-zspex.
      v_disinr1 = zadvmuth-zspdis * zadvmuth-zspex.
      v_fobinr1 = zadvmuth-zspfob * zadvmuth-zspex.

* code added by ravi kiran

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
* end of addition

      v_tstchg  = zadvmuth-tstchg  * zadvmuth-zspex.
      v_fincst  = zadvmuth-fincst  * zadvmuth-zspex.
      v_pckchg  = zadvmuth-pckchg  * zadvmuth-zspex.
      v_delchg  = zadvmuth-ddelchg  * zadvmuth-zspex.
      v_regchg  = zadvmuth-regchg  * zadvmuth-zspex.
      v_duty    = zadvmuth-zduty   * zadvmuth-zspex.


      zadvmuth1-bdbk1 = zadvmuth1-edbka - zadvmuth1-scra1.
      zadvmuth1-bdbk2 = zadvmuth1-bdbk1 - zadvmuth1-scra2.
      zadvmuth1-bdbk3 = zadvmuth1-bdbk2 - zadvmuth1-scra3.

*----------------------------------------------------------------------*
*--back
*----------------------------------------------------------------------*
    WHEN 'BACK'.
*--WHEN BACK BUTTON IS PRESSED
      CLEAR ok_code.

*---releasing the lock on document number
      CALL FUNCTION 'DEQUEUE_EVVBRKE'
        EXPORTING
          mode_vbrk = 'X'
          mandt     = sy-mandt
          vbeln     = zadvmuth-vbeln.

      LEAVE TO SCREEN 0.

*----------------------------------------------------------------------*
*--clear
*----------------------------------------------------------------------*
    WHEN 'CLEAR'.

*---releasing the lock on document number
      CALL FUNCTION 'DEQUEUE_EVVBRKE'
        EXPORTING
          mode_vbrk = 'X'
          mandt     = sy-mandt
          vbeln     = zadvmuth-vbeln.

      PERFORM clear_data.
      g_ztabstrip-pressed_tab  = 'ZTABSTRIP_FC1'.

*----------------------------------------------------------------------*
*--lic
*----------------------------------------------------------------------*

    WHEN 'LIC'.
      CLEAR ok_code.
      REFRESH : i_licences.

      CLEAR wa_licences.
      CALL SCREEN '3010' STARTING AT 05 10 ENDING AT 140 22.

*----------------------------------------------------------------------*
*--conv
*----------------------------------------------------------------------*
*--when to local button is pressed in screen brc details tab
    WHEN 'CONV'.
      CLEAR ok_code.
      CLEAR : v_amtinr,
*--Added for multiple currencies in BRC Tab
              v_amtinr2,
              v_amtinr3,
              v_amtinr4,
*--end of addition
              v_frtinr,
              v_insinr,
              v_cominr,
              v_disinr,
              v_fobinr.

      v_amtinr  = zadvmuth-zbinv * zadvmuth-zbex.
*--Added for multiple currencies in BRC Tab
      v_amtinr2 = zadvmuth-zbinv2 * zadvmuth-zbex2.
      v_amtinr3 = zadvmuth-zbinv3 * zadvmuth-zbex3.
      v_amtinr4 = zadvmuth-zbinv4 * zadvmuth-zbex4.
*--end of addition
      v_frtinr  = zadvmuth-zbfrt * zadvmuth-zbfrt1.
      v_insinr  = zadvmuth-zbins * zadvmuth-zbins1.
      v_cominr  = zadvmuth-zbcomm * zadvmuth-zbcomm1.
      v_disinr  = zadvmuth-zbdis * zadvmuth-zbdis1.
      v_fobinr  = ( v_amtinr + v_amtinr2 + v_amtinr3 + v_amtinr4 ) -
                  ( v_frtinr + v_insinr + v_cominr + v_disinr ).

*----------------------------------------------------------------------*
*--conv1
*----------------------------------------------------------------------*
*--when to convert to local button in shipping details tab is pressed
    WHEN 'CONV1'.
      CLEAR : ok_code,
              v_amtinr1,
              v_frtinr1,
              v_insinr1,
              v_cominr1,
              v_disinr1,
              v_fobinr1.

*      v_amtinr1 = zadvmuth-netwr * zadvmuth-zspex.
*      v_frtinr1 = zadvmuth-zspfrt * zadvmuth-zspex.
*      v_insinr1 = zadvmuth-zspin * zadvmuth-zspex.
*      v_cominr1 = zadvmuth-zspcom * zadvmuth-zspex.
*      v_disinr1 = zadvmuth-zspdis * zadvmuth-zspex.
*      v_fobinr1 = zadvmuth-zspfob * zadvmuth-zspex.

* code added by ravi kiran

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
* end of addition

      v_tstchg  = zadvmuth-tstchg  * zadvmuth-zspex.
      v_fincst  = zadvmuth-fincst  * zadvmuth-zspex.
      v_pckchg  = zadvmuth-pckchg  * zadvmuth-zspex.
      v_delchg  = zadvmuth-ddelchg  * zadvmuth-zspex.
      v_regchg  = zadvmuth-regchg  * zadvmuth-zspex.
      v_duty    = zadvmuth-zduty   * zadvmuth-zspex.

      zadvmuth-zspfob = zadvmuth-netwr - ( zadvmuth-zspfrt +
                             zadvmuth-zspin + zadvmuth-zspcom +
                             zadvmuth-zspdis )
                             - ( zadvmuth-tstchg + zadvmuth-fincst +
                             zadvmuth-pckchg + zadvmuth-ddelchg +
                             zadvmuth-regchg + zadvmuth-zduty ).
      v_fobinr1 = zadvmuth-zspfob * zadvmuth-zspex.

*----------------------------------------------------------------------*
*--ZTABSTRIP_FC6
*----------------------------------------------------------------------*
*--with out assigning licence scheme the user is not allowed
*-- to go to the attachment screen.
    WHEN 'ZTABSTRIP_FC6'.
      IF zadvmuth-zlity = ' '.
        g_ztabstrip-pressed_tab  = 'ZTABSTRIP_FC5'.
        MESSAGE s037(zems) WITH
        'Please Enter Export Incenctive Scheme'.

      ENDIF.

    WHEN OTHERS.
  ENDCASE.

**
***************************************added on 21.01.2014
*BREAK-POINT.
*DATA : V_KWERT TYPE KONV-KWERT,
*       V_KNUMV TYPE VBRK-KNUMV.
*
*SELECT SINGLE KNUMV FROM VBRK INTO V_KNUMV WHERE VBELN = V_VBELN.
*SELECT SINGLE KWERT FROM KONV INTO V_KWERT WHERE KNUMV = V_KNUMV AND KSCHL = 'ZP11'.
*
*ZADVMUTH1-TEXT_CHRG = V_KWERT .
**************************************END ADDED


ENDMODULE.                 " USER_COMMAND_3000  INPUT

*&SPWIZARD: INPUT MODULE FOR TS 'ZTABSTRIP'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: GETS ACTIVE TAB
MODULE ztabstrip_active_tab_get INPUT.
  ok_code = sy-ucomm.
  CASE ok_code.
    WHEN c_ztabstrip-tab1.
      g_ztabstrip-pressed_tab = c_ztabstrip-tab1.
    WHEN c_ztabstrip-tab2.
      g_ztabstrip-pressed_tab = c_ztabstrip-tab2.
    WHEN c_ztabstrip-tab3.
      g_ztabstrip-pressed_tab = c_ztabstrip-tab3.
    WHEN c_ztabstrip-tab4.
      g_ztabstrip-pressed_tab = c_ztabstrip-tab4.
    WHEN c_ztabstrip-tab5.
      g_ztabstrip-pressed_tab = c_ztabstrip-tab5.
    WHEN c_ztabstrip-tab6.
      g_ztabstrip-pressed_tab = c_ztabstrip-tab6.
    WHEN c_ztabstrip-tab7.
      g_ztabstrip-pressed_tab = c_ztabstrip-tab7.
    WHEN c_ztabstrip-tab8.
      g_ztabstrip-pressed_tab = c_ztabstrip-tab8.
    WHEN OTHERS.
*&SPWIZARD:      DO NOTHING
  ENDCASE.
ENDMODULE.                    "ZTABSTRIP_ACTIVE_TAB_GET INPUT
*&---------------------------------------------------------------------*
*&      Module  get_cursor  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_cursor INPUT.
*--to get the cursor position--*
  GET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line
               AREA  tc_cursor-area.

ENDMODULE.                 " get_cursor  INPUT
*&---------------------------------------------------------------------*
*&      Module  document_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE document_chk INPUT.
  DATA : temp_adv_vbeln TYPE vbeln.
  temp_adv_vbeln = zadvmuth-vbeln.
  IF NOT zadvmuth-vbeln IS INITIAL.

*** Added On 17/01/2011.
    CALL FUNCTION 'ENQUEUE_EZADVMUTH'
      EXPORTING
        mode_zadvmuth  = 'E'
        mandt          = sy-mandt
        vbeln          = zadvmuth-vbeln
      EXCEPTIONS
        foreign_lock   = 1
        system_failure = 2
        OTHERS         = 3.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.

*** Ended


    SELECT SINGLE waerk
           INTO f_waerk
           FROM vbrk
           WHERE vbeln = zadvmuth-vbeln.
*  populating shipment type for billdoc used in screen Shiptab
*  also filling inco2
*  NOTE ther was no filed with inco2 ref--->zadvmuth-bezei
    SELECT SINGLE aubel
                  vgbel FROM vbrp
                        INTO (v_aubel, v_vgbel)
                        WHERE vbeln = zadvmuth-vbeln.
*    break pmg-abap02.
** Added By Ramchander Rao.K on 26.10.2010
    IF NOT v_vgbel IS INITIAL.
      no_zsafi = 'X'.
      SELECT SINGLE vbeln FROM vbfa
        INTO lv_vbfa_vbeln
        WHERE vbelv = v_vgbel
        AND   vbtyp_n = 'U'. " Proforma Invoice
      IF sy-subrc = 0.
        SELECT SINGLE *
          FROM zadvmuth
          INTO zadvmuth
          WHERE vbeln = lv_vbfa_vbeln.
        gl_temp_vbeln = zadvmuth-vbeln.

        SELECT SINGLE *
           FROM zadvmuth1
           INTO zadvmuth1
           WHERE bukrs = zadvmuth-bukrs
           AND   vbeln = zadvmuth-vbeln.

        SELECT SINGLE *
        FROM zadvmuth2
        INTO zadvmuth2
        WHERE bukrs = zadvmuth-bukrs
        AND   vbeln = zadvmuth-vbeln.


        SELECT * FROM zadvitm INTO TABLE i_advitm WHERE vbeln EQ zadvmuth-vbeln.

        IF sy-subrc = 0.
          zadvmuth-vbeln = temp_adv_vbeln.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.
  SELECT SINGLE bstnk bstdk zaname FROM
                vbak INTO (zadvmuth1-bstnk,
                           zadvmuth1-bstdk,
                           zadvmuth2-ship1)
                           WHERE vbeln = v_aubel.
  SELECT a~vbeln
         b~fkart
         FROM vbrp AS a
         INNER JOIN vbrk AS b
         ON a~vbeln = b~vbeln
         INTO TABLE it_documents
         WHERE a~aubel = v_aubel.
  IF sy-subrc IS INITIAL.
    READ TABLE it_documents WITH KEY fkart = 'ZPRO'.
    IF sy-subrc IS INITIAL.
      v_proforma = it_documents-vbeln.
    ELSE.
      READ TABLE it_documents WITH KEY fkart = 'ZPST'.
      IF sy-subrc IS INITIAL.
        v_proforma = it_documents-vbeln.
      ENDIF.
    ENDIF.
    SELECT SINGLE vbeln FROM zsdtannxinv
           INTO v_vbeln1 WHERE vbeln = zadvmuth-vbeln.
    IF sy-subrc IS INITIAL.
      v_preship = v_vbeln1.
    ELSE.
      v_preship = v_proforma.
    ENDIF.
  ENDIF.


  SELECT SINGLE fkdat
                lcnum
                land1
    FROM vbrk
    INTO (v_fkdat, v_lcnum, v_land1)
   WHERE vbeln = zadvmuth-vbeln.

  MOVE v_lcnum TO zadvmuth1-fdnum.
  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = v_lcnum
    IMPORTING
      output = v_lcnum.

  PERFORM get_lc_details.
  SELECT SINGLE baanr
    FROM akkb
    INTO zadvmuth1-lcno
   WHERE lcnum = v_lcnum
     AND baanr NE space.

  SELECT SINGLE vsart FROM vbkd
                      INTO v_shtyp
                      WHERE vbeln = v_aubel.

*  SELECT SINGLE vsart inco2 FROM vbkd
*                      INTO (v_shtyp, zadvmuth-bezei)
*                      WHERE vbeln = v_aubel.

  IF sy-subrc IS INITIAL.
    MOVE v_shtyp TO zadvmuth-zshtyp.
    READ TABLE it_shiptyp INTO wa_shiptyp WITH KEY vsart = v_shtyp.
    IF sy-subrc IS INITIAL.
      MOVE wa_shiptyp-bezei TO t173t-bezei.
    ELSE.
      CLEAR t173t.
    ENDIF.
  ELSE.
    CLEAR:  v_shtyp,
            zadvmuth-zshtyp.
  ENDIF.
* end of populating shipment type for billdoc used in screen Shiptab

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = zadvmuth-vbeln
    IMPORTING
      output = zadvmuth-vbeln.

  SELECT SINGLE vbeln
           FROM zadvmuth
           INTO v_vbeln
          WHERE vbeln EQ zadvmuth-vbeln
*          AND ZLITY IN ('DBK' , 'RODT').  "+BOC Added by Rajesh_rathod on 25.09.23
          AND zlity IN ('DBK').  "+BOC Added by Rajesh_rathod on 25.09.23

*IF sy-dbcnt = 2.
  IF sy-subrc IS INITIAL.
    SELECT SINGLE vbeln
         FROM zadvmuth
         INTO v_vbeln
        WHERE vbeln EQ zadvmuth-vbeln
*          AND ZLITY IN ('DBK' , 'RODT').  "+BOC Added by Rajesh_rathod on 25.09.23
        AND zlity IN ('RODT').  "+BOC Added by Rajesh_rathod on 25.09.23

    IF sy-subrc = 0.
      MESSAGE e024(zems).
    ENDIF.

  ENDIF.


*---For Shipment Details
* Added By Raghuveer
  SELECT SINGLE portofl
                orgin
                destination
                prtdisc
                zlifnr
                banka
                address1
                address2
                address3
                modeoftr
                ibanka
                iaddress1
                iaddress2
                iaddress3
                vtext
          FROM zsdtannxinv
          INTO (zadvmuth-zload,
               zadvmuth-zfdest,
               zadvmuth-zdest,
               zadvmuth-zpdis,
               zadvmuth-zcnf,
               zadvmuth1-znbname,
               zadvmuth1-znbstreet2,
               zadvmuth1-znbstreet3,
               zadvmuth1-znbort,
               zadvmuth1-modeoftr,
               zadvmuth1-zinbname,
               zadvmuth1-zinbstreet2,
               zadvmuth1-zinbstreet3,
               zadvmuth1-zinbort,
               zadvmuth1-vtext)
               WHERE vbeln = zadvmuth-vbeln .  "v_proforma.


  SELECT SINGLE vsslname
                precaby
                fob
                insurance
                freight
                testing
                pacing
                fcharges
                commision
                registration
          FROM zsdtannxinv
          INTO (zadvmuth-zvessel,
                zadvmuth-zpcar,
                zadvmuth-zspfob,
               zadvmuth-zspin,
               zadvmuth-zspfrt,
               zadvmuth-tstchg,
               zadvmuth-pckchg,
               zadvmuth-fincst,
               zadvmuth-zspcom,
               zadvmuth-regchg)
                WHERE vbeln = v_preship.

*    SELECT SINGLE portofl
*                  orgin
*                  destination
*                  prtdisc
*                  vsslname
*                  precaby
*                  zlifnr
**                  shpnglin1
*                  grno
*                  shipngblno
*                  ladingno
*                  grdt
*                  shinpgbildat
*                  bldate
*                  cntrno
*                  bottlesno
*                  banka
*                  address1
*                  address2
*                  address3
*                  modeoftr
*                  fob
*                  insurance
*                  freight
*                  testing
*                  pacing
*                  fcharges
*                  commision
*                  registration
*                  FROM zsdtannxinv
*                  INTO (zadvmuth-zload,
*                        zadvmuth-zfdest,
*                        zadvmuth-zdest,
*                        zadvmuth-zpdis,
*                        zadvmuth-zvessel,
*                        zadvmuth-zpcar,
*                        zadvmuth-zcnf,
**                        zadvmuth-zsliner,
*                        zadvmuth-zgrno,
*                        zadvmuth-zsbno,
*                        zadvmuth-zblno,
*                        zadvmuth-zgrdat,
*                        zadvmuth-zsbdat,
*                        zadvmuth-zbldat,
*                        zadvmuth-zcontno,
*                        zadvmuth-zbselno,
*                        zadvmuth1-znbname,
*                        zadvmuth1-znbstreet2,
*                        zadvmuth1-znbstreet3,
*                        zadvmuth1-znbort,
*                        zadvmuth1-modeoftr,
*                        zadvmuth-zspfob,
*                        zadvmuth-zspin,
*                        zadvmuth-zspfrt,
*                        zadvmuth-tstchg,
*                        zadvmuth-pckchg,
*                        zadvmuth-fincst,
*                        zadvmuth-zspcom,
*                        zadvmuth-regchg)
*                  WHERE vbeln = zadvmuth-vbeln.
  zadvmuth1-zspfob1 = 'FOB Value'.
  v_modeoftr = zadvmuth1-modeoftr.
  CLEAR : zadvmuth1-modeoftr.

  DATA : v_zrvplace TYPE zadvmuth-zrvplace.

  SELECT SINGLE ablad
                FROM likp
                INTO v_zrvplace
                WHERE vbeln = v_vgbel.

  IF NOT v_zrvplace IS INITIAL.
    zadvmuth-zrvplace = v_zrvplace.
  ENDIF.

  REFRESH: i_vbeln1, i_totcar.

*    select vbeln posnr
*            from vbap
*            into corresponding fields of table i_vbeln1
*            where vbeln = v_aubel
*              and uepos eq 0.
*    select totcar
*           from zqdr
*           into table i_totcar
*           for all entries in i_vbeln1
*           where vbeln = i_vbeln1-vbeln
*             and posnr = i_vbeln1-posnr
*             and invoice = ZADVMUTH-VBELN.
*    clear v_zpacks.
*    loop at i_totcar.
*      v_zpacks = v_zpacks + i_totcar-totcar.
*    endloop.
  SELECT SUM( totcar )
         FROM zqdr
         INTO v_zpacks
         WHERE invoice = zadvmuth-vbeln.

  WRITE v_zpacks TO  zadvmuth-zpacks LEFT-JUSTIFIED.


*  end
*--validation of billing document
  CLEAR wa_head.
*  break pmg-abap02.
  SELECT SINGLE vbrk~vbeln
                vbrk~fkart
                vbrk~inco1
                vbrk~zterm
                vbrk~knumv
                vbrk~fkdat
                vbrk~waerk
                vbrk~netwr
                vbrk~bukrs
                vbrp~posnr
                vbrp~matnr
                vbrp~arktx
*                  vbrp~fkimg
                vbrp~vrkme
                vbrp~aubel
                vbrk~land1     "Added By Raghuveer N
                vbrk~stceg
                vbrk~vkorg
                vbrk~vtweg
                vbrk~spart
           INTO CORRESPONDING FIELDS OF wa_head
           FROM vbrk AS vbrk
           JOIN vbrp AS vbrp
             ON vbrk~vbeln = vbrp~vbeln
          WHERE vbrk~vbeln EQ zadvmuth-vbeln
            AND ( vbtyp = 'M' OR vbtyp = 'U' ).
*            and charg ne  ' '.
**              AND LAND1 NE 'IN'.
***--ADDED BY RAJESH ON REQUEST OF DURGA ON 13.01.2005
**              AND fkart IN ('ZF50', 'ZF51', 'ZF52', 'ZF53').

  IF NOT sy-subrc IS INITIAL.

*--if invoice is not present than error message
    MESSAGE e018(zems) WITH zadvmuth-vbeln.

  ELSE.

    IF NOT ( wa_head-fkart EQ 'ZF50'
             OR wa_head-fkart EQ 'ZF51'
             OR wa_head-fkart EQ 'ZF52'
             OR wa_head-fkart EQ 'ZF53'
             OR wa_head-fkart EQ 'ZIIW'
             OR wa_head-fkart EQ 'ZMWF'
             OR wa_head-fkart EQ 'ZSMP'
             OR wa_head-fkart EQ 'ZISW'
             OR wa_head-fkart EQ 'ZMSF'
             OR wa_head-fkart EQ 'ZPST'
             OR wa_head-fkart EQ 'ZF55'
             OR wa_head-fkart EQ 'ZF56'
             OR wa_head-fkart EQ 'ZF57'
             OR wa_head-fkart EQ 'ZF65'
             OR wa_head-fkart EQ 'ZF8E').
*Commented by Ramchander Rao.K on 25.10.2010
*        MESSAGE e019(zems) WITH zadvmuth-vbeln.
    ENDIF.
*--if invoice is not of not export type than error message

* Modified By Raghuveer.N

*      IF wa_head-fkart NE 'ZF50' AND
*         wa_head-fkart NE 'ZF51' AND
*         wa_head-fkart NE 'ZF52' AND
*         wa_head-fkart NE 'ZF53'.
    IF wa_head-bukrs EQ '1000' OR
       wa_head-bukrs EQ '3000'.
      IF wa_head-land1 EQ 'IN'.
        IF wa_head-vkorg NE '1100' AND
           wa_head-vkorg NE '1500' AND
           wa_head-vkorg NE '3100' AND
           wa_head-vkorg NE '3500'.
          MESSAGE e019(zems) WITH zadvmuth-vbeln.

        ELSE.

*  Added by Raghuveer
          IF zadvmuth-zdest IS INITIAL.
            SELECT SINGLE landx FROM t005t
                    INTO zadvmuth-zdest
                    WHERE spras = 'EN'
                      AND land1 = wa_head-land1.
          ENDIF.
          SELECT SINGLE exleo FROM zexrate
                 INTO zadvmuth-zspex
                 WHERE curr = wa_head-waerk AND
                       validfrom GE v_fkdat AND
                       validto   LE v_fkdat.

*  End

          SELECT SINGLE matgrp
                        matnr
                   INTO (v_matgrp, v_matnr1)
                   FROM zmmast
                  WHERE matnr EQ wa_head-matnr.
*NOTE need to add company code condition ---> AND  bukrs = v_bukrs.
*          break pmg-abap02.
          IF NOT sy-subrc IS INITIAL.

            MESSAGE e020(zems) WITH zadvmuth-vbeln.

          ELSE.
            CLEAR : it_prcd_elements[]."it_konv[].

            SELECT kposn
                   kschl
                   kbetr
                   kwert
                   waers
              FROM prcd_elements "konv
              INTO TABLE it_prcd_elements"it_konv
              WHERE knumv = wa_head-knumv
               AND kschl IN ('ZP07', 'ZP08', 'ZP11').

            DELETE it_prcd_elements  WHERE kposn IS INITIAL. "it_konv WHERE kposn IS INITIAL.

            CLEAR : w_prcd_elements,"w_konv,
                    zadvmuth-zspfrt,
                    zadvmuth-zspin,
                    zadvmuth1-text_chrg.
            LOOP AT it_prcd_elements INTO w_prcd_elements."it_konv INTO w_konv.
              IF  w_prcd_elements-kwert LT 0."w_konv-kwert LT 0.
*                w_konv-kwert = w_konv-kwert * -1.
                w_prcd_elements-kwert = w_prcd_elements-kwert * -1.
              ENDIF.
              CASE w_prcd_elements-kschl."w_konv-kschl.
                WHEN 'ZP07'.
                  zadvmuth-zspfrt = zadvmuth-zspfrt + w_prcd_elements-kwert." w_konv-kwert.
                WHEN 'ZP08'.
                  zadvmuth-zspin = zadvmuth-zspin + w_prcd_elements-kwert."w_konv-kwert.
                WHEN 'ZP11'.
                  zadvmuth1-text_chrg = zadvmuth1-text_chrg + w_prcd_elements-kwert." w_konv-kwert.
              ENDCASE.
              CLEAR : w_prcd_elements."w_konv.
            ENDLOOP.
*--CHECKING WHETHER HS CODE IS MAINTAINED FOR THE MATERIAL OR NOT.
*--IF NOT MAINTAINED AN ERROR MESSAGE WILL BE RAISED
***          TABLES ZHMTS.
***          CLEAR ZHMTS.
***          SELECT SINGLE *
***            FROM ZHMTS
***            INTO ZHMTS
***           WHERE MATNR = wa_head-matnr
***             AND COUNTRY = wa_head-LAND1.
***          IF NOT SY-SUBRC IS INITIAL.
***            MESSAGE 'HS Code for Materal not Maintained' type 'E'.
***          ELSE.
**--if material is maintained and its material group is not maintained
**--than error message
*        IF v_matkl EQ ' '.
*          MESSAGE e021(zems).
*        ELSE.
*          CALL FUNCTION 'ENQUEUE_EVVBRKE'
*            EXPORTING
*              mode_vbrk      = 'X'
*              mandt          = sy-mandt
*              vbeln          = zadvmuth-vbeln
*            EXCEPTIONS
*              foreign_lock   = 1
*              system_failure = 2
*              OTHERS         = 3.
*          IF sy-subrc <> 0.
*            MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
*          ENDIF.

            SELECT vbpa~vbeln
                   vbpa~parvw
                   vbpa~kunnr
                   kna1~name1
                   kna1~ort01
                   kna1~pstlz
                   kna1~regio
                   kna1~stras
                   kna1~land1
                   kna1~adrnr
              INTO CORRESPONDING FIELDS OF TABLE i_partner
              FROM vbpa AS vbpa
              JOIN kna1 AS kna1
                ON vbpa~kunnr = kna1~kunnr
             WHERE vbpa~vbeln EQ zadvmuth-vbeln
*** Added on 13.010.2011
*             AND parvw IN ('WE', 'RE').
               AND parvw IN ('WE', 'RE', 'AG').
*** Ended


            SELECT SINGLE kbetr
                     INTO v_kbetr
                     FROM prcd_elements" konv
                    WHERE knumv EQ wa_head-knumv
                      AND kposn EQ '10'
                      AND kschl EQ c_kschl.
*  Added By Raghuveer.N  on  22.04.2006
            SELECT kposn
                   kschl
                   kbetr
                   kwert
                   waers
              FROM prcd_elements "konv
              INTO TABLE i_prcd_elements "i_konv
             WHERE knumv = wa_head-knumv
               AND kschl IN ('ZP04', 'ZP05', 'ZP06', 'ZP01', 'ZCTC', 'ZASV').
*  end.

            SELECT vbrp~vbeln
                   vbrp~posnr
                   vbrp~matnr
                   vbrp~arktx
                   vbrp~fkimg
                   vbrp~meins
                   vbrp~vrkme
                   vbrp~aubel
                   vbrp~ntgew
                   vbrp~gewei
                   vbrp~brgew
                   vbrp~volum
                   vbrp~voleh
*                 quotacategory
*                 zhmts~description
                   matx1
                   matx2
                   matx3
                   stlno
                   aubel
                   aupos
                   cmpre
              INTO CORRESPONDING FIELDS OF TABLE i_invdet
              FROM
*            (
              vbrp
*           INNER JOIN zhmts
*              ON vbrp~matnr = zhmts~matnr )
*           INNER JOIN zhts
*              ON zhmts~htscode = zhts~htscode
*             AND zhmts~country = zhts~country
             INNER JOIN zmmast
                ON vbrp~matnr = zmmast~matnr
             INNER JOIN vbrk
                ON vbrp~vbeln = vbrk~vbeln
                AND vbrk~bukrs = zmmast~bukrs
             WHERE vbrk~vbeln EQ zadvmuth-vbeln  .
*             AND zhmts~country = v_land1

            SORT i_invdet BY vbeln posnr.
            CLEAR : it_vbkd[],
                    it_vbkd.
*            break pmg-abap02.
            IF NOT i_invdet IS INITIAL.
              SELECT vbeln
                     posnr
                     bstkd
*-- Shipping type is added by Ramchander Rao.K on 14.12.2010
                     vsart
                 INTO TABLE it_vbkd
                 FROM vbkd
                 FOR ALL ENTRIES IN i_invdet
               WHERE vbeln = i_invdet-aubel.
*               AND POSNR = i_invdet-AUPOS.
*-- To get the Shipping Type from T173T Table
              IF sy-subrc = 0.
                SELECT vsart bezei
                FROM t173t
                INTO TABLE it_t173t
                FOR ALL ENTRIES IN it_vbkd
                WHERE spras = 'EN'
                AND vsart = it_vbkd-vsart.
              ENDIF.
              READ TABLE it_t173t INDEX 1.
              IF sy-subrc = 0.
                MOVE : it_t173t-bezei TO v_modeoftr,
                       it_t173t-vsart TO zadvmuth1-modeoftr.
              ENDIF.
*-- End of Additions on 14.12.2010
              BREAK obtdev1.
              SELECT vbeln
                     posnr
                     charg
                     FROM lips
                     INTO TABLE i_lips
                     FOR ALL ENTRIES IN i_invdet
                     WHERE vgbel EQ i_invdet-aubel
                     AND vgpos EQ i_invdet-aupos.


              LOOP AT i_invdet INTO wa_invdet.

                PERFORM get_remarks.

*  Added by Raghuveer.N on 15.05.2006
                wa_invdet-meins = wa_invdet-vrkme.
*  End.
                READ TABLE it_vbkd WITH KEY vbeln = wa_invdet-aubel.
*                                          POSNR = wa_invdet-POSNR.
                IF sy-subrc IS INITIAL.
                  MOVE it_vbkd-bstkd TO wa_invdet-bstkd.
                ENDIF.
*  ADDED & COMMENTED BY RAGHUVEER.N ON 22.04.2006
                CLEAR w_prcd_elements."w_konv.
                READ TABLE i_prcd_elements INTO w_prcd_elements WITH KEY kposn = wa_invdet-posnr."i_konv INTO w_konv WITH KEY kposn = wa_invdet-posnr.

                wa_invdet-rate = w_prcd_elements-kbetr."w_konv-kbetr.
                wa_invdet-waerk = w_prcd_elements-waers."w_konv-waers.

*              wa_invdet-rate = wa_invdet-cmpre.
*              wa_invdet-waerk = wa_head-waerk.

*  END.
                wa_invdet-value = wa_invdet-rate * wa_invdet-fkimg.

                READ TABLE i_lips INTO wa_lips WITH KEY vbeln = v_vgbel
                                                        posnr = wa_invdet-posnr.
                IF syst-subrc IS INITIAL.
                  wa_invdet-charg = wa_lips-charg .
                ENDIF.
                PERFORM get_itemdet.

                MODIFY i_invdet FROM wa_invdet.
                wa_head-fkimg = wa_head-fkimg + wa_invdet-fkimg.
*                wa_head-ntgew = wa_head-ntgew + wa_invdet-ntgew.
                CLEAR zadvmuth-brgew.
*                zadvmuth-brgew = wa_invdet-brgew + zadvmuth-brgew.
*                zadvmuth-volum = zadvmuth-volum + wa_invdet-volum.
                MOVE: wa_invdet-gewei TO zadvmuth-gewei.
*                      wa_invdet-voleh TO zadvmuth-voleh.
              ENDLOOP.

            ENDIF.

***          ENDIF.
*        ENDIF.      "IF v_matkl EQ ' '
          ENDIF.      "IF sy-subrc IS INITIAL

        ENDIF.           "if v_fkart ne 'ZF50'
      ELSE. " Added for company code 2000
*        IF wa_head-land1 EQ 'AE'. "Commented On 27.01.2011
*        MESSAGE e019(zems) WITH zadvmuth-vbeln.
*  end
*        ELSE. "Commented On 27.01.2011
*  Added by Raghuveer
        SELECT SINGLE landx FROM t005t
                INTO zadvmuth-zdest
                WHERE spras = 'EN'
                  AND land1 = wa_head-land1.

        SELECT SINGLE exleo FROM zexrate
               INTO zadvmuth-zspex
               WHERE curr = wa_head-waerk AND
                     validfrom GE v_fkdat AND
                     validto   LE v_fkdat.

*  End
        SELECT SINGLE matgrp
                      matnr
                 INTO (v_matgrp, v_matnr1)
                 FROM zmmast
                WHERE matnr EQ wa_head-matnr.
*NOTE need to add company code condition ---> AND  bukrs = v_bukrs.

        IF NOT sy-subrc IS INITIAL.

          MESSAGE e020(zems) WITH zadvmuth-vbeln.

        ELSE.
*--CHECKING WHETHER HS CODE IS MAINTAINED FOR THE MATERIAL OR NOT.
*--IF NOT MAINTAINED AN ERROR MESSAGE WILL BE RAISED
***          TABLES ZHMTS.
***          CLEAR ZHMTS.
***          SELECT SINGLE *
***            FROM ZHMTS
***            INTO ZHMTS
***           WHERE MATNR = wa_head-matnr
***             AND COUNTRY = wa_head-LAND1.
***          IF NOT SY-SUBRC IS INITIAL.
***            MESSAGE 'HS Code for Materal not Maintained' type 'E'.
***          ELSE.
**--if material is maintained and its material group is not maintained
**--than error message
*        IF v_matkl EQ ' '.
*          MESSAGE e021(zems).
*        ELSE.


          DATA : v_enque TYPE  char1.

          IF v_enque IS INITIAL.
            CALL FUNCTION 'ENQUEUE_EVVBRKE'
              EXPORTING
                mode_vbrk      = 'X'
                mandt          = sy-mandt
                vbeln          = zadvmuth-vbeln
              EXCEPTIONS
                foreign_lock   = 1
                system_failure = 2
                OTHERS         = 3.
            IF sy-subrc <> 0.
              MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
            ELSE.
              v_enque = 'X'.
            ENDIF.
          ENDIF.

          CLEAR : it_prcd_elements[]."it_konv[].

          SELECT kposn
                 kschl
                 kbetr
                 kwert
                 waers
            FROM prcd_elements"konv
            INTO TABLE it_prcd_elements"it_konv
            WHERE knumv = wa_head-knumv
             AND  kschl IN ('ZP07', 'ZP08', 'ZP11').

          DELETE it_prcd_elements WHERE kposn IS INITIAL."it_konv WHERE kposn IS INITIAL.

          CLEAR : w_prcd_elements,"w_konv,
                  zadvmuth-zspfrt,
                  zadvmuth-zspin,
                  zadvmuth1-text_chrg.
          LOOP AT it_prcd_elements INTO w_prcd_elements."it_konv INTO w_konv.
            IF w_prcd_elements-kwert LT 0."w_konv-kwert LT 0.
              W_prcd_elements-kwert = W_prcd_elements-kwert * -1." w_konv-kwert = w_konv-kwert * -1.
            ENDIF.
            CASE W_prcd_elements-kschl."w_konv-kschl.
              WHEN 'ZP07'.
                zadvmuth-zspfrt = zadvmuth-zspfrt + w_prcd_elements-kwert." w_konv-kwert.
              WHEN 'ZP08'.
                zadvmuth-zspin = zadvmuth-zspin + w_prcd_elements-kwert."w_konv-kwert.
              WHEN 'ZP11'.
                zadvmuth1-text_chrg = zadvmuth1-text_chrg + w_prcd_elements-kwert."w_konv-kwert.
            ENDCASE.
            CLEAR : w_prcd_elements."w_konv.
          ENDLOOP.

          SELECT vbpa~vbeln
                 vbpa~parvw
                 vbpa~kunnr
                 kna1~name1
                 kna1~ort01
                 kna1~pstlz
                 kna1~regio
                 kna1~stras
                 kna1~land1
                 kna1~adrnr
            INTO CORRESPONDING FIELDS OF TABLE i_partner
            FROM vbpa AS vbpa
            JOIN kna1 AS kna1
              ON vbpa~kunnr = kna1~kunnr
           WHERE vbpa~vbeln EQ zadvmuth-vbeln
*** Added On 13.01.2011
*             AND parvw IN ('WE', 'RE').
             AND parvw IN ('WE', 'RE', 'AG').
*** Ended


          SELECT SINGLE kbetr
                   INTO v_kbetr
                   FROM prcd_elements"konv
                  WHERE knumv EQ wa_head-knumv
                    AND kposn EQ '10'
                    AND kschl EQ c_kschl.
*  Added By Raghuveer.N  on  22.04.2006
          SELECT kposn
                 kschl
                 kbetr
                 kwert
                 waers
            FROM prcd_elements" konv
            INTO TABLE i_prcd_elements"i_konv
           WHERE knumv = wa_head-knumv
             AND kschl IN ('ZP04', 'ZP05', 'ZP06', 'ZCTC', 'ZASV').
*  end.

          SELECT vbrp~vbeln
                 vbrp~posnr
                 vbrp~matnr
                 vbrp~arktx
                 vbrp~fkimg
                 vbrp~meins
                 vbrp~vrkme
                 vbrp~aubel
                 vbrp~ntgew
                 vbrp~gewei
                 vbrp~brgew
                 vbrp~volum
                 vbrp~voleh
*                 quotacategory
*                 zhmts~description
                 matx1
                 matx2
                 matx3
                 stlno
                 aubel
                 aupos
                 cmpre
            INTO CORRESPONDING FIELDS OF TABLE i_invdet
            FROM
*            (
            vbrp
*           INNER JOIN zhmts
*              ON vbrp~matnr = zhmts~matnr )
*           INNER JOIN zhts
*              ON zhmts~htscode = zhts~htscode
*             AND zhmts~country = zhts~country
           INNER JOIN zmmast
              ON vbrp~matnr = zmmast~matnr
           INNER JOIN vbrk
              ON vbrp~vbeln = vbrk~vbeln
              AND vbrk~bukrs = zmmast~bukrs
           WHERE vbrk~vbeln EQ zadvmuth-vbeln  .
*             AND zhmts~country = v_land1

          SORT i_invdet BY vbeln posnr.
          CLEAR : it_vbkd[],
                  it_vbkd.

          IF NOT i_invdet IS INITIAL.
            SELECT vbeln
                   posnr
                   bstkd
                   vsart
              FROM vbkd
              INTO TABLE it_vbkd
               FOR ALL ENTRIES IN i_invdet
             WHERE vbeln = i_invdet-aubel.
*               AND POSNR = i_invdet-AUPOS.

*-- To get the Shipping Type from T173T Table
            IF sy-subrc = 0.
              SELECT vsart bezei
              FROM t173t
              INTO TABLE it_t173t
              FOR ALL ENTRIES IN it_vbkd
              WHERE spras = 'EN'
              AND vsart = it_vbkd-vsart.
            ENDIF.
            READ TABLE it_t173t INDEX 1.
            IF sy-subrc = 0.
              MOVE : it_t173t-bezei TO v_modeoftr,
                     it_t173t-vsart TO zadvmuth1-modeoftr.
            ENDIF.
*-----END
            BREAK obtdev1.
            SELECT vbeln
                   posnr
                   charg
                   FROM lips
                   INTO TABLE i_lips
                   FOR ALL ENTRIES IN i_invdet
                   WHERE vgbel EQ i_invdet-aubel
                   AND vgpos EQ i_invdet-aupos.



            LOOP AT i_invdet INTO wa_invdet.

              PERFORM get_remarks.

*  Added by Raghuveer.N on 15.05.2006
              wa_invdet-meins = wa_invdet-vrkme.
*  End.
              READ TABLE it_vbkd WITH KEY vbeln = wa_invdet-aubel.
*                                          POSNR = wa_invdet-POSNR.
              IF sy-subrc IS INITIAL.
                MOVE it_vbkd-bstkd TO wa_invdet-bstkd.
              ENDIF.
*  ADDED & COMMENTED BY RAGHUVEER.N ON 22.04.2006
              CLEAR w_prcd_elements." w_konv.
              READ TABLE i_prcd_elements INTO w_prcd_elements WITH KEY kposn = wa_invdet-posnr."i_konv INTO w_konv WITH KEY kposn = wa_invdet-posnr.

              wa_invdet-rate = w_prcd_elements-kbetr."w_konv-kbetr.
              wa_invdet-waerk = w_prcd_elements-waers."w_konv-waers.

*              wa_invdet-rate = wa_invdet-cmpre.
*              wa_invdet-waerk = wa_head-waerk.

*  END.
              wa_invdet-value = wa_invdet-rate * wa_invdet-fkimg.

              READ TABLE i_lips INTO wa_lips WITH KEY vbeln = v_vgbel
                                                      posnr = wa_invdet-posnr.
              IF syst-subrc IS INITIAL.
                wa_invdet-charg = wa_lips-charg .
              ENDIF.
              PERFORM get_itemdet.

              MODIFY i_invdet FROM wa_invdet.
              wa_head-fkimg = wa_head-fkimg + wa_invdet-fkimg.
*                wa_head-ntgew = wa_head-ntgew + wa_invdet-ntgew.
*                CLEAR : zadvmuth-brgew.
*                zadvmuth-brgew = wa_invdet-brgew + zadvmuth-brgew.
*                zadvmuth-volum = zadvmuth-volum + wa_invdet-volum.
              MOVE: wa_invdet-gewei TO zadvmuth-gewei.
*                      wa_invdet-voleh TO zadvmuth-voleh.
            ENDLOOP.

          ENDIF.

***          ENDIF.
*        ENDIF.      "IF v_matkl EQ ' '
        ENDIF.      "IF sy-subrc IS INITIAL

*        ENDIF.           "if v_fkart ne 'ZF50' "Commented On 27.01.2011
**        Addition Ended
      ENDIF.
    ENDIF.
  ENDIF.      "IF NOT SY-SUBRC IS INITIAL
*  ENDIF.

  CLEAR: vbak.
  SELECT SINGLE vbeln
                erdat
                 FROM vbak
                 INTO (vbak-vbeln,vbak-erdat)
                WHERE vbeln EQ v_aubel.

  SELECT SINGLE * FROM zvbak
                  WHERE vbeln EQ vbak-vbeln.

  SELECT SINGLE * FROM zvbap
                  WHERE vbeln EQ vbak-vbeln.

  SELECT SINGLE banka
                address1
                address2
                address3
                address4
                notifyname11
                notifyname12
                notifyname13
                notifyname14
           FROM zsdtannxinv
           INTO  CORRESPONDING FIELDS OF zsdtannxinv
           WHERE vbeln = v_proforma.
  IF sy-subrc IS INITIAL.

*    zadvmuth-zcname = zsdtannxinv-banka .
*    zadvmuth-zcadd1 = zsdtannxinv-address1 .
*    zadvmuth-zcadd2 = zsdtannxinv-address2 .
*    zadvmuth-zcadd3 = zsdtannxinv-address3 .
*    zadvmuth-zctel = zsdtannxinv-address4 .
*    zadvmuth-znname = zsdtannxinv-notifyname11 .
*    zadvmuth-znstras = zsdtannxinv-notifyname12 .
*    zadvmuth-znstreet3 = zsdtannxinv-notifyname13.
*    zadvmuth-znhnst = zsdtannxinv-notifyname14 .
  ENDIF.

  zadvmuth1-ztfreight = 'Freight'.
  zadvmuth1-ztins = 'Insurance'.
  zadvmuth1-ztcomm = 'Commission'.
  zadvmuth1-ztdisc = 'Discount'.
  zadvmuth1-zttestc = 'Texting Charges'.
  zadvmuth1-ztficost = 'Finance Cost'.
  zadvmuth1-ztpack = 'Packing Charges'.
  zadvmuth1-ztddchar = 'Door.Del Charges'.
  zadvmuth1-ztregc = 'Registration'.
  zadvmuth1-ztduty = 'Duty'.
  zadvmuth1-text   = 'Ser. Tax Return'.
  zadvmuth1-zminv = 'X'.

  CLEAR : i_advitm,
          wa_advitm.

  DATA : v_item TYPE posnr.

  LOOP AT it_advitm1 INTO wa_advitm1.
    MOVE-CORRESPONDING wa_advitm1 TO wa_advitm.
    v_item = v_item + 10.
    wa_advitm-posnr = v_item.
    APPEND wa_advitm TO i_advitm.
  ENDLOOP.

ENDMODULE.                 " document_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  EXIT_COMMAND  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_command INPUT.
*** Added On 17/01/2011
  CALL FUNCTION 'DEQUEUE_EZADVMUTH'
    EXPORTING
      mode_zadvmuth = 'E'
      mandt         = sy-mandt
      vbeln         = zadvmuth-vbeln.
*** Ended.

  IF ok_code NE 'TBANK'.
    LEAVE TO SCREEN 0.
  ENDIF.
ENDMODULE.                 " EXIT_COMMAND  INPUT


*&---------------------------------------------------------------------*
*&      Form  CLEAR_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM clear_data.
*  CLEAR: zadvmuth,    "+ commited By Rajesh_Rathod on 20.11.2023
*         zadvmuth1,
*         zadvmuti.

  REFRESH : i_advmuti.
  CLEAR wa_mytable.
  CLEAR i_mytable.
  REFRESH: i_mytable, i_uptable, i_uplines, i_advitm.
  CLEAR wa_mytable1.
  CLEAR i_mytable1.
  REFRESH i_mytable1.
  CLEAR wa_mytable2.
  CLEAR i_mytable2.
  REFRESH i_mytable2.
  CLEAR v_flag.
  CLEAR : it_zqdr,
          wa_zqdr,
          it_exch,
          wa_exch,
          v_ledt,
          v_brdt,
          v_otdt,
          v_tflag,
          v_tflag1,
          v_nblandl1,
          v_nblandl2,
          v_ialandl1,
          v_ialandl2,
          v_landl1,
          v_landl2,
          v_landl3,
          v_landl4,
          v_landl5,
          v_landl6,
          v_landl7,
          v_landl8,
          v_landl9,
          v_landl10,
          v_frtinr,
          v_insinr,
          v_cominr,
          v_disinr,
          v_fobinr,
          v_amtinr,
          v_amtinr2,
          v_amtinr3,
          v_amtinr4,
          v_fobinr,
          rad1,
          rad2,
          rad3,
          aval,
          naval,
          sin,
          mul,
          v_markno,
          v_zcnf,
          v_fwdag,
          zvbak,
          zvbap
*          v_fkart,
          .


  CLEAR : it_zqdr,
          wa_zqdr,
          it_exch,
          wa_exch,
          v_ledt,
          v_brdt,
          v_otdt,
          wa_head.


  REFRESH : i_advmuti,
            i_advmuti1,
            i_licences.
  REFRESH : i_advmuti,
            i_advitm,
            i_brcdet,
            i_uplines,
            i_uptable,
            i_lines.
  CLEAR wa_mytable.
  CLEAR i_mytable.
  REFRESH i_mytable.
  CLEAR wa_mytable1.
  CLEAR i_mytable1.
  REFRESH i_mytable1.
  CLEAR v_flag.
ENDFORM.                    "CLEAR_DATA
*&---------------------------------------------------------------------*
*&      Form  SAVE_UPRTXT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM save_uprtxt .

  CLEAR: wa_mytable, wa_lines, i_uplines[].
  IF t_upper_txt IS NOT INITIAL.
    CALL METHOD t_upper_txt->get_text_as_r3table
      IMPORTING
        table = i_uptable.
  ENDIF.
  BREAK obtdev1.
  wa_thead-tdid       = 'ST'.
  wa_thead-tdspras    = 'E'.
  wa_thead-tdobject   = 'TEXT'.
  CONCATENATE zadvmuth-vbeln 'U' INTO wa_thead-tdname.

  LOOP AT i_uptable INTO wa_mytable.
*    CONCATENATE wa_mytable '#' INTO wa_mytable.
    wa_lines-tdline = wa_mytable.
    wa_lines-tdformat = '*'.
    APPEND wa_lines TO i_uplines.
  ENDLOOP.

  CALL FUNCTION 'SAVE_TEXT'
    EXPORTING
      client          = sy-mandt
      header          = wa_thead
      insert          = ''
      savemode_direct = ''
    TABLES
      lines           = i_uplines
    EXCEPTIONS
      id              = 1
      language        = 2
      name            = 3
      object          = 4
      OTHERS          = 5.

  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER
sy-msgno
      WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.                     " IF sy-subrc <> 0.


* Save DI Instructions text
  CLEAR: wa_mytable, wa_lines, i_dilines[].
  IF t_di_txt IS NOT INITIAL.
    CALL METHOD t_di_txt->get_text_as_r3table
      IMPORTING
        table = i_ditable.
  ENDIF.

  wa_thead-tdid       = 'ST'.
  wa_thead-tdspras    = 'E'.
  wa_thead-tdobject   = 'TEXT'.
  CONCATENATE zadvmuth-vbeln 'D' INTO wa_thead-tdname.

  LOOP AT i_ditable INTO wa_mytable.
*    CONCATENATE wa_mytable '#' INTO wa_mytable.
    wa_lines-tdline = '*'.
    wa_lines-tdline = wa_mytable.
    APPEND wa_lines TO i_dilines.
  ENDLOOP.

  CALL FUNCTION 'SAVE_TEXT'
    EXPORTING
      client          = sy-mandt
      header          = wa_thead
      insert          = ''
      savemode_direct = ''
    TABLES
      lines           = i_dilines
    EXCEPTIONS
      id              = 1
      language        = 2
      name            = 3
      object          = 4
      OTHERS          = 5.

  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
      WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.                     " IF sy-subrc <> 0.


ENDFORM.                    " SAVE_UPRTXT
*&---------------------------------------------------------------------*
*&      Form  READ_TEXT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Form  GET_ITEMDET
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_itemdet .

  DATA: wa_advitm LIKE LINE OF i_advitm.
  CLEAR: wa_advitm.

*  READ TABLE i_konv INTO w_konv WITH KEY kposn = wa_invdet-posnr
*                                         kschl = 'ZASV'.
*
*  IF sy-subrc IS INITIAL.
*    IF wa_invdet-fkimg IS NOT INITIAL.
*      wa_advitm-bill_value = w_konv-kwert.
*      wa_advitm-bill_price = w_konv-kwert / wa_invdet-fkimg.
*    ENDIF.
*  ENDIF.

  LOOP AT i_prcd_elements INTO w_prcd_elements WHERE kschl+0(3) = 'ZP0' "i_konv INTO w_konv WHERE kschl+0(3) = 'ZP0'
***  Added On 17/01/2011
                               AND kposn      = wa_invdet-posnr.
***  Ended
    IF wa_invdet-fkimg IS NOT INITIAL.
      wa_advitm-bill_value = W_prcd_elements-kwert."w_konv-kwert.
      wa_advitm-bill_price = W_prcd_elements-kwert / wa_invdet-fkimg. "w_konv-kwert / wa_invdet-fkimg.
*** Added On 17/01/2011
      it_fin-fkimg = wa_invdet-fkimg.
      it_fin-bill_price = W_prcd_elements-kbetr."w_konv-kbetr.
      it_fin-bill_value = w_prcd_elements-kwert."w_konv-kwert.
*** Ended.
    ENDIF.
    EXIT.
  ENDLOOP.

*  SELECT SINGLE mpack
*                ipack
*                netwt
*                grwt
*                tarewt
*                rweight
*                netvol
*                FROM zsafii
*                INTO (wa_advitm-mpack,
*                      wa_advitm-cartdet,
*                      wa_advitm-ntgew,
*                      wa_advitm-brgew,
*                      wa_advitm-tarwt,
*                      wa_advitm-rtgew,
*                      wa_advitm-volum)
**                WHERE vbeln EQ wa_invdet-vbeln
*                 WHERE vbeln EQ v_proforma
*                AND    posnr EQ wa_invdet-posnr.
  IF NOT no_zsafi IS INITIAL.
*    SELECT SINGLE mpack
*                  ipack
*                  netwt
*                  grwt
*                  tarewt
*                  rweight
*                  netvol
*                  no_of_pack
*                  markno
*                  description
*                  maktx
*                  FROM zsafii
*                  INTO (wa_advitm-mpack,
*                        wa_advitm-cartdet,
*                        wa_advitm-ntgew,
*                        wa_advitm-brgew,
*                        wa_advitm-tarwt,
*                        wa_advitm-rtgew,
*                        wa_advitm-volum,
*                        wa_advitm-no_of_carts,
*                        wa_advitm-mrkno,
*                        wa_advitm-description,
*                        wa_advitm-arktx)
**                WHERE vbeln EQ wa_invdet-vbeln
*                   WHERE vbeln EQ v_preship
*                     AND posnr EQ wa_invdet-posnr.

    MOVE : wa_invdet-vbeln TO wa_advitm-vbeln,
           wa_invdet-posnr TO wa_advitm-posnr,
           wa_invdet-matnr TO wa_advitm-matnr,
*         wa_invdet-ntgew TO wa_advitm-ntgew,
*         wa_invdet-brgew TO wa_advitm-brgew,
*         wa_invdet-description TO wa_advitm-description,
            wa_invdet-fkimg TO wa_advitm-fkimg,
            wa_invdet-meins TO wa_advitm-meins,
            wa_invdet-charg  TO wa_advitm-charg.
    IF wa_advitm-arktx IS INITIAL.
      MOVE :wa_invdet-arktx TO wa_advitm-arktx.
    ENDIF.
*  wa_advitm-bill_value = wa_advitm-fkimg * wa_advitm-bill_price.
    APPEND wa_advitm TO i_advitm.
    MOVE-CORRESPONDING wa_advitm TO wa_advitm1.
    COLLECT wa_advitm1 INTO it_advitm1.
*** Added On 17/01/2011
    MOVE : wa_advitm1-matnr TO it_fin-matnr.

    CLEAR it_fin-bill_price.
    COLLECT it_fin.
    CLEAR it_fin.
*** Ended.
  ENDIF.
ENDFORM.                    " GET_ITEMDET
*&---------------------------------------------------------------------*
*&      Form  CHK_TOBANK
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM chk_tobank .
  IF zadvmuth-to_bank IS NOT INITIAL.
    IF   zadvmuth-zcadd1 IS INITIAL
      OR zadvmuth-zcadd2 IS INITIAL
      OR zadvmuth-zcadd3 IS INITIAL.
*      OR zadvmuth-zctel IS INITIAL
*      OR zadvmuth-zcfax IS INITIAL
*      OR zadvmuth-zcswift IS INITIAL
*      OR zadvmuth-zcattn_per IS INITIAL.

*      MESSAGE 'Fill up the Bank Details in General Details Tab' TYPE 'E'.
    ENDIF.
  ENDIF.

  IF fl_chk IS INITIAL.
    MESSAGE 'Please go to Order Details Tab atleast once' TYPE 'E'.
  ENDIF.
ENDFORM.                    " CHK_TOBANK
*&---------------------------------------------------------------------*
*&      Module  CHNG_TXT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE chng_txt INPUT.
  REFRESH: i_mytable, i_uptable.
  IF t_editor IS NOT INITIAL.
    CALL METHOD t_editor->get_text_as_r3table
      IMPORTING
        table = i_mytable.
  ENDIF.
  IF t_upper_txt IS NOT INITIAL.
    CALL METHOD t_upper_txt->get_text_as_r3table
      IMPORTING
        table = i_uptable.
  ENDIF.
  IF t_di_txt IS NOT INITIAL.
    CALL METHOD t_di_txt->get_text_as_r3table
      IMPORTING
        table = i_ditable.
  ENDIF.
ENDMODULE.                 " CHNG_TXT  INPUT
*&---------------------------------------------------------------------*
*&      Form  SAVE_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM save_data .
  BREAK obtdev1.
  DATA : v_ati TYPE i.

  IF v_chk_epcg EQ 'X'.
    CLEAR : v_ati.
    LOOP AT i_zepcgati INTO w_zepcgati.
      v_ati = v_ati + 1.
      MOVE:  zadvmuth-vbeln   TO zepcgati-vbeln,
             sy-datum         TO zepcgati-doatt,
             w_zepcgati-zalno TO zepcgati-zalno.
      zepcgati-posnr = v_ati.
      INSERT zepcgati.
    ENDLOOP.
  ENDIF.
*--If licence type is Advance Licence type--*
  IF zadvmuth-zlity = 'ADVL' OR zadvmuth-zlity = 'DFIA'.

    IF NOT i_advmuti[] IS INITIAL.
      LOOP AT i_advmuti INTO zadvmuti.
        v_qty = v_qty + zadvmuti-fkimg.
      ENDLOOP.
      IF zadvmuth-fkimg NE v_qty.
*      IF zadvmuth-ntgew NE v_qty.
        MESSAGE s037(zems) WITH 'Invoice Quantity And Attached'
                                'Quantity Should Be Same'.
      ELSE.

        PERFORM get_matdesc.

        PERFORM fill_data.

        INSERT zadvmuth.

        IF sy-subrc IS INITIAL.
          MOVE sy-mandt TO zadvmuth1-mandt.
          MOVE zadvmuth-bukrs TO zadvmuth1-bukrs.
          MOVE zadvmuth-vbeln TO zadvmuth1-vbeln.
          IF aval = 'X'.
            zadvmuth1-cvat = 'X'.
          ELSEIF naval = 'X'.
            zadvmuth1-cvat = ''.
          ENDIF.
          INSERT zadvmuth1.

          MOVE sy-mandt TO zadvmuth2-mandt.
          MOVE zadvmuth-bukrs TO zadvmuth2-bukrs.
          MOVE zadvmuth-vbeln TO zadvmuth2-vbeln.
          INSERT zadvmuth2.

          INSERT zmatdesc FROM TABLE i_matdesc.
          INSERT zbrcdet  FROM TABLE i_ibrcdet.
          DATA : c_posnr TYPE zadvmuti-posnr.

          LOOP AT i_advmuti INTO wa_advmuti.
            c_posnr = c_posnr + 10.
            wa_advmuti-posnr = c_posnr.
            MODIFY i_advmuti FROM wa_advmuti TRANSPORTING posnr.
          ENDLOOP.
          CLEAR c_posnr.

          INSERT zadvmuti FROM TABLE i_advmuti.
          INSERT zadvitm  FROM TABLE i_advitm.
          PERFORM save_uprtxt.
*          IF sy-subrc IS INITIAL.
*---to save the long text
          PERFORM save_text1.

          PERFORM save_texts.

          PERFORM clear_data.

          CLEAR v_flag.
          MESSAGE s022(zems) WITH zadvmuth-vbeln.

*---releasing the lock on document number
          CALL FUNCTION 'DEQUEUE_EVVBRKE'
            EXPORTING
              mode_vbrk = 'X'
              mandt     = sy-mandt
              vbeln     = zadvmuth-vbeln.

          g_ztabstrip-pressed_tab  = 'ZTABSTRIP_FC1'.


        ELSE.
          MESSAGE a023(zems).
*         ENDIF.         "IF sy-subrc IS INITIAL
        ENDIF.           "IF sy-subrc IS INITIAL
      ENDIF.    "IF I_ADVMUTH-FKIMG NE V_QTY
    ELSE.
      MESSAGE s026(zems).
    ENDIF.           "IF NOT I_ADVMUTI[] IS INITIAL
  ELSE.    "  IF zadvmuth-zlity = 'ADVL'

*--If licence type is other than ADVL(advance Licene) than
*--than it is allowed to save the record without attaching licence
    PERFORM fill_datab.
    IF zadvmuth-zlity = 'RODT'. "added by Rajesh R on dated 25.09.23
      MODIFY   zadvmuth FROM    zadvmuth.
    ELSE.
      INSERT zadvmuth.
    ENDIF.


    IF sy-subrc IS INITIAL.
      MOVE sy-mandt TO zadvmuth1-mandt.
      MOVE zadvmuth-bukrs TO zadvmuth1-bukrs.
      MOVE zadvmuth-vbeln TO zadvmuth1-vbeln.
      IF aval = 'X'.
        zadvmuth1-cvat = 'X'.
      ELSEIF naval = 'X'.
        zadvmuth1-cvat = ''.
      ENDIF.


      zadvmuth1-zlity = zadvmuth-zlity.
      INSERT zadvmuth1.



      MOVE sy-mandt TO zadvmuth2-mandt.
      MOVE zadvmuth-bukrs TO zadvmuth2-bukrs.
      MOVE zadvmuth-vbeln TO zadvmuth2-vbeln.
      INSERT zadvmuth2.
*      IF NOT i_invdet IS INITIAL.
      PERFORM get_matdescb.
*      ENDIF.  "  iF NOT i_invdet IS INITIAL.

*      DATA flg TYPE i VALUE 0.

*      IF i_matdesc IS not INITIAL .  "+ BOC added by Rajesh R on 25.09.23
      LOOP AT i_matdesc INTO wa_matdesc .
*           if sy-tabix ne flg.
*        READ TABLE i_matdesc INTO wa_matdesc WITH KEY vbeln = wa_matdesc-vbeln  posnr = wa_matdesc-posnr  .
        SELECT SINGLE * FROM zmatdesc INTO wa_matdesc  WHERE bukrs =  wa_matdesc-bukrs
                                                                             AND vbeln = wa_matdesc-vbeln
                                                                             AND posnr = wa_matdesc-posnr.
        IF sy-subrc NE 0.
          INSERT zmatdesc FROM TABLE i_matdesc.

*             exit.
        ENDIF.
      ENDLOOP.
*      ENDIF.

      INSERT zbrcdet  FROM TABLE i_ibrcdet.

*      IF i_advmuti is not INITIAL.  "+ BOC added by Rajesh R on 25.09.23
      INSERT zadvmuti FROM TABLE i_advmuti.
*      ENDIF.

      LOOP AT i_advitm INTO wa_advitm.
        SELECT SINGLE * FROM zadvitm INTO wa_advitm WHERE vbeln = wa_advitm-vbeln AND
                                                          posnr = wa_advitm-posnr.
        IF sy-subrc NE 0.
          INSERT zadvitm  FROM TABLE i_advitm.
        ENDIF.
      ENDLOOP.

      PERFORM save_uprtxt.
*      IF sy-subrc IS INITIAL.
      PERFORM save_textsb.

      MESSAGE s037(zems) WITH zadvmuth-vbeln
      'Billing Document Saved'.

      PERFORM clear_data.
*---releasing the lock on document number
      CALL FUNCTION 'DEQUEUE_EVVBRKE'
        EXPORTING
          mode_vbrk = 'X'
          mandt     = sy-mandt
          vbeln     = zadvmuth-vbeln.

      g_ztabstrip-pressed_tab  = 'ZTABSTRIP_FC1'.
*      ENDIF.
    ELSE.
      MESSAGE a023(zems).
    ENDIF.         "IF sy-subrc IS INITIAl
  ENDIF.

ENDFORM.                    " SAVE_DATA
*&---------------------------------------------------------------------*
*&      Form  GET_MATDESC
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_matdesc .
  LOOP AT i_invdet INTO wa_invdet.
    MOVE : zadvmuth-bukrs        TO wa_matdesc-bukrs,
           zadvmuth-vbeln        TO wa_matdesc-vbeln,
           wa_invdet-posnr       TO wa_matdesc-posnr,
           wa_invdet-matnr       TO wa_matdesc-matnr,
           wa_invdet-arktx       TO wa_matdesc-maktx,
           wa_invdet-quotacategory TO wa_matdesc-quotacategory,
           wa_invdet-description TO wa_matdesc-description,
           wa_invdet-matx1       TO wa_matdesc-matx1,
           wa_invdet-matx2       TO wa_matdesc-matx2,
           wa_invdet-matx3       TO wa_matdesc-matx3,
           wa_invdet-stlno       TO wa_matdesc-stlno,
           wa_invdet-bstkd       TO wa_matdesc-bstkd,
           wa_invdet-rate        TO wa_matdesc-rate,
           wa_invdet-value       TO wa_matdesc-value,
           wa_invdet-waerk       TO wa_matdesc-waerk,
           wa_invdet-prposnr     TO wa_matdesc-prposnr.
    APPEND wa_matdesc TO i_matdesc.
    CLEAR : wa_invdet,
            wa_matdesc.
  ENDLOOP.
ENDFORM.                    " GET_MATDESC
*&---------------------------------------------------------------------*
*&      Form  FILL_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fill_data .

  LOOP AT i_brcdet INTO zsbrcdet.
    MOVE-CORRESPONDING zsbrcdet TO wa_ibrcdet.
    MOVE sy-mandt TO wa_ibrcdet-mandt.
    APPEND wa_ibrcdet TO i_ibrcdet.
    CLEAR : wa_ibrcdet,
            zsbrcdet.
  ENDLOOP.


  IF rad1 = 'X'.
    zadvmuth-zpsel = 'D'.
  ELSEIF rad2 = 'X'.
    zadvmuth-zpsel = 'C'.
  ELSEIF rad3 = 'X'.
    zadvmuth-zpsel = 'T'.
  ENDIF.

  IF sin = 'X'.
    zadvmuth-extp = 'X'.
  ELSEIF mul = 'X'.
    zadvmuth-extp = ''.
  ENDIF.

ENDFORM.                    " FILL_DATA
*&---------------------------------------------------------------------*
*&      Form  SAVE_TEXTS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM save_texts .
  REFRESH i_mytable1.
  REFRESH i_lines1.
  CLEAR wa_lines1.
  CLEAR wa_mytable1.
  CLEAR wa_thead.
  CLEAR v_markno.
  IF v_tflag1 EQ c_1.

    v_tflag1 = c_0.
    IF t_editor1 IS NOT INITIAL.
      CALL METHOD t_editor1->get_text_as_r3table
        IMPORTING
          table = i_mytable1.
    ENDIF.
    CONCATENATE zadvmuth-vbeln 'S' INTO v_markno.

    wa_thead-tdid       = 'ST'.
    wa_thead-tdspras    = 'E'.
    wa_thead-tdobject   = 'TEXT'.
    wa_thead-tdname     = v_markno.

    LOOP AT i_mytable1 INTO wa_mytable1.
*      CONCATENATE wa_mytable1 '#' INTO wa_mytable1.
      wa_lines1-tdline = wa_mytable1.
      APPEND wa_lines1 TO i_lines1.
    ENDLOOP.

    CALL FUNCTION 'SAVE_TEXT'
      EXPORTING
        client          = sy-mandt
        header          = wa_thead
        insert          = ''
        savemode_direct = ''
      TABLES
        lines           = i_lines1
      EXCEPTIONS
        id              = 1
        language        = 2
        name            = 3
        object          = 4
        OTHERS          = 5.

    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.                     " IF sy-subrc <> 0.

    REFRESH i_mytable2.
    REFRESH i_lines2.
    CLEAR wa_lines2.
    CLEAR wa_mytable2.
    CLEAR wa_thead.
    CLEAR v_nokind.
*---to save the long text
    IF t_editor2 IS NOT INITIAL.
      CALL METHOD t_editor2->get_text_as_r3table
        IMPORTING
          table = i_mytable2.
    ENDIF.
    CONCATENATE zadvmuth-vbeln 'N' INTO v_nokind.

    wa_thead-tdid       = 'ST'.
    wa_thead-tdspras    = 'E'.
    wa_thead-tdobject   = 'TEXT'.
    wa_thead-tdname     = v_nokind.

    LOOP AT i_mytable2 INTO wa_mytable2.
*      CONCATENATE wa_mytable2 '#' INTO wa_mytable2.
      wa_lines2-tdformat = '*'.
      wa_lines2-tdline = wa_mytable2.
      APPEND wa_lines2 TO i_lines2.
    ENDLOOP.

    CALL FUNCTION 'SAVE_TEXT'
      EXPORTING
        client          = sy-mandt
        header          = wa_thead
        insert          = ''
        savemode_direct = ''
      TABLES
        lines           = i_lines2
      EXCEPTIONS
        id              = 1
        language        = 2
        name            = 3
        object          = 4
        OTHERS          = 5.

    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER
sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.                     " IF sy-subrc <> 0.

  ENDIF.
ENDFORM.                    " SAVE_TEXTS
*&---------------------------------------------------------------------*
*&      Form  SAVE_TEXT1
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM save_text1 .
  REFRESH i_mytable.
  REFRESH i_lines.
  CLEAR wa_lines.
  CLEAR wa_mytable.

*---to save the long text
  IF v_tflag EQ c_1.

    v_tflag = c_0.
    IF t_editor IS NOT INITIAL.
      CALL METHOD t_editor->get_text_as_r3table
        IMPORTING
          table = i_mytable.
    ENDIF.

    wa_thead-tdid       = 'ST'.
    wa_thead-tdspras    = 'E'.
    wa_thead-tdobject   = 'TEXT'.
    wa_thead-tdname     = zadvmuth-vbeln.

    LOOP AT i_mytable INTO wa_mytable.
*      CONCATENATE wa_mytable '#' INTO wa_mytable.
      wa_lines-tdline = wa_mytable.
      APPEND wa_lines TO i_lines.
    ENDLOOP.

    CALL FUNCTION 'SAVE_TEXT'
      EXPORTING
        client          = sy-mandt
        header          = wa_thead
        insert          = ''
        savemode_direct = ''
      TABLES
        lines           = i_lines
      EXCEPTIONS
        id              = 1
        language        = 2
        name            = 3
        object          = 4
        OTHERS          = 5.

    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.                     " IF sy-subrc <> 0.



  ENDIF.
ENDFORM.                    " SAVE_TEXT1
*&---------------------------------------------------------------------*
*&      Form  FILL_DATAB
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fill_datab .
  IF rad1 = 'X'.
    zadvmuth-zpsel = 'D'.
  ELSEIF rad2 = 'X'.
    zadvmuth-zpsel = 'C'.
  ELSEIF rad3 = 'X'.
    zadvmuth-zpsel = 'T'.
  ENDIF.

  IF sin = 'X'.
    zadvmuth-extp = 'X'.
  ELSEIF mul = 'X'.
    zadvmuth-extp = ''.
  ENDIF.

*      if not i_brcdet is initial.
  LOOP AT i_brcdet INTO zsbrcdet.
    MOVE-CORRESPONDING zsbrcdet TO wa_ibrcdet.
    MOVE sy-mandt TO wa_ibrcdet-mandt.
    APPEND wa_ibrcdet TO i_ibrcdet.
    CLEAR : wa_ibrcdet,
            zsbrcdet.
  ENDLOOP.
*      ENDIF.
ENDFORM.                    " FILL_DATAB
*&---------------------------------------------------------------------*
*&      Form  GET_MATDESCB
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_matdescb .
  LOOP AT i_invdet INTO wa_invdet.
    MOVE : zadvmuth-bukrs TO wa_matdesc-bukrs,
           zadvmuth-vbeln TO wa_matdesc-vbeln,
           wa_invdet-posnr TO wa_matdesc-posnr,
           wa_invdet-matnr TO wa_matdesc-matnr,
           wa_invdet-arktx TO wa_matdesc-maktx,
           wa_invdet-quotacategory TO wa_matdesc-quotacategory,
           wa_invdet-description TO wa_matdesc-description,
           wa_invdet-matx1       TO wa_matdesc-matx1,
           wa_invdet-matx2       TO wa_matdesc-matx2,
           wa_invdet-matx3       TO wa_matdesc-matx3,
           wa_invdet-stlno       TO wa_matdesc-stlno,
           wa_invdet-bstkd       TO wa_matdesc-bstkd,
           wa_invdet-rate        TO wa_matdesc-rate,
           wa_invdet-value       TO wa_matdesc-value,
           wa_invdet-waerk       TO wa_matdesc-waerk,
           wa_invdet-prposnr     TO wa_matdesc-prposnr.
    APPEND wa_matdesc TO i_matdesc.
    CLEAR : wa_invdet,
            wa_matdesc.
  ENDLOOP.  "LOOP AT i_invdet INTO wa_invdet.
ENDFORM.                    " GET_MATDESCB
*&---------------------------------------------------------------------*
*&      Form  SAVE_TEXTSB
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM save_textsb .
  REFRESH i_mytable.
  REFRESH i_lines.
  CLEAR wa_lines.
  CLEAR wa_mytable.

*---to save the long text
  IF v_tflag EQ c_1.
    v_tflag = c_0.
    CALL METHOD t_editor->get_text_as_r3table
      IMPORTING
        table = i_mytable.

    wa_thead-tdid       = 'ST'.
    wa_thead-tdspras    = 'E'.
    wa_thead-tdobject   = 'TEXT'.
    wa_thead-tdname     = zadvmuth-vbeln.
    LOOP AT i_mytable INTO wa_mytable.
*      CONCATENATE wa_mytable '#' INTO wa_mytable.
      wa_lines-tdline = wa_mytable.
      APPEND wa_lines TO i_lines.
    ENDLOOP.

    CALL FUNCTION 'SAVE_TEXT'
      EXPORTING
        client          = sy-mandt
        header          = wa_thead
        insert          = ''
        savemode_direct = ''
      TABLES
        lines           = i_lines
      EXCEPTIONS
        id              = 1
        language        = 2
        name            = 3
        object          = 4
        OTHERS          = 5.

    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.                     " IF sy-subrc <> 0.

  ENDIF.

  REFRESH i_mytable1.
  REFRESH i_lines1.
  CLEAR wa_lines1.
  CLEAR wa_mytable1.
  CLEAR wa_thead.
  CLEAR v_markno.
*---to save the long text
  IF v_tflag1 EQ c_1.

    v_tflag1 = c_0.
    IF t_editor1 IS NOT INITIAL.
      CALL METHOD t_editor1->get_text_as_r3table
        IMPORTING
          table = i_mytable1.
    ENDIF.
    CONCATENATE zadvmuth-vbeln 'S' INTO v_markno.

    wa_thead-tdid       = 'ST'.
    wa_thead-tdspras    = 'E'.
    wa_thead-tdobject   = 'TEXT'.
    wa_thead-tdname     = v_markno.

    LOOP AT i_mytable1 INTO wa_mytable1.
*      CONCATENATE wa_mytable1 '#' INTO wa_mytable1.
      wa_lines1-tdformat = '*'.
      wa_lines1-tdline = wa_mytable1.
      APPEND wa_lines1 TO i_lines1.
    ENDLOOP.

    CALL FUNCTION 'SAVE_TEXT'
      EXPORTING
        client          = sy-mandt
        header          = wa_thead
        insert          = ''
        savemode_direct = ''
      TABLES
        lines           = i_lines1
      EXCEPTIONS
        id              = 1
        language        = 2
        name            = 3
        object          = 4
        OTHERS          = 5.

    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.                     " IF sy-subrc <> 0.

  ENDIF.
ENDFORM.                    " SAVE_TEXTSB

*&---------------------------------------------------------------------*
*&      Form  CREATE_TXT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM create_txt .
  IF t_uptxt_container  IS INITIAL.
*   create control container
    CREATE OBJECT t_uptxt_container
      EXPORTING
        container_name              = 'UPRTXT'
      EXCEPTIONS
        cntl_error                  = 1
        cntl_system_error           = 2
        create_error                = 3
        lifetime_error              = 4
        lifetime_dynpro_dynpro_link = 5.
    IF sy-subrc IS INITIAL.
      CREATE OBJECT t_upper_txt
        EXPORTING
*         max_number_chars           =
*         style                      = 0
          wordwrap_mode              = cl_gui_textedit=>wordwrap_at_fixed_position
          wordwrap_to_linebreak_mode = cl_gui_textedit=>true
          parent                     = t_uptxt_container
*         lifetime                   =
*         name                       =
        .
    ENDIF.
  ENDIF.


  IF t_editor IS INITIAL.
*   create control container
    CREATE OBJECT t_editor_container
      EXPORTING
        container_name              = 'LONGTEXT'
      EXCEPTIONS
        cntl_error                  = 1
        cntl_system_error           = 2
        create_error                = 3
        lifetime_error              = 4
        lifetime_dynpro_dynpro_link = 5.
    IF sy-subrc NE 0.
    ENDIF.                                          "  IF sy-subrc NE 0.

*   create calls constructor, which initializes, creats and links
*   TextEdit Control
    CREATE OBJECT t_editor
      EXPORTING
        parent                     = t_editor_container
        wordwrap_mode              = cl_gui_textedit=>wordwrap_at_fixed_position
        wordwrap_position          = 256
        wordwrap_to_linebreak_mode = cl_gui_textedit=>true.

  ENDIF.                                       " IF t_editor IS INITIAL.
ENDFORM.                    " CREATE_TXT
*&---------------------------------------------------------------------*
*&      Form  GET_REMARKS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_remarks .

  IF sy-tabix EQ 1.
    SELECT SINGLE remarks1
                  FROM zvbap
                  INTO zadvmuth1-remarks1
              WHERE vbeln EQ  wa_invdet-aubel
              AND posnr EQ wa_invdet-aupos.
  ELSEIF sy-tabix EQ 2.
    SELECT SINGLE remarks1
     FROM zvbap
     INTO zadvmuth1-remarks2
               WHERE vbeln EQ  wa_invdet-aubel
              AND posnr EQ wa_invdet-aupos.
  ELSEIF sy-tabix EQ 3.
    SELECT SINGLE remarks1
     FROM zvbap
     INTO zadvmuth1-remarks3
              WHERE vbeln EQ  wa_invdet-aubel
              AND posnr EQ wa_invdet-aupos.
  ELSEIF sy-tabix EQ 4.
    SELECT SINGLE remarks1
     FROM zvbap
     INTO zadvmuth1-remarks4
              WHERE vbeln EQ  wa_invdet-aubel
              AND posnr EQ wa_invdet-aupos.

  ELSEIF sy-tabix EQ 5.
    SELECT SINGLE remarks1
     FROM zvbap
     INTO zadvmuth1-remarks5
              WHERE vbeln EQ  wa_invdet-aubel
              AND posnr EQ wa_invdet-aupos.
  ELSEIF sy-tabix EQ 6.
    SELECT SINGLE remarks1
     FROM zvbap
     INTO zadvmuth1-remarks6
              WHERE vbeln EQ  wa_invdet-aubel
              AND posnr EQ wa_invdet-aupos.
  ELSEIF sy-tabix EQ 7.
    SELECT SINGLE remarks1
     FROM zvbap
     INTO zadvmuth1-remarks7
              WHERE vbeln EQ  wa_invdet-aubel
              AND posnr EQ wa_invdet-aupos.
  ELSEIF sy-tabix EQ 8.
    SELECT SINGLE remarks1
     FROM zvbap
     INTO zadvmuth1-remarks8
              WHERE vbeln EQ  wa_invdet-aubel
              AND posnr EQ wa_invdet-aupos.
  ENDIF.
ENDFORM.                    " GET_REMARKS
*&---------------------------------------------------------------------*
*&      Module  Check_lic  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_lic INPUT.
  IF zadvmuth-zlity = 'ADVL' OR zadvmuth-zlity = 'DFIA'.
** Code to be added for DBK.
    CLEAR:  zadvmuth1-edbka,
            zadvmuth1-dbksb,
            zadvmuth1-scr1,
            zadvmuth1-scrd1,
            zadvmuth1-scra1,
            zadvmuth1-dtc1,
            zadvmuth1-ddno1,
            zadvmuth1-dddt1,
            zadvmuth1-bdbk1,
            zadvmuth1-suca1,
            zadvmuth1-sucd,
            zadvmuth1-sucfn,
            zadvmuth1-sucfd,
            zadvmuth1-scr2,
            zadvmuth1-scrd2,
            zadvmuth1-scra2,
            zadvmuth1-dtc2,
            zadvmuth1-ddno2,
            zadvmuth1-dddt2,
            zadvmuth1-bdbk2,
            zadvmuth1-scr3,
            zadvmuth1-scrd3,
            zadvmuth1-scra3,
            zadvmuth1-dtc3,
            zadvmuth1-ddno3,
            zadvmuth1-dddt3,
            zadvmuth1-bdbk3.

  ELSEIF zadvmuth-zlity = 'DBK'.
    DELETE FROM zadvmuti WHERE vbeln = zadvmuth-vbeln.

  ELSEIF  zadvmuth-zlity = 'FMS'.
    SELECT *
    FROM zcnty
    INTO wa_zcnty
    UP TO 1 ROWS
    WHERE land1 = zadvmuth-zsland1
    AND datab <= zadvmuth-zbldat1
    AND datbi >= zadvmuth-zbldat1.
    ENDSELECT.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e076(zems) WITH zadvmuth-zsland1.
    ENDIF.
  ENDIF.

****************************************ADDED ON 20.01.2013

  DATA : v_zspex TYPE zadvmuth-zspex.
  DATA : v1 TYPE p DECIMALS 3,
         v2 TYPE p DECIMALS 3.


  TYPES : BEGIN OF ty_zdbksr,
            bukrs   TYPE zdbksr-bukrs,
            matnr   TYPE zdbksr-matnr,
            zpdgrp1 TYPE zdbksr-zpdgrp1,
            zdbrate TYPE zdbksr-zdbrate,
            zvalcap TYPE zdbksr-zvalcap,
          END OF ty_zdbksr.

  "+BOC added By Rajesh_Rathod on 14.09.2023
  TYPES : BEGIN OF ty_zrodtep,
            bukrs   TYPE zrodtep-bukrs,
            matnr   TYPE zrodtep-matnr,
            zpdgrp1 TYPE zrodtep-zpdgrp1,
            zdbrate TYPE zrodtep-zdbrate,
            zvalcap TYPE zrodtep-zvalcap,
          END OF ty_zrodtep.
  "+EOC added By Rajesh_Rathod on 14.09.2023

  TYPES : BEGIN OF ty_zadvmuth,
            vbeln TYPE zadvmuth-vbeln,
            fkimg TYPE zadvmuth-fkimg,
            matnr TYPE zadvmuth-matnr,
          END OF ty_zadvmuth.


  DATA : it_zdbksr   TYPE TABLE OF ty_zdbksr,
         it_zrodtep  TYPE TABLE OF ty_zrodtep ,    "+BOC added By Rajesh_Rathod on 14.09.2023
         it_zadvmuth TYPE TABLE OF ty_zadvmuth,

         wa_zdbksr   TYPE ty_zdbksr,
         wa_zrodtep  TYPE ty_zrodtep,              "+BOC added By Rajesh_Rathod on 14.09.2023
         wa_zadvmuth TYPE ty_zadvmuth.
  BREAK pmg-bp.
  SELECT vbeln
         fkimg
         matnr FROM zadvmuth
         INTO TABLE it_zadvmuth .


  SELECT bukrs
         matnr
         zpdgrp1
         zdbrate
         zvalcap
         FROM zdbksr
         INTO TABLE it_zdbksr.

  "+BOC added By Rajesh_Rathod on 14.09.2023

  SELECT bukrs
     matnr
     zpdgrp1
     zdbrate
     zvalcap
     FROM zrodtep
     INTO TABLE it_zrodtep.


  "+EOC added By Rajesh_Rathod on 14.09.2023


  MOVE wa_head-fkimg TO zadvmuth-fkimg.
  MOVE zadvmuth-fkimg TO wa_zadvmuth-fkimg.

  EXPORT v_inr14 TO MEMORY ID   'V_INR'.
  IMPORT v_inr14 FROM MEMORY ID 'V_INR'.

  EXPORT wa_advitm-matnr TO MEMORY ID 'MAT'.
  IMPORT wa_advitm-matnr FROM MEMORY ID 'MAT'.

  EXPORT zadvmuth-meins TO MEMORY ID 'MEINS'.
  IMPORT zadvmuth-meins FROM MEMORY ID 'MEINS'.

*  BREAK pmg-bp.

  CASE  ok_code .

    WHEN  'ENTER'.
      IF  wa_advitm-matnr IS NOT INITIAL AND wa_zadvmuth-fkimg IS NOT INITIAL .
        IF zadvmuth-zlity = 'DBK' .
          READ TABLE it_zdbksr INTO wa_zdbksr  WITH  KEY matnr = wa_advitm-matnr.


          IF zadvmuth-meins = 'KG'.
            v1 = wa_zadvmuth-fkimg * wa_zdbksr-zvalcap.

          ELSEIF zadvmuth-meins = 'G'.
            v1 = wa_zadvmuth-fkimg * wa_zdbksr-zvalcap / 1000 .
          ENDIF.

          v2 = v_inr14 * wa_zdbksr-zdbrate / 100 .

*        ENDIF.

          "+BOC Added By Rajesh_Rathod on 14.09.2023
*  IF zadvmuth-zlity = 'RODT' .
        ELSEIF zadvmuth-zlity = 'RODT' .
          READ TABLE it_zrodtep INTO wa_zrodtep  WITH  KEY matnr = wa_advitm-matnr.
*        IF zadvmuth-zlity = 'DBK' .


          IF zadvmuth-meins = 'KG'.
            v1 = wa_zadvmuth-fkimg * wa_zrodtep-zvalcap.

          ELSEIF zadvmuth-meins = 'G'.
            v1 = wa_zadvmuth-fkimg * wa_zrodtep-zvalcap / 1000 .
          ENDIF.

          v2 = v_inr14 * wa_zrodtep-zdbrate / 100 .
        ENDIF.
*        ENDIF.

        "+EOC Added By Rajesh_Rathod on 14.09.2023

      ENDIF.

  ENDCASE.
*CODE ADDED ON 21012016
  IF zadvmuth-zlity = 'DBK'.
    IF zadvmuth-zlity = 'DBK' AND wa_zdbksr-zvalcap = '0.00'.
      zadvmuth1-edbka = v2.
    ELSE.
*CODE ENDED ON 21012016
      IF v1 > v2.
        zadvmuth1-edbka = v2.
      ELSEIF v2 > v1.
        zadvmuth1-edbka = v1.
      ENDIF.
    ENDIF.

    "+BOC Added By Rajesh_Rathod on 14.09.2023
  ELSEIF zadvmuth-zlity = 'RODT'.
    IF zadvmuth-zlity = 'RODT' AND wa_zrodtep-zvalcap = '0.00'.
*  ELSEIF zadvmuth-zlity = 'RODT' AND wa_zrodtep-zvalcap = '0.00'.
      zadvmuth1-edbka = v2.
    ELSE.
*CODE ENDED ON 21012016
      IF v1 > v2.
        zadvmuth1-edbka = v2.
      ELSEIF v2 > v1.
        zadvmuth1-edbka = v1.
      ENDIF.
    ENDIF.
  ENDIF.
  "+EOC Added By Rajesh_Rathod on 14.09.2023

************************************************end added
ENDMODULE.                 " Check_lic  INPUT
*&---------------------------------------------------------------------*
*&      Module  MODIFY_DATA  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE modify_data INPUT.
  DATA : v_lines TYPE i.

  DESCRIBE TABLE i_zepcgati LINES v_lines.
  IF epcgati-current_line GT v_lines.
    APPEND w_zepcgati TO i_zepcgati.
  ELSE.
    MODIFY i_zepcgati FROM w_zepcgati INDEX epcgati-current_line.
  ENDIF.

ENDMODULE.                 " MODIFY_DATA  INPUT
