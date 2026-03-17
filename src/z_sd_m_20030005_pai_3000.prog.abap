*&---------------------------------------------------------------------*
*&  Include           Z_SD_M_20030005_PAI_3000                         *
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
MODULE user_command_3000 INPUT.

*--Conversion exit ALPHA, to convert external->internal format
  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = wa_zsdtannxinv-vbeln
    IMPORTING
      output = wa_zsdtannxinv-vbeln.


  CASE ok_code.

*-- Creating the Annexsure for Invoice
    WHEN 'CREAT'.                                               " CREAT
      CLEAR v_flag.
      CLEAR v_text.
*--check Invoice entered is exists or not
      PERFORM get_invoice_doc.
      IF sy-subrc EQ 0.
*-- getting the  customer name
        SELECT SINGLE aubel FROM vbrp INTO v_aubel
                             WHERE vbeln = wa_zsdtannxinv-vbeln.
        t_vbeln = wa_zsdtannxinv-vbeln.

**        Commented on 09.04.2008
**        Data shouldnt get picked up from earlier invoice.

*        IF sy-subrc IS INITIAL.
*          SELECT a~vbeln
*                 b~fkart
*                 FROM vbrp AS a
*                 INNER JOIN vbrk AS b
*                 ON a~vbeln = b~vbeln
*                 INTO TABLE it_documents
*                 WHERE a~aubel = v_aubel.
*          READ TABLE it_documents WITH KEY fkart = 'ZPRO'.
*          IF sy-subrc IS INITIAL.
*            v_proforma = it_documents-vbeln.
*          ELSE.
*            READ TABLE it_documents WITH KEY fkart = 'ZPST'.
*            IF sy-subrc IS INITIAL.
*              v_proforma = it_documents-vbeln.
*            ENDIF.
*          ENDIF.
*          IF v_proforma = t_vbeln.
*            CLEAR : v_proforma.
*          ENDIF.
*        ENDIF.

        IF v_proforma IS INITIAL.
          PERFORM get_pay_terms.
          PERFORM get_customer_name.
          PERFORM annexure_exist.
          IF sy-subrc <> 0.
            CLEAR wa_zsdtannxinv.

            wa_zsdtannxinv-vbeln = wa_vbrk-vbeln.
            IF NOT wa_zsdtannxinv-vbeln IS INITIAL.
              IF wa_zsdtannxinv-banka NE ''.
                SELECT SINGLE address1
                              address2
                              address3
                              address4
                              FROM zbank
                              INTO (wa_zsdtannxinv-address1,
                                     wa_zsdtannxinv-address2,
                                     wa_zsdtannxinv-address3,
                                     wa_zsdtannxinv-address4)
                              WHERE banka = wa_zsdtannxinv-banka.
                IF sy-subrc IS NOT INITIAL.
                  CLEAR: wa_zsdtannxinv-address1,
                         wa_zsdtannxinv-address2,
                         wa_zsdtannxinv-address3,
                         wa_zsdtannxinv-address4.
                ENDIF.
              ELSE.
                CLEAR: wa_zsdtannxinv-address1,
                       wa_zsdtannxinv-address2,
                       wa_zsdtannxinv-address3,
                       wa_zsdtannxinv-address4.
              ENDIF.



              IF wa_zsdtannxinv-ibanka NE ''.
                SELECT SINGLE address1
                              address2
                              address3
                              address4
                              FROM zbank
                              INTO (wa_zsdtannxinv-iaddress1,
                                     wa_zsdtannxinv-iaddress2,
                                     wa_zsdtannxinv-iaddress3,
                                     wa_zsdtannxinv-iaddress4)
                              WHERE banka = wa_zsdtannxinv-ibanka.
                IF sy-subrc IS NOT INITIAL.
                  CLEAR: wa_zsdtannxinv-iaddress1,
                         wa_zsdtannxinv-iaddress2,
                         wa_zsdtannxinv-iaddress3,
                         wa_zsdtannxinv-iaddress4.
                ENDIF.
              ELSE.
                CLEAR: wa_zsdtannxinv-iaddress1,
                       wa_zsdtannxinv-iaddress2,
                       wa_zsdtannxinv-iaddress3,
                       wa_zsdtannxinv-iaddress4.
              ENDIF.




