*&---------------------------------------------------------------------*
*&  Include           Z_SD_M_20030005_PBO_3001                         *
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_3001  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3001 OUTPUT.
  SET PF-STATUS 'SCR3001'.
  SET TITLEBAR '3001'.
  CLEAR ok_code.

  LOOP AT SCREEN.
    IF screen-name = 'WA_ZSDTANNXINV-LICNO'.
      screen-active = 0.
      MODIFY SCREEN.
    ENDIF.
    IF screen-name = 'WA_ZSDTANNXINV-FORTLY'.
      screen-active = 0.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.

  IF NOT wa_zsdtannxinv-vbeln IS INITIAL.
    TYPES : BEGIN OF tt_vbrp,
              vbeln  TYPE  vbrp-vbeln,
              posnr  TYPE  vbrp-posnr,
              matnr  TYPE  vbrp-matnr,
              arktx  TYPE  vbrp-arktx,
              fkimg  TYPE  vbrp-fkimg,
              vrkme  TYPE  vbrp-vrkme,
              cmpre  TYPE  vbrp-cmpre,
              aubel  TYPE  vbrp-aubel,
              aupos  TYPE  vbrp-aupos,
              bismt  TYPE  mara-bismt,
              bstkd  TYPE  vbkd-bstkd,
              quotacategory  TYPE zhts-quotacategory,
              description    TYPE zhmts-description,
              vgbel  TYPE  vbrp-vgbel,
              vgpos  TYPE  vbrp-vgpos,
              spart  TYPE  vbrp-spart,
            END OF tt_vbrp.

    DATA : i_vbrp TYPE TABLE OF tt_vbrp,
           w_vbrp TYPE tt_vbrp.

    DATA : BEGIN OF l_zhmts OCCURS 0,
             matnr    TYPE  zhmts-matnr,
             country  TYPE  zhmts-country,
             htscode  TYPE  zhmts-htscode,
           END OF l_zhmts.

    DATA : BEGIN OF l_zhts OCCURS 0,
             htscode  TYPE  zhts-htscode,
             country  TYPE  zhts-country,
             quotacategory TYPE  zhts-quotacategory,
             description   TYPE  zhts-description,
           END OF l_zhts.

    DATA : BEGIN OF l_vbkd OCCURS 0,
             vbeln   TYPE  vbkd-vbeln,
             bstkd   TYPE  vbkd-bstkd,
           END OF l_vbkd,
           v_knumv LIKE vbrk-knumv.

    DATA : BEGIN OF l_vbak OCCURS 0,
             vbeln  TYPE vbak-vbeln,
             knumv TYPE vbak-knumv,
           END OF l_vbak.

    DATA: BEGIN OF l_knumv OCCURS 0,
             knumv TYPE konv-knumv,
             kposn TYPE konv-kposn,
             kschl TYPE konv-kschl,
             kbetr TYPE konv-kbetr,
             kwert TYPE konv-kwert,
          END OF l_knumv.

    CLEAR : i_vbrp,
            w_vbrp,
            l_zhmts[],
            l_zhmts,
            l_zhts[],
            l_zhts,
            l_vbkd[],
            l_vbkd.

    IF itab[] IS INITIAL.
      IF v_flag NE c_1 AND v_flag NE c_2.
**START OF MODIFICATION ON 21.02.2008
        SELECT vbeln
               knumv
        FROM vbak
        INTO TABLE l_vbak
        FOR ALL ENTRIES IN it_aubel
        WHERE vbeln = it_aubel-aubel.

        SELECT knumv
               kposn
               kschl
               kbetr
               kwert
        FROM konv
        INTO TABLE l_knumv
        FOR ALL ENTRIES IN l_vbak
        WHERE knumv = l_vbak-knumv.


**ENDS

        SELECT vbrp~vbeln
               vbrp~posnr
               vbrp~matnr
               vbrp~arktx
               fkimg
               vrkme
               cmpre
               aubel
               aupos
*  *             BSTKD
*  *             QUOTACATEGORY
*  *             ZHMTS~DESCRIPTION
               bismt
               vbrp~vgbel
               vbrp~vgpos
               vbrp~spart
          INTO CORRESPONDING FIELDS OF TABLE i_vbrp
          FROM vbrp
