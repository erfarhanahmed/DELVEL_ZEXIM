*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3000 INPUT.

**************************************added on 21.01.2014
*BREAK-POINT.
  TYPES : BEGIN OF ty_konv,
            knumv TYPE konv-knumv,
*        KPOSN TYPE konv-KPOSN,
            kschl TYPE konv-kschl,
            kwert TYPE konv-kwert,
          END OF ty_konv.

  DATA : it_konv TYPE TABLE OF ty_konv,
         it_coll TYPE TABLE OF ty_konv,
         wa_konv TYPE ty_konv,
         wa_coll TYPE ty_konv.

  DATA : v_kwert TYPE konv-kwert,
         v_knumv TYPE vbrk-knumv.

  SELECT SINGLE knumv FROM vbrk INTO v_knumv WHERE vbeln = v_vbeln.
*SELECT SINGLE KWERT FROM KONV INTO V_KWERT WHERE KNUMV = V_KNUMV AND KSCHL = 'ZP11'.

  IF zadvmuth1-text_chrg IS INITIAL.
    SELECT
         knumv
         kschl
         kwert
         FROM konv
         INTO TABLE it_konv
         WHERE knumv = v_knumv
           AND kschl = 'ZP11'.

    LOOP AT it_konv INTO wa_konv.

      MOVE-CORRESPONDING wa_konv TO wa_coll.
      COLLECT wa_coll INTO it_coll.
      CLEAR wa_coll.
    ENDLOOP.

    READ TABLE it_coll INTO wa_coll INDEX 1.

    MOVE wa_coll-kwert TO v_kwert.

  ENDIF.

  zadvmuth1-text_chrg = v_kwert .
*************************************END ADDED


  CASE ok_code.

    WHEN 'ENTER'.
      CLEAR ok_code.
      IF v_flag = 0.
        v_flag = 1.

*--selecting the billing document details

*IF zadvmuth-zlity .
        SELECT SINGLE *
                 INTO zadvmuth
                 FROM zadvmuth
                WHERE vbeln EQ zadvmuth-vbeln
                  and zlity = 'DBK'.

        IF sy-subrc IS INITIAL.

          IF zadvmuth-zpsel = 'D'.
            rad1 = 'X'.
          ELSEIF zadvmuth-zpsel = 'C'.
            rad2 = 'X'.
          ELSEIF zadvmuth-zpsel = 'T'.
            rad3 = 'X'.
          ENDIF.

          IF zadvmuth-extp = 'X'.
            sin = 'X'.
          ELSE.
            mul = 'X'.
          ENDIF.

          SELECT SINGLE *
                   INTO zadvmuth1
                   FROM zadvmuth1
                  WHERE vbeln EQ zadvmuth-vbeln
                  and zlity = 'DBK'.. "+ added by rajesh_rathod on 09.01.2024

          SELECT SINGLE *
                   INTO zadvmuth2
                   FROM zadvmuth2
                  WHERE vbeln EQ zadvmuth-vbeln.

          IF zadvmuth1-cvat = 'X'.
            aval = 'X'.
          ELSE.
            naval = 'X'.
          ENDIF.

