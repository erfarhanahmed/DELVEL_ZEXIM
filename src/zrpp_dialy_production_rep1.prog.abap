*&---------------------------------------------------------------------*
*& Report  ZRPP_DIALY_PRODUCTION_REP1
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*

REPORT zrpp_dialy_production_rep1.

*&---------------------------------------------------------------------*
*& Types Declaration
*&---------------------------------------------------------------------*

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

TYPES : BEGIN OF ty_caufv_aufm1  ,

        aufnr  TYPE aufnr   ,
        bwart TYPE bwart ,
        matnr TYPE matnr ,
        menge TYPE menge_d ,
        matnr1 TYPE matnr ,
*        gstrp  TYPE datum   ,
*        werks  TYPE werks_d ,
*        objnr  TYPE jsto-objnr   ,
*        stlbez TYPE matnr   ,
*        fevor  TYPE fevor   ,
*
*        mblnr TYPE mblnr ,
*        mjahr TYPE mjahr ,
*        zeile TYPE mblpo ,
*        bldat TYPE bldat ,
*
*
**        werks TYPE werks_d ,
*        charg TYPE charg_d ,
*
*
**        aufnr TYPE aufnr ,
*        mtart TYPE mtart ,

        END OF  ty_caufv_aufm1 .

TYPES:BEGIN OF ty_final1,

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
      matnr51 TYPE matnr, "As per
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
* End of change as per issue no 2015002312
      rowcolor TYPE char4,
     END OF ty_final1.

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

TYPES : BEGIN OF ty_marc ,
        matnr TYPE  matnr ,
        dispo TYPE  dispo   ,
        werks  TYPE  werks_d ,
        dsnam TYPE  dsnam ,
        END OF ty_marc .

TYPES : BEGIN OF ty_final  ,
        bldat TYPE bldat   ,
        matnr TYPE matnr   , "" 1. mat no
        maktx TYPE maktx   , "" 2. mat desc
        dsnam	TYPE dsnam   , "" 3. Man cont

**        bwart TYPE bwart   ,
**        mblnr TYPE mblnr   ,
        charg TYPE charg_d ,
**        aufnr TYPE aufnr   ,
        tot_menge TYPE menge_d , "" 4. Total prod qty
        batch_menge TYPE menge_d , "" 5. batch Avg prod qty
        cumu_menge TYPE menge_d ,
*        mv_menge TYPE menge_d , "" 6. Move Type diff 101,102
        labst TYPE labst   , "" 8.Stock balan
        END OF   ty_final  .
*&---------------------------------------------------------------------*
*& Internal Table Declaration
*&---------------------------------------------------------------------*
DATA : it_caufv_aufm TYPE TABLE OF ty_caufv_aufm,
       it_caufv_aufm1 TYPE TABLE OF ty_caufv_aufm1,
       it_caufv_aufm2 TYPE TABLE OF ty_caufv_aufm1,
       it_caufv_aufm3 TYPE TABLE OF ty_caufv_aufm1,
       it_caufv_aufm4 TYPE TABLE OF ty_caufv_aufm1,
       it_caufv_aufm5 TYPE TABLE OF ty_caufv_aufm1,
       it_caufv_aufm6 TYPE TABLE OF ty_caufv_aufm1,
       it_caufv_aufm7 TYPE TABLE OF ty_caufv_aufm1,
*       it_aufm  TYPE TABLE OF ty_aufm ,
       it_jest  TYPE TABLE OF jstat,
       it_makt  TYPE TABLE OF ty_makt ,
       it_mard  TYPE TABLE OF ty_mard ,
       it_mard1  TYPE TABLE OF ty_mard ,
       it_marc TYPE TABLE OF ty_marc ,
       it_final TYPE TABLE OF ty_final ,
       it_final1 TYPE TABLE OF ty_final ,
       it_final2 TYPE TABLE OF ty_final1,
       it_final3 TYPE TABLE OF ty_final1,
       it_tj02t TYPE TABLE OF tj02t.""OCCURS 0 WITH HEADER LINE.

