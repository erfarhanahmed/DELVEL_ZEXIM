*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3000 INPUT.
  CASE ok_code.

    WHEN 'ENTER'.
      CLEAR ok_code.
      IF v_flag = 0.
        v_flag = 1.

*--selecting the billing document details
        SELECT SINGLE *
                 INTO zadvmuth
                 FROM zadvmuth
                WHERE vbeln EQ zadvmuth-vbeln.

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
            MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                    WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
          ENDIF.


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
          DELETE i_lines WHERE tdline = '#'.
          LOOP AT i_lines INTO wa_lines.
            wa_mytable = wa_lines-tdline.
*           to truncate last character(#) which was added when save
            v_line_length = STRLEN( wa_mytable ).
            v_line_length = v_line_length - 1.
            IF v_line_length > 0.
              wa_mytable = wa_mytable+0(v_line_length).
            ENDIF.
            CLEAR v_line_length.
*           end of truncation
            APPEND wa_mytable TO i_mytable.
          ENDLOOP.

        ENDIF.
      ENDIF.
      v_amtinr  = zadvmuth-zbinv * zadvmuth-zbex.
*--Added for multiple currencies in BRC Tab
      v_amtinr2 = zadvmuth-zbinv2 * zadvmuth-zbex2.
      v_amtinr3 = zadvmuth-zbinv3 * zadvmuth-zbex3.
      v_amtinr4 = zadvmuth-zbinv4 * zadvmuth-zbex4.
*--end of addition
      v_frtinr  = zadvmuth-zbfrt * zadvmuth-zbex.
      v_insinr  = zadvmuth-zbins * zadvmuth-zbex.
      v_cominr  = zadvmuth-zbcomm * zadvmuth-zbex.
      v_disinr  = zadvmuth-zbdis * zadvmuth-zbex.
      v_fobinr  = ( v_amtinr + v_amtinr2 + v_amtinr3 + v_amtinr4 ) -
                  ( v_frtinr + v_insinr + v_cominr + v_disinr ).

      v_amtinr1 = zadvmuth-netwr  * zadvmuth-zbex.
      v_frtinr1 = zadvmuth-zspfrt * zadvmuth-zbex.
      v_insinr1 = zadvmuth-zspin  * zadvmuth-zbex.
      v_cominr1 = zadvmuth-zspcom * zadvmuth-zbex.
      v_disinr1 = zadvmuth-zspdis * zadvmuth-zbex.
      v_fobinr1 = zadvmuth-zspfob * zadvmuth-zbex.

* end of addition on 28/05/2005


    WHEN 'BACK'.
*--WHEN BACK BUTTON IS PRESSED
      CLEAR ok_code.
      LEAVE TO SCREEN 0.

    WHEN 'SAVE'.
      UPDATE zadvmuth SET excl = zadvmuth-excl cldt = zadvmuth-cldt.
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
              v_fobinr.

      REFRESH : i_advmuti,
                i_advmuti1,
                i_licences.
      g_ztabstrip-pressed_tab  = 'ZTABSTRIP_FC1'.
      MESSAGE 'Exp. Invoice Status Changed' TYPE 'S'.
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
              v_fobinr.

      REFRESH : i_advmuti,
                i_advmuti1,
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
      v_amtinr1 = zadvmuth-netwr * zadvmuth-zspex.
      v_frtinr1 = zadvmuth-zspfrt * zadvmuth-zspex.
      v_insinr1 = zadvmuth-zspin * zadvmuth-zspex.
      v_cominr1 = zadvmuth-zspcom * zadvmuth-zspex.
      v_disinr1 = zadvmuth-zspdis * zadvmuth-zspex.
      v_fobinr1 = zadvmuth-zspfob * zadvmuth-zspex.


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
*      IF v_fkart NE 'ZF50' AND
*         v_fkart NE 'ZF51' AND
*         v_fkart NE 'ZF52' AND
*       v_fkart NE 'ZF53'.
     if  v_fkart ne 'ZEXP' and
         v_fkart ne 'ZDEX' .

        MESSAGE e019(zems) WITH zadvmuth-vbeln.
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