*end
              SELECT SINGLE vbelv
                FROM vbfa
                INTO v_vbelv
               WHERE vbeln = wa_zsdtannxinv-vbeln
                 AND vbtyp_v = 'C'.
              IF sy-subrc IS INITIAL.
                SELECT SINGLE vsart
                  FROM vbkd
                  INTO v_vsart
                 WHERE vbeln = v_vbelv
                   AND posnr = '00000'.
                IF sy-subrc IS INITIAL.
                  SELECT SINGLE bezei
                    FROM t173t
                    INTO wa_zsdtannxinv-modeoftr
                   WHERE vsart = v_vsart
                     AND spras = 'E'.
                ENDIF.
              ENDIF.
            ENDIF.

            IF NOT wa_vbrk-land1 IS INITIAL.
              SELECT SINGLE landx
                FROM t005t
                INTO wa_zsdtannxinv-destination
               WHERE land1 = wa_vbrk-land1
                 AND spras = 'E'.
            ENDIF.


            wa_zsdtannxinv-inco1 = wa_vbrk-inco1.
            wa_zsdtannxinv-inco2 = wa_vbrk-inco2.
            wa_zsdtannxinv-vtext = v_text.
            wa_zsdtannxinv-baanr = v_baanr.
            wa_zsdtannxinv-netwt = v_ntgew.
            wa_zsdtannxinv-grosswt = v_brgew.
            wa_zsdtannxinv-custname = v_name1.
            wa_zsdtannxinv-companyaddr11 = wa_adrc-str_suppl1.
            IF wa_adrc-street IS NOT INITIAL.
              CONCATENATE wa_adrc-str_suppl2 wa_adrc-street
                     INTO wa_zsdtannxinv-companyaddr12
                SEPARATED BY ', '.
            ELSE.
              wa_zsdtannxinv-companyaddr12 = wa_adrc-str_suppl2.
            ENDIF.
*          wa_zsdtannxinv-companyaddr12 = wa_adrc-str_suppl2.
            IF wa_adrc-post_code1 IS NOT INITIAL.
              CONCATENATE wa_adrc-city1 wa_adrc-post_code1
                     INTO wa_zsdtannxinv-companyaddr13
                SEPARATED BY ' - '.

            ELSE.
              wa_zsdtannxinv-companyaddr13 = wa_adrc-city1 .
            ENDIF.
*          wa_zsdtannxinv-companyaddr13 = wa_adrc-str_suppl3.
            wa_zsdtannxinv-notifyname21 = v_name1.
            wa_zsdtannxinv-notifyname22 = wa_zsdtannxinv-companyaddr11.
            wa_zsdtannxinv-notifyname23 = wa_zsdtannxinv-companyaddr12.
            wa_zsdtannxinv-notifyname24 = wa_zsdtannxinv-companyaddr13.
            SELECT SINGLE landx
              FROM t005t
              INTO wa_zsdtannxinv-companyaddr14
             WHERE land1 = wa_adrc-country
               AND spras = 'E'.
*          wa_zsdtannxinv-companyaddr14 = wa_adrc-country.

            wa_zsdtannxinv-iecno         = wa_adrc1-sort2.
            wa_zsdtannxinv-notifyname25 = wa_zsdtannxinv-companyaddr14.
