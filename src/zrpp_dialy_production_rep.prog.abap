*&---------------------------------------------------------------------*
*& Report  ZRPP_DIALLY_PRODUCTION_REP
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT  zrpp_dialy_production_rep.


*&---------------------------------------------------------------------*
*& Types Declaration
*&---------------------------------------------------------------------*

TYPES : BEGIN OF ty_caufv_aufm,

        aufnr  TYPE aufnr   ,
        gstrp  TYPE datum   ,
        werks  TYPE werks_d ,
        objnr  TYPE jsto-objnr   ,
        stlbez TYPE matnr   ,
        fevor  TYPE fevor   ,

        mblnr TYPE mblnr ,
        mjahr TYPE mjahr ,
        zeile TYPE mblpo ,
*        bldat TYPE bldat ,
        budat TYPE budat,
        bwart TYPE bwart ,
        matnr TYPE matnr ,
*        werks TYPE werks_d ,
        charg TYPE charg_d ,

        menge TYPE menge_d ,
*        aufnr TYPE aufnr ,
        mtart TYPE mtart ,

        END OF  ty_caufv_aufm .
TYPES : BEGIN OF ty_dummy,
        bldat TYPE bldat ,
        menge TYPE menge_d ,
        END OF ty_dummy.

TYPES : BEGIN OF ty_caufv_aufm1  ,
         mblnr TYPE mblnr ,
         bwart TYPE bwart ,
         matnr TYPE matnr ,
         charg TYPE charg_d ,
         menge TYPE menge_d ,
       END OF  ty_caufv_aufm1 .

TYPES :BEGIN OF ty_bseg,
        mblnr TYPE mblnr,
        mjahr TYPE mjahr,
        zeile TYPE mblpo,
        bwart TYPE bwart,
        smbln TYPE mblnr,
        menge TYPE menge_d,
       END OF ty_bseg.




TYPES : BEGIN OF ty_makt ,
        matnr TYPE matnr ,
        maktx TYPE maktx ,
        END OF   ty_makt .

TYPES : BEGIN OF ty_mard   ,
        matnr TYPE matnr   ,
*        werks TYPE werks_d ,
*        lgort TYPE lgort_d ,
        labst TYPE labst   ,
        END OF   ty_mard .

TYPES:BEGIN OF ty_report1,
matnr1  TYPE matnr,
      matnr2  TYPE char40,
      matnr3  TYPE matnr,
      matnr4  TYPE matnr,
      matnr5  TYPE matnr,
      matnr6  TYPE matnr,
      matnr7  TYPE matnr,
      matnr8  TYPE matnr,
      matnr9  TYPE matnr,
      matnr10 TYPE matnr,
      matnr11 TYPE matnr,
      matnr12 TYPE matnr,
      matnr13 TYPE matnr,
      matnr14 TYPE matnr,
      matnr15 TYPE matnr,
      matnr16 TYPE matnr,
      matnr17 TYPE matnr,
      matnr18 TYPE matnr,
      matnr19 TYPE matnr,
      matnr20 TYPE matnr,
      matnr21 TYPE matnr,
      matnr22 TYPE matnr,
      matnr23 TYPE matnr,
      matnr24 TYPE matnr,
      matnr25 TYPE matnr,
      matnr26 TYPE matnr,
      matnr27 TYPE matnr,
      matnr28 TYPE matnr,
      matnr29 TYPE matnr,
      matnr30 TYPE matnr,
      matnr31 TYPE matnr,
      matnr32 TYPE matnr,
      matnr33 TYPE matnr,
      matnr34 TYPE matnr,
      matnr35 TYPE matnr,
      matnr36 TYPE matnr,
      matnr37 TYPE matnr,
      matnr38 TYPE matnr,
      matnr39 TYPE matnr,
      matnr40 TYPE matnr,
      matnr41 TYPE matnr,
      matnr42 TYPE matnr,
      matnr43 TYPE matnr,
      matnr44 TYPE matnr,
      matnr45 TYPE matnr,
      matnr46 TYPE matnr,
      matnr47 TYPE matnr,
      matnr48 TYPE matnr,
      matnr49 TYPE matnr,
      matnr50 TYPE matnr,
* Begin of change as per issue no 2015002312
      matnr51 TYPE matnr,
      matnr52 TYPE matnr,
      matnr53 TYPE matnr,
      matnr54 TYPE matnr,
      matnr55 TYPE matnr,
      matnr56 TYPE matnr,
      matnr57 TYPE matnr,
      matnr58 TYPE matnr,
      matnr59 TYPE matnr,
      matnr60 TYPE matnr,
      matnr61 TYPE matnr,
      matnr62 TYPE matnr,
      matnr63 TYPE matnr,
      matnr64 TYPE matnr,
      matnr65 TYPE matnr,
      matnr66 TYPE matnr,
      matnr67 TYPE matnr,
      matnr68 TYPE matnr,
      matnr69 TYPE matnr,
      matnr70 TYPE matnr,
* END of change as per issue no 2015002312
      rowcolor TYPE char4,
END OF ty_report1.