*--selecting the Invoice item details
          SELECT * FROM zmatdesc
                   INTO CORRESPONDING FIELDS OF TABLE i_matdesc
                   WHERE vbeln = zadvmuth-vbeln.

          IF i_matdesc IS NOT INITIAL.
            SELECT vbeln
                   posnr
                   fkimg
                   meins
              FROM vbrp
              INTO CORRESPONDING FIELDS OF TABLE i_invdet
              FOR ALL ENTRIES IN i_matdesc
              WHERE vbeln = i_matdesc-vbeln AND
                     posnr = i_matdesc-posnr.
          ENDIF.
          LOOP AT i_invdet INTO wa_invdet.
            READ TABLE i_matdesc INTO wa_matdesc
                       WITH KEY vbeln = wa_invdet-vbeln
                                posnr = wa_invdet-posnr.
            IF sy-subrc EQ 0.
              MOVE : wa_matdesc-matnr       TO wa_invdet-matnr,
                     wa_matdesc-maktx       TO wa_invdet-arktx,
                     wa_matdesc-quotacategory TO wa_invdet-quotacategory,
                     wa_matdesc-description TO wa_invdet-description,
                     wa_matdesc-matx1       TO wa_invdet-matx1,
                     wa_matdesc-matx2       TO wa_invdet-matx2,
                     wa_matdesc-matx3       TO wa_invdet-matx3,
                     wa_matdesc-stlno       TO wa_invdet-stlno,
                     wa_matdesc-bstkd       TO wa_invdet-bstkd,
                     wa_matdesc-rate        TO wa_invdet-rate,
                     wa_matdesc-value       TO wa_invdet-value,
                     wa_matdesc-waerk       TO wa_invdet-waerk,
                     wa_matdesc-prposnr      TO wa_invdet-prposnr.
              MODIFY i_invdet FROM wa_invdet TRANSPORTING matnr arktx
                              quotacategory description matx1 matx2 matx3
                              stlno bstkd rate value waerk prposnr
                              WHERE vbeln = wa_matdesc-vbeln
                              AND   posnr = wa_matdesc-posnr.
              CLEAR : wa_invdet,
                      wa_matdesc.
            ENDIF.
          ENDLOOP.


          SELECT SINGLE fkart
                        fkdat
                        knumv
                        waerk
                   FROM vbrk
                   INTO CORRESPONDING FIELDS OF wa_head
                  WHERE vbeln EQ zadvmuth-vbeln.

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

*--selecting material group of the material--*
          SELECT SINGLE matgrp
                   INTO v_matgrp
                   FROM zmmast
                  WHERE matnr EQ zadvmuth-matnr.

*--selecting the licences details attached to the billing document
          SELECT *
            FROM zadvmuti
            INTO TABLE i_advmuti
           WHERE vbeln EQ zadvmuth-vbeln.

*--Selecting the rate--*
          SELECT SINGLE kbetr
                   INTO v_kbetr
                   FROM konv
                  WHERE knumv EQ wa_head-knumv
                    AND kposn EQ '10'
                    AND kschl EQ c_kschl.
*--BRC DETAILS
          SELECT *
            FROM zbrcdet
            INTO CORRESPONDING FIELDS OF TABLE i_brcdet
           WHERE vbeln EQ zadvmuth-vbeln.
*--Selecting EPCG Attached Licence
          SELECT SINGLE zalno
                   INTO v_epcg_lno
                   FROM zepcgat
                   WHERE vbeln EQ zadvmuth-vbeln.
          IF sy-subrc IS INITIAL.
            v_chk_epcg = 'X'.
          ELSE.
            v_chk_epcg = ' '.
          ENDIF.
*-- to display shipment type description
          READ TABLE it_shiptyp INTO wa_shiptyp
                     WITH KEY vsart = zadvmuth-zshtyp.
          IF sy-subrc IS INITIAL.
            MOVE wa_shiptyp-bezei TO t173t-bezei.
          ELSE.
            CLEAR t173t-bezei.
          ENDIF.


*--locking the billing document number---
          CALL FUNCTION 'ENQUEUE_EYVBELN'
            EXPORTING
              mode_zadvmuth  = 'S'
              mandt          = sy-mandt
              bukrs          = zadvmuth-bukrs
              vbeln          = zadvmuth-vbeln
            EXCEPTIONS
              foreign_lock   = 1
              system_failure = 2
              OTHERS         = 3.
          IF sy-subrc <> 0.