*&---------------------------------------------------------------------*
*& Work Area Declaration
*&---------------------------------------------------------------------*
DATA : wa_caufv_aufm TYPE ty_caufv_aufm,
       wa_caufv_aufm1 TYPE ty_caufv_aufm1,
       wa_caufv_aufm2 TYPE ty_caufv_aufm1,
       wa_caufv_aufm3 TYPE ty_caufv_aufm1,
       wa_caufv_aufm4 TYPE ty_caufv_aufm1,
       wa_caufv_aufm5 TYPE ty_caufv_aufm1,
       wa_caufv_aufm6 TYPE ty_caufv_aufm1,
       wa_caufv_aufm7 TYPE ty_caufv_aufm1,
*       wa_aufm  TYPE ty_aufm ,
       wa_makt  TYPE ty_makt ,
       wa_final TYPE ty_final ,
       wa_final1 TYPE ty_final ,
       wa_final2 TYPE ty_final1 ,
       wa_final3 TYPE ty_final1 ,
       wa_tj02t TYPE  tj02t ,
       wa_mard  TYPE ty_mard .

DATA:it_fcat TYPE TABLE OF slis_fieldcat_alv,
     wa_fcat TYPE slis_fieldcat_alv.


DATA  :wa_fldcat TYPE lvc_s_fcat,
       it_fldcat TYPE TABLE OF lvc_s_fcat.
*&---------------------------------------------------------------------*
*& Local Variables Declaration
*&---------------------------------------------------------------------*
DATA : lv_werks   TYPE aufk-werks  ,
       lv_bldat   TYPE aufm-bldat  ,
       lv_prd_eng TYPE caufv-fevor ,
       lv_aufnr   TYPE aufnr ,
       lv_matnr   TYPE matnr .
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

*&---------------------------------------------------------------------*
*& SELECT-OPTIONS Declaration
*&---------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-001.
SELECT-OPTIONS : so_plant FOR lv_werks   ,
                 so_budat FOR lv_bldat   ,
                 so_fevor FOR lv_prd_eng ,
                 so_matnr FOR lv_matnr .
SELECTION-SCREEN END OF BLOCK b1.
*&---------------------------------------------------------------------*
*& Start of selection
*&---------------------------------------------------------------------*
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
  IMPORT so_budat TO so_budat FROM MEMORY ID 'ZSELECT'.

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
              AND b~budat IN so_budat
              AND b~matnr IN so_matnr
              AND a~fevor IN so_fevor
              AND b~bwart  IN ('101','102','261','262')
              AND c~mtart  IN ('ZSFG','ZFIN').

  PERFORM check_order_status.


  LOOP AT it_caufv_aufm INTO wa_caufv_aufm.
    MOVE-CORRESPONDING wa_caufv_aufm TO wa_caufv_aufm1.
    APPEND wa_caufv_aufm1 TO  it_caufv_aufm1.
  ENDLOOP.

*  SORT  it_caufv_aufm1 BY aufnr bwart matnr.
  LOOP AT  it_caufv_aufm1 INTO wa_caufv_aufm1.
    COLLECT wa_caufv_aufm1 INTO it_caufv_aufm2.
  ENDLOOP.

  REFRESH it_caufv_aufm1.
  it_caufv_aufm1[] = it_caufv_aufm2[].
  it_caufv_aufm3[] = it_caufv_aufm2[].
  SORT it_caufv_aufm2 BY aufnr.


  DELETE ADJACENT DUPLICATES FROM it_caufv_aufm2 COMPARING aufnr.

  LOOP AT it_caufv_aufm2 INTO wa_caufv_aufm2.
    READ TABLE it_caufv_aufm1 INTO wa_caufv_aufm1 WITH KEY aufnr = wa_caufv_aufm2-aufnr
                                                           bwart = '261'.
    IF sy-subrc NE 0.
      DELETE it_caufv_aufm1 WHERE aufnr = wa_caufv_aufm2-aufnr.
    ENDIF.

    READ TABLE it_caufv_aufm1 INTO wa_caufv_aufm1 WITH KEY aufnr = wa_caufv_aufm2-aufnr
                                                           bwart = '101'.
    IF sy-subrc NE 0.
      DELETE  it_caufv_aufm1 WHERE aufnr = wa_caufv_aufm2-aufnr.
    ENDIF.

  ENDLOOP.
  DATA:lv_lines TYPE i.
  DATA:lv_lines1 TYPE i.
  DATA:lv_lines2 TYPE i.

  it_caufv_aufm4[] = it_caufv_aufm1[].
  it_caufv_aufm5[] = it_caufv_aufm1[].
  DELETE it_caufv_aufm1 WHERE bwart = '261'.
  it_caufv_aufm6[] = it_caufv_aufm1[].

  DELETE it_caufv_aufm4 WHERE bwart = '101'.
  it_caufv_aufm7[] = it_caufv_aufm4[].