*  *       INNER JOIN VBKD
*  *          ON VBKD~VBELN = VBRP~AUBEL
*  *         AND VBKD~POSNR = VBRP~AUPOS
         INNER JOIN mara
            ON vbrp~matnr = mara~matnr
*  *       INNER JOIN ZHMTS
*  *          ON VBRP~MATNR = ZHMTS~MATNR
*  *       INNER JOIN ZHTS
*  *          ON ZHMTS~HTSCODE = ZHTS~HTSCODE
*  *         AND ZHMTS~COUNTRY = ZHTS~COUNTRY
         WHERE vbrp~vbeln = wa_zsdtannxinv-vbeln.
*  *         AND ZHMTS~COUNTRY = WA_VBRK-LAND1.
        IF NOT i_vbrp IS INITIAL.

*  Added by Raghuveer.N on 12.05.2006
          SELECT SINGLE knumv
            FROM vbrk
            INTO v_knumv
           WHERE vbeln = wa_zsdtannxinv-vbeln.

          SELECT kposn
                 kbetr
                 waers
            FROM konv
            INTO TABLE i_konv
           WHERE knumv = v_knumv
             AND kschl IN ('ZP04', 'ZP05', 'ZP06').


*  End
          SELECT vbeln
                 bstkd
            FROM vbkd
            INTO TABLE l_vbkd
             FOR ALL ENTRIES IN i_vbrp
           WHERE vbeln = i_vbrp-aubel.

          SELECT matnr
                 country
                 htscode
            FROM zhmts
            INTO TABLE l_zhmts
             FOR ALL ENTRIES IN i_vbrp
           WHERE matnr = i_vbrp-matnr.
          IF NOT l_zhmts[] IS INITIAL.
            SELECT htscode
                   country
                   quotacategory
                   description
              FROM zhts
              INTO TABLE l_zhts
               FOR ALL ENTRIES IN l_zhmts
             WHERE htscode = l_zhmts-htscode
               AND country = l_zhmts-country.
          ENDIF.
        ENDIF.

*        added by rmg
        SELECT vbeln
               posnr
               mpack
               ipack
               FROM zvbap
               INTO TABLE i_zvbap
               FOR ALL ENTRIES IN i_vbrp
               WHERE vbeln = i_vbrp-aubel
               AND   posnr = i_vbrp-aupos.

*        end of addition

        LOOP AT i_vbrp INTO w_vbrp.
          READ TABLE l_vbkd WITH KEY vbeln = w_vbrp-aubel.
          IF sy-subrc IS INITIAL.
            MOVE l_vbkd-bstkd TO w_vbrp-bstkd.
          ENDIF.

          READ TABLE l_zhmts WITH KEY matnr = w_vbrp-matnr.
          IF sy-subrc IS INITIAL.
            READ TABLE l_zhts WITH KEY htscode = l_zhmts-htscode
                                       country = l_zhmts-country.
            IF sy-subrc IS INITIAL.
              MOVE l_zhts-quotacategory TO w_vbrp-quotacategory.
              MOVE l_zhts-description   TO w_vbrp-description.
            ENDIF.
          ENDIF.
          MODIFY i_vbrp FROM w_vbrp.
          CLEAR : w_vbrp,
                  l_vbkd,
                  l_zhmts,
                  l_zhts.
        ENDLOOP.


        LOOP AT i_vbrp INTO w_vbrp.
          MOVE : sy-mandt TO itab-mandt,
                 wa_vbrk-bukrs TO itab-bukrs,
                 w_vbrp-vbeln TO itab-vbeln,
                 w_vbrp-posnr TO itab-posnr,
                 w_vbrp-matnr TO itab-matnr,
                 w_vbrp-fkimg TO itab-fkimg,
                 w_vbrp-vrkme TO itab-meins,
                 w_vbrp-bstkd  TO itab-bstkd,
                 w_vbrp-quotacategory TO itab-quotacategory,
                 w_vbrp-description   TO itab-description,
                 w_vbrp-bismt  TO itab-stlno,
                 wa_vbrk-waerk TO itab-waerk.
          IF w_vbrp-spart NE '50'.
            MOVE  w_vbrp-arktx TO itab-arktx.
          ELSE.
            v_tname = itab-matnr.
            SELECT SINGLE *
               FROM stxh
               WHERE tdobject = 'MATERIAL'
              AND tdname   = v_tname
              AND tdid   =   'BEST'
              AND tdspras  = 'E'.
            IF sy-subrc IS INITIAL.
              CALL FUNCTION 'READ_TEXT'
                     EXPORTING
                      client                        = sy-mandt
                       id                            = 'BEST'
                       language                      = 'E'
                       name                          = v_tname
                       object                        = 'MATERIAL'
