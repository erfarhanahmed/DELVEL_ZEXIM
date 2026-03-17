*&---------------------------------------------------------------------*
*& Report  ZRPP_DIALY_PRODUCTION_REP2
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT zrpp_dialy_production_rep2.


TYPES : BEGIN OF ty_caufv_aufm ,

        aufnr  TYPE aufnr   ,
        gstrp  TYPE datum   ,
        werks  TYPE werks_d ,
        objnr  TYPE jsto-objnr   ,
        stlbez TYPE matnr   ,
        fevor  TYPE fevor   ,

        mblnr TYPE mblnr ,
        mjahr TYPE mjahr ,
        zeile TYPE mblpo ,
        budat TYPE bldat ,

        bwart TYPE bwart ,
        matnr TYPE matnr ,
*        werks TYPE werks_d ,
        charg TYPE charg_d ,

        menge TYPE menge_d ,
*        aufnr TYPE aufnr ,
        mtart TYPE mtart ,

        END OF  ty_caufv_aufm .

TYPES :BEGIN OF ty_afru,
        rueck  TYPE co_rueck,
        rmzhl	 TYPE co_rmzhl,
        ltxa1	 TYPE co_rtext,
        ile01  TYPE co_ismngeh,
        ism01  TYPE ru_ismng,
        ile02  TYPE co_ismngeh,
        ism02  TYPE ru_ismng,
        ile03  TYPE co_ismngeh,
        ism03  TYPE ru_ismng,
        ile04  TYPE co_ismngeh,
        ism04  TYPE ru_ismng,
        ile05  TYPE co_ismngeh,
        ism05  TYPE ru_ismng,
        ile06  TYPE co_ismngeh,
        ism06  TYPE ru_ismng,

        aufnr	 TYPE aufnr,
        aplfl	TYPE plnfolge,
        vornr	TYPE vornr,
        stzhl TYPE co_stzhl,
       END OF ty_afru,
       BEGIN OF ty_pdr,
         date_pdr TYPE ztbpdr-date_pdr,
         runtime  TYPE ztbpdr-runtime ,
         treated   TYPE ztbpdr-treated,
         downhrs    TYPE ztbpdr-downhrs,
         htank     TYPE ztbpdr-htank,
         plat_recovery TYPE ztbpdr-plat_recovery ,
         steam TYPE ztbpdr-steam,
         biogas TYPE ztbpdr-biogas,
         water TYPE ztbpdr-water,
         electricity TYPE ztbpdr-electricity,
         biodigester TYPE ztbpdr-biodigester,
         bio_alk TYPE ztbpdr-bio_alk,
         feed_ph TYPE ztbpdr-feed_ph,
         pac_con TYPE zde_pac,
         ieph_hcl TYPE zde_ieph,
         cap_con  TYPE zde_cap,
         END OF ty_pdr.

TYPES :BEGIN OF ty_final,
        name TYPE name1_gp,
        menge TYPE menge_d,
        meins TYPE char3,
      END OF ty_final.


DATA:it_fcat TYPE TABLE OF slis_fieldcat_alv,
     wa_fcat TYPE slis_fieldcat_alv.


DATA : it_caufv_aufm TYPE TABLE OF ty_caufv_aufm,
       wa_caufv_aufm TYPE ty_caufv_aufm,
       it_afru TYPE TABLE OF ty_afru,
       it_afru1 TYPE TABLE OF ty_afru,
       wa_afru TYPE ty_afru,
       wa_afru1 TYPE ty_afru,
       it_final TYPE TABLE OF ty_final,
       it_final1 TYPE TABLE OF ty_final,
       wa_final TYPE ty_final,
       it_pdr TYPE TABLE OF ty_pdr,
       wa_pdr TYPE ty_pdr,
       it_pdr1 TYPE TABLE OF ty_pdr,
       wa_pdr1 TYPE ty_pdr.


DATA:lv_menge1 TYPE ru_ismng,
     lv_menge2 TYPE ru_ismng,
     lv_menge3 TYPE ru_ismng,
     lv_menge4 TYPE ru_ismng,
     lv_menge5 TYPE ru_ismng,
     lv_menge6 TYPE ru_ismng,
     lv_menge7 TYPE ru_ismng,
     lv_menge8 TYPE ru_ismng,
     lv_menge9 TYPE ru_ismng,
     lv_menge10 TYPE ru_ismng,
     lv_menge11 TYPE ru_ismng,
     lv_menge12 TYPE ru_ismng,
     lv_menge13 TYPE ru_ismng,
     lv_menge14 TYPE ru_ismng,
     lv_menge15 TYPE ru_ismng,
     lv_spacemenge TYPE char10.


DATA : lv_werks   TYPE aufk-werks  ,
       lv_bldat   TYPE aufm-bldat  ,
       lv_prd_eng TYPE caufv-fevor ,
       lv_aufnr   TYPE aufnr ,
       lv_matnr   TYPE matnr .

SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-001.
SELECT-OPTIONS : so_plant FOR lv_werks   ,
                 so_budat FOR lv_bldat   ,
                 so_fevor FOR lv_prd_eng ,
                 so_matnr FOR lv_matnr .