*  DATA:index1 TYPE num2.
  DATA:index1 TYPE i.
  LOOP AT it_caufv_aufm7 INTO wa_caufv_aufm7.
    index1 = sy-tabix.

*    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
*      EXPORTING
*        input  = index1
*      IMPORTING
*        output = index1.
    READ TABLE it_caufv_aufm6 INTO wa_caufv_aufm6 WITH KEY aufnr = wa_caufv_aufm7-aufnr.
    IF sy-subrc EQ 0.
      MOVE wa_caufv_aufm6-matnr TO wa_caufv_aufm7-matnr1.
      MODIFY it_caufv_aufm7 INDEX index1 FROM wa_caufv_aufm7 TRANSPORTING matnr1 .
    ENDIF.

  ENDLOOP.

  DATA:lv_char TYPE string.
  DATA:lv_char1 TYPE string.
  DATA:lv_char2 TYPE string.
  DATA:lv_char3 TYPE string.
  DATA:lv_char4 TYPE string.
  DATA:lv_char6 TYPE string.
  DATA:lv_char7 TYPE string.

  SORT it_caufv_aufm1 BY matnr.
  FIELD-SYMBOLS:
   <field1> TYPE any,

     <field2> TYPE any,

     <field3> TYPE any,
     <field4> TYPE any,
     <field5> TYPE any,

     <line>  TYPE any.

  DATA:v_index(2) TYPE n.
  DATA:v_index4(2) TYPE n.
  DELETE ADJACENT DUPLICATES FROM it_caufv_aufm1 COMPARING matnr.

  DESCRIBE TABLE it_caufv_aufm1 LINES lv_lines .
  DATA:lv_date TYPE sydatum.
  DATA:lv_date1 TYPE sydatum.
  LOOP AT so_budat.
    lv_date = so_budat-low.
    lv_date1 = so_budat-high.


  ENDLOOP.

*BREAK-POINT.
  CLEAR wa_caufv_aufm1.

  APPEND wa_caufv_aufm1 TO it_caufv_aufm1.
  CLEAR wa_caufv_aufm1.
  APPEND wa_caufv_aufm1 TO it_caufv_aufm1.
  CLEAR wa_caufv_aufm1.
  SORT it_caufv_aufm1 BY matnr."aufnr.
*  BREAK pmg-sd02.

  LOOP AT it_caufv_aufm1 INTO wa_caufv_aufm1.
    IF sy-tabix EQ 1 OR sy-tabix EQ 2 .
      v_index4 = sy-tabix.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          input  = v_index4
        IMPORTING
          output = v_index4.
      CONCATENATE 'wa_final2-matnr' v_index4 INTO  lv_char3.
      ASSIGN (lv_char3) TO <field3>.

      IF sy-tabix EQ 1.
        CONCATENATE lv_date+6(2) '.' lv_date+4(2) '.' lv_date+0(4) INTO <field3>.

      ELSE.
        CONCATENATE lv_date1+6(2) '.' lv_date1+4(2) '.' lv_date1+0(4) INTO <field3>.
      ENDIF.

    ELSE.
      v_index = sy-tabix.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          input  = v_index
        IMPORTING
          output = v_index.

      ASSIGN COMPONENT 3 OF STRUCTURE wa_caufv_aufm1 TO <field1>.
      CONCATENATE 'wa_final2-matnr' v_index INTO  lv_char.
      CONCATENATE 'MATNR' v_index INTO  lv_char7.
      ASSIGN (lv_char) TO <field2>.
      <field2> = <field1>.
      IF sy-tabix GT 2.
        ASSIGN (lv_char6) TO <field5>.
        SELECT SINGLE maktx FROM makt INTO lv_char6 WHERE matnr  = wa_caufv_aufm1-matnr.
        wa_fcat-col_pos   = v_index.
        wa_fcat-fieldname = lv_char7.
        wa_fcat-do_sum = 'X'.
        wa_fcat-outputlen = 40.
        wa_fcat-seltext_l = lv_char6.
        APPEND wa_fcat TO it_fcat.
        CLEAR wa_fcat.
      ENDIF.

    ENDIF.

  ENDLOOP.
  DELETE it_caufv_aufm1 WHERE aufnr IS INITIAL.
  APPEND wa_final2 TO it_final2.
  CLEAR wa_final2.

  wa_fcat-col_pos   = 1.
  wa_fcat-fieldname = 'MATNR1'.
  wa_fcat-outputlen = 10.
  wa_fcat-seltext_m = 'FROM' .
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat.

  wa_fcat-col_pos   = 2.
  wa_fcat-fieldname = 'MATNR2'.
  wa_fcat-outputlen = 40.
  wa_fcat-seltext_l = 'TO' .
  APPEND wa_fcat TO it_fcat.
  CLEAR wa_fcat.