*          wa_zsdtannxinv-manufacturename = v_butxt.
*          wa_zsdtannxinv-factoryaddr11   = wa_adrc1-str_suppl1.
*          IF wa_adrc1-street IS NOT INITIAL.
*            CONCATENATE wa_adrc1-str_suppl2 wa_adrc1-street
*                   INTO wa_zsdtannxinv-factoryaddr12
*              SEPARATED BY ', '.
*          ELSE.
*            wa_zsdtannxinv-factoryaddr12   = wa_adrc1-str_suppl2 .
*          ENDIF.
**        WA_ZSDTANNXINV-FACTORYADDR12   = WA_ADRC1-STREET.
*          IF wa_adrc1-post_code1 IS NOT INITIAL.
*            CONCATENATE wa_adrc1-city1 wa_adrc1-post_code1
*                   INTO wa_zsdtannxinv-factoryaddr13
*              SEPARATED BY ' - '.
*          ELSE.
*            wa_zsdtannxinv-factoryaddr13   = wa_adrc1-city1 .
*          ENDIF.
**        WA_ZSDTANNXINV-FACTORYADDR13   = WA_ADRC1-CITY1.
*          SELECT SINGLE landx
*            FROM t005t
*            INTO wa_zsdtannxinv-factoryaddr14
*           WHERE land1 = wa_adrc1-country
*             AND spras = 'E'.
**          wa_zsdtannxinv-factoryaddr14   = wa_adrc1-post_code1.
            PERFORM get_sale_order_details.
            PERFORM get_packing.   " Added By Srikanth
            CALL SCREEN 3001.
          ELSE.
            MESSAGE i002(zsdmc).  " if annexsure is already created
          ENDIF.                                       " for sy-subrc <> 0
        ELSE.
          SELECT SINGLE * FROM zsdtannxinv WHERE vbeln = t_vbeln.
          IF sy-subrc <> 0.
            SELECT SINGLE * FROM zsdtannxinv INTO wa_zsdtannxinv
                                      WHERE vbeln = v_proforma.
            SELECT SINGLE * FROM zsafipreship INTO wa_zsafipreship
                                      WHERE vbeln = v_proforma.
            SELECT * FROM zsafii INTO TABLE itab
                                 WHERE vbeln = v_proforma.
            wa_zsdtannxinv-vbeln = t_vbeln.
            LOOP AT itab.
              itab-vbeln = t_vbeln.
              MODIFY itab INDEX sy-tabix.
            ENDLOOP.
            wa_zsafipreship-gsptxt1 = 'The Goods are wholly obtained in india'.
            wa_zsafipreship-gsptxt2 = 'Shipment not effected'.
            wa_zsafipreship-gsptxt3 = 'Copy of out invoice no.'.
            wa_zsafipreship-gsptxt4 = 'Manufactures"s Certificate'.
            wa_zsafipreship-gsptxt5 = 'Registration No.'.
            CALL SCREEN 3001.
          ELSE.
            MESSAGE i002(zsdmc).
          ENDIF.
        ENDIF.
      ELSE.
        MESSAGE i001(zsdmc).
      ENDIF.                                             " sy-subrc EQ 0
      CLEAR ok_code.

*-- for DISPLAY button
    WHEN 'DISP'.
      CLEAR wa_vbrk.
      CLEAR v_name1.
*--check Invoice entered is exists or not
      PERFORM get_invoice_doc.
      IF wa_vbrk IS INITIAL.
        MESSAGE i001(zsdmc).
      ELSE.
*-- seleting the  customer name
        PERFORM get_pay_terms.
        PERFORM get_customer_name.
*----> Setting the text editor
*        PERFORM get_text.
*--check Annexsure is already created
        PERFORM annexure_exist.
        IF sy-subrc <> 0.
          MESSAGE i003(zsdmc).
        ELSE.
          v_flag   = c_2.
          wa_zsafipreship-gsptxt1 = 'The Goods are wholly obtained in india'.
          wa_zsafipreship-gsptxt2 = 'Shipment not effected'.
          wa_zsafipreship-gsptxt3 = 'Copy of out invoice no.'.
          wa_zsafipreship-gsptxt4 = 'Manufactures"s Certificate'.
          wa_zsafipreship-gsptxt5 = 'Registration No.'.
          CALL SCREEN 3001.
        ENDIF.                                           "sy-subrc <> 0
      ENDIF.                                        " wa_vbrk IS INITIAL
      CLEAR ok_code.


*-- for CHANGE button
    WHEN 'CHANG'.
      CLEAR wa_vbrk.
      CLEAR v_name1.
*--check Invoice entered is exists or not
      PERFORM get_invoice_doc.
      IF wa_vbrk IS INITIAL.
        MESSAGE i001(zsdmc).
      ELSE.
*-- seleting the  customer name
        PERFORM get_pay_terms.
        PERFORM get_customer_name.
*----> Setting the text editor
*        PERFORM get_text.
*--check Annexsure is already created
        PERFORM annexure_exist.
        IF sy-subrc <> 0.
          MESSAGE i003(zsdmc).
        ELSE.
          v_flag   = c_1.

* performing lock on invoice no of table zsdtannxinv
          PERFORM z_enque_vbeln.
          CALL SCREEN 3001.
        ENDIF.                                           " sy-subrc <> 0
      ENDIF.                                        " wa_vbrk IS INITIAL


*-- for BACK or CANCEL button
    WHEN 'BACK' OR  'CANCEL' OR 'EXIT'.
      CLEAR ok_code.
      LEAVE TO SCREEN 0.

  ENDCASE.