SELECTION-SCREEN END OF BLOCK b1.

START-OF-SELECTION.
  IMPORT so_budat TO so_budat FROM MEMORY ID 'ZSELECT'.

  SELECT rueck
         rmzhl
         ltxa1
         ile01
         ism01
         ile02
         ism02
         ile03
         ism03
         ile04
         ism04
         ile05
         ism05
         ile06
         ism06
         aufnr
         aplfl
         vornr
         stzhl
    FROM afru
    INTO TABLE it_afru
  WHERE budat IN so_budat.

  SELECT date_pdr
          runtime
          treated
          downhrs
          htank
          plat_recovery
          steam
          biogas
          water
          electricity
          biodigester
          bio_alk
          feed_ph
          pac_con
          ieph_hcl
         cap_con
    FROM ztbpdr
    INTO TABLE it_pdr
    WHERE  date_pdr IN so_budat.




  LOOP AT it_afru INTO wa_afru WHERE stzhl IS NOT INITIAL.
    APPEND wa_afru TO it_afru1.
    CLEAR wa_afru.
  ENDLOOP.

  LOOP AT it_afru1 INTO wa_afru1.

    DELETE it_afru
      WHERE aufnr = wa_afru1-aufnr AND vornr = wa_afru1-vornr.
  ENDLOOP.


  READ TABLE so_budat INDEX 1.
  LOOP AT it_afru INTO wa_afru.


*commented on 09.02.2015
*    lv_menge1 = lv_menge1 + wa_afru-ism01.
*    lv_menge2 = lv_menge2 + wa_afru-ism02.
*    lv_menge3 = lv_menge3 + wa_afru-ism03.
*    IF so_budat-high IS INITIAL.
*      lv_menge4 = lv_menge4 + wa_afru-ism04.
*    ELSE.
*      lv_menge4 = ' '.
*    ENDIF.
* 09.02.2015
    lv_menge5 = lv_menge5 + wa_afru-ism05.
    lv_menge6 = lv_menge6 + wa_afru-ism06.


  ENDLOOP.
*  it_pdr1[] = it_pdr[].
*  REFRESH it_pdr.
*  loop at it_pdr1 into wa_pdr1.
*    COLLECT wa_pdr1 into it_pdr.
*    clear wa_pdr1.
*    endloop.

  LOOP AT it_pdr INTO wa_pdr.
    lv_menge1 = lv_menge1 + wa_pdr-runtime.
    lv_menge2 = lv_menge2 + wa_pdr-treated.
    lv_menge3 = lv_menge3 + wa_pdr-downhrs.
    IF so_budat-high IS INITIAL.
      lv_menge4 = lv_menge4 + wa_pdr-htank.
    ELSE.
      lv_menge4 = ' '.
    ENDIF.
    lv_menge5  = lv_menge5  + wa_pdr-plat_recovery.
    IF so_budat-high IS INITIAL.
      lv_menge6 = lv_menge6 + wa_pdr-steam.
      lv_menge7 = lv_menge7 + wa_pdr-biogas.
      lv_menge10 = lv_menge10 +  wa_pdr-biodigester.
      lv_menge11 = lv_menge11 + wa_pdr-bio_alk.
      lv_menge12 = lv_menge12 + wa_pdr-feed_ph.
    ELSE.

      lv_menge6 = ' '.
      lv_menge7 = ' '.
      lv_menge10 = ' '.
      lv_menge11 = ' '.
      lv_menge12 = ' '.
    ENDIF.
    lv_menge8 = lv_menge8 + wa_pdr-water.
    lv_menge9 = lv_menge9 + wa_pdr-electricity.

    lv_menge13 = lv_menge13 + wa_pdr-pac_con.
    lv_menge14 = lv_menge14 + wa_pdr-ieph_hcl.
    lv_menge15 = lv_menge15 + wa_pdr-cap_con.
  ENDLOOP.



  wa_final-name = 'MEE Run Time'. " Machine
  wa_final-menge = lv_menge1.
  wa_final-meins = 'Hrs'.
  APPEND wa_final TO it_final.
  CLEAR wa_final.

  wa_final-name = 'MEE effluent treated'. "'Labour'.
  wa_final-menge = lv_menge2.
  wa_final-meins = 'm³'."'Hrs'.
  APPEND wa_final TO it_final.
  CLEAR wa_final.

  wa_final-name = 'Down hrs'."'Power'.
  wa_final-menge = lv_menge3.
  wa_final-meins = 'HRS'."'KWH'.
  APPEND wa_final TO it_final.
  CLEAR wa_final.

  wa_final-name =  'Holding tank'."'Steam'.
  wa_final-menge = lv_menge4.
  wa_final-meins = 'm³'.
  APPEND wa_final TO it_final.
  CLEAR wa_final.

  wa_final-name = 'Platinum recovery'.
  wa_final-menge = lv_menge5.
  wa_final-meins = 'Gm'.
  APPEND wa_final TO it_final.
  CLEAR wa_final.

  wa_final-name = 'Input COD'.      "'Steam'.
  wa_final-menge = lv_menge6.
  wa_final-meins = 'm³'. "'Kg'
  APPEND wa_final TO it_final.
  CLEAR wa_final.

  wa_final-name = 'Output COD'. "BIO GAS
  wa_final-menge = lv_menge7.
  wa_final-meins = 'm³'."'Kg'.
  APPEND wa_final TO it_final.
  CLEAR wa_final.

  wa_final-name = 'Water'.
  wa_final-menge = lv_menge8.
  wa_final-meins = 'm³'.
  APPEND wa_final TO it_final.
  CLEAR wa_final.

  wa_final-name = 'Electricity'.
  wa_final-menge = lv_menge9.
  wa_final-meins = 'Kw'.
  APPEND wa_final TO it_final.
  CLEAR wa_final.

  wa_final-name = 'Biodigester'.
  wa_final-menge = lv_menge10.
  wa_final-meins = ' '."'VA'.
  APPEND wa_final TO it_final.
  CLEAR wa_final.

  wa_final-name = 'Biodigester Alkalinity'.
  wa_final-menge = lv_menge11.
  wa_final-meins = ' '. "'Kg'.
  APPEND wa_final TO it_final.
  CLEAR wa_final.


  wa_final-name = 'Biodigester Feed PH'.
  wa_final-menge = lv_menge12.
  wa_final-meins = ' '."'Kg'.
  APPEND wa_final TO it_final.
  CLEAR wa_final.

  wa_final-name = 'Furnance oil consumption'."'PAC Consume for other product'.
  wa_final-menge = lv_menge13.
  wa_final-meins = 'Lit'."'Kg'.
  APPEND wa_final TO it_final.
  CLEAR wa_final.

  wa_final-name = 'l-Eph Hcl(Wet) for captive consumption'.
  wa_final-menge = lv_menge14.
  wa_final-meins = 'Kg'.
  APPEND wa_final TO it_final.
  CLEAR wa_final.

  wa_final-name = 'Coal consumption'."'Captive consumption 1'.
  wa_final-menge = lv_menge15.
  wa_final-meins = 'Kg'.
  APPEND wa_final TO it_final.
  CLEAR wa_final.