*  LOOP AT it_caufv_aufm1 INTO wa_caufv_aufm1..
*    v_index = sy-tabix + 2.
*    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
*      EXPORTING
*        input  = v_index
*      IMPORTING
*        output = v_index.
*    ASSIGN lv_char1 TO <field1>.
*    CONCATENATE 'MATNR' v_index INTO lv_char2.
*    SELECT SINGLE maktx FROM makt INTO <field1> WHERE matnr  = wa_caufv_aufm1-matnr.
*    wa_fcat-col_pos   = v_index.
*    wa_fcat-fieldname = lv_char2.
*    wa_fcat-do_sum = 'X'.
*    wa_fcat-outputlen = 40.
*    wa_fcat-seltext_l = <field1>.
*    APPEND wa_fcat TO it_fcat.
*    CLEAR wa_fcat.
*
*    CONCATENATE 'wa_final2-matnr' v_index INTO  lv_char.
*    ASSIGN (lv_char) TO <field2>.
*    <field2> = <field1>.
*  ENDLOOP.
*  APPEND wa_final2 TO it_final2.
*  CLEAR wa_final2.


  lv_lines2 = lv_lines + 2.
  lv_lines1 = 51 - lv_lines2.
  CLEAR lv_char2.

  DATA:v_index2 TYPE num2.
  DO lv_lines1 TIMES.
    lv_lines2 = lv_lines2 + 1.
    v_index2 = lv_lines2.

    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
      EXPORTING
        input  = v_index2
      IMPORTING
        output = v_index2.
    IF lv_lines1 NE sy-index.
      CONCATENATE 'MATNR' v_index2 INTO lv_char2.
      wa_fcat-col_pos   = lv_lines2.
      wa_fcat-fieldname = lv_char2.
      wa_fcat-outputlen = 40.
      wa_fcat-no_out = 'X'.
      wa_fcat-seltext_m = lv_char2.
      APPEND wa_fcat TO it_fcat.
      CLEAR wa_fcat.
    ELSE.
*      BREAK-POINT.
      lv_char2 =  'ROWCOLOR'  .
      wa_fcat-col_pos   = lv_lines2.
      wa_fcat-fieldname = lv_char2.
      wa_fcat-outputlen = 18.
      wa_fcat-no_out = 'X'.
      wa_fcat-seltext_m = lv_char2.
      APPEND wa_fcat TO it_fcat.
      CLEAR wa_fcat.


    ENDIF.
  ENDDO.