*-- For getting the transport detail from sale order.
*-- For the field mode of transport and port of loading.
ENDMODULE.                 " USER_COMMAND_3000  INPUT




*&---------------------------------------------------------------------*
*&      Module  exit_screen  INPUT
*&---------------------------------------------------------------------*
MODULE exit_screen INPUT.
  LEAVE TO SCREEN 0.
ENDMODULE.                                          " exit_screen  INPUT



*&---------------------------------------------------------------------*
*&      Form  get_invoice_doc
*&---------------------------------------------------------------------*
FORM get_invoice_doc .
*-- selecting the invoice details into work area to check whether the
*--Invoice entered is exists or not
  SELECT SINGLE vbeln
                kunrg
                fkdat
                netwr
                waerk
                inco1
                inco2
                zterm
                lcnum
                bukrs
                land1
                kurrf
           FROM vbrk
           INTO CORRESPONDING FIELDS OF wa_vbrk
          WHERE vbeln = wa_zsdtannxinv-vbeln.
  MOVE wa_vbrk-kurrf TO wa_zsdtannxinv-kurrf.

ENDFORM.          " get_invoice_doc

*&---------------------------------------------------------------------*
*&      Form  get_pay_terms
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM get_pay_terms.
*---selecting payment terms,net weight and gross weight
  IF wa_vbrk-zterm+0(1) = 'Z'.
    SELECT SINGLE vtext
             FROM tvzbt
             INTO v_text
            WHERE zterm = wa_vbrk-zterm
            AND spras = 'EN'.
  ELSE.
    SELECT SINGLE text1
                   FROM t052u
                   INTO v_text
                   WHERE zterm EQ wa_vbrk-zterm
                   AND spras EQ 'EN'.
  ENDIF.
  SELECT SINGLE baanr
           FROM akkb
           INTO v_baanr
          WHERE lcnum = wa_vbrk-lcnum
            AND bafkt = 'O'.
  SELECT vbeln
         posnr
         ntgew
         brgew
         aubel "Sale Order Number added on 21.02.2008 By PS
    FROM vbrp
    INTO TABLE it_vbrp
   WHERE vbeln = wa_zsdtannxinv-vbeln.
  CLEAR: v_ntgew,
          v_brgew,
         wa_vbrp.
  LOOP AT it_vbrp INTO wa_vbrp.
    v_ntgew = v_ntgew + wa_vbrp-ntgew.
    v_brgew = v_brgew + wa_vbrp-brgew.
  ENDLOOP.


ENDFORM.                    "get_pay_terms




*&---------------------------------------------------------------------*
*&      Form  get_customer_name
*&---------------------------------------------------------------------*
FORM get_customer_name .
*-- selecting the  customer name into v_name1
  SELECT SINGLE kunnr
           FROM vbpa
           INTO v_kunnr
          WHERE vbeln = wa_zsdtannxinv-vbeln
            AND parvw = 'RE'.
  SELECT SINGLE name1
                adrnr
           FROM kna1
           INTO (v_name1, v_adrnr)
          WHERE kunnr = v_kunnr.


  SELECT SINGLE name1
                city1
                street
                str_suppl1
                str_suppl2
                str_suppl3
                post_code1
                country
                sort2
           FROM adrc
           INTO CORRESPONDING FIELDS OF wa_adrc
          WHERE addrnumber = v_adrnr.
  CLEAR v_adrnr.
  SELECT SINGLE butxt
                adrnr
           FROM t001
           INTO (v_butxt, v_adrnr)
           WHERE bukrs = wa_vbrk-bukrs.

  SELECT SINGLE street
                str_suppl2
                city1
                str_suppl1
                post_code1
                sort2
                country
           FROM adrc
           INTO CORRESPONDING FIELDS OF wa_adrc1
          WHERE addrnumber = v_adrnr.

ENDFORM.                                             " get_customer_name




*&---------------------------------------------------------------------*
*&      Form  Annexure_exist
*&---------------------------------------------------------------------*
FORM annexure_exist .
*--checking whether Annexsure is already created
  SELECT SINGLE * FROM zsafipreship
         INTO wa_zsafipreship
         WHERE vbeln = wa_zsdtannxinv-vbeln.
  SELECT SINGLE *
    FROM zsdtannxinv
    INTO CORRESPONDING FIELDS OF wa_zsdtannxinv
   WHERE vbeln = wa_zsdtannxinv-vbeln.

  IF wa_zsdtannxinv-zpsel = 'D'.
    rad1 = 'X' .
  ELSEIF wa_zsdtannxinv-zpsel = 'C'.
    rad2 = 'X'.
  ENDIF.
