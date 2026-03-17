*&---------------------------------------------------------------------*
*& Report  Z_EMS_R_IMPORTS                                             *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*
*{   REPLACE        APDK902636                                        1
*\
*\REPORT  z_ems_r_imports  MESSAGE-ID zems.
*\TYPE-POOLS : slis.
*\*---------------------------------------------------------------------

*\*--declaration of tables

*\*---------------------------------------------------------------------

*\TABLES : mkpf,
*\         mseg,
*\         ekko,
*\         ekpo,
*\         zadvimh,
*\         zadvimi,
*\         zimlic.
*\*---------------------------------------------------------------------

*\*--declaration of constants
*\*---------------------------------------------------------------------

*\CONSTANTS    : c_1        TYPE    i         VALUE      1,
*\               c_x        TYPE    c         VALUE      'X',
*\               c_space    TYPE    c         VALUE      ' ',
*\               c_0        TYPE    i         VALUE      0,
*\               c_l        TYPE    c         VALUE      'L'.
*\.
*\
*\*---------------------------------------------------------------------

*\*--declaration of types
*\*---------------------------------------------------------------------

*\TYPES : BEGIN OF t_gr,
*\            mblnr      TYPE      mkpf-mblnr,
*\            bldat      TYPE      mkpf-bldat,
*\            bwart      TYPE      mseg-bwart,
*\            werks      TYPE      mseg-werks,
*\            matnr      TYPE      mseg-matnr,
*\            menge      TYPE      mseg-menge,
*\            meins      TYPE      mseg-meins,
*\            ebeln      TYPE      mseg-ebeln,
*\            ebelp      TYPE      mseg-ebelp,
*\            lifnr      TYPE      mseg-lifnr,
*\            smbln      TYPE      mseg-smbln,
*\        END OF t_gr,
*\
*\*--purchase order details
*\        BEGIN OF t_ekko,
*\           ebeln       TYPE      ekko-ebeln,
*\           aedat       TYPE      ekko-aedat,
*\           waers       TYPE      ekko-waers,
*\           ebelp       TYPE      ekpo-ebelp,
*\           netpr       TYPE      ekpo-netpr,
*\        END OF t_ekko,
*\
*\*--for vendor details
*\        BEGIN OF t_lfa1,
*\            lifnr      TYPE      lfa1-lifnr,
*\            name1      TYPE      lfa1-name1,
*\        END OF t_lfa1,
*\
*\*--import details from add on package
*\        BEGIN OF t_imh,
*\           zinboe      TYPE      zadvimh-zinboe,
*\           vbeln       TYPE      zadvimh-vbeln,
*\           ebeln       TYPE      zadvimh-ebeln,
*\           zexboe      TYPE      zadvimh-zexboe,
*\           zboedt      TYPE      zadvimh-zboedt,
*\           ziddt       TYPE      zadvimh-ziddt,
*\        END OF t_imh,
*\
*\        BEGIN OF t_boe,
*\           vbeln       TYPE      zimlic-vbeln,
*\           zinboe      TYPE      zimlic-zinboe,
*\           posnr       TYPE      zimlic-posnr,
*\           zcdamt      TYPE      zimlic-zcdamt,
*\           zcvdamt     TYPE      zimlic-zcvdamt,
*\           zedamt      TYPE      zimlic-zedamt,
*\           zectd       TYPE      zimlic-zectd,
*\           zseccvd     TYPE      zimlic-zseccvd,
*\           zsectd      TYPE      zimlic-zsectd,
*\        END OF t_boe,
*\
*\*--import item details
*\        BEGIN OF t_imi,
*\           vbeln       TYPE      zadvimi-vbeln,
*\           zinboe      TYPE      zadvimi-zinboe,
*\           posnr       TYPE      zadvimi-posnr,
*\           matnr       TYPE      zadvimi-matnr,
*\           zrqty       TYPE      zadvimi-zrqty,
*\           kurrf       TYPE      zadvimi-kurrf,
*\           zacsval     TYPE      zadvimi-zacsval,
*\           zacpd       TYPE      zadvimi-zacpd,
*\           zdtsave     TYPE      zadvimi-zdtsave,
*\           zdecrd      TYPE      zadvimi-zdecrd,
*\        END OF  t_imi,
*\
*\        BEGIN OF t_mblnr,
*\        mblnr TYPE mkpf-mblnr,
*\        frbnr TYPE mkpf-frbnr,
*\        END OF t_mblnr.
*\
*\*---------------------------------------------------------------------

*\*--declaration of internal tables
*\*---------------------------------------------------------------------

*\DATA : i_gr           TYPE       TABLE OF t_gr,
*\       it_102         TYPE       TABLE OF t_gr,
*\       i_lfa1         TYPE       TABLE OF t_lfa1,
*\       i_imh          TYPE       TABLE OF t_imh,
*\       i_imi          TYPE       TABLE OF t_imi,
*\       i_imit         TYPE       TABLE OF t_imi,
*\       i_lic          TYPE       TABLE OF zimlic,
*\       i_ekko         TYPE       TABLE OF t_ekko,
*\       i_fcat         TYPE       TABLE OF slis_fieldcat_alv,
*\       i_sort         TYPE       TABLE OF slis_sortinfo_alv,
*\       it_header      TYPE       TABLE OF slis_listheader,
*\       it_fevents     TYPE       TABLE OF slis_alv_event,
*\       it_layo        TYPE       slis_layout_alv,
*\       i_boe          TYPE       TABLE OF t_boe,
*\       it_mblnr       TYPE       TABLE OF  t_mblnr.
*\
*\
*\DATA : BEGIN OF i_final OCCURS 0,
*\          ebeln       LIKE       ekko-ebeln,
*\          aedat       LIKE       ekko-aedat,
*\          vbeln       LIKE       zadvimh-vbeln,
*\          ziddt       LIKE       zadvimh-ziddt,
*\          name1       LIKE       lfa1-name1,
*\          mblnr       LIKE       mkpf-mblnr,
*\          bldat       LIKE       mkpf-bldat,
*\          zexboe      LIKE       zadvimh-zexboe,
*\          zboedt      LIKE       zadvimh-zboedt,
*\          werks       LIKE       mseg-werks,
*\          matnr       LIKE       mseg-matnr,
*\          menge       LIKE       mseg-menge,
*\          meins       LIKE       mseg-meins,
*\          netwr       LIKE       ekpo-netwr,
*\          waers       LIKE       ekko-waers,
*\          netin       LIKE       ekpo-netwr,
*\          zacsval     LIKE       zadvimi-zacsval,
*\          zcdamt      LIKE       zimlic-zcdamt,
*\          zcvdamt     LIKE       zimlic-zcvdamt,
*\          zedamt      LIKE       zimlic-zedamt,
*\          zseccvd     LIKE       zimlic-zseccvd,
*\          zectd       LIKE       zimlic-zectd,
*\          zsectd      LIKE       zimlic-zsectd,
*\          ztotdt      LIKE       ekpo-netwr,
*\          zacpd       LIKE       zadvimi-zacpd,
*\          zdtsave     LIKE       zadvimi-zdtsave,
*\          zdecrd      LIKE       zadvimi-zdecrd,
*\          zlity       LIKE       zimlic-zlity,
*\          zalno       LIKE       zimlic-zalno,
*\          fkimg       LIKE       zimlic-fkimg,
*\          zmeins      LIKE       zimlic-zmeins,
*\       END OF i_final.
*\
*\*---------------------------------------------------------------------

*\*--declaration of work areas
*\*---------------------------------------------------------------------

*\DATA : wa_gr          TYPE       t_gr,
*\       wa_102         TYPE       t_gr,
*\       wa_lfa1        TYPE       t_lfa1,
*\       wa_imh         TYPE       t_imh,
*\       wa_fcat        TYPE       slis_fieldcat_alv,
*\       wa_header      TYPE       slis_listheader,
*\       wa_fevents     TYPE       slis_alv_event,
*\       wa_imi         TYPE       t_imi,
*\       wa_lic         TYPE       zimlic,
*\       wa_ekko        TYPE       t_ekko,
*\       wa_final       LIKE       LINE OF i_final,
*\       wa_sort        TYPE       slis_sortinfo_alv,
*\       wa_boe         TYPE       t_boe,
*\       wa_mblnr       TYPE       t_mblnr.
*\
*\*---------------------------------------------------------------------

*\*--declaration of work variables
*\*---------------------------------------------------------------------

*\DATA : v_repid        TYPE       sy-repid,
*\       v_bldat(100)   TYPE c,
*\       v_day(2)       TYPE c,
*\       v_mon(2)       TYPE c,
*\       v_year(4)      TYPE c,
*\       v_bldats(10)   TYPE c,
*\       v_day1(2)      TYPE c,
*\       v_mon1(2)      TYPE c,
*\       v_kurrf        TYPE vbrk-kurrf,
*\       v_year1(4)     TYPE c,
*\       v_bldats1(10)  TYPE c.
*\
*\
*\*---------------------------------------------------------------------

*\*--defining selection screen
*\*---------------------------------------------------------------------

*\SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-001.
*\SELECT-OPTIONS    :    s_werks     FOR     mseg-werks,
*\                       s_mblnr     FOR     mkpf-mblnr,
*\                       s_bldat     FOR     mkpf-bldat,
*\                       s_matnr     FOR     mseg-matnr,
*\                       s_lifnr     FOR     mseg-lifnr.
*\SELECTION-SCREEN END OF BLOCK blk.
*\
*\*---------------------------------------------------------------------

*\*--load of program
*\*---------------------------------------------------------------------

*\LOAD-OF-PROGRAM.
*\  MOVE sy-repid TO v_repid.
*\  MOVE sy-datum TO s_bldat-low.
*\  MOVE sy-datum TO s_bldat-high.
*\  APPEND s_bldat.
*\
*\*---------------------------------------------------------------------

*\*--at selection screen events
*\*---------------------------------------------------------------------

*\*--validation of plant entered
*\AT SELECTION-SCREEN ON s_werks.
*\  IF NOT s_werks-low IS INITIAL.
*\    SELECT SINGLE werks
*\             FROM t001w
*\             INTO wa_gr-werks
*\            WHERE werks IN s_werks.
*\
*\    IF NOT sy-subrc IS INITIAL.
*\      MESSAGE e037 WITH
*\      'Is Invalid Plant..Please Enter A Valid Plant'.
*\    ELSE.
*\      CLEAR wa_gr.
*\    ENDIF.
*\  ENDIF.
*\
*\*--validation of material document entered
*\AT SELECTION-SCREEN ON s_mblnr.
*\  IF NOT s_mblnr IS INITIAL.
*\    SELECT SINGLE mblnr
*\             FROM mkpf
*\             INTO wa_gr-mblnr
*\            WHERE mblnr EQ s_mblnr-low.
*\    IF NOT sy-subrc IS INITIAL.
*\      MESSAGE e037 WITH
*\      'Is Invalid Document No..Please Enter a Valid One'.
*\    ELSE.
*\      CLEAR wa_gr.
*\    ENDIF.
*\  ENDIF.
*\
*\*--validation of material entered
*\AT SELECTION-SCREEN ON s_matnr.
*\  IF NOT s_matnr IS INITIAL.
*\    SELECT SINGLE matnr
*\             FROM mara
*\             INTO wa_gr-matnr
*\            WHERE matnr IN s_matnr.
*\    IF NOT sy-subrc IS INITIAL.
*\      MESSAGE e037 WITH
*\      'Invalid Material..Please Enter a Valid One'.
*\    ELSE.
*\      CLEAR wa_gr.
*\    ENDIF.
*\  ENDIF.
*\
*\*--validation of vendor
*\AT SELECTION-SCREEN ON s_lifnr.
*\  IF NOT s_lifnr IS INITIAL.
*\    SELECT SINGLE lifnr
*\             FROM lfa1
*\             INTO wa_gr-lifnr
*\            WHERE lifnr IN s_lifnr.
*\    IF NOT sy-subrc IS INITIAL.
*\      MESSAGE e037 WITH
*\      'Please Enter a Valid Vendor'.
*\    ELSE.
*\      CLEAR wa_gr.
*\    ENDIF.
*\  ENDIF.
*\
*\*---------------------------------------------------------------------

*\*--start of selection
*\*---------------------------------------------------------------------

*\START-OF-SELECTION.
*\*--getting the gr details
*\  SELECT mkpf~mblnr
*\         mkpf~bldat
*\         mseg~bwart
*\         mseg~werks
*\         mseg~matnr
*\         mseg~menge
*\         mseg~meins
*\         mseg~ebeln
*\         mseg~ebelp
*\         mseg~lifnr
*\         mseg~smbln
*\    INTO TABLE i_gr
*\    FROM mkpf AS mkpf
*\    JOIN mseg AS mseg
*\      ON mkpf~mblnr EQ mseg~mblnr
*\   WHERE mkpf~mblnr IN s_mblnr
*\     AND mkpf~bldat IN s_bldat
*\     AND mseg~werks IN s_werks
*\     AND mseg~matnr IN s_matnr
*\     AND mseg~lifnr IN s_lifnr.
*\
*\  IF NOT i_gr IS INITIAL.
*\*--getting po details
*\    SELECT ekko~ebeln
*\           ekko~aedat
*\           ekko~waers
*\           ekpo~ebelp
*\           ekpo~netpr
*\      FROM ekko AS ekko
*\      JOIN ekpo AS ekpo
*\        ON ekko~ebeln = ekpo~ebeln
*\      INTO TABLE i_ekko
*\       FOR ALL ENTRIES IN i_gr
*\     WHERE ekko~ebeln EQ i_gr-ebeln
*\       AND ekpo~ebelp EQ i_gr-ebelp.
*\
*\*-getting vendor details
*\    SELECT lifnr
*\           name1
*\      FROM lfa1
*\      INTO TABLE i_lfa1
*\       FOR ALL ENTRIES IN i_gr
*\     WHERE lifnr EQ i_gr-lifnr.
*\
*\*--import header details
*\    SELECT zinboe
*\           vbeln
*\           ebeln
*\           zexboe
*\           zboedt
*\           ziddt
*\      FROM zadvimh
*\      INTO TABLE i_imh
*\       FOR ALL ENTRIES IN i_gr
*\     WHERE ebeln EQ i_gr-ebeln.
*\
*\    IF sy-subrc IS INITIAL.
*\
*\      SELECT mblnr
*\             frbnr
*\             FROM mkpf
*\             INTO TABLE it_mblnr
*\             FOR ALL ENTRIES IN i_imh
*\             WHERE frbnr EQ i_imh-zinboe.
*\
*\*--import item details
*\      SELECT vbeln
*\             zinboe
*\             posnr
*\             matnr
*\             zrqty
*\             kurrf
*\             zacsval
*\             zacpd
*\             zdtsave
*\             zdecrd
*\        INTO TABLE i_imi
*\        FROM zadvimi
*\         FOR ALL ENTRIES IN i_imh
*\       WHERE vbeln EQ i_imh-vbeln.
*\
*\      IF sy-subrc IS INITIAL.
*\*--attached licence details
*\        SELECT vbeln
*\               zinboe
*\               posnr
*\               zalno
*\               fkimg
*\               zmeins
*\               zlity
*\               zcdamt
*\               zcvdamt
*\               zedamt
*\               zectd
*\               zseccvd
*\               zsectd
*\          FROM zimlic
*\          INTO CORRESPONDING FIELDS OF TABLE i_lic
*\           FOR ALL ENTRIES IN i_imi
*\         WHERE vbeln EQ i_imi-vbeln
*\           AND posnr EQ i_imi-posnr.
*\      ENDIF.
*\    ENDIF.
*\  ENDIF.
*\
*\
*\END-OF-SELECTION.
*\  PERFORM final_data.
*\  PERFORM fieldcatalog.
*\  PERFORM alv_events.
*\  PERFORM alv_grid_display.
*\
*\
*\*--getting into final internal table
*\FORM final_data.
*\*--looping the licence details and collecting theM into another

*\*--table
*\  LOOP AT i_lic INTO wa_lic.
*\    MOVE : wa_lic-vbeln   TO wa_boe-vbeln,
*\           wa_lic-zinboe  TO wa_boe-zinboe,
*\           wa_lic-posnr   TO wa_boe-posnr,
*\           wa_lic-zcdamt  TO wa_boe-zcdamt,
*\           wa_lic-zcvdamt TO wa_boe-zcvdamt,
*\           wa_lic-zedamt  TO wa_boe-zedamt,
*\           wa_lic-zectd   TO wa_boe-zectd,
*\           wa_lic-zseccvd TO wa_boe-zseccvd,
*\           wa_lic-zsectd  TO wa_boe-zsectd.
*\    COLLECT wa_boe INTO  i_boe.
*\    CLEAR : wa_lic,
*\            wa_boe.
*\  ENDLOOP.
*\
*\  LOOP AT i_gr INTO wa_gr WHERE bwart EQ '102'.
*\    READ TABLE i_imh INTO wa_imh WITH KEY ebeln = wa_gr-ebeln.
*\    IF syst-subrc IS INITIAL.
*\      APPEND wa_gr TO it_102.
*\      CLEAR wa_gr.
*\    ENDIF.
*\    CLEAR wa_imh.
*\  ENDLOOP.
*\
*\*--assembling final data into the final internal table
*\  LOOP AT i_imi INTO wa_imi.
*\    MOVE : wa_imi-zdtsave TO wa_final-zdtsave,
*\           wa_imi-zacsval TO wa_final-zacsval,
*\           wa_imi-zacpd   TO wa_final-zacpd,
*\           wa_imi-zrqty   TO  wa_final-menge,
*\           wa_imi-zdecrd  TO wa_final-zdecrd.
*\*--reading BOE Header table
*\    READ TABLE i_imh INTO wa_imh WITH KEY vbeln = wa_imi-vbeln
*\                                          zinboe = wa_imi-zinboe.
*\
*\    IF sy-subrc IS INITIAL.
*\*--reading GR Details Table
*\      READ TABLE i_gr INTO wa_gr WITH KEY ebeln = wa_imh-ebeln
*\                                          ebelp = wa_imi-posnr.
*\      MOVE wa_imh-zexboe TO wa_final-zexboe.
*\      MOVE wa_imh-zboedt TO wa_final-zboedt.
*\      MOVE wa_imh-vbeln  TO wa_final-vbeln.
*\      MOVE wa_imh-ziddt  TO wa_final-ziddt.
*\      IF sy-subrc IS INITIAL.
*\*--reading vendor details tables
*\        READ TABLE i_lfa1 INTO wa_lfa1 WITH KEY lifnr = wa_gr-lifnr.
*\        IF sy-subrc IS INITIAL.
*\          MOVE wa_lfa1-name1   TO   wa_final-name1.
*\        ENDIF.
*\        MOVE : wa_gr-matnr   TO   wa_final-matnr,
*\               wa_gr-meins   TO   wa_final-meins,
*\               wa_gr-werks   TO   wa_final-werks,
*\               wa_gr-bldat   TO   wa_final-bldat.
*\
*\       READ TABLE it_mblnr INTO wa_mblnr WITH KEY frbnr =
*wa_imh-zinboe.
*\        IF syst-subrc IS INITIAL.
*\          wa_final-mblnr = wa_mblnr-mblnr.
*\        ENDIF.
*\*               wa_gr-mblnr   TO   wa_final-mblnr.
*\
*\*--reading purchase order header table
*\        READ TABLE i_ekko INTO wa_ekko WITH KEY ebeln = wa_gr-ebeln
*\                                                ebelp = wa_gr-ebelp.
*\        IF sy-subrc IS INITIAL.
*\          MOVE:  wa_ekko-ebeln   TO   wa_final-ebeln,
*\                 wa_ekko-aedat   TO   wa_final-aedat,
*\                 wa_ekko-waers   TO   wa_final-waers.
*\          wa_final-netwr = wa_final-menge * wa_ekko-netpr.
*\          wa_final-netin = wa_final-netwr * wa_imi-kurrf..
*\        ENDIF.
*\      ENDIF.
*\    ENDIF.
*\    READ TABLE i_boe INTO wa_boe WITH KEY vbeln  = wa_imi-vbeln
*\                                          posnr  = wa_imi-posnr
*\                                          zinboe = wa_imi-zinboe.
*\    IF sy-subrc IS INITIAL.
*\      MOVE wa_boe-zcdamt   TO   wa_final-zcdamt.
*\      MOVE wa_boe-zcvdamt  TO   wa_final-zcvdamt.
*\      MOVE wa_boe-zedamt   TO   wa_final-zedamt.
*\      MOVE wa_boe-zectd    TO   wa_final-zectd.
*\      MOVE wa_boe-zseccvd  TO   wa_final-zseccvd.
*\      MOVE wa_boe-zsectd   TO   wa_final-zsectd.
*\    ENDIF.
*\*--looping licence attachment table
*\    LOOP AT i_lic INTO wa_lic WHERE vbeln EQ wa_imi-vbeln
*\                                AND posnr EQ wa_imi-posnr
*\                                AND zinboe EQ wa_imi-zinboe.
*\      MOVE wa_lic-zalno    TO   wa_final-zalno.
*\      MOVE wa_lic-zlity    TO   wa_final-zlity.
*\      MOVE wa_lic-fkimg    TO   wa_final-fkimg.
*\      MOVE wa_lic-zmeins   TO   wa_final-zmeins.
*\      wa_final-ztotdt = wa_final-zcdamt + wa_final-zcvdamt +
*\                        wa_final-zedamt.
*\      APPEND wa_final      TO   i_final.
*\      CLEAR wa_final.
*\    ENDLOOP.
*\  ENDLOOP.
*\
*\  DATA : wa_final1 LIKE wa_final.
*\
*\  LOOP AT it_102 INTO wa_102.
*\    READ TABLE i_final INTO wa_final1 WITH KEY mblnr = wa_102-smbln.
*\    IF syst-subrc IS INITIAL.
*\      MOVE-CORRESPONDING wa_final1 TO wa_final.
*\      CLEAR wa_final1.
*\    ENDIF.
*\    wa_final-mblnr   = wa_102-mblnr.
*\    wa_final-menge   = wa_102-menge * -1.
*\    wa_final-netwr   = wa_final-netwr * -1.
*\    wa_final-netin   = wa_final-netin * -1.
*\    wa_final-zacsval = wa_final-zacsval * -1.
*\    wa_final-zcdamt  = wa_final-zcdamt * -1.
*\    wa_final-zcvdamt = wa_final-zcvdamt * -1.
*\    wa_final-zedamt  = wa_final-zedamt * -1.
*\    wa_final-zseccvd = wa_final-zseccvd * -1.
*\    wa_final-zectd   = wa_final-zectd * -1.
*\    wa_final-zsectd  = wa_final-zsectd * -1.
*\    wa_final-ztotdt  = wa_final-ztotdt * -1.
*\    wa_final-zacpd   = wa_final-zacpd * -1.
*\    wa_final-zdtsave = wa_final-zdtsave * -1.
*\    wa_final-zdecrd  = wa_final-zdecrd * -1.
*\    wa_final-fkimg   = wa_final-fkimg * -1.
*\
*\    APPEND wa_final TO i_final.
*\    CLEAR wa_final.
*\  ENDLOOP.
*\
*\ENDFORM.                    "final_data
*\
*\*&--------------------------------------------------------------------

*\*&      Form  fieldcatalog
*\*&--------------------------------------------------------------------

*\*       text
*\*---------------------------------------------------------------------

*\*  -->  p1        text
*\*  <--  p2        text
*\*---------------------------------------------------------------------

*\FORM fieldcatalog .
*\  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
*\    EXPORTING
*\      i_program_name         = v_repid
*\      i_internal_tabname     = 'I_FINAL'
*\      i_inclname             = v_repid
*\    CHANGING
*\      ct_fieldcat            = i_fcat
*\    EXCEPTIONS
*\      inconsistent_interface = 1
*\      program_error          = 2
*\      OTHERS                 = 3.
*\  IF sy-subrc <> 0.
*\    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*\            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
*\  ENDIF.
*\
*\*--looping the fieldcatalog and modifying the attributes of it
*\  LOOP AT i_fcat INTO wa_fcat.
*\    CASE wa_fcat-fieldname.
*\      WHEN 'EBELN'.
*\        wa_fcat-seltext_l = 'PO.No'(002).
*\        wa_fcat-ddictxt = c_l.
*\      WHEN 'AEDAT'.
*\        wa_fcat-seltext_l = 'PO.Date'(003).
*\        wa_fcat-ddictxt = c_l.
*\      WHEN 'VBELN'.
*\        wa_fcat-key = ' '.
*\        wa_fcat-seltext_l = 'Inb.Del.No'(013).
*\        wa_fcat-ddictxt = c_l.
*\      WHEN 'ZIDDT'.
*\        wa_fcat-seltext_l = 'Date'(014).
*\        wa_fcat-ddictxt = c_l.
*\      WHEN 'MBLNR'.
*\        wa_fcat-seltext_l = 'GRN.No'(004).
*\        wa_fcat-ddictxt = c_l.
*\        wa_fcat-key = c_space.
*\      WHEN 'BLDAT'.
*\        wa_fcat-seltext_l = 'GRN.Date'(005).
*\        wa_fcat-ddictxt = c_l.
*\      WHEN 'NAME1'.
*\        wa_fcat-seltext_l = 'Vendor Name'(006).
*\        wa_fcat-ddictxt = c_l.
*\      WHEN 'NETWR'.
*\        wa_fcat-seltext_l = 'Value In FCR'(007).
*\        wa_fcat-ddictxt = c_l.
*\      WHEN 'WAERS'.
*\        wa_fcat-seltext_l = 'Currency'(008).
*\        wa_fcat-ddictxt = c_l.
*\      WHEN 'NETIN'.
*\        wa_fcat-seltext_l = 'Value In INR'(009).
*\        wa_fcat-ddictxt = c_l.
*\      WHEN 'ZTOTDT'.
*\        wa_fcat-seltext_l = 'Total'(010).
*\        wa_fcat-ddictxt = c_l.
*\      WHEN 'FKIMG'.
*\        wa_fcat-seltext_l = 'Attached Quantity'(011).
*\        wa_fcat-ddictxt = c_l.
*\      WHEN 'ZLITY'.
*\        wa_fcat-seltext_l = 'Scheme'(012).
*\        wa_fcat-ddictxt = c_l.
*\      WHEN 'ZEXBOE'.
*\        wa_fcat-seltext_l = 'BOE No.'.
*\        wa_fcat-ddictxt = c_l.
*\    ENDCASE.
*\    MODIFY i_fcat FROM wa_fcat.
*\    CLEAR wa_fcat.
*\  ENDLOOP.
*\
*\ENDFORM.                    " fieldcatalog
*\*&--------------------------------------------------------------------

*\*&      Form  ALV_GRID_DISPLAY
*\*&--------------------------------------------------------------------

*\*       text
*\*---------------------------------------------------------------------

*\*  -->  p1        text
*\*  <--  p2        text
*\*---------------------------------------------------------------------

*\
*\
*\
*\FORM alv_grid_display .
*\  wa_sort-spos = '1'.
*\  wa_sort-fieldname = 'EBELN'.
*\  APPEND wa_sort TO i_sort.
*\  CLEAR wa_sort.
*\
*\  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
*\    EXPORTING
*\      i_callback_program      = v_repid
*\      i_callback_user_command = 'DRILL_DOWN'
*\      is_layout               = it_layo
*\      it_fieldcat             = i_fcat
*\      it_events               = it_fevents[]
*\    TABLES
*\      t_outtab                = i_final
*\    EXCEPTIONS
*\      program_error           = 1
*\      OTHERS                  = 2.
*\  IF sy-subrc <> 0.
*\* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*\*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*\  ENDIF.
*\
*\
*\
*\
*\
*\ENDFORM.                    " ALV_GRID_DISPLAY
*\
*\
*\**********************************************************************
**
*\*                  FOR ALV EVENTS

*\**********************************************************************
**
*\
*\FORM alv_events .
*\  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
*\    EXPORTING
*\      i_list_type     = 0
*\    IMPORTING
*\      et_events       = it_fevents[]
*\    EXCEPTIONS
*\      list_type_wrong = 1
*\      OTHERS          = 2.
*\  IF sy-subrc <> 0.
*\* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*\*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*\  ENDIF.
*\
*\
*\*---top-of-page
*\  READ TABLE it_fevents INTO wa_fevents WITH KEY name = 'TOP_OF_PAGE'.
*\  IF sy-subrc = 0 .
*\    wa_fevents-form = 'TOPOFPAGE'.
*\    MODIFY it_fevents FROM wa_fevents INDEX sy-tabix.
*\    CLEAR wa_fevents.
*\  ENDIF.
*\
*\
*\*--- Append header information to be displayed
*\
*\  wa_header-typ  = 'H'.
*\  wa_header-info = text-013.
*\
*\  APPEND wa_header TO it_header.
*\  CLEAR wa_header.
*\
*\
*\****DATE FKDAT-LOW
*\  v_day  = s_bldat-low+6(2).
*\  v_mon  = s_bldat-low+4(2).
*\  v_year = s_bldat-low(4).
*\
*\  CONCATENATE v_day v_mon v_year INTO v_bldats SEPARATED BY '.'.
*\
*\****DATE FKDAT-HIGH
*\
*\  v_day1  = s_bldat-high+6(2).
*\  v_mon1  = s_bldat-high+4(2).
*\  v_year1 = s_bldat-high(4).
*\
*\
*\  CONCATENATE v_day1 v_mon1 v_year1 INTO v_bldats1 SEPARATED BY '.'.
*\
*\
*\  IF NOT s_bldat-high IS INITIAL.
*\
*\    CONCATENATE v_bldats 'To' v_bldats1 INTO v_bldat SEPARATED BY
*space.
*\  ELSE.
*\
*\    CONCATENATE 'Date'
*\          v_bldats INTO v_bldat SEPARATED BY space.
*\
*\  ENDIF.
*\
*\
*\  IF NOT  s_bldat-low IS INITIAL.
*\    wa_header-typ  = 'H'.
*\    wa_header-info = v_bldat.
*\    APPEND wa_header TO it_header.
*\    CLEAR wa_header.
*\  ENDIF.
*\
*\  it_layo-zebra = 'X'.
*\
*\
*\
*\ENDFORM.                    " alv_events
*\
*\
*\
*\**********************************************************************
**
*\*                FORM FOR TOPOFPAGE

*\**********************************************************************
**
*\
*\FORM topofpage .
*\
*\  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
*\    EXPORTING
*\      it_list_commentary = it_header[].
*\
*\
*\ENDFORM.                    " TOP-OF-PAGE
*\
*\
*\
*\
*\*&--------------------------------------------------------------------
*
*\*&      Form  DRILL_DOWN
*\*&--------------------------------------------------------------------
*
*\FORM drill_down  USING r_ucomm LIKE sy-ucomm
*\                       rs_selfield TYPE slis_selfield.
*\
*\  READ TABLE i_final INDEX rs_selfield-tabindex.
*\  IF i_final-ebeln IS NOT INITIAL.
*\    SET PARAMETER ID 'BES' FIELD i_final-ebeln.
*\    CALL TRANSACTION 'ME23N'.
*\  ENDIF.
*\ENDFORM.                    "drill_down

REPORT  z_ems_r_imports  MESSAGE-ID zems.
TYPE-POOLS : slis.
*----------------------------------------------------------------------*
*--declaration of tables                                               *
*----------------------------------------------------------------------*
TABLES : mkpf,
         mseg,
         ekko,
         ekpo,
         zadvimh,
         zadvimi,
         zimlic.
*----------------------------------------------------------------------*
*--declaration of constants
*----------------------------------------------------------------------*
CONSTANTS    : c_1        TYPE    i         VALUE      1,
               c_x        TYPE    c         VALUE      'X',
               c_space    TYPE    c         VALUE      ' ',
               c_0        TYPE    i         VALUE      0,
               c_l        TYPE    c         VALUE      'L'.
.

*----------------------------------------------------------------------*
*--declaration of types
*----------------------------------------------------------------------*
TYPES : BEGIN OF t_gr,
            mblnr      TYPE      mkpf-mblnr,
            bldat      TYPE      mkpf-bldat,
            bwart      TYPE      mseg-bwart,
            werks      TYPE      mseg-werks,
            matnr      TYPE      mseg-matnr,
            menge      TYPE      mseg-menge,
            meins      TYPE      mseg-meins,
            ebeln      TYPE      mseg-ebeln,
            ebelp      TYPE      mseg-ebelp,
            lifnr      TYPE      mseg-lifnr,
        END OF t_gr,

*--purchase order details
        BEGIN OF t_ekko,
           ebeln       TYPE      ekko-ebeln,
           aedat       TYPE      ekko-aedat,
           waers       TYPE      ekko-waers,
           wkurs       TYPE      ekko-wkurs,
           zterm       TYPE      ekko-zterm,
           knumv       TYPE      ekko-knumv,
           ebelp       TYPE      ekpo-ebelp,
           netpr       TYPE      ekpo-netpr,
        END OF t_ekko,

*--for vendor details
        BEGIN OF t_lfa1,
            lifnr      TYPE      lfa1-lifnr,
            name1      TYPE      lfa1-name1,
        END OF t_lfa1,
*--Material Text.
        BEGIN OF t_makt,
            matnr      TYPE      mara-matnr,
            maktx      TYPE      makt-maktx,
        END OF t_makt,
*--import details from add on package
        BEGIN OF t_imh,
           zinboe      TYPE      zadvimh-zinboe,
           vbeln       TYPE      zadvimh-vbeln,
           ebeln       TYPE      zadvimh-ebeln,
           zexboe      TYPE      zadvimh-zexboe,
           zboedt      TYPE      zadvimh-zboedt,
           ziddt       TYPE      zadvimh-ziddt,
           zrcno       TYPE      zadvimh-zrcno,
           zmode       TYPE      zadvimh-zmode,
           zfrno       TYPE      zadvimh-zfrno,
           zfrdt       TYPE      zadvimh-zfrdt,
        END OF t_imh,

        BEGIN OF t_boe,
           vbeln       TYPE      zimlic-vbeln,
           zinboe      TYPE      zimlic-zinboe,
           posnr       TYPE      zimlic-posnr,
           zalno       TYPE      zimlic-zalno,
           fkimg       TYPE      zimlic-fkimg,
           zmeins      TYPE      zimlic-zmeins,
           zlity       TYPE      zimlic-zlity,
           zcdamt      TYPE      zimlic-zcdamt,
           zcvdamt     TYPE      zimlic-zcvdamt,
           zedamt      TYPE      zimlic-zedamt,
           zseccvd     TYPE      zimlic-zseccvd,
           zectd       TYPE      zimlic-zectd,
           zsectd      TYPE      zimlic-zsectd,
           zadtam      TYPE      zimlic-zadtam,
        END OF t_boe,

*--import item details
        BEGIN OF t_imi,
           vbeln       TYPE      zadvimi-vbeln,
           zinboe      TYPE      zadvimi-zinboe,
           posnr       TYPE      zadvimi-posnr,
           matnr       TYPE      zadvimi-matnr,
           zrqty       TYPE      zadvimi-zrqty,
           kurrf       TYPE      zadvimi-kurrf,
           zacsval     TYPE      zadvimi-zacsval,
           zacpd       TYPE      zadvimi-zacpd,
           zdtsave     TYPE      zadvimi-zdtsave,
           zdecrd      TYPE      zadvimi-zdecrd,
        END OF  t_imi,

        BEGIN OF t_tvzbt,
         zterm TYPE tvzbt-zterm,
         vtext TYPE tvzbt-vtext,
        END OF t_tvzbt,

        BEGIN OF t_konv,
         knumv TYPE konv-knumv,
         kposn TYPE konv-kposn,
         kschl TYPE konv-kschl,
         kbetr TYPE konv-kbetr,
         kwert TYPE konv-kwert,
        END OF t_konv.

*----------------------------------------------------------------------*
*--declaration of internal tables
*----------------------------------------------------------------------*
DATA : i_gr           TYPE       TABLE OF t_gr,
       i_lfa1         TYPE       TABLE OF t_lfa1,
       i_makt         TYPE       TABLE OF t_makt,
       i_imh          TYPE       TABLE OF t_imh,
       i_imi          TYPE       TABLE OF t_imi,
       i_imit         TYPE       TABLE OF t_imi,
*       i_lic          TYPE       TABLE OF t_boe,
       i_lic          TYPE       TABLE OF zimlic,
       i_ekko         TYPE       TABLE OF t_ekko,
       i_tvzbt        TYPE       TABLE OF t_tvzbt,
       i_fcat         TYPE       TABLE OF slis_fieldcat_alv,
       i_sort         TYPE       TABLE OF slis_sortinfo_alv,
       it_header      TYPE       TABLE OF slis_listheader,
       it_fevents     TYPE       TABLE OF slis_alv_event,
       it_layo        TYPE       slis_layout_alv,
       i_boe          TYPE       TABLE OF t_boe,
       i_konv         TYPE       TABLE OF t_konv.


DATA : BEGIN OF i_final OCCURS 0,
          ebeln       LIKE       ekko-ebeln,
          aedat       LIKE       ekko-aedat,
          vbeln       LIKE       zadvimh-vbeln,
          ziddt       LIKE       zadvimh-ziddt,
          name1       LIKE       lfa1-name1,
          mblnr       LIKE       mkpf-mblnr,
          bldat       LIKE       mkpf-bldat,
          zexboe      LIKE       zadvimh-zexboe,
          zboedt      LIKE       zadvimh-zboedt,
          werks       LIKE       mseg-werks,
          matnr       LIKE       mseg-matnr,
          maktx       LIKE       makt-maktx,
          menge       LIKE       mseg-menge,
          meins       LIKE       mseg-meins,
          netwr       LIKE       ekpo-netwr,
          freight     LIKE       ekpo-netwr,
          total       LIKE       ekpo-netwr,
          waers       LIKE       ekko-waers,
          wkurs       LIKE       ekko-wkurs,
          kurrf       LIKE       zadvimi-kurrf,
          vtext       LIKE       tvzbt-vtext,
          netin       LIKE       ekpo-netwr,
          zacsval     LIKE       zadvimi-zacsval,
          zcdamt      LIKE       zimlic-zcdamt,
          zcvdamt     LIKE       zimlic-zcvdamt,
          zedamt      LIKE       zimlic-zedamt,
          zseccvd     LIKE       zimlic-zseccvd,
          zectd       LIKE       zimlic-zectd,
          zsectd      LIKE       zimlic-zsectd,
          zadtam      LIKE       zimlic-zadtam,
          ztotdt      LIKE       ekpo-netwr,
          zacpd       LIKE       zadvimi-zacpd,
          zdtsave     LIKE       zadvimi-zdtsave,
          zdecrd      LIKE       zadvimi-zdecrd,
          zlity       LIKE       zimlic-zlity,
          zalno       LIKE       zimlic-zalno,
          fkimg       LIKE       zimlic-fkimg,
          zmeins      LIKE       zimlic-zmeins,
          zrcno       LIKE       zadvimh-zrcno,
          zmode(10)   TYPE       c,
          zfrno       LIKE       zadvimh-zfrno,
          zfrdt       LIKE       zadvimh-zfrdt,
          vgpos       like       lips-vgpos,
          ZC01        LIKE       ekpo-netwr,
          ZC02        LIKE       ekpo-netwr,
          ZC03        LIKE       ekpo-netwr,
          ZC04        LIKE       ekpo-netwr,
          ZC05        LIKE       ekpo-netwr,
          ZC06        LIKE       ekpo-netwr,
          ZC07        LIKE       ekpo-netwr,
          ZC08        LIKE       ekpo-netwr,
          ZC09        LIKE       ekpo-netwr,
          ZC10        LIKE       ekpo-netwr,
          ZC14        LIKE       ekpo-netwr,
       END OF i_final.
*Added on 03.03.2011
DATA : i_lips type table of lips.
DATA : wa_lips type lips.
*----------------------------------------------------------------------*
*--declaration of work areas
*----------------------------------------------------------------------*
DATA : wa_gr          TYPE       t_gr,
       wa_lfa1        TYPE       t_lfa1,
       wa_makt        TYPE       t_makt,
       wa_imh         TYPE       t_imh,
       wa_fcat        TYPE       slis_fieldcat_alv,
       wa_header      TYPE       slis_listheader,
       wa_fevents     TYPE       slis_alv_event,
       wa_imi         TYPE       t_imi,
       wa_lic         TYPE       zimlic,
*       wa_lic         TYPE       t_boe,
       wa_ekko        TYPE       t_ekko,
       wa_final       LIKE       LINE OF i_final,
       wa_sort        TYPE       slis_sortinfo_alv,
       wa_boe         TYPE       t_boe,
       wa_tvzbt       TYPE       t_tvzbt,
       wa_konv        TYPE       t_konv.

*----------------------------------------------------------------------*
*--declaration of work variables
*----------------------------------------------------------------------*
DATA : v_repid        TYPE       sy-repid,
       v_bldat(100)   TYPE c,
       v_day(2)       TYPE c,
       v_mon(2)       TYPE c,
       v_year(4)      TYPE c,
       v_bldats(10)   TYPE c,
       v_day1(2)      TYPE c,
       v_mon1(2)      TYPE c,
       v_kurrf        TYPE vbrk-kurrf,
       v_year1(4)     TYPE c,
       v_bldats1(10)  TYPE c.


*----------------------------------------------------------------------*
*--defining selection screen
*----------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-001.
SELECT-OPTIONS    :    s_werks     FOR     mseg-werks,
                       s_mblnr     FOR     mkpf-mblnr,
                       s_bldat     FOR     mkpf-bldat,
                       s_matnr     FOR     mseg-matnr,
                       s_lifnr     FOR     mseg-lifnr.
SELECTION-SCREEN END OF BLOCK blk.

*----------------------------------------------------------------------*
*--load of program
*----------------------------------------------------------------------*
LOAD-OF-PROGRAM.
  MOVE sy-repid TO v_repid.
  MOVE sy-datum TO s_bldat-low.
  MOVE sy-datum TO s_bldat-high.
  APPEND s_bldat.

*----------------------------------------------------------------------*
*--at selection screen events
*----------------------------------------------------------------------*
*--validation of plant entered
AT SELECTION-SCREEN ON s_werks.
  IF NOT s_werks-low IS INITIAL.
    SELECT SINGLE werks
             FROM t001w
             INTO wa_gr-werks
            WHERE werks IN s_werks.

    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037 WITH
      'Is Invalid Plant..Please Enter A Valid Plant'.
    ELSE.
      CLEAR wa_gr.
    ENDIF.
  ENDIF.

*--validation of material document entered
AT SELECTION-SCREEN ON s_mblnr.
  IF NOT s_mblnr IS INITIAL.
    SELECT SINGLE mblnr
             FROM mkpf
             INTO wa_gr-mblnr
            WHERE mblnr EQ s_mblnr-low.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037 WITH
      'Is Invalid Document No..Please Enter a Valid One'.
    ELSE.
      CLEAR wa_gr.
    ENDIF.
  ENDIF.

*--validation of material entered
AT SELECTION-SCREEN ON s_matnr.
  IF NOT s_matnr IS INITIAL.
    SELECT SINGLE matnr
             FROM mara
             INTO wa_gr-matnr
            WHERE matnr IN s_matnr.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037 WITH
      'Invalid Material..Please Enter a Valid One'.
    ELSE.
      CLEAR wa_gr.
    ENDIF.
  ENDIF.

*--validation of vendor
AT SELECTION-SCREEN ON s_lifnr.
  IF NOT s_lifnr IS INITIAL.
    SELECT SINGLE lifnr
             FROM lfa1
             INTO wa_gr-lifnr
            WHERE lifnr IN s_lifnr.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037 WITH
      'Please Enter a Valid Vendor'.
    ELSE.
      CLEAR wa_gr.
    ENDIF.
  ENDIF.

*----------------------------------------------------------------------*
*--start of selection
*----------------------------------------------------------------------*
START-OF-SELECTION.
*--getting the gr details
  SELECT mkpf~mblnr
         mkpf~bldat
         mseg~bwart
         mseg~werks
         mseg~matnr
         mseg~menge
         mseg~meins
         mseg~ebeln
         mseg~ebelp
         mseg~lifnr
    INTO TABLE i_gr
    FROM mkpf AS mkpf
    JOIN mseg AS mseg
      ON mkpf~mblnr EQ mseg~mblnr
   WHERE mkpf~mblnr IN s_mblnr
     AND mkpf~bldat IN s_bldat
     AND mseg~werks IN s_werks
     AND mseg~matnr IN s_matnr
     AND mseg~lifnr IN s_lifnr.

  IF NOT i_gr IS INITIAL.
*--getting po details
    SELECT ekko~ebeln
           ekko~aedat
           ekko~waers
           ekko~wkurs
           ekko~zterm
           ekko~knumv
           ekpo~ebelp
           ekpo~netpr
      FROM ekko AS ekko
      JOIN ekpo AS ekpo
        ON ekko~ebeln = ekpo~ebeln
      INTO TABLE i_ekko
       FOR ALL ENTRIES IN i_gr
     WHERE ekko~ebeln EQ i_gr-ebeln
       AND ekpo~ebelp EQ i_gr-ebelp.

    IF NOT i_ekko[] IS INITIAL.
      SELECT zterm
             vtext
        FROM tvzbt
        INTO TABLE i_tvzbt
        FOR  ALL ENTRIES IN i_ekko
       WHERE zterm = i_ekko-zterm
        AND  spras EQ 'EN'.

      SELECT knumv
             kposn
             kschl
             kbetr
             kwert
        FROM konv
        INTO TABLE i_konv
        FOR  ALL ENTRIES IN i_ekko
       WHERE knumv = i_ekko-knumv
       AND   kschl IN ('ZB30', 'ZF11', 'ZF12', 'ZF13', 'ZC01', 'ZC02',
                       'ZC03', 'ZC04', 'ZC05', 'ZC06', 'ZC07', 'ZC08',
                       'ZC09', 'ZC10', 'ZC14').

    ENDIF.

    SELECT matnr
           maktx
       FROM makt
       INTO TABLE i_makt
        FOR ALL ENTRIES IN i_gr
      WHERE matnr EQ i_gr-matnr.
*-getting vendor details
    SELECT lifnr
           name1
      FROM lfa1
      INTO TABLE i_lfa1
       FOR ALL ENTRIES IN i_gr
     WHERE lifnr EQ i_gr-lifnr.

*--import header details
    SELECT zinboe
           vbeln
           ebeln
           zexboe
           zboedt
           ziddt
           zrcno
           zmode
           zfrno
           zfrdt
      FROM zadvimh
      INTO TABLE i_imh
       FOR ALL ENTRIES IN i_gr
     WHERE ebeln EQ i_gr-ebeln.

    IF sy-subrc IS INITIAL.
*--import item details
      SELECT vbeln
             zinboe
             posnr
             matnr
             zrqty
             kurrf
             zacsval
             zacpd
             zdtsave
             zdecrd
        INTO TABLE i_imi
        FROM zadvimi
         FOR ALL ENTRIES IN i_imh
       WHERE vbeln EQ i_imh-vbeln.

      IF sy-subrc IS INITIAL.
*--For the Inbound delivery details

         break pmg-abap02.

          select *
            from lips
            into  TABLE i_lips
             FOR ALL ENTRIES IN i_imi
            where vbeln =  i_imi-vbeln
            and posnr = i_imi-posnr.

         break pmg-abap02.
*--attached licence details
        SELECT vbeln
               zinboe
               posnr
               zalno
               fkimg
               zmeins
               zlity
               zcdamt
               zcvdamt
               zedamt
               zseccvd
               zectd
               zsectd
               zadtam
          FROM zimlic
          INTO CORRESPONDING FIELDS OF TABLE i_lic
           FOR ALL ENTRIES IN i_imi
         WHERE vbeln EQ i_imi-vbeln
           AND posnr EQ i_imi-posnr.


      ENDIF.
    ENDIF.
  ENDIF.


END-OF-SELECTION.
  PERFORM final_data.
  PERFORM fieldcatalog.
  PERFORM alv_events.
  PERFORM alv_grid_display.


*--getting into final internal table
FORM final_data.
*--looping the licence details and collecting the into another internal
*--table

  LOOP AT i_lic INTO wa_lic.
    MOVE : wa_lic-vbeln   TO wa_boe-vbeln,
           wa_lic-zinboe  TO wa_boe-zinboe,
           wa_lic-posnr   TO wa_boe-posnr,
           wa_lic-zcdamt  TO wa_boe-zcdamt,
           wa_lic-zcvdamt TO wa_boe-zcvdamt,
           wa_lic-zedamt  TO wa_boe-zedamt,
           wa_lic-zseccvd TO wa_boe-zseccvd,
           wa_lic-zectd   TO wa_boe-zectd,
           wa_lic-zsectd  TO wa_boe-zsectd,
           wa_lic-zadtam  TO wa_boe-zadtam.
    COLLECT wa_boe INTO  i_boe.
    CLEAR : wa_lic,
            wa_boe.
  ENDLOOP.

*--assembling final data into the final internal table
  LOOP AT i_imi INTO wa_imi.
    MOVE : wa_imi-zdtsave TO wa_final-zdtsave,
           wa_imi-zacsval TO wa_final-zacsval,
           wa_imi-zacpd   TO wa_final-zacpd,
           wa_imi-zdecrd  TO wa_final-zdecrd,
           wa_imi-kurrf   TO wa_final-kurrf.

*-- Reading the delivery item

        READ TABLE i_lips INTO wa_lips WITH KEY vbeln = wa_imi-vbeln
                                          posnr = wa_imi-posnr.
      if sy-subrc is initial.
        break pmg-abap02.
        wa_final-vgpos = wa_lips-vgpos.
      endif.


*--reading BOE Header table
    READ TABLE i_imh INTO wa_imh WITH KEY vbeln = wa_imi-vbeln
                                          zinboe = wa_imi-zinboe.

    IF sy-subrc IS INITIAL.
*--reading GR Details Table
      READ TABLE i_gr INTO wa_gr WITH KEY ebeln = wa_imh-ebeln
                                          ebelp = wa_final-vgpos.
*                                          ebelp = wa_imi-posnr.
      MOVE wa_imh-zexboe TO wa_final-zexboe.
      MOVE wa_imh-zboedt TO wa_final-zboedt.
      MOVE wa_imh-vbeln  TO wa_final-vbeln.
      MOVE wa_imh-ziddt  TO wa_final-ziddt.
      MOVE wa_imh-zrcno  TO wa_final-zrcno.
      MOVE : wa_imh-zfrno TO wa_final-zfrno,
             wa_imh-zfrdt TO wa_final-zfrdt.
      IF wa_imh-zmode EQ 'A'.
        wa_final-zmode = 'Air'.
      ELSEIF wa_imh-zmode EQ 'S'.
        wa_final-zmode = 'Sea'.
      ELSEIF wa_imh-zmode EQ 'L'.
        wa_final-zmode = 'Land'.
      ELSEIF wa_imh-zmode EQ 'R'.
        wa_final-zmode = 'Rail'.
      ELSEIF wa_imh-zmode EQ 'C'.
        wa_final-zmode = 'Courier'.
      ENDIF.

      IF sy-subrc IS INITIAL.
*--reading vendor details tables
        READ TABLE i_lfa1 INTO wa_lfa1 WITH KEY lifnr = wa_gr-lifnr.
        IF sy-subrc IS INITIAL.
          MOVE wa_lfa1-name1   TO   wa_final-name1.
        ENDIF.
        MOVE : wa_gr-matnr   TO   wa_final-matnr,
*        MOVE wa_gr-menge   TO   wa_final-menge.
               wa_imi-zrqty  TO  wa_final-menge,
               wa_gr-meins   TO   wa_final-meins,
               wa_gr-werks   TO   wa_final-werks,
               wa_gr-bldat   TO   wa_final-bldat,
               wa_gr-mblnr   TO   wa_final-mblnr.
        READ TABLE i_makt INTO wa_makt WITH KEY matnr = wa_gr-matnr.
        IF sy-subrc IS INITIAL.
          MOVE wa_makt-maktx   TO   wa_final-maktx.
        ENDIF.

*--reading purchase order header table
        READ TABLE i_ekko INTO wa_ekko WITH KEY ebeln = wa_gr-ebeln
                                                ebelp = wa_final-vgpos.
*                                                ebelp = wa_gr-ebelp.
        break pmg-abap02.

        IF sy-subrc IS INITIAL.
          MOVE:  wa_ekko-ebeln   TO   wa_final-ebeln,
                 wa_ekko-aedat   TO   wa_final-aedat,
                 wa_ekko-waers   TO   wa_final-waers,
                 wa_ekko-wkurs   TO   wa_final-wkurs.
          READ TABLE i_konv INTO wa_konv
                            WITH KEY knumv = wa_ekko-knumv
                                     kschl = 'ZB30'
                                     kposn = wa_final-vgpos.
          break pmg-abap02.

          IF sy-subrc IS INITIAL.
            MOVE wa_konv-kwert TO wa_final-netwr.
          ENDIF.
          LOOP AT i_konv INTO wa_konv WHERE knumv = wa_ekko-knumv.
          CASE WA_KONV-KSCHL.
          WHEN 'ZF11' OR 'ZF12' OR 'ZF13'.
          wa_final-freight = wa_final-freight + wa_konv-kwert.
*            IF wa_konv-kschl EQ 'ZF11'
*            OR wa_konv-kschl EQ 'ZF12'
*            OR wa_konv-kschl EQ 'ZF13'.
*              break pmg-abap02.
*              wa_final-freight = wa_final-freight + wa_konv-kwert.
*            ENDIF.
*--FOR DO Charges
         WHEN 'ZC01'.
         WA_FINAL-ZC01 = WA_FINAL-ZC01 + WA_KONV-KBETR.
*--FOR THC
         WHEN 'ZC02'.
         WA_FINAL-ZC02 = WA_FINAL-ZC02 + WA_KONV-KBETR.
*--FOR DDocumentation Charge
         WHEN 'ZC03'.
         WA_FINAL-ZC03 = WA_FINAL-ZC03 + WA_KONV-KBETR.
*--FOR Processing Fee
         WHEN 'ZC04'.
         WA_FINAL-ZC04 = WA_FINAL-ZC04 + WA_KONV-KBETR.
*--FOR Franking Charges
         WHEN 'ZC05'.
         WA_FINAL-ZC05 = WA_FINAL-ZC05 + WA_KONV-KBETR.
*--FOR Washing Charges
         WHEN 'ZC06'.
         WA_FINAL-ZC06 = WA_FINAL-ZC06 + WA_KONV-KBETR.
*--FOR Repair Charges
         WHEN 'ZC07'.
         WA_FINAL-ZC07 = WA_FINAL-ZC07 + WA_KONV-KBETR.
*--FOR Detention Charges
         WHEN 'ZC08'.
         WA_FINAL-ZC08 = WA_FINAL-ZC08 + WA_KONV-KBETR.
*--FOR Stamp Duty
         WHEN 'ZC09'.
         WA_FINAL-ZC09 = WA_FINAL-ZC09 + WA_KONV-KBETR.
*--FOR Agent Commission Val
         WHEN 'ZC10'.
         WA_FINAL-ZC10 = WA_FINAL-ZC10 + WA_KONV-KBETR.
*--FOR Duty Interest
         WHEN 'ZC14'.
         WA_FINAL-ZC14 = WA_FINAL-ZC14 + WA_KONV-KBETR.

            ENDCASE.
          ENDLOOP.
          wa_final-total = wa_final-netwr + wa_final-freight.
*          wa_final-netwr = wa_final-menge * wa_ekko-netpr.
          wa_final-netin = wa_final-total * wa_imi-kurrf..
*----> For terms of payment
          READ TABLE i_tvzbt INTO wa_tvzbt
                             WITH KEY zterm = wa_ekko-zterm.
          IF sy-subrc IS INITIAL.
            MOVE wa_tvzbt-vtext TO wa_final-vtext.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.
    READ TABLE i_boe INTO wa_boe WITH KEY vbeln  = wa_imi-vbeln
                                          posnr  = wa_imi-posnr
                                          zinboe = wa_imi-zinboe.
    IF sy-subrc IS INITIAL.

      MOVE  wa_boe-zcdamt  TO   wa_final-zcdamt.
      MOVE  wa_boe-zcvdamt TO   wa_final-zcvdamt.
      MOVE  wa_boe-zedamt  TO   wa_final-zedamt.
      MOVE: wa_boe-zseccvd TO   wa_final-zseccvd,
            wa_boe-zectd   TO   wa_final-zectd,
            wa_boe-zsectd  TO   wa_final-zsectd,
            wa_boe-zadtam  TO   wa_final-zadtam.

    ENDIF.
*--looping licence attachment table
    LOOP AT i_lic INTO wa_lic WHERE vbeln EQ wa_imi-vbeln
                                AND posnr EQ wa_imi-posnr
                                AND zinboe EQ wa_imi-zinboe.
      MOVE wa_lic-zalno    TO   wa_final-zalno.
      MOVE wa_lic-zlity    TO   wa_final-zlity.
      MOVE wa_lic-fkimg    TO   wa_final-fkimg.
      MOVE wa_lic-zmeins   TO   wa_final-zmeins.
      wa_final-ztotdt = wa_final-zcdamt + wa_final-zcvdamt +
                        wa_final-zedamt + wa_final-zseccvd +
                        wa_final-zectd  + wa_final-zsectd  +
                        wa_final-zadtam.
      APPEND wa_final      TO   i_final.
      CLEAR wa_final.
      CLEAR wa_gr.
    ENDLOOP.
  ENDLOOP.
ENDFORM.                    "final_data

*&---------------------------------------------------------------------*
*&      Form  fieldcatalog
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fieldcatalog .
  CALL FUNCTION 'REUSE_ALV_FIELDCATALOG_MERGE'
    EXPORTING
      i_program_name         = v_repid
      i_internal_tabname     = 'I_FINAL'
      i_inclname             = v_repid
    CHANGING
      ct_fieldcat            = i_fcat
    EXCEPTIONS
      inconsistent_interface = 1
      program_error          = 2
      OTHERS                 = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

*--looping the fieldcatalog and modifying the attributes of it
  LOOP AT i_fcat INTO wa_fcat.
    CASE wa_fcat-fieldname.
      WHEN 'EBELN'.
        wa_fcat-seltext_l = 'PO.No'(002).
        wa_fcat-ddictxt = c_l.
      WHEN 'AEDAT'.
        wa_fcat-seltext_l = 'PO.Date'(003).
        wa_fcat-ddictxt = c_l.
      WHEN 'VBELN'.
        wa_fcat-key = ' '.
        wa_fcat-seltext_l = 'Inb.Del.No'(013).
        wa_fcat-ddictxt = c_l.
      WHEN 'ZIDDT'.
        wa_fcat-seltext_l = 'Date'(014).
        wa_fcat-ddictxt = c_l.
      WHEN 'MBLNR'.
        wa_fcat-seltext_l = 'GRN.No'(004).
        wa_fcat-ddictxt = c_l.
        wa_fcat-key = c_space.
      WHEN 'BLDAT'.
        wa_fcat-seltext_l = 'GRN.Date'(005).
        wa_fcat-ddictxt = c_l.
      WHEN 'NAME1'.
        wa_fcat-seltext_l = 'Vendor Name'(006).
        wa_fcat-ddictxt = c_l.
      WHEN 'NETWR'.
        wa_fcat-seltext_l = 'Value In FCR'(007).
        wa_fcat-ddictxt = c_l.
      WHEN 'FREIGHT'.
        wa_fcat-seltext_l = 'Freight'(007).
        wa_fcat-ddictxt = c_l.
      WHEN 'TOTAL'.
        wa_fcat-seltext_l = 'Total CIF in FCR'(007).
        wa_fcat-ddictxt = c_l.
      WHEN 'WAERS'.
        wa_fcat-seltext_l = 'Currency'(008).
        wa_fcat-ddictxt = c_l.
      WHEN 'WKURS'.
        wa_fcat-seltext_l = 'PO Ex.Rate'.
        wa_fcat-ddictxt = c_l.
      WHEN 'KURRF'.
        wa_fcat-seltext_l = 'Cust Ex. Rate'.
        wa_fcat-ddictxt = c_l.
      WHEN 'VTEXT'.
        wa_fcat-seltext_l = 'Terms of Payment'.
        wa_fcat-ddictxt = c_l.
      WHEN 'NETIN'.
        wa_fcat-seltext_l = 'Value In INR'(009).
        wa_fcat-ddictxt = c_l.
      WHEN 'ZSECCVD'.
        wa_fcat-seltext_l = 'SE Cess on CVD'.
        wa_fcat-ddictxt = c_l.
      WHEN 'ZECTD'.
        wa_fcat-seltext_l = 'ECess on Total Duty'.
        wa_fcat-ddictxt = c_l.
      WHEN 'ZSECTD'.
        wa_fcat-seltext_l = 'SECess on Total Duty'.
        wa_fcat-ddictxt = c_l.
      WHEN 'ZADTAM'.
        wa_fcat-seltext_l = 'Add. Duty Amount'.
        wa_fcat-ddictxt = c_l.
      WHEN 'ZTOTDT'.
        wa_fcat-seltext_l = 'Total Duty'(010).
        wa_fcat-ddictxt = c_l.
      WHEN 'FKIMG'.
        wa_fcat-seltext_l = 'Attached Quantity'(011).
        wa_fcat-ddictxt = c_l.
      WHEN 'ZLITY'.
        wa_fcat-seltext_l = 'Scheme'(012).
        wa_fcat-ddictxt = c_l.
      WHEN 'ZEXBOE'.
        wa_fcat-seltext_l = 'BOE No.'.
        wa_fcat-ddictxt = c_l.
      WHEN 'ZMODE'.
        wa_fcat-seltext_l = 'Mode of Transport'.
        wa_fcat-ddictxt = c_l.
      WHEN 'ZFRNO'.
        wa_fcat-seltext_l = 'Bank ref No'.
        wa_fcat-ddictxt = c_l.
      WHEN 'ZFRDT'.
        wa_fcat-seltext_l = 'Bank ref Date'.
        wa_fcat-ddictxt = c_l.
      WHEN 'ZC01'.
        wa_fcat-seltext_l = 'DO Charges'.
        wa_fcat-ddictxt = c_l.
      WHEN 'ZC02'.
        wa_fcat-seltext_l = 'THC'.
        wa_fcat-ddictxt = c_l.
      WHEN 'ZC03'.
        wa_fcat-seltext_l = 'Documentation Charge'.
        wa_fcat-ddictxt = c_l.
      WHEN 'ZC04'.
        wa_fcat-seltext_l = 'Processing Fee'.
        wa_fcat-ddictxt = c_l.
      WHEN 'ZC05'.
        wa_fcat-seltext_l = 'Franking Charges'.
        wa_fcat-ddictxt = c_l.
      WHEN 'ZC06'.
        wa_fcat-seltext_l = 'Washing Charges'.
        wa_fcat-ddictxt = c_l.
      WHEN 'ZC07'.
        wa_fcat-seltext_l = 'Repair Charges'.
        wa_fcat-ddictxt = c_l.
      WHEN 'ZC08'.
        wa_fcat-seltext_l = 'Detention Charges'.
        wa_fcat-ddictxt = c_l.
      WHEN 'ZC09'.
        wa_fcat-seltext_l = 'Stamp Duty'.
        wa_fcat-ddictxt = c_l.
      WHEN 'ZC10'.
        wa_fcat-seltext_l = 'Agent Commission Val'.
        wa_fcat-ddictxt = c_l.
      WHEN 'ZC14'.
        wa_fcat-seltext_l = 'Duty Interest'.
        wa_fcat-ddictxt = c_l.
    ENDCASE.
    MODIFY i_fcat FROM wa_fcat.
    CLEAR wa_fcat.
  ENDLOOP.

ENDFORM.                    " fieldcatalog
*&---------------------------------------------------------------------*
*&      Form  ALV_GRID_DISPLAY
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*



FORM alv_grid_display .
  wa_sort-spos = '1'.
  wa_sort-fieldname = 'EBELN'.
  APPEND wa_sort TO i_sort.
  CLEAR wa_sort.

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      i_callback_program      = v_repid
      i_callback_user_command = 'DRILL_DOWN'
      is_layout               = it_layo
      it_fieldcat             = i_fcat
      it_events               = it_fevents[]
    TABLES
      t_outtab                = i_final
    EXCEPTIONS
      program_error           = 1
      OTHERS                  = 2.
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.





ENDFORM.                    " ALV_GRID_DISPLAY


************************************************************************
*                  FOR ALV EVENTS                                      *
************************************************************************

FORM alv_events .
  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
    EXPORTING
      i_list_type     = 0
    IMPORTING
      et_events       = it_fevents[]
    EXCEPTIONS
      list_type_wrong = 1
      OTHERS          = 2.
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.


*---top-of-page
  READ TABLE it_fevents INTO wa_fevents WITH KEY name = 'TOP_OF_PAGE'.
  IF sy-subrc = 0 .
    wa_fevents-form = 'TOPOFPAGE'.
    MODIFY it_fevents FROM wa_fevents INDEX sy-tabix.
    CLEAR wa_fevents.
  ENDIF.


*--- Append header information to be displayed

  wa_header-typ  = 'H'.
  wa_header-info = text-013.

  APPEND wa_header TO it_header.
  CLEAR wa_header.


****DATE FKDAT-LOW
  v_day  = s_bldat-low+6(2).
  v_mon  = s_bldat-low+4(2).
  v_year = s_bldat-low(4).

  CONCATENATE v_day v_mon v_year INTO v_bldats SEPARATED BY '.'.

****DATE FKDAT-HIGH

  v_day1  = s_bldat-high+6(2).
  v_mon1  = s_bldat-high+4(2).
  v_year1 = s_bldat-high(4).


  CONCATENATE v_day1 v_mon1 v_year1 INTO v_bldats1 SEPARATED BY '.'.


  IF NOT s_bldat-high IS INITIAL.

    CONCATENATE v_bldats 'To' v_bldats1 INTO v_bldat SEPARATED BY space.
  ELSE.

    CONCATENATE 'Date'
          v_bldats INTO v_bldat SEPARATED BY space.

  ENDIF.


  IF NOT  s_bldat-low IS INITIAL.
    wa_header-typ  = 'H'.
    wa_header-info = v_bldat.
    APPEND wa_header TO it_header.
    CLEAR wa_header.
  ENDIF.

  it_layo-zebra = 'X'.



ENDFORM.                    " alv_events



************************************************************************
*                FORM FOR TOPOFPAGE                                    *
************************************************************************

FORM topofpage .

  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = it_header[].


ENDFORM.                    " TOP-OF-PAGE




*&--------------------------------------------------------------------*
*&      Form  DRILL_DOWN
*&--------------------------------------------------------------------*
FORM drill_down  USING r_ucomm LIKE sy-ucomm
                       rs_selfield TYPE slis_selfield.

  READ TABLE i_final INDEX rs_selfield-tabindex.
  IF i_final-ebeln IS NOT INITIAL.
    SET PARAMETER ID 'BES' FIELD i_final-ebeln.
    CALL TRANSACTION 'ME23N'.
  ENDIF.
ENDFORM.                    "drill_down


*}   REPLACE