TYPES:BEGIN OF ty_report2,
        name TYPE name1_gp,
        menge TYPE menge_d,
        meins TYPE char3,
END OF ty_report2.

TYPES : BEGIN OF ty_marc ,
        matnr TYPE  matnr ,
        dispo TYPE  dispo   ,
        werks  TYPE  werks_d ,
        dsnam TYPE  dsnam ,
        END OF ty_marc .

TYPES : BEGIN OF ty_final  ,
        bldat       TYPE bldat   ,
        matnr       TYPE matnr   , "" 1. mat no
        maktx       TYPE maktx   , "" 2. mat desc
        dsnam	      TYPE dsnam   , "" 3. Man cont
        bwart       TYPE bwart   ,
**        mblnr TYPE mblnr   ,
        charg       TYPE charg_d ,
**        aufnr TYPE aufnr   ,
        tot_menge   TYPE menge_d , "" 4. Total prod qty
        batch_menge TYPE menge_d , "" 5. batch Avg prod qty
        cumu_menge  TYPE menge_d ,
*        mv_menge TYPE menge_d , "" 6. Move Type diff 101,102
        labst       TYPE labst   , "" 8.Stock balan
        in TYPE i,
       rowcolor TYPE char5,
        END         OF   ty_final  ,

        BEGIN OF ty_final1  ,
        bldat       TYPE bldat   ,
        matnr       TYPE matnr   , "" 1. mat no
        maktx       TYPE maktx   , "" 2. mat desc
        dsnam	      TYPE dsnam   , "" 3. Man cont
*        bwart       TYPE bwart   ,
**        mblnr TYPE mblnr   ,
        charg       TYPE charg_d ,
**        aufnr TYPE aufnr   ,
        tot_menge   TYPE menge_d ,
           in TYPE i,

        END OF ty_final1,

        BEGIN OF ty_final2,
        bldat       TYPE bldat   ,
        matnr       TYPE matnr   , "" 1. mat no
        maktx       TYPE maktx   , "" 2. mat desc
        tot_menge   TYPE menge_d , "" 4. Total prod qty
        batch_menge TYPE menge_d , "" 5. batch Avg prod qty
        cumu_menge  TYPE menge_d ,
        rowcolor TYPE char5,
        END         OF   ty_final2.

*&---------------------------------------------------------------------*
*& Internal Table Declaration
*&---------------------------------------------------------------------*
DATA : it_caufv_aufm TYPE TABLE OF ty_caufv_aufm,
       it_caufv_aufm1 TYPE TABLE OF ty_caufv_aufm,
*       it_aufm  TYPE TABLE OF ty_aufm ,
       it_jest  TYPE TABLE OF jstat,
       it_makt  TYPE TABLE OF ty_makt ,
       it_mard  TYPE TABLE OF ty_mard ,
       it_mard1  TYPE TABLE OF ty_mard ,
       it_marc TYPE TABLE OF ty_marc ,
       it_final TYPE TABLE OF ty_final ,
       it_final1 TYPE TABLE OF ty_final1 ,
       it_final2 TYPE TABLE OF ty_final1 ,
       it_final3 TYPE TABLE OF ty_final ,
       it_final4 TYPE TABLE OF ty_final ,
       it_tj02t TYPE TABLE OF tj02t,
       it_dummy TYPE TABLE OF ty_dummy.""OCCURS 0 WITH HEADER LINE.
DATA:it_report1 TYPE TABLE OF ty_report1,
     it_report2 TYPE TABLE OF ty_report2.

DATA:wa_report1 TYPE ty_report1,
     wa_report2 TYPE ty_report2.

DATA:it_change TYPE TABLE OF ty_caufv_aufm1,
     wa_change TYPE ty_caufv_aufm1,
     it_bseg TYPE TABLE OF ty_bseg,
     wa_bseg TYPE ty_bseg,
     wa_dummy TYPE ty_dummy..

DATA : flag TYPE c,
       flag1 TYPE c,
      lv_menge TYPE menge_d,
      lv_menge1 TYPE menge_d,
      lv_menge2 TYPE menge_d,
       count TYPE i,
       lv_num TYPE i,
       lv_charg TYPE charg_d,
       count1 TYPE i,
       i TYPE i,
       v_months TYPE i,
       lv_labst TYPE labst.

*&---------------------------------------------------------------------*
*& Work Area Declaration
*&---------------------------------------------------------------------*
DATA : wa_caufv_aufm TYPE ty_caufv_aufm,
       wa_caufv_aufm1 TYPE ty_caufv_aufm,
*       wa_aufm  TYPE ty_aufm ,
       wa_makt  TYPE ty_makt ,
       wa_final TYPE ty_final ,
       wa_final1 TYPE ty_final1 ,
       wa_final2 TYPE ty_final1 ,
       WA_FINAL5 TYPE TY_FINAL1,
       wa_final3 TYPE ty_final ,
       wa_final4 TYPE ty_final ,
       wa_finali TYPE ty_final ,
       wa_tj02t TYPE  tj02t ,
       wa_mard  TYPE ty_mard .