ENDFORM.                                                " Annexure_exist
*&---------------------------------------------------------------------*
*&      Module  CHECK_DATA  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_data INPUT.
  IF NOT wa_zsdtannxinv-vbeln IS INITIAL.
    DATA : v_vbeln TYPE vbrk,
           v_vbeln1(10) TYPE n.
    CLEAR v_vbeln.
    CLEAR lock_flg.

    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
      EXPORTING
        input  = wa_zsdtannxinv-vbeln
      IMPORTING
        output = v_vbeln1.

    SELECT SINGLE *
      FROM vbrk
      INTO v_vbeln
     WHERE vbeln = v_vbeln1.
    IF sy-subrc IS INITIAL.
      if v_vbeln-bukrs eq '1000'.
      IF v_vbeln-land1 = 'IN'. " Commented on 24.02.08
        MESSAGE 'Not a Valid Document' TYPE 'E'.
      ENDIF.
      elseif v_vbeln-bukrs eq '2000'.
      IF v_vbeln-land1 = 'AE'. " Commented on 24.02.08
        MESSAGE 'Not a Valid Document' TYPE 'E'.
      ENDIF.
      endif.
    ELSE.
      MESSAGE 'Not a Valid Document' TYPE 'E'.
    ENDIF.
    REFRESH itab.
  ENDIF.
ENDMODULE.                 " CHECK_DATA  INPUT
*&---------------------------------------------------------------------*
*&      Form  GET_SALE_ORDER_DETAILS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_sale_order_details .
  DATA: line TYPE i.
  IF it_vbrp[] IS NOT INITIAL.
    REFRESH it_aubel.
    LOOP AT it_vbrp INTO wa_vbrp.
      wa_vbrp1-vbeln = wa_vbrp-vbeln.
      wa_vbrp1-aubel = wa_vbrp-aubel.
      COLLECT wa_vbrp1 INTO it_aubel.
    ENDLOOP.

    DESCRIBE TABLE it_aubel LINES line.

    LOOP AT it_aubel INTO wa_vbrp1.
      PERFORM lock_sale_order.
    ENDLOOP.
    IF line  = 1.
      SELECT SINGLE mship
                    pload
                    corg
      FROM zvbak INTO (wa_zsdtannxinv-modeoftr, wa_zsdtannxinv-portofl,
                       wa_zsdtannxinv-orgin)
      WHERE vbeln = wa_vbrp1-aubel.
    ENDIF.
    READ TABLE it_aubel INTO wa_vbrp1 INDEX 1.
    IF sy-subrc IS INITIAL.
      SELECT SINGLE bstnk bstdk FROM vbak
                    INTO (wa_zsdtannxinv-buyer, wa_zsdtannxinv-buyer_dat)
                    WHERE vbeln = wa_vbrp1-aubel.
    ENDIF.
  ENDIF.

ENDFORM.                    " GET_SALE_ORDER_DETAILS
*&---------------------------------------------------------------------*
*&      Form  GET_PACKING
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_packing.
*  SELECT vbeln posnr mpack ipack FROM zvbap
*         INTO TABLE i_zvbap2
*         FOR ALL ENTRIES IN it_vbrp
*         WHERE vbeln = it_vbrp-aubel
*           AND posnr = it_vbrp-posnr.
*  IF sy-subrc IS INITIAL.
*    LOOP AT i_zvbap2 INTO wa_zvbap2.
*      APPEND wa_zvbap2-mpack TO text_tab2.
*      APPEND wa_zvbap2-ipack TO text_tab2.
*    ENDLOOP.
*  ENDIF.

  LOOP AT it_vbrp INTO wa_vbrp.
    REFRESH it_text1.
    CLEAR : v_tname.
    CONCATENATE wa_vbrp-aubel wa_vbrp-posnr INTO v_tname.
    SELECT SINGLE *
         FROM stxh
         WHERE tdobject = 'VBBP'
           AND    tdname   = v_tname
        AND tdid   =   '0010'
       AND tdspras  = 'E'.
    IF sy-subrc = 0.

      CALL FUNCTION 'READ_TEXT'
        EXPORTING
         client                        = sy-mandt
          id                            = '0010'
          language                      = 'E'
          name                          = v_tname
          object                        = 'VBBP'