*  wa_final-name = 'Machine'.
*  wa_final-menge = lv_menge5.
*  wa_final-meins = 'Hrs'.
*  APPEND wa_final TO it_final.
*  CLEAR wa_final.
*
*  wa_final-name = 'Machine'.
*  wa_final-menge = lv_menge5.
*  wa_final-meins = 'Hrs'.
*  APPEND wa_final TO it_final.
*  CLEAR wa_final.



  wa_fcat-col_pos   = 1.
  wa_fcat-fieldname = 'NAME'.
  wa_fcat-outputlen = 20.
  wa_fcat-seltext_m = 'Name'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat..

  wa_fcat-col_pos   = 2.
  wa_fcat-fieldname = 'MENGE'.
  wa_fcat-outputlen = 20.
  wa_fcat-seltext_m = 'Quantity'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat..

  wa_fcat-col_pos   = 3.
  wa_fcat-fieldname = 'MEINS'.
  wa_fcat-outputlen = 20.
  wa_fcat-seltext_m = 'UOM'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat..

**  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
**   EXPORTING
**
**     it_fieldcat                       = it_fcat
***     IT_EXCLUDING                      =
***     IT_SPECIAL_GROUPS                 =
***     IT_SORT                           =
***     IT_FILTER                         =
***     IS_SEL_HIDE                       =
***     I_DEFAULT                         = 'X'
***     I_SAVE                            = ' '
***     IS_VARIANT                        =
***     IT_EVENTS                         =
***     IT_EVENT_EXIT                     =
***     IS_PRINT                          =
***     IS_REPREP_ID                      =
***     I_SCREEN_START_COLUMN             = 0
***     I_SCREEN_START_LINE               = 0
***     I_SCREEN_END_COLUMN               = 0
***     I_SCREEN_END_LINE                 = 0
***     I_HTML_HEIGHT_TOP                 = 0
***     I_HTML_HEIGHT_END                 = 0
***     IT_ALV_GRAPHICS                   =
***     IT_HYPERLINK                      =
***     IT_ADD_FIELDCAT                   =
***     IT_EXCEPT_QINFO                   =
***     IR_SALV_FULLSCREEN_ADAPTER        =
***   IMPORTING
***     E_EXIT_CAUSED_BY_CALLER           =
***     ES_EXIT_CAUSED_BY_USER            =
**    TABLES
**      t_outtab                          = it_final.
***   EXCEPTIONS
***     PROGRAM_ERROR                     = 1
***     OTHERS                            = 2
**  .
**  IF sy-subrc <> 0.
*** Implement suitable error handling here
**  ENDIF.

  EXPORT it_report2 FROM it_final TO MEMORY ID 'ZREPORT21'.
  EXPORT it_fcat2 FROM it_fcat TO MEMORY ID 'ZREPORT22'.