*&---------------------------------------------------------------------*
*& Local Variables Declaration
*&---------------------------------------------------------------------*
DATA : lv_werks   TYPE aufk-werks  ,
       lv_bldat   TYPE aufm-bldat  ,
       lv_bldat1   TYPE aufm-bldat  ,
       lv_prd_eng TYPE caufv-fevor ,
       lv_aufnr   TYPE aufnr ,
       lv_matnr   TYPE matnr,
       v_days TYPE i.

DATA:it_layout TYPE slis_layout_alv,
     it_event TYPE slis_t_event,
     it_layout1 TYPE slis_layout_alv,
     it_layout2 TYPE slis_layout_alv,
     it_event1 TYPE slis_t_event,
     it_event2 TYPE slis_t_event.

DATA:wa_event LIKE LINE OF it_event,
     wa_event1 LIKE LINE OF it_event1,
     wa_event2 LIKE LINE OF it_event2.
*     wa_layout LIKE LINE OF it_layout,
*     wa_layout1 LIKE LINE OF it_layout1.
*     wa_layout2 LIKE LINE OF it_layout2.
*&---------------------------------------------------------------------*
*& FIELD-SYMBOLS Declaration
*&---------------------------------------------------------------------*
FIELD-SYMBOLS : <fs_caufv_aufm>  LIKE LINE OF it_caufv_aufm,
                 <fs_final> LIKE LINE OF it_final,
                 <fs_final1> LIKE LINE OF it_final,
                 <fs_mard1>  LIKE LINE OF it_mard1,
                 <fs_makt>  LIKE LINE OF it_makt,
                 <fs_marc>  LIKE LINE OF it_marc.
*                <fs_aufm>  like LINE OF ty_aufm.

DATA:it_fcat TYPE TABLE OF slis_fieldcat_alv,
     wa_fcat TYPE slis_fieldcat_alv,
     it_fcat1 TYPE TABLE OF slis_fieldcat_alv,
     wa_fcat1 TYPE slis_fieldcat_alv,
     it_fcat2 TYPE TABLE OF slis_fieldcat_alv,
     wa_fcat2 TYPE slis_fieldcat_alv.

*&---------------------------------------------------------------------*
*& SELECT-OPTIONS Declaration
*&---------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-001.
SELECT-OPTIONS : so_plant FOR lv_werks   ,
                 so_budat FOR lv_bldat  ,
                 so_matnr FOR lv_matnr .

*                 so_fevor FOR lv_prd_eng ,
*PARAMETERS p_matnr type mara-matnr OBLIGATORY.
SELECTION-SCREEN END OF BLOCK b1.

AT SELECTION-SCREEN.
  IF so_budat-low IS NOT INITIAL AND so_budat-high IS NOT INITIAL.
    CALL FUNCTION 'HR_99S_INTERVAL_BETWEEN_DATES'
      EXPORTING
        begda     = so_budat-low
        endda     = so_budat-high
*       TAB_MODE  = ' '
      IMPORTING
        days      = v_days
*       C_WEEKS   =
*       C_MONTHS  = v_months
*       C_YEARS   =
*       WEEKS     =
*       MONTHS    =
*       YEARS     =
*       D_MONTHS  =
*       MONTH_TAB =
      .

    IF  so_budat-low+4(2) = 2.
      IF v_days GT 28.
        MESSAGE text-002 TYPE 'E'.
      ENDIF.
    ELSEIF v_days GT 31.
      MESSAGE text-002 TYPE 'E'.
    ENDIF.

  ENDIF.
*&---------------------------------------------------------------------*
*& Start of selection
*&---------------------------------------------------------------------*
START-OF-SELECTION.
  PERFORM get_data.
  PERFORM process_data.
  PERFORM display_data.
*&---------------------------------------------------------------------*
*&      Form  GET_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_data .
  EXPORT so_budat FROM so_budat TO MEMORY ID 'ZSELECT'.
  EXPORT so_matnr FROM so_matnr TO MEMORY ID 'ZSELECTM'.
  SELECT
            a~aufnr
            a~gstrp
            a~werks
            a~objnr
            a~stlbez
            a~fevor

            b~mblnr
            b~mjahr
            b~zeile
*            b~bldat
            b~budat
            b~bwart
            b~matnr
            b~charg
            b~menge
            c~mtart

            INTO TABLE it_caufv_aufm
            FROM caufv AS a
            INNER JOIN aufm AS b ON
            a~aufnr = b~aufnr
            INNER JOIN mara AS c ON
            b~matnr = c~matnr
*        and a~werks = b~werks
            WHERE a~werks IN so_plant
*              AND b~bldat IN so_budat
              AND b~budat IN so_budat
              AND b~matnr IN so_matnr