*   ARCHIVE_HANDLE                = 0
*   LOCAL_CAT                     = ' '
* IMPORTING
*   HEADER                        =
        TABLES
          lines                         = it_text1
       EXCEPTIONS
         id                            = 1
         language                      = 2
         name                          = 3
         not_found                     = 4
         object                        = 5
         reference_check               = 6
         wrong_access_to_archive       = 7
         OTHERS                        = 8
                .
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.
      LOOP AT it_text1 INTO wa_text1.
        wa_text_tab2 = wa_text1-tdline.
        APPEND wa_text_tab2 TO text_tab1.
      ENDLOOP.
    ENDIF.
  ENDLOOP.
ENDFORM.                    " GET_PACKING
*&---------------------------------------------------------------------*
*&      Form  GET_TEXT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_text .
  CLEAR : v_tname, it_text1[].
  CONCATENATE wa_zsdtannxinv-vbeln 'P' INTO v_tname.
  SELECT SINGLE *
     FROM stxh
     WHERE tdobject = 'TEXT'
    AND tdname   = v_tname
    AND tdid   =   'ST'
    AND tdspras  = 'E'.
  IF sy-subrc IS INITIAL.
    CALL FUNCTION 'READ_TEXT'
           EXPORTING
            client                        = sy-mandt
             id                            = 'ST'
             language                      = 'E'
             name                          = v_tname
             object                        = 'TEXT'
*   ARCHIVE_HANDLE                = 0
*   LOCAL_CAT                     = ' '
* IMPORTING
*   HEADER                        =
           TABLES
             lines                         = it_text1
          EXCEPTIONS
            id                            = 1
            language                      = 2
            name                          = 3
            not_found                     = 4
            object                        = 5
            reference_check               = 6
            wrong_access_to_archive       = 7
            OTHERS                        = 8
                   .
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.
    DELETE it_text1 WHERE tdline = '#'.
    LOOP AT it_text1 INTO wa_text1.
      wa_text_tab1 = wa_text1-tdline.
      v_line_length = STRLEN( wa_text_tab1 ).
      IF v_line_length > 0.
        v_line_length = v_line_length - 1.
        wa_text_tab1 = wa_text_tab1+0(v_line_length).
      ENDIF.
      CLEAR v_line_length.
      APPEND wa_text_tab1 TO text_tab1.
      CLEAR wa_text_tab1.
    ENDLOOP.
  ENDIF.

  CLEAR : v_tname, it_text1[].
  CONCATENATE wa_zsdtannxinv-vbeln 'S' INTO v_tname.
  SELECT SINGLE *
     FROM stxh
     WHERE tdobject = 'TEXT'
    AND tdname   = v_tname
    AND tdid   =   'ST'
    AND tdspras  = 'E'.
  IF sy-subrc IS INITIAL.
    CALL FUNCTION 'READ_TEXT'
           EXPORTING
            client                        = sy-mandt
             id                            = 'ST'
             language                      = 'E'
             name                          = v_tname
             object                        = 'TEXT'
*   ARCHIVE_HANDLE                = 0
*   LOCAL_CAT                     = ' '
* IMPORTING
*   HEADER                        =
           TABLES
             lines                         = it_text1
          EXCEPTIONS
            id                            = 1
            language                      = 2
            name                          = 3
            not_found                     = 4
            object                        = 5
            reference_check               = 6
            wrong_access_to_archive       = 7
            OTHERS                        = 8
                   .
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.
    DELETE it_text1 WHERE tdline = '#'.
    LOOP AT it_text1 INTO wa_text1.
      wa_text_tab2 = wa_text1-tdline.
      v_line_length = STRLEN( wa_text_tab2 ).
      IF v_line_length > 0.
        v_line_length = v_line_length - 1.
        wa_text_tab2 = wa_text_tab2+0(v_line_length).
      ENDIF.
      CLEAR v_line_length.
      APPEND wa_text_tab2 TO text_tab2.
      CLEAR wa_text_tab2.
    ENDLOOP.
  ENDIF.
ENDFORM.                    " GET_TEXT