*   ARCHIVE_HANDLE                = 0
*   LOCAL_CAT                     = ' '
* IMPORTING
*   HEADER                        =
                     TABLES
                       lines                         = it_mtext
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
              DELETE it_mtext WHERE tdline IS INITIAL
                                 OR tdline = '#'.
              LOOP AT it_mtext INTO wa_mtext.
                CONDENSE wa_mtext.
                CONCATENATE itab-arktx wa_mtext-tdline ' ' INTO itab-arktx.
              ENDLOOP.
              CLEAR : it_mtext[].
            ELSE.
              itab-arktx = w_vbrp-arktx.
            ENDIF.
          ENDIF.
** Rate Field from the sale order
          READ TABLE it_aubel INTO wa_vbrp1 WITH KEY vbeln = w_vbrp-vbeln.
          IF sy-subrc = 0.
            READ TABLE l_vbak WITH KEY vbeln = wa_vbrp1-aubel.
            IF sy-subrc = 0.
              READ TABLE l_knumv WITH KEY knumv = l_vbak-knumv
                                          kposn = w_vbrp-posnr
                                          kschl  = 'ZCTC'.
              IF sy-subrc = 0.
                MOVE: l_knumv-kbetr TO itab-rate.
              ENDIF.
              select single kwmeng into v_menge from vbap
              where vbeln = l_vbak-vbeln
              and matnr = w_vbrp-matnr.

              READ TABLE l_knumv WITH KEY knumv = l_vbak-knumv
                                          kposn = w_vbrp-posnr
                                          kschl = 'ZASV'.
              IF sy-subrc = 0.
                if v_menge is not initial.
                l_knumv-kwert = l_knumv-kwert / v_menge.
                MOVE: l_knumv-kwert TO itab-sprice.
                endif.
              ENDIF.

            ENDIF.
          ENDIF.

*       added by rmg
          READ TABLE i_zvbap INTO wa_zvbap WITH KEY vbeln = w_vbrp-aubel
                                                    posnr = w_vbrp-aupos.

          IF sy-subrc IS INITIAL.
            MOVE wa_zvbap-mpack TO itab-mpack.
            MOVE wa_zvbap-ipack TO itab-ipack.
          ENDIF.

*          itab-revision = '1'.
*       end of addition

**  ADDED BY RAGHUVEER.N ON 12.05.2006
*
*              clear w_konv.
*              READ TABLE I_KONV INTO W_KONV WITH KEY KPOSN = itab-posnr.
*              itab-rate = w_konv-kbetr.
*
**  END.

          itab-value = itab-fkimg * itab-rate.
          APPEND itab.
          CLEAR itab.
        ENDLOOP.
      ELSEIF v_flag = c_1 OR v_flag = c_2.
        SELECT *
          FROM zsafii
          INTO TABLE itab
         WHERE vbeln = wa_zsdtannxinv-vbeln.
        IF wa_zsdtannxinv-printup = 'X'.
          prnt_up = 'X'.
        ELSE.
          dn_up = 'X'.
        ENDIF.
*        PERFORM get_sale_order_details_c.
      ENDIF.
    ENDIF.
  ENDIF.