*              AND a~fevor IN so_fevor
              AND b~bwart  IN ('101', '102')
              AND c~mtart  IN ('ZSFG', 'ZFIN').

  PERFORM check_order_status.

  IF it_caufv_aufm IS NOT INITIAL.

    SELECT mblnr
           mjahr
           zeile
           bwart
           smbln
           menge
      FROM mseg
      INTO TABLE it_bseg
       FOR ALL ENTRIES IN it_caufv_aufm
     WHERE mblnr = it_caufv_aufm-mblnr
       AND bwart = '102'.






    LOOP AT it_caufv_aufm INTO wa_caufv_aufm.

      MOVE-CORRESPONDING wa_caufv_aufm TO wa_change.
      APPEND wa_change TO it_change.
      CLEAR :wa_change,wa_caufv_aufm.

    ENDLOOP.
    it_caufv_aufm1[] = it_caufv_aufm[].

    IF it_change IS NOT INITIAL.
      LOOP AT it_change INTO wa_change WHERE bwart = '102'.
        READ TABLE it_bseg INTO wa_bseg  WITH KEY mblnr = wa_change-mblnr.
        IF sy-subrc EQ 0.
          DELETE it_caufv_aufm1 WHERE mblnr = wa_change-mblnr.
          DELETE it_caufv_aufm1 WHERE mblnr = wa_bseg-smbln.
        ENDIF.
      ENDLOOP.
    ENDIF.

    LOOP AT it_caufv_aufm1 INTO wa_caufv_aufm1 .
      lv_menge2 = lv_menge2 + wa_caufv_aufm1-menge.
      IF lv_charg NE wa_caufv_aufm1-charg.
        lv_num  = lv_num + 1.
        lv_charg = wa_caufv_aufm1-charg.
      ENDIF.

    ENDLOOP.


    SELECT matnr
           maktx
       FROM makt
     INTO TABLE it_makt
     FOR ALL ENTRIES IN it_caufv_aufm
     WHERE matnr = it_caufv_aufm-matnr
       AND spras EQ 'EN'.

    SELECT matnr
*            werks
*            lgort
           labst
      FROM mard
      INTO TABLE it_mard
      FOR ALL ENTRIES IN it_caufv_aufm
      WHERE matnr = it_caufv_aufm-matnr.

*    DATA : it_mard1 TYPE TABLE OF ty_mard.

    SORT it_mard BY matnr.

    LOOP AT it_mard INTO wa_mard.
      COLLECT wa_mard INTO it_mard1.
    ENDLOOP.

    SELECT
            a~matnr
            a~dispo
            b~werks
            b~dsnam
            INTO TABLE it_marc
            FROM marc AS a
            INNER JOIN t024d AS b ON
            a~dispo = b~dispo
            FOR ALL ENTRIES IN it_caufv_aufm
            WHERE matnr = it_caufv_aufm-matnr.
  ENDIF.


ENDFORM.                    " GET_DATA
*&---------------------------------------------------------------------*
*&      Form  CHECK_ORDER_STATUS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
**----------------------------------------------------------------------*
FORM check_order_status .

  LOOP AT it_caufv_aufm ASSIGNING <fs_caufv_aufm>.
    CALL FUNCTION 'STATUS_READ'
      EXPORTING
        objnr            = <fs_caufv_aufm>-objnr
        only_active      = 'X'
      TABLES
        status           = it_jest
      EXCEPTIONS
        object_not_found = 1
        OTHERS           = 2.
    IF sy-subrc <> 0.
    ENDIF.
    " to get the texts of statuses
    IF NOT it_jest IS INITIAL.
      SELECT *
      FROM tj02t
      INTO TABLE it_tj02t
      FOR ALL ENTRIES IN it_jest
      WHERE istat = it_jest-stat
        AND spras = 'EN'.
    ENDIF.
    SORT it_tj02t BY istat.
*--> Consider the user status only for the delv and pdev of istat field.

    READ TABLE it_tj02t INTO wa_tj02t WITH KEY istat =  'I0012'
                                   spras =  'EN'.
    IF sy-subrc IS INITIAL.
      CONTINUE.
    ELSE.
      READ TABLE it_tj02t INTO wa_tj02t WITH KEY istat =  'I0074'
                                     spras =  'EN'.
      IF sy-subrc IS INITIAL.
        CONTINUE.
      ELSE.
        DELETE it_caufv_aufm WHERE aufnr EQ <fs_caufv_aufm>-objnr.
      ENDIF.
    ENDIF.
  ENDLOOP.

ENDFORM.                    " CHECK_ORDER_STATUS
*&---------------------------------------------------------------------*
*&      Form  PROCESS_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM process_data .
  CLEAR :lv_num,i.
  ASSIGN : wa_final TO <fs_final>.

  LOOP AT it_caufv_aufm ASSIGNING <fs_caufv_aufm>.

    MOVE : <fs_caufv_aufm>-matnr TO <fs_final>-matnr,
           <fs_caufv_aufm>-bwart TO <fs_final>-bwart,
*           <fs_caufv_aufm>-aufnr TO <fs_final>-aufnr,
           <fs_caufv_aufm>-charg TO <fs_final>-charg," code commented
*           <fs_caufv_aufm>-menge TO <fs_final>-mv_menge,
           <fs_caufv_aufm>-menge TO <fs_final>-tot_menge,
*           <fs_caufv_aufm>-menge TO <fs_final>-CUMU_MENGE,
*           <fs_caufv_aufm>-mblnr TO <fs_final>-mblnr,
           <fs_caufv_aufm>-budat TO <fs_final>-bldat.


    READ TABLE it_makt ASSIGNING <fs_makt>
                        WITH KEY matnr = <fs_caufv_aufm>-matnr.
    IF sy-subrc IS INITIAL.
      MOVE : <fs_makt>-maktx TO <fs_final>-maktx.
    ENDIF.