*  APPEND wa_final2 TO it_final2.
*  CLEAR wa_final2.
*
*  APPEND wa_final2 TO it_final2.
*  CLEAR wa_final2.
*
*
*  APPEND wa_final2 TO it_final2.
*  CLEAR wa_final2.


  SORT it_caufv_aufm4 BY matnr.
  DELETE ADJACENT DUPLICATES FROM it_caufv_aufm4 COMPARING matnr.

  import so_matnr to so_matnr from MEMORY id 'ZSELECTM'.
  delete it_caufv_aufm4 WHERE matnr not in so_matnr.
  DElete it_caufv_aufm7 WHERE matnr not in so_matnr.
  DElete it_caufv_aufm7 WHERE bwart ne '261' AND bwart ne '262'.

  LOOP AT it_caufv_aufm4 INTO wa_caufv_aufm4.
     wa_final2-matnr1 = wa_caufv_aufm4-matnr.
    SELECT SINGLE maktx
      FROM makt
      INTO wa_final2-matnr2
     WHERE matnr  = wa_caufv_aufm4-matnr.
    APPEND wa_final2 TO it_final2.
    CLEAR wa_final2.

  ENDLOOP.
  DATA:lv_index(2) TYPE n.
  DATA:lv_index1(2) TYPE n.
  it_final3[] = it_final2[].



  CLEAR v_index.
  DO lv_lines TIMES.

    v_index = sy-index + 2.
    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
      EXPORTING
        input  = v_index
      IMPORTING
        output = v_index.
    READ TABLE it_final2 INTO wa_final2 INDEX 1.
    ASSIGN COMPONENT v_index OF STRUCTURE wa_final2 TO <field1>.
    CONCATENATE 'wa_final3-matnr' v_index INTO  lv_char.


    LOOP AT it_caufv_aufm7 INTO wa_caufv_aufm7 WHERE matnr1 = <field1>.
      LOOP AT it_final3 INTO wa_final3 WHERE matnr1 = wa_caufv_aufm7-matnr.
        IF sy-subrc EQ 0.
*      lv_index = sy-tabix + 4.
          CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
            EXPORTING
              input  = lv_index
            IMPORTING
              output = lv_index.
          ASSIGN (lv_char) TO <field2>.
          <field2> = wa_caufv_aufm7-menge + <field2>.
          MODIFY it_final3 INDEX sy-tabix FROM wa_final3.
          CLEAR: <field2>.
        ENDIF.
      ENDLOOP.
    ENDLOOP.
  ENDDO.

  REFRESH it_final2.
  it_final2[] = it_final3[].

  DATA:lv_num TYPE num2.
  DATA:lv_num1 TYPE num2.
  DATA:lv_menge TYPE menge_d.
  DATA:lv_char5 TYPE string.

*  DO lv_lines TIMES.
*    lv_num = sy-index + 2.
*    DO.
*
*      lv_num1 = sy-index + 4.
*      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
*        EXPORTING
*          input  = lv_num
*        IMPORTING
*          output = lv_num.
*      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
*        EXPORTING
*          input  = lv_num1
*        IMPORTING
*          output = lv_num1.
*      READ TABLE it_final3 INTO wa_final3 INDEX lv_num1.
*      IF sy-subrc EQ 0.
*        ASSIGN COMPONENT lv_num OF STRUCTURE wa_final3 TO <field1>.
*        CONCATENATE 'wa_final2-matnr' lv_num INTO lv_char5.
*
*
*        lv_menge = lv_menge + <field1>.
*      ELSE.
*        EXIT.
*
*      ENDIF.
*
*    ENDDO.
*    if lv_menge is not INITIAL.
*    ASSIGN (lv_char5) TO <field4>.
*    <field4> = lv_menge.
*    CLEAR lv_menge.
*    endif.
*  ENDDO.

  CLEAR:wa_final2.
  LOOP at it_final3 INTO wa_final3 FROM 2.
  wa_final2-matnr3 = wa_final2-matnr3 + wa_final3-matnr3.
  wa_final2-matnr4 = wa_final2-matnr4 + wa_final3-matnr4.
  wa_final2-matnr5 = wa_final2-matnr5 + wa_final3-matnr5.
  wa_final2-matnr6 = wa_final2-matnr6 + wa_final3-matnr6.
  wa_final2-matnr7 = wa_final2-matnr7 + wa_final3-matnr7.
  wa_final2-matnr8 = wa_final2-matnr8 + wa_final3-matnr8.
  wa_final2-matnr9 = wa_final2-matnr9 + wa_final3-matnr9.
  wa_final2-matnr10 = wa_final2-matnr10 + wa_final3-matnr10.
  wa_final2-matnr11 = wa_final2-matnr11 + wa_final3-matnr11.
  wa_final2-matnr12 = wa_final2-matnr12 + wa_final3-matnr12.
  wa_final2-matnr13 = wa_final2-matnr13 + wa_final3-matnr13.
  wa_final2-matnr14 = wa_final2-matnr14 + wa_final3-matnr14.
  wa_final2-matnr15 = wa_final2-matnr15 + wa_final3-matnr15.
  wa_final2-matnr16 = wa_final2-matnr16 + wa_final3-matnr16.
  wa_final2-matnr17 = wa_final2-matnr17 + wa_final3-matnr17.
  wa_final2-matnr18 = wa_final2-matnr18 + wa_final3-matnr18.
  wa_final2-matnr19 = wa_final2-matnr19 + wa_final3-matnr19.
  wa_final2-matnr20 = wa_final2-matnr20 + wa_final3-matnr20.
  wa_final2-matnr21 = wa_final2-matnr21 + wa_final3-matnr21.
  wa_final2-matnr22 = wa_final2-matnr22 + wa_final3-matnr22.
  wa_final2-matnr23 = wa_final2-matnr23 + wa_final3-matnr23.
  wa_final2-matnr24 = wa_final2-matnr24 + wa_final3-matnr24.
  wa_final2-matnr25 = wa_final2-matnr25 + wa_final3-matnr25.
  wa_final2-matnr26 = wa_final2-matnr26 + wa_final3-matnr26.
  wa_final2-matnr27 = wa_final2-matnr27 + wa_final3-matnr27.
  wa_final2-matnr28 = wa_final2-matnr28 + wa_final3-matnr28.
  wa_final2-matnr29 = wa_final2-matnr29 + wa_final3-matnr29.
  wa_final2-matnr30 = wa_final2-matnr30 + wa_final3-matnr30.
  ENDLOOP.

  wa_final2-matnr1 = 'Total'.
  CLEAR:wa_final2-matnr2.

  APPEND wa_final2 TO it_final2.
  CLEAR wa_final2.
  REFRESH it_final3.
  it_final3[] = it_final2[].

  EXPORT it_report1 FROM it_final3 TO MEMORY ID 'ZREPORT11'.
  EXPORT it_fcat1 FROM it_fcat TO MEMORY ID 'ZREPORT12'.