*-------Text Editor
  IF v_proforma IS INITIAL.
    v_tname  = wa_zsdtannxinv-vbeln.
  ELSE.
    v_tname = v_proforma.
  ENDIF.
  IF text_tab[] IS INITIAL.
    REFRESH it_text.
    SELECT SINGLE *
         FROM stxh
         WHERE tdobject = 'TEXT'
           AND    tdname   = v_tname
        AND tdid   =   'ST'
       AND tdspras  = 'E'.

    IF sy-subrc = 0.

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
          lines                         = it_text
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
*IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*ENDIF.
      CLEAR : wa_text_tab, text_tab[].
      LOOP AT it_text INTO wa_text.
        wa_text_tab = wa_text.
        APPEND wa_text_tab TO text_tab.
      ENDLOOP.
    ENDIF.
    IF init IS INITIAL.
      init = 'X'.
      CREATE OBJECT: container EXPORTING container_name = 'TEXTEDIT',
                     editor    EXPORTING parent = container
                     wordwrap_mode =
                  cl_gui_textedit=>wordwrap_at_fixed_position
               wordwrap_position = 256
               wordwrap_to_linebreak_mode = cl_gui_textedit=>true.
    ENDIF.
  ENDIF.
  CALL METHOD editor->set_text_as_r3table
    EXPORTING
      table = text_tab.
*--------Text Editor
  LOOP AT SCREEN .
    IF v_flag = c_1 OR v_flag = c_3.           "1 = change , 2 = display
      IF screen-name    = 'WA_VBRK-VBELN'
         OR screen-name = 'WA_VBRK-FKDAT'
         OR screen-name = 'WA_VBRK-NETWR'
         OR screen-name = 'WA_VBRK-WAERK'
         OR screen-name = 'WA_VBRK-KUNRG'.
        screen-input    = 0.
        screen-output   = 1.
        screen-active   = 1.
      ENDIF.
      MODIFY SCREEN.
    ENDIF.

    IF v_flag = c_2 OR v_flag = c_4.
      screen-input    = 0.
      screen-output   = 1.
      screen-active   = 1.
    ENDIF.
    MODIFY SCREEN.
  ENDLOOP.

  IF NOT itab[] IS INITIAL.
    DESCRIBE TABLE itab LINES zsafii-lines.
  ENDIF.

**********code added by Radhika on 30.11.2007.
  IF NOT zadvmuth-zcnf IS INITIAL.
*    CLEAR V_ZCNF.
    SELECT SINGLE name1
      FROM lfa1
      INTO v_zcnf
     WHERE lifnr = zadvmuth-zcnf.
  ENDIF.

  IF NOT zadvmuth-fwdag IS INITIAL.
    CLEAR v_fwdag.
    SELECT SINGLE name1
      FROM lfa1
      INTO v_fwdag
     WHERE lifnr = zadvmuth-fwdag.
  ENDIF.


**  Disable the line item heading
  LOOP AT itab.
    IF itab-matnr+0(1) = 'B'.
      d_flg = 1.
    ENDIF.
  ENDLOOP.

  IF d_flg = 1.
    LOOP AT SCREEN.
      IF screen-name = 'WA_ZSDTANNXINV-LINE_HEADING'.
        screen-input = 1.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
    CLEAR d_flg.
  ENDIF.

  wa_zsdtannxinv-contract_date = sy-datum.

ENDMODULE.                 " STATUS_3001  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  UPDATE_SCR_FIELDS  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_scr_fields OUTPUT.
  IF v_flag = c_2 OR v_flag = c_4.
    LOOP AT SCREEN.
      IF screen-name = 'ITAB-ARKTX'.
        screen-input    = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'ITAB-DESCRIPTION'.
        screen-input    = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'ITAB-RATE'.
        screen-input    = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'ITAB-PRPOSNR'.
        screen-input    = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'ITAB-GRWT'.
        screen-input    = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'ITAB-NETWT'.
        screen-input    = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'ITAB-MPACK'.
        screen-input    = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'ITAB-IPACK'.
        screen-input    = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'ITAB-RWEIGHT'.
        screen-input    = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'ITAB-NETVOL'.
        screen-input    = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'ITAB-SIONNO'.
        screen-input    = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'ITAB-SPRICE'.
        screen-input    = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'ITAB-NO_OF_PACK'.
        screen-input    = 0.
        MODIFY SCREEN.
      ENDIF.
      IF screen-name = 'ITAB-DESCRIPTION'.
        screen-input    = 0.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ENDIF.
  MOVE wa_vbrk-kurrf TO wa_zsdtannxinv-kurrf.