*    break pmg-bp.
    READ TABLE it_mard1 ASSIGNING <fs_mard1>
                        WITH KEY matnr = <fs_caufv_aufm>-matnr.
    IF sy-subrc IS INITIAL.
      MOVE : <fs_mard1>-labst TO <fs_final>-labst.
    ENDIF.

    READ TABLE it_marc ASSIGNING <fs_marc>
                        WITH KEY  matnr  = <fs_caufv_aufm>-matnr
                                 werks  = <fs_caufv_aufm>-werks.

    IF sy-subrc IS INITIAL.
      MOVE : <fs_marc>-dsnam TO <fs_final>-dsnam.
    ENDIF.

    if <fs_caufv_aufm>-bwart = '101'.
    READ TABLE it_bseg INTO wa_bseg with key smbln = <fs_caufv_aufm>-mblnr.
    if sy-subrc is not INITIAL.
     COLLECT <fs_final>  inTO it_final.
    else.
     if  <fs_final>-tot_menge ne wa_bseg-menge.
     <fs_final>-tot_menge = <fs_final>-tot_menge * -1.
     COLLECT <fs_final>  inTO it_final.
     endif.
    endif.
    clear wa_bseg.
    ELSEIF <fs_caufv_aufm>-bwart = '102'.
    READ TABLE it_bseg INTO wa_bseg with key mblnr = <fs_caufv_aufm>-mblnr.
    if sy-subrc is INITIAL and wa_bseg-smbln is INITIAL.
    <fs_final>-tot_menge = <fs_final>-tot_menge * -1.
    COLLECT <fs_final>  inTO it_final.
    endif.
     clear wa_bseg.
    endif.


  ENDLOOP.

*  SORT it_final BY matnr.
  SORT it_final BY bldat.
  LOOP AT it_final INTO wa_final.
*    if wa_final-bwart = '102'.
*    wa_final-tot_menge = wa_final-tot_menge * -1.
*    endif.
    MOVE-CORRESPONDING wa_final TO wa_final1.
    APPEND wa_final1 TO it_final1.
  ENDLOOP.

sort it_final1 by bldat matnr.

  LOOP AT it_final1 INTO wa_final1.

    wa_final1-in = 1.
  IF WA_FINAL5-BLDAT = WA_FINAL1-BLDAT AND
     WA_FINAL5-MATNR = WA_FINAL1-MATNR.
  WA_FINAL1-TOT_MENGE = WA_FINAL1-TOT_MENGE + WA_FINAL5-TOT_MENGE.
  WA_FINAL1-IN        =  WA_FINAL1-IN + WA_FINAL5-IN.
  MODIFY IT_FINAL2 FROM wa_final1 TRANSPORTING TOT_MENGE IN
                                  WHERE MATNR = WA_FINAL1-MATNR
                                  AND   BLDAT = WA_FINAL1-BLDAT.
  ELSE.
   COLLECT wa_final1 INTO it_final2 .
  ENDIF.

  WA_FINAL5 = WA_FINAL1.

   CLEAR:WA_FINAL1.
  ENDLOOP.

  CLEAR i.

  LOOP AT it_final2 INTO wa_final2.

    MOVE-CORRESPONDING wa_final2 TO wa_final4.

    APPEND wa_final4 TO it_final4.
  ENDLOOP.
  CLEAR i.
  SORT it_final4 ASCENDING BY matnr bldat .
  SORT it_final ASCENDING BY matnr bldat .
  LOOP AT it_final4 INTO wa_final4.
    i = i + 1.
    READ TABLE it_final INTO wa_final WITH KEY matnr = wa_final4-matnr." bldat = wa_final4-bldat.

    IF lv_matnr EQ wa_final4-matnr.
      wa_final4-labst  = ' '.
    ELSE.
      wa_final4-labst  = wa_final-labst .
    ENDIF.
    MODIFY it_final4 INDEX i FROM wa_final4 TRANSPORTING labst.
    CLEAR :wa_final4-labst,wa_final.
    lv_matnr = wa_final4-matnr.
  ENDLOOP.


  CLEAR i.
*  SORT it_final2 BY matnr ASCENDING.
*sort it_final4 by matnr ASCENDING.

 SORT it_final2 ASCENDING BY matnr bldat .

  LOOP AT it_final4 INTO wa_final4 .
    i = i + 1.
    wa_final4-matnr = ' '.
    MODIFY it_final4 INDEX i FROM wa_final4 TRANSPORTING matnr.
  ENDLOOP.
  CLEAR i.

  LOOP AT it_final2 INTO wa_final2.
    i = i + 1.

    wa_final4-batch_menge =   wa_final2-tot_menge / wa_final2-in.