*
*  DO lv_lines TIMES.
*    lv_num = sy-index + 2.
*
*    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
*      EXPORTING
*        input  = lv_num
*      IMPORTING
*        output = lv_num.
*    ASSIGN COMPONENT lv_num OF STRUCTURE wa_final3 TO <field1>.
*    CONCATENATE 'wa_final2-matnr' lv_num INTO lv_char5.
*    SHIFT <field1> LEFT DELETING LEADING '0'.
*  ENDDO.


*  BREAK-POINT.
**  DATA:index TYPE c.
**  DO lv_lines TIMES.
**    index = sy-index.
**    CLEAR wa_fldcat.
**    CONCATENATE 'field' index INTO wa_fldcat-fieldname .
**    CONDENSE wa_fldcat-fieldname NO-GAPS.
**    wa_fldcat-inttype = 'CHAR'.
**    wa_fldcat-intlen = 40 .
**    APPEND wa_fldcat TO it_fldcat.
**  ENDDO.


  IF it_caufv_aufm IS NOT INITIAL.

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

  ASSIGN : wa_final TO <fs_final>.

  LOOP AT it_caufv_aufm ASSIGNING <fs_caufv_aufm>.

    MOVE : <fs_caufv_aufm>-matnr TO <fs_final>-matnr,
*           <fs_caufv_aufm>-bwart TO <fs_final>-bwart,
*           <fs_caufv_aufm>-aufnr TO <fs_final>-aufnr,
           <fs_caufv_aufm>-charg TO <fs_final>-charg,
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

    APPEND <fs_final>  TO it_final.

  ENDLOOP.

*  SORT it_final BY matnr.
  SORT it_final BY bldat.

  DATA : flag TYPE c,
         flag1 TYPE c,
        lv_menge TYPE menge_d,
        lv_menge1 TYPE menge_d,
         count TYPE i,
         count1 TYPE i.
*  break pmg-bp.
  LOOP AT it_final ASSIGNING <fs_final>.

    lv_menge1 = lv_menge1 + <fs_final>-tot_menge.
*   <fs_final>-cumu_menge =
*   <fs_final>-cumu_menge + <fs_final>-tot_menge.

    count = count + 1.
    lv_menge =  <fs_final>-tot_menge + lv_menge.

    AT END OF bldat.
      flag = 'X'.
    ENDAT.

    IF flag = 'X'.

      lv_menge = lv_menge / count.
      CLEAR <fs_final>-batch_menge.
      <fs_final>-batch_menge = lv_menge.
      APPEND <fs_final> TO it_final1.

      CLEAR: count,
             lv_menge ,flag.

    ENDIF.
  ENDLOOP.