*            MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*                    WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
          ENDIF.

          PERFORM read_text.

          REFRESH i_mytable.
          REFRESH i_lines.
          CLEAR wa_lines.
          CLEAR wa_mytable.

          wa_thead-tdid       = 'ST'.
          wa_thead-tdspras    = 'E'.
          wa_thead-tdobject   = 'TEXT'.
          wa_thead-tdname     = zadvmuth-vbeln.

          SELECT SINGLE tdname
                   FROM stxh
                   INTO v_tdname
                  WHERE tdname EQ zadvmuth-vbeln
                    AND tdid EQ 'ST'
                    AND tdobject EQ 'TEXT'
                    AND tdspras EQ 'EN'.

          IF sy-subrc IS INITIAL.
            CALL FUNCTION 'READ_TEXT'
              EXPORTING
                client   = sy-mandt
                id       = wa_thead-tdid
                language = wa_thead-tdspras
                name     = wa_thead-tdname
                object   = wa_thead-tdobject
              TABLES
                lines    = i_lines.
          ENDIF.
          DATA v_line_length TYPE i.
*          DELETE i_lines WHERE tdline = '#'.
          LOOP AT i_lines INTO wa_lines.
            wa_mytable = wa_lines-tdline.
*           to truncate last character(#) which was added when save
            v_line_length = strlen( wa_mytable ).
*            v_line_length = v_line_length - 1.
            IF v_line_length > 0.
              wa_mytable = wa_mytable+0(v_line_length).
            ENDIF.
            CLEAR v_line_length.
*           end of truncation
            APPEND wa_mytable TO i_mytable.
          ENDLOOP.

          REFRESH i_mytable1.
          REFRESH i_lines1.
          CLEAR wa_lines1.
          CLEAR wa_mytable1.
          CONCATENATE zadvmuth-vbeln 'S' INTO v_markno.
          wa_thead-tdid       = 'ST'.
          wa_thead-tdspras    = 'E'.
          wa_thead-tdobject   = 'TEXT'.
          wa_thead-tdname     = v_markno.

          SELECT SINGLE tdname
                   FROM stxh
                   INTO v_tdname
                  WHERE tdname EQ v_markno
                    AND tdid EQ 'ST'
                    AND tdobject EQ 'TEXT'
                    AND tdspras EQ 'EN'.

          IF sy-subrc IS INITIAL.
            CALL FUNCTION 'READ_TEXT'
              EXPORTING
                client   = sy-mandt
                id       = wa_thead-tdid
                language = wa_thead-tdspras
                name     = wa_thead-tdname
                object   = wa_thead-tdobject
              TABLES
                lines    = i_lines1.
          ENDIF.
*          DATA V_LINE_LENGTH TYPE I.
*          DELETE i_lines1 WHERE tdline = '#'.
          LOOP AT i_lines1 INTO wa_lines1.
            wa_mytable1 = wa_lines1-tdline.
*           to truncate last character(#) which was added when save
            v_line_length = strlen( wa_mytable1 ).
*            v_line_length = v_line_length - 1.
            IF v_line_length > 0.
              wa_mytable1 = wa_mytable1+0(v_line_length).
            ENDIF.
            CLEAR v_line_length.
*           end of truncation
            APPEND wa_mytable1 TO i_mytable1.
          ENDLOOP.

          REFRESH i_mytable2.
          REFRESH i_lines2.
          CLEAR wa_lines2.
          CLEAR wa_mytable2.
          CONCATENATE zadvmuth-vbeln 'N' INTO v_nokind.
          wa_thead-tdid       = 'ST'.
          wa_thead-tdspras    = 'E'.
          wa_thead-tdobject   = 'TEXT'.
          wa_thead-tdname     = v_nokind.

          SELECT SINGLE tdname
                   FROM stxh
                   INTO v_tdname
                  WHERE tdname EQ v_nokind
                    AND tdid EQ 'ST'
                    AND tdobject EQ 'TEXT'
                    AND tdspras EQ 'EN'.

          IF sy-subrc IS INITIAL.
            CALL FUNCTION 'READ_TEXT'
              EXPORTING
                client   = sy-mandt
                id       = wa_thead-tdid
                language = wa_thead-tdspras
                name     = wa_thead-tdname
                object   = wa_thead-tdobject
              TABLES
                lines    = i_lines2.
          ENDIF.
*          DATA V_LINE_LENGTH TYPE I.
          DELETE i_lines2 WHERE tdline = '#'.
          LOOP AT i_lines2 INTO wa_lines2.
            wa_mytable2 = wa_lines2-tdline.
*           to truncate last character(#) which was added when save
            v_line_length = strlen( wa_mytable2 ).
            v_line_length = v_line_length - 1.
            IF v_line_length > 0.
              wa_mytable2 = wa_mytable2+0(v_line_length).
            ENDIF.
            CLEAR v_line_length.
*           end of truncation
            APPEND wa_mytable2 TO i_mytable2.
          ENDLOOP.
        ENDIF.
      ENDIF.
      v_amtinr  = zadvmuth-zbinv * zadvmuth-zbex.
*--Added for multiple currencies in BRC Tab
      v_amtinr2 = zadvmuth-zbinv2 * zadvmuth-zbex2.
      v_amtinr3 = zadvmuth-zbinv3 * zadvmuth-zbex3.
      v_amtinr4 = zadvmuth-zbinv4 * zadvmuth-zbex4.
*--end of addition

***--- Previous Code Commented on 18-07-2014 by Santosh
*
*      v_frtinr  = zadvmuth-zbfrt * zadvmuth-zbex.
*      v_insinr  = zadvmuth-zbins * zadvmuth-zbex.
*      v_cominr  = zadvmuth-zbcomm * zadvmuth-zbex.
*      v_disinr  = zadvmuth-zbdis * zadvmuth-zbex.
*      v_fobinr  = ( v_amtinr + v_amtinr2 + v_amtinr3 + v_amtinr4 ) -
*                  ( v_frtinr + v_insinr + v_cominr + v_disinr ).
***--- Previous Code Commented ended on 09-07-2014 by Santosh

*--- New Code Added on 18-07-2014 by Santosh
      v_fobinr  = ( v_amtinr + v_amtinr2 + v_amtinr3 + v_amtinr4 ) -
                  ( zadvmuth-zbfrt1 + zadvmuth-zbins1
                    + zadvmuth-zbcomm1 + zadvmuth-zbdis1 ).

*--- New Code Ended on 18-07-2014 by Santosh

      v_amtinr1 = zadvmuth-netwr  * zadvmuth-zbex.
      v_frtinr1 = zadvmuth-zspfrt * zadvmuth-zbex.
      v_insinr1 = zadvmuth-zspin  * zadvmuth-zbex.
      v_cominr1 = zadvmuth-zspcom * zadvmuth-zbex.
      v_disinr1 = zadvmuth-zspdis * zadvmuth-zbex.
      v_fobinr1 = zadvmuth-zspfob * zadvmuth-zbex.


      v_tstchg  = zadvmuth-tstchg  * zadvmuth-zspex.
      v_fincst  = zadvmuth-fincst  * zadvmuth-zspex.
      v_pckchg  = zadvmuth-pckchg  * zadvmuth-zspex.
      v_delchg  = zadvmuth-ddelchg  * zadvmuth-zspex.
      v_regchg  = zadvmuth-regchg  * zadvmuth-zspex.
      v_duty    = zadvmuth-zduty   * zadvmuth-zspex.

* end of addition on 28/05/2005


    WHEN 'BACK'.
*--WHEN BACK BUTTON IS PRESSED
      CLEAR ok_code.
      LEAVE TO SCREEN 0.

    WHEN 'CLEAR'.

*--releasing the lock on the billing document--*
      CALL FUNCTION 'DEQUEUE_EYVBELN'
        EXPORTING
          mode_zadvmuth = 'S'
          mandt         = sy-mandt
          bukrs         = zadvmuth-bukrs
          vbeln         = zadvmuth-vbeln.


*--WHEN REFRESH BUTTON IS PRESSED
      CLEAR:  ok_code,
              zadvmuth,
              zadvmuti,
              v_flag,
              v_tab,
              v_tflag,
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
              rad1,
              rad2,
              rad3,
              aval,
              naval,
              sin,
              mul,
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
              v_zcnf,
              v_fwdag,
              zvbak,
              zvbap.

      REFRESH : i_advmuti,
                i_advmuti1,
                i_mytable,
                i_mytable1,
                i_uplines,
                i_lines,
                i_advitm,
                i_advmuti,
                i_brcdet,
                i_licences.
      g_ztabstrip-pressed_tab  = 'ZTABSTRIP_FC1'.


    WHEN 'LIC'.
*--WHEN LICENCE BUTTON IS PRESSED
      CLEAR ok_code.
      REFRESH : i_licences,
                i_advmuti2.
      i_advmuti2[] = i_advmuti[].
      CLEAR wa_licences.
      CALL SCREEN '3010' STARTING AT 05 10 ENDING AT 140 25.

*--when to local button is pressed in screen brc details tab
    WHEN 'CONV'.
      CLEAR ok_code.
      v_amtinr = zadvmuth-netwr * zadvmuth-zbex.
      v_frtinr = zadvmuth-zbfrt * zadvmuth-zbex.
      v_insinr = zadvmuth-zbins * zadvmuth-zbex.
      v_cominr = zadvmuth-zbcomm * zadvmuth-zbex.
      v_disinr = zadvmuth-zbdis * zadvmuth-zbex.
      v_fobinr = zadvmuth-zbfob * zadvmuth-zbex.

*--When conversion button is pressed in shiping details tab
    WHEN 'CONV1'.
      CLEAR ok_code.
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

*--when long text tab is pressed--*
    WHEN 'ZTABSTRIP_FC5'.
      v_tab = c_1.

    WHEN OTHERS.
  ENDCASE.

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
  IF NOT zadvmuth-vbeln IS INITIAL.
    SELECT SINGLE waerk
           INTO f_waerk
           FROM vbrk
           WHERE vbeln = zadvmuth-vbeln.
    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
      EXPORTING
        input  = zadvmuth-vbeln
      IMPORTING
        output = zadvmuth-vbeln.

    SELECT SINGLE vbeln
                  fkart
             FROM vbrk
             INTO (v_vbeln,
                   v_fkart)
            WHERE vbeln EQ zadvmuth-vbeln.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e018(zems) WITH zadvmuth-vbeln.
    ELSE.
      IF NOT ( v_fkart EQ 'ZF50'
               OR v_fkart EQ 'ZF51'
               OR v_fkart EQ 'ZF52'
               OR v_fkart EQ 'ZF53'
               OR v_fkart EQ 'ZIIW'
               OR v_fkart EQ 'ZMWF'
               OR v_fkart EQ 'ZSMP'
               OR v_fkart EQ 'ZISW'
               OR v_fkart EQ 'ZMSF' ).

*        MESSAGE e019(zems) WITH zadvmuth-vbeln.
      ELSE.
        SELECT SINGLE vbeln
         FROM zadvmuth
         INTO v_vbeln
        WHERE vbeln EQ zadvmuth-vbeln.
        IF NOT sy-subrc IS INITIAL.
          MESSAGE e036(zems) WITH 'Licence not Yet Attached'.
        ENDIF.
      ENDIF.
    ENDIF.

  ENDIF.

  DATA: v_aubel TYPE vbrp-aubel.

  SELECT SINGLE aubel
           FROM vbrp
           INTO v_aubel
          WHERE vbeln EQ zadvmuth-vbeln.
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


  SELECT  * FROM zadvitm
                  INTO TABLE i_advitm
                   WHERE vbeln EQ zadvmuth-vbeln
                   AND posnr = '10'.   "+ BOC added by rajesh_rathod on 09.01.2024.

  SELECT * FROM zepcgati INTO TABLE i_zepcgati
      WHERE vbeln = zadvmuth-vbeln.
*
  PERFORM get_lc_details.

ENDMODULE.                 " document_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  EXIT_COMMAND  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_command INPUT.

*--releasing the lock on the billing document--*
  CALL FUNCTION 'DEQUEUE_EYVBELN'
    EXPORTING
      mode_zadvmuth = 'S'
      mandt         = sy-mandt
      bukrs         = zadvmuth-bukrs
      vbeln         = zadvmuth-vbeln.

  LEAVE TO SCREEN 0.
ENDMODULE.                 " EXIT_COMMAND  INPUT

*&---------------------------------------------------------------------*
*&      Form  read_text
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM read_text .
  REFRESH i_uptable.
  REFRESH i_uplines.
  CLEAR wa_lines.
  CLEAR wa_mytable.

  wa_thead-tdid       = 'ST'.
  wa_thead-tdspras    = 'E'.
  wa_thead-tdobject   = 'TEXT'.
  CONCATENATE zadvmuth-vbeln 'U' INTO wa_thead-tdname.
  BREAK obtdev1.
*--to check whether the standard text is present
*-- r not
  SELECT SINGLE tdname
           FROM stxh
           INTO v_tdname
          WHERE tdname EQ wa_thead-tdname
            AND tdobject EQ 'TEXT'
            AND tdid EQ 'ST'
            AND tdspras EQ 'EN'.

*--reading the long text entered in the editor
  DATA v_line_length TYPE i.
  IF sy-subrc IS INITIAL.
    CALL FUNCTION 'READ_TEXT'
      EXPORTING
        client   = sy-mandt
        id       = wa_thead-tdid
        language = wa_thead-tdspras
        name     = wa_thead-tdname
        object   = wa_thead-tdobject
      TABLES
        lines    = i_uplines.
  ENDIF.

*  DELETE i_uplines WHERE tdline = '#'.
  LOOP AT i_uplines INTO wa_lines.
    wa_mytable = wa_lines-tdline.
*           to truncate last character(#) which was added when save
    v_line_length = strlen( wa_mytable ).
*    v_line_length = v_line_length - 1.
    IF v_line_length > 0.
      wa_mytable = wa_mytable+0(v_line_length).
    ENDIF.
    CLEAR v_line_length.
*           end of truncation
    APPEND wa_mytable TO i_uptable.
  ENDLOOP.

  REFRESH i_ditable.
  REFRESH i_dilines.
  CLEAR wa_lines.
  CLEAR wa_ditable.

  wa_thead-tdid       = 'ST'.
  wa_thead-tdspras    = 'E'.
  wa_thead-tdobject   = 'TEXT'.
  CONCATENATE zadvmuth-vbeln 'D' INTO wa_thead-tdname.

*--to check whether the standard text is present
*-- r not
  SELECT SINGLE tdname
           FROM stxh
           INTO v_tdname
          WHERE tdname EQ wa_thead-tdname
            AND tdobject EQ 'TEXT'
            AND tdid EQ 'ST'
            AND tdspras EQ 'EN'.

*--reading the long text entered in the editor
  CLEAR v_line_length.
  IF sy-subrc IS INITIAL.
    CALL FUNCTION 'READ_TEXT'
      EXPORTING
        client   = sy-mandt
        id       = wa_thead-tdid
        language = wa_thead-tdspras
        name     = wa_thead-tdname
        object   = wa_thead-tdobject
      TABLES
        lines    = i_dilines.
  ENDIF.

*  DELETE i_uplines WHERE tdline = '#'.
  LOOP AT i_dilines INTO wa_lines.
    wa_ditable = wa_lines-tdline.
*           to truncate last character(#) which was added when save
    v_line_length = strlen( wa_ditable ).
*    v_line_length = v_line_length - 1.
    IF v_line_length > 0.
      wa_ditable = wa_ditable+0(v_line_length).
    ENDIF.
    CLEAR v_line_length.
*           end of truncation
    APPEND wa_ditable TO i_ditable.
  ENDLOOP.
ENDFORM.                    " READ_TEXT
*&---------------------------------------------------------------------*
*&      Form  get_lc_details
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_lc_details .
** Getting LC VALID DATE & Documents.
  REFRESH it_akkd.

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = zadvmuth1-fdnum
    IMPORTING
      output = zadvmuth1-fdnum.


  SELECT SINGLE lcnum
                axdat
                aidat
                wrtak
               waers
         FROM akkp
         INTO wa_akkp
         WHERE lcnum = zadvmuth1-fdnum.
  IF sy-subrc = 0.
    SELECT SINGLE baanr
           FROM akkb
           INTO zadvmuth1-lcno
           WHERE lcnum = zadvmuth1-fdnum.
    zadvmuth1-lcvdt = wa_akkp-axdat+0(8).
    zadvmuth1-lcodt = wa_akkp-aidat+0(8).
  ENDIF.


  SELECT lcnum
         exdkb
         edoaz
         edkaz
         INTO TABLE it_akkd
         FROM akkd
         WHERE lcnum = zadvmuth1-fdnum.
  DESCRIBE TABLE it_akkd LINES lc_docu-lines.

** Getting LC BANK DATA.
  REFRESH it_akkb.
  SELECT a~lcnum
         a~banks
         a~bankl
         a~bafkt
         b~banka
         INTO TABLE it_akkb
         FROM akkb AS a
         JOIN bnka AS b
         ON a~banks = b~banks
         AND a~bankl = b~bankl
         WHERE a~lcnum = zadvmuth1-fdnum.
** Getting country names
  SELECT land1
         landx50
         INTO TABLE it_country
         FROM t005t
         FOR ALL ENTRIES IN it_akkb
         WHERE land1 = it_akkb-banks
         AND spras = 'E'.
  CLEAR scr_bank.
  LOOP AT it_akkb INTO wa_akkb.
    CASE wa_akkb-bafkt.
      WHEN 'O'.
        MOVE: wa_akkb-banka TO scr_bank-open_banka.
        CLEAR wa_country.
        READ TABLE it_country INTO wa_country WITH KEY land1 = wa_akkb-banks.
        IF sy-subrc = 0 AND wa_country-landx50 IS NOT INITIAL.
          MOVE: wa_country-landx50 TO scr_bank-open_landx50.
        ENDIF.
      WHEN 'N'.
        MOVE: wa_akkb-banka TO scr_bank-nego_banka.
        CLEAR wa_country.
        READ TABLE it_country INTO wa_country WITH KEY land1 = wa_akkb-banks.
        IF sy-subrc = 0 AND wa_country-landx50 IS NOT INITIAL.
          MOVE: wa_country-landx50 TO scr_bank-nego_landx50.
        ENDIF.
      WHEN 'B'.
        MOVE: wa_akkb-banka TO scr_bank-conf_banka.
        CLEAR wa_country.
        READ TABLE it_country INTO wa_country WITH KEY land1 = wa_akkb-banks.
        IF sy-subrc = 0 AND wa_country-landx50 IS NOT INITIAL.
          MOVE: wa_country-landx50 TO scr_bank-conf_landx50.
        ENDIF.
      WHEN 'A'.
        MOVE: wa_akkb-banka TO scr_bank-noti_banka.
        CLEAR wa_country.
        READ TABLE it_country INTO wa_country WITH KEY land1 = wa_akkb-banks.
        IF sy-subrc = 0 AND wa_country-landx50 IS NOT INITIAL.
          MOVE: wa_country-landx50 TO scr_bank-noti_landx50.
        ENDIF.
      WHEN 'U'.
        MOVE: wa_akkb-banka TO scr_bank-inst_banka.
        CLEAR wa_country.
        READ TABLE it_country INTO wa_country WITH KEY land1 = wa_akkb-banks.
        IF sy-subrc = 0 AND wa_country-landx50 IS NOT INITIAL.
          MOVE: wa_country-landx50 TO scr_bank-inst_landx50.
        ENDIF.
    ENDCASE.

  ENDLOOP.


ENDFORM.                    " get_lc_details
*&---------------------------------------------------------------------*
*&      Form  GET_FISCAL_YEAR
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_LWA_HEADER  text
*----------------------------------------------------------------------*
FORM get_fiscal_year CHANGING pwa_header TYPE bapiache09.
  CALL FUNCTION 'GET_CURRENT_YEAR'
    EXPORTING
      bukrs = '1000'
      date  = pwa_header-pstng_date
    IMPORTING
      curry = pwa_header-fisc_year.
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