*    MODIFY it_final4 INDEX i FROM wa_final4 TRANSPORTING batch_menge .
     MODIFY it_final4 FROM wa_final4 TRANSPORTING batch_menge
                                     WHERE maktx = wa_final2-maktx
                                     and   bldat = wa_final2-bldat.

   READ TABLE it_final4 INTO wa_finali WITH KEY matnr = wa_final2-matnr.
    IF sy-subrc = 0.
      wa_final4-cumu_menge = wa_final4-cumu_menge + wa_final2-tot_menge .
      wa_final4-matnr = wa_final2-matnr.
    ELSE.
      wa_final4-cumu_menge = wa_final2-tot_menge .
      wa_final4-matnr = wa_final2-matnr.
    ENDIF.
*    MODIFY it_final4 INDEX i FROM wa_final4 TRANSPORTING cumu_menge matnr.

     MODIFY it_final4 FROM wa_final4 TRANSPORTING cumu_menge matnr
                                     WHERE maktx = wa_final2-maktx
                                     and   bldat = wa_final2-bldat.
  ENDLOOP.


  SORT it_final4 BY matnr bldat ASCENDING.
*    LOOP AT it_caufv_aufm1 INTO wa_caufv_aufm1 .
*
*
*      if lv_bldat is INITIAL.
*         lv_bldat = wa_caufv_aufm1-bldat.
*       endif.
*
*     IF lv_bldat Eq wa_caufv_aufm1-bldat.
*        flag = 'X'.
*        lv_num  = lv_num + 1.
*        lv_bldat = wa_caufv_aufm1-bldat.
*        lv_menge1 = lv_menge1 + wa_caufv_aufm1-menge.
*      ELSEIF lv_bldat ne wa_caufv_aufm1-bldat.
*        lv_num  = lv_num + 1.
*        lv_bldat = wa_caufv_aufm1-bldat.
*        lv_menge1 = lv_menge1 + wa_caufv_aufm1-menge.
*      ENDIF.
*
*     IF flag = 'X'.
*       i = i + 1.
*     if lv_num ne 0.
*      lv_menge = lv_menge1 / lv_num.
*      endif.
*      CLEAR <fs_final>-batch_menge.
*      <fs_final>-batch_menge = lv_menge.
*      modify  it_final2 INDEX i FROM <fs_final> TRANSPORTING batch_menge .
*
*      CLEAR: count,
*             lv_menge1 ,flag,lv_num,lv_menge.
*
*    ENDIF.
*  ENDLOOP.



*  break pmg-bp.
*  LOOP AT IT_final2 ASSIGNING <fs_final>.
*
*    lv_menge1 = lv_menge1 + <fs_final>-tot_menge.
**   <fs_final>-cumu_menge =
**   <fs_final>-cumu_menge + <fs_final>-tot_menge.
*
*    count = count + 1.
**    lv_menge =  <fs_final>-tot_menge + lv_menge.
*
*    AT END OF bldat.
*      flag = 'X'.
*    ENDAT.
*
*    IF flag = 'X'.
*
*      lv_menge = lv_menge1 / count.
*      CLEAR <fs_final>-batch_menge.
*      <fs_final>-batch_menge = lv_menge1.
*      APPEND <fs_final> TO it_final1.
*
*      CLEAR: count,
*             lv_menge1 ,flag.
*
*    ENDIF.
*  ENDLOOP.
*  break pmg-bp.


*  LOOP AT it_final2 ASSIGNING <fs_final>.
*    MOVE  lv_menge2 TO <fs_final>-cumu_menge.
*
*    lv_menge1 = lv_menge2 / lv_num .
*
*    MOVE lv_menge1 TO <fs_final>-batch_menge.
*
*
*  ENDLOOP.

*  LOOP AT it_final ASSIGNING <fs_final>.
*
**    AT NEW matnr.
*    AT NEW bldat.
*      flag = 'X'.
*    ENDAT.
*
*    IF flag = 'X'.
*      count = count + 1.
*      count1 = count1 + 1.
*    ENDIF.
*
*    AT END OF bldat.
*      flag1 = 'X'.
*      IF count NE 1.
*        lv_menge = lv_menge1 + <fs_final>-tot_menge.
*        <fs_final>-cumu_menge = lv_menge.
*        lv_menge1 = lv_menge.
*        lv_menge = lv_menge1 / count.
*        MOVE <fs_final> TO wa_final1.
*        MOVE lv_menge TO wa_final1-batch_menge.
*      ELSE.
*        <fs_final>-cumu_menge = <fs_final>-tot_menge.
*        <fs_final>-batch_menge  = <fs_final>-tot_menge / count.
*        MOVE <fs_final> TO wa_final1.
*      ENDIF.
*    ENDAT.
*
*    IF flag EQ 'X' AND flag1 EQ 'X'.
*      APPEND wa_final1 TO it_final1.
*      CLEAR :flag,flag1.
*      CLEAR:flag,lv_menge1,count,lv_menge.
*
*    ELSEIF flag EQ 'X' AND flag1 NE 'X'.
*      CLEAR lv_menge.
*      lv_menge = lv_menge1 + <fs_final>-tot_menge.
*      lv_menge1 = lv_menge.
*      lv_menge = lv_menge1 / count.
*
*      MOVE <fs_final> TO wa_final1.
*      CLEAR wa_final1-labst.
*      MOVE lv_menge TO wa_final1-batch_menge.
*      APPEND wa_final1 TO it_final1.
*    ENDIF.
*  ENDLOOP.