ENDMODULE.                 " UPDATE_SCR_FIELDS  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  set_cursor  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE set_cursor OUTPUT.
  IF NOT tc_cursor-field IS INITIAL.
    SET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line.
  ELSE.
    tc_cursor-field = 'WA_ZSDTANNXINV-BUYER'.
    SET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line.
  ENDIF.
ENDMODULE.                 " set_cursor  OUTPUT
*&---------------------------------------------------------------------*
*&      Module  EXIT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit INPUT.
  CASE ok_code.
*-- to navigate the initial screen of the transcation
    WHEN 'BACK'.
*      CLEAR ok_code.
* performing unlock on invoice no of table zsdtannxinv.
      PERFORM z_dequeue_vbeln.
      PERFORM unlock_saleorder.
      LEAVE TO SCREEN 0.
*-- to leave the transaction
    WHEN 'EXIT' OR 'CANCEL'.
      CLEAR ok_code.
      PERFORM unlock_saleorder.
      LEAVE TO SCREEN 0.
  ENDCASE.
ENDMODULE.                 " EXIT  INPUT
*&---------------------------------------------------------------------*
*&      Form  GET_SALE_ORDER_DETAILS_C
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_sale_order_details_c .
  SELECT vbeln
         posnr
        aubel
        aupos
  FROM vbrp INTO CORRESPONDING FIELDS OF TABLE i_vbrp
  FOR ALL ENTRIES IN itab
  WHERE vbeln = itab-vbeln
  AND  posnr = itab-posnr.

  IF i_vbrp[] IS NOT INITIAL.

    SELECT vbeln
           posnr
           mpack
           ipack
           FROM zvbap
           INTO TABLE i_zvbap
           FOR ALL ENTRIES IN i_vbrp
           WHERE vbeln = i_vbrp-aubel
           AND   posnr = i_vbrp-aupos.

    DATA: line TYPE i,
          counter TYPE i VALUE 0.
    IF i_vbrp[] IS NOT INITIAL.
      REFRESH it_aubel.
      LOOP AT i_vbrp INTO w_vbrp.
        wa_vbrp1-vbeln = w_vbrp-vbeln.
        wa_vbrp1-aubel = w_vbrp-aubel.
        COLLECT wa_vbrp1 INTO it_aubel.
      ENDLOOP.

      DESCRIBE TABLE it_aubel LINES line.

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
  ENDIF.

  SELECT vbeln
         knumv
  FROM vbak
  INTO TABLE l_vbak
  FOR ALL ENTRIES IN it_aubel
  WHERE vbeln = it_aubel-aubel.

  SELECT knumv
         kposn
         kschl
         kbetr
         kwert
  FROM konv
  INTO TABLE l_knumv
  FOR ALL ENTRIES IN l_vbak
  WHERE knumv = l_vbak-knumv.



  LOOP AT itab.
    counter = counter + 1.
    READ TABLE i_vbrp INTO w_vbrp WITH KEY vbeln = itab-vbeln
                                       posnr = itab-posnr.
    IF sy-subrc = 0.
      READ TABLE i_zvbap INTO wa_zvbap WITH KEY vbeln = w_vbrp-aubel
                                               posnr = w_vbrp-aupos.
      IF sy-subrc = 0.
        itab-mpack = wa_zvbap-mpack.
        itab-ipack = wa_zvbap-ipack.
        MODIFY itab INDEX counter.
      ENDIF.
      READ TABLE l_vbak WITH KEY vbeln = wa_vbrp-aubel.
      IF sy-subrc = 0.
        READ TABLE l_knumv WITH KEY knumv = l_vbak-knumv
                                       kposn = w_vbrp-posnr
                                       kschl  = 'ZCTC'.
        IF sy-subrc = 0.
          MOVE: l_knumv-kbetr TO itab-rate.
        ENDIF.
        READ TABLE l_knumv WITH KEY knumv = l_vbak-knumv
                                    kposn = w_vbrp-posnr
                                    kschl = 'ZASV'.
        IF sy-subrc = 0.
          l_knumv-kwert = l_knumv-kwert / itab-fkimg.
          MOVE: l_knumv-kwert TO itab-sprice.
        ENDIF.
      ENDIF.
    ENDIF.
    MODIFY itab INDEX counter.
  ENDLOOP.
ENDFORM.                    " GET_SALE_ORDER_DETAILS_C