*  break pmg-bp.

  LOOP AT it_final ASSIGNING <fs_final>.
    MOVE  lv_menge1 TO <fs_final>-cumu_menge.
    READ TABLE it_final1 ASSIGNING <fs_final1>
                         WITH KEY bldat = <fs_final>-bldat.

    IF sy-subrc IS INITIAL.
      MOVE <fs_final1>-batch_menge TO <fs_final>-batch_menge.
    ENDIF.

  ENDLOOP.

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

*  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
*   EXPORTING
**     I_INTERFACE_CHECK                 = ' '
**     I_BYPASSING_BUFFER                = ' '
**     I_BUFFER_ACTIVE                   = ' '
*     i_callback_program                = sy-cprog
*     i_callback_pf_status_set          = 'SET-PF-STATUS'
*     i_callback_user_command           = 'USER-COMMAND'
**     I_CALLBACK_TOP_OF_PAGE            = ' '
**     I_CALLBACK_HTML_TOP_OF_PAGE       = ' '
**     I_CALLBACK_HTML_END_OF_LIST       = ' '
**     I_STRUCTURE_NAME                  =
**     I_BACKGROUND_ID                   = ' '
**     I_GRID_TITLE                      =
**     I_GRID_SETTINGS                   =
**     IS_LAYOUT                         =
*     it_fieldcat                       = it_fcat
**     IT_EXCLUDING                      =
**     IT_SPECIAL_GROUPS                 =
**     IT_SORT                           =
**     IT_FILTER                         =
**     IS_SEL_HIDE                       =
**     I_DEFAULT                         = 'X'
**     I_SAVE                            = ' '
**     IS_VARIANT                        =
**     IT_EVENTS                         =
**     IT_EVENT_EXIT                     =
**     IS_PRINT                          =
**     IS_REPREP_ID                      =
**     I_SCREEN_START_COLUMN             = 0
**     I_SCREEN_START_LINE               = 0
**     I_SCREEN_END_COLUMN               = 0
**     I_SCREEN_END_LINE                 = 0
**     I_HTML_HEIGHT_TOP                 = 0
**     I_HTML_HEIGHT_END                 = 0
**     IT_ALV_GRAPHICS                   =
**     IT_HYPERLINK                      =
**     IT_ADD_FIELDCAT                   =
**     IT_EXCEPT_QINFO                   =
**     IR_SALV_FULLSCREEN_ADAPTER        =
**   IMPORTING
**     E_EXIT_CAUSED_BY_CALLER           =
**     ES_EXIT_CAUSED_BY_USER            =
*    TABLES
*      t_outtab                          = it_final3
**   EXCEPTIONS
**     PROGRAM_ERROR                     = 1
**     OTHERS                            = 2
*            .
*  IF sy-subrc <> 0.
** Implement suitable error handling here
*  ENDIF.


*
*  DATA: gr_table TYPE REF TO cl_salv_table.
*  DATA: lx_msg TYPE REF TO cx_salv_msg.
*  DATA: gr_functions TYPE REF TO cl_salv_functions.
*  DATA: gr_display TYPE REF TO cl_salv_display_settings.
*  DATA: gr_columns TYPE REF TO cl_salv_columns_table.
*  DATA: gr_column TYPE REF TO cl_salv_column_table.
*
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

ENDFORM.                    " DISPLAY_DATA

*&---------------------------------------------------------------------*
*&      Form  set-pf-status
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->RT_EXTAB   text
*----------------------------------------------------------------------*
FORM set-pf-status USING rt_extab TYPE slis_t_extab..
  SET PF-STATUS 'STANDARD1' EXCLUDING rt_extab.
ENDFORM.                    "set-pf-status

*&---------------------------------------------------------------------*
*&      Form  user-command
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_UCOMM    text
*      -->P_SELFLD   text
*----------------------------------------------------------------------*
FORM user-command USING p_ucomm TYPE sy-ucomm
                        p_selfld TYPE slis_selfield.

  CASE p_ucomm.
    WHEN 'BACK'.
      LEAVE TO SCREEN 0.
  ENDCASE.

ENDFORM.                    "USER-COMMAND