ENDFORM.                    " PROCESS_DATA
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM display_data .
  DATA: gr_table TYPE REF TO cl_salv_table.
  DATA: lx_msg TYPE REF TO cx_salv_msg.
  DATA: gr_functions TYPE REF TO cl_salv_functions.
  DATA: gr_display TYPE REF TO cl_salv_display_settings.
  DATA: gr_columns TYPE REF TO cl_salv_columns_table.
  DATA: gr_column TYPE REF TO cl_salv_column_table.















  wa_fcat-col_pos   = 1.
  wa_fcat-fieldname = 'BLDAT'.
  wa_fcat-outputlen = 20.
  wa_fcat-seltext_m = 'Posting Date'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat..

  wa_fcat-col_pos   = 2.
  wa_fcat-fieldname = 'MATNR'.
  wa_fcat-outputlen = 20.
*  wa_fcat-emphasize   = 'X'.

  wa_fcat-seltext_m = 'Material Number'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat..

  wa_fcat-col_pos   = 3.
  wa_fcat-fieldname = 'MAKTX'.
  wa_fcat-outputlen = 40.
  wa_fcat-seltext_m = 'Material Description'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat..

*  wa_fcat-col_pos   = 4.
*  wa_fcat-fieldname = 'DSNAM'.
*  wa_fcat-outputlen = 20.
*  wa_fcat-seltext_m = 'MRP controller'.
*  APPEND wa_fcat TO it_fcat.
*  CLEAR wa_fcat..

*  wa_fcat-col_pos   = 5.
*  wa_fcat-fieldname = 'CHARG'.
*  wa_fcat-outputlen = 20.
*  wa_fcat-seltext_m = 'Batch'.
*  APPEND wa_fcat TO it_fcat.
*  CLEAR wa_fcat..

  wa_fcat-col_pos   = 4.
  wa_fcat-fieldname = 'TOT_MENGE'.
  wa_fcat-outputlen = 20.
  wa_fcat-seltext_m = 'Prod Quantity'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat..

  wa_fcat-col_pos   = 5.
  wa_fcat-fieldname = 'BATCH_MENGE'.
  wa_fcat-outputlen = 16.
  wa_fcat-seltext_m = 'Prod Avg Qty'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat..

  wa_fcat-col_pos   = 6.
  wa_fcat-fieldname = 'CUMU_MENGE'.
  wa_fcat-outputlen = 16.
  wa_fcat-seltext_m = 'Cumulative Qty'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat..

  wa_fcat-col_pos   = 7.
  wa_fcat-fieldname = 'LABST'.
  wa_fcat-outputlen = 16.
  wa_fcat-no_zero   = 'X'.
  wa_fcat-seltext_m = 'Current Stock'.
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat..



*  TRY.
*      cl_salv_table=>factory(
*        IMPORTING
*          r_salv_table = gr_table
*        CHANGING
*          t_table      = it_final  ).
*    CATCH cx_salv_msg INTO lx_msg.
*  ENDTRY.
*
*  gr_functions = gr_table->get_functions( ).
*  gr_functions->set_all( abap_true ).
*
*  gr_columns = gr_table->get_columns( ).
*
***->> field 1
*  gr_column ?= gr_columns->get_column('TOT_MENGE').
*  gr_column->set_long_text('Prod Quantity').
*  gr_column->set_medium_text('Prod Qty').
**gr_column->set_short_text('Total Prod Qty').
*
***->> field 2
*  gr_column ?= gr_columns->get_column('BATCH_MENGE').
*  gr_column->set_long_text( 'Production Avg Qty').
*  gr_column->set_medium_text( 'Batch Avg Quty').
**gr_column->set_short_text( 'Batch Avg Quty').
**
***->> field 3
*  gr_column ?= gr_columns->get_column('CUMU_MENGE').
*  gr_column->set_long_text( 'Cumulative Qty').
*  gr_column->set_medium_text( 'Cumm Quty').
**gr_column->set_short_text( 'Batch Avg Quty').
*
***->> field 4
*  gr_column ?= gr_columns->get_column('LABST').
*  gr_column->set_long_text( 'Current Stock').
*  gr_column->set_medium_text( 'Curr Stock').
**gr_column->set_short_text( 'Diff Quantity').
*
*
*  gr_table->display( ).



  SUBMIT zrpp_dialy_production_rep1 AND RETURN .

  IMPORT it_report1 TO it_report1 FROM MEMORY ID 'ZREPORT11'.
  IMPORT it_fcat1 TO it_fcat1 FROM  MEMORY ID 'ZREPORT12'.

  SUBMIT zrpp_dialy_production_rep2 AND RETURN.
  IMPORT it_report2 TO it_report2 FROM MEMORY ID 'ZREPORT21'.
  IMPORT it_fcat2 TO it_fcat2 FROM  MEMORY ID 'ZREPORT22'.

  CALL FUNCTION 'REUSE_ALV_BLOCK_LIST_INIT'
    EXPORTING
      i_callback_program       = sy-cprog
      i_callback_pf_status_set = 'SET-PF-STATUS'
      i_callback_user_command  = 'USER-COMMAND'.

  REFRESH it_event.
  wa_event-name = 'TOP_OF_LIST'.
  wa_event-form = 'FIRST'.
  APPEND wa_event TO it_event.
  CLEAR wa_event.

  DATA:lv_lines1 TYPE i,
        v1 VALUE 1.
  CLEAR lv_matnr.

  IF  it_final4[] IS NOT INITIAL.

*    DESCRIBE TABLE it_final4 KIND v1 LINES lv_lines1.
    LOOP AT it_final4 INTO wa_final4.
      IF lv_matnr IS INITIAL.
        v1 = 1.
      ELSE.
        IF lv_matnr NE wa_final4-matnr.

          v1 = v1 + 1.
         IF v1 > 7.
          v1 = 0.
         ENDIF.
*    wa_final4-rowcolor = 'C501'.
        ENDIF.

*    MODIFY it_final4 from wa_final4   TRANSPORTING rowcolor.
      ENDIF.
      CONCATENATE 'C' v1 '10' INTO wa_final4-rowcolor.
      MODIFY it_final4 FROM wa_final4   TRANSPORTING rowcolor.
      lv_matnr = wa_final4-matnr.


    ENDLOOP.
  ENDIF.
  it_layout-info_fieldname = 'ROWCOLOR'.


  CALL FUNCTION 'REUSE_ALV_BLOCK_LIST_APPEND'
    EXPORTING
      is_layout   = it_layout
      it_fieldcat = it_fcat
      i_tabname   = 'IT_FINAL'
      it_events   = it_event
*     IT_SORT     =
*     I_TEXT      = ' '
    TABLES
      t_outtab    = it_final4.

  REFRESH it_event.
  wa_event-name = 'TOP_OF_LIST'.
  wa_event-form = 'SECOND'.
  APPEND wa_event TO it_event.
  CLEAR wa_event.

  DATA:lv_lines TYPE i,
        v .

  IF  it_report1 IS NOT INITIAL.

    DESCRIBE TABLE it_report1 KIND v LINES lv_lines.

    READ TABLE it_report1 INTO wa_report1 INDEX lv_lines.
    wa_report1-rowcolor = 'C501'.
    MODIFY it_report1 INDEX lv_lines FROM wa_report1 TRANSPORTING rowcolor.
  ENDIF.
  it_layout1-info_fieldname = 'ROWCOLOR'.
  LOOP AT it_report1 INTO wa_report1 WHERE matnr1 IS INITIAL.
    DELETE it_report1.
  ENDLOOP.
it_layout1-colwidth_optimize = 'X'.

  CALL FUNCTION 'REUSE_ALV_BLOCK_LIST_APPEND'
    EXPORTING
      is_layout   = it_layout1
      it_fieldcat = it_fcat1
      i_tabname   = 'IT_REPORT1'
      it_events   = it_event
*     IT_SORT     =
*     I_TEXT      = ' '
    TABLES
      t_outtab    = it_report1.

  REFRESH it_event.
  wa_event-name = 'TOP_OF_LIST'.
  wa_event-form = 'THIRD'.
  APPEND wa_event TO it_event.
  CLEAR wa_event.

  CALL FUNCTION 'REUSE_ALV_BLOCK_LIST_APPEND'
    EXPORTING
      is_layout   = it_layout2
      it_fieldcat = it_fcat2
      i_tabname   = 'IT_REPORT2'
      it_events   = it_event
*     IT_SORT     =
*     I_TEXT      = ' '
    TABLES
      t_outtab    = it_report2.


  CALL FUNCTION 'REUSE_ALV_BLOCK_LIST_DISPLAY'.
ENDFORM.                    " DISPLAY_DATA
*&---------------------------------------------------------------------*
*&      Form  first
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM first.
  WRITE:/ '1.Production Details'.
ENDFORM.                    "first

*&---------------------------------------------------------------------*
*&      Form  second
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM second.
  WRITE:/ '2.Consumption Details'.
ENDFORM.                    "second

*&---------------------------------------------------------------------*
*&      Form  third
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM third.
  WRITE:/ '3.Activities'.
ENDFORM.                    "third

*&---------------------------------------------------------------------*
*&      Form  SET-PF-STATUS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM set-pf-status USING rt_extab TYPE slis_t_extab..
  SET PF-STATUS 'STANDARD1' EXCLUDING rt_extab..



ENDFORM.                    "SET-PF-STATUS

*&---------------------------------------------------------------------*
*&      Form  USER-COMMAND
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->R_UCOMM      text
*      -->RS_SELFIELD  text
*----------------------------------------------------------------------*
FORM user-command USING r_ucomm TYPE sy-ucomm

                         rs_selfield TYPE slis_selfield.

  CASE r_ucomm.
    WHEN 'EXIT' OR 'CANCEL'.
*    call SELECTION-SCREEN '1000'.
      LEAVE PROGRAM.
  ENDCASE.
ENDFORM.                    "USER-COMMAND
