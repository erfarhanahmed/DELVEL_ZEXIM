*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_3003_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0110_3003  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0110_3003 OUTPUT.
*  SET PF-STATUS 'xxxxxxxx'.
*  SET TITLEBAR 'xxx'.

*BREAK-POINT.


*SOC BY SS ON DATED 26-03-21
  TYPES:BEGIN OF ts_belnr_dbkr,
          belnr TYPE bseg-belnr,
        END OF ts_belnr_dbkr,

        BEGIN OF ts_bschl_dbkr,
          bschl TYPE bseg-bschl,
        END OF ts_bschl_dbkr.

  DATA :it_belnr_dbkr TYPE STANDARD TABLE OF ts_belnr_dbkr,
        it_bschl_dbkr TYPE STANDARD TABLE OF ts_bschl_dbkr,
        v_vbeln_dbkr  TYPE vbrk-vbeln.

  REFRESH: it_belnr_dbkr,it_bschl_dbkr.
  CLEAR:v_vbeln_dbkr.

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = zadvmuth-vbeln
    IMPORTING
      output = v_vbeln_dbkr.

  IF v_vbeln_dbkr IS NOT INITIAL.
    SELECT belnr
      FROM bkpf
      INTO TABLE it_belnr_dbkr
      WHERE xblnr = v_vbeln_dbkr.
    IF sy-subrc = 0.
      SELECT bschl
             FROM bseg
             INTO TABLE it_bschl_dbkr
             FOR ALL ENTRIES IN it_belnr_dbkr
             WHERE belnr = it_belnr_dbkr-belnr
             AND   bschl = '50'
             AND ( hkont = '0024540100' OR
                   hkont = '0024540110' OR
                   hkont = '0024540111' OR
                   hkont = '0024540112' OR
                   hkont = '0024540113'). "Added by Chakradhar 19-04-2022
      IF sy-subrc NE 0.
        REFRESH:it_bschl_dbkr.
      ENDIF.
    ENDIF.
  ENDIF.
*EOC BY SS ON DATED 26-03-21


  "+ BOC added by rajesh_rathod on 04.01.2024

*READ TABLE it_shiptyp INTO wa_shiptyp WITH KEY vsart = zadvmuth-zshtyp.
*
* zadvmuth1-modeoftr =  wa_shiptyp-bezei.

  DATA : temp_No TYPE t173t-bezei.

  SELECT SINGLE modeoftr FROM zadvmuth1 INTO (@zadvmuth1-modeoftr) WHERE  vbeln EQ @zadvmuth-vbeln
                                                                 AND zlity  = 'DBK'.

  temp_No = zadvmuth1-modeoftr.
  IF temp_no CA '1234567890'.
    SELECT SINGLE bezei
      FROM t173t
      INTO @data(wa-bezei) WHERE vsart = @temp_No and spras = 'E'.

    zadvmuth1-modeoftr =  wa-bezei.
*      zadvmuth1-vatno = zadvmuth1-vatno.
  ENDIF.

  "+ EOC added by rajesh_rathod on 04.01.2024

  LOOP AT SCREEN.

*SOC BY SS ON DATED 26-03-21
    IF screen-name = 'DBK_RECEIVED' AND it_bschl_dbkr IS NOT INITIAL.
      screen-input = 0.
      MODIFY SCREEN.
    ENDIF.
    IF  screen-name = 'ZADVMUTH1-ZAIRNO1' and it_bschl_dbkr IS NOT INITIAL..
 screen-input = 0.
      MODIFY SCREEN.
    ENDIF.
*EOC BY SS ON DATED 26-03-21

    IF v_flag EQ c_1.
      IF screen-group1 = 'GP'.
        screen-input = c_one.
        MODIFY SCREEN.
      ENDIF.          "if screen-group1 = 'GP'

*commented by rammahesh
*      IF screen-name = 'ZADVMUTH-LEXPDT'.
*        SCREEN-REQUIRED = C_ONE.
*        MODIFY SCREEN.
*      ENDIF.
*end of comment

      IF screen-name = 'ZADVMUTH-ZSHTYP'.
        screen-required = c_one.
        MODIFY SCREEN.
      ENDIF.
    ENDIF.        "IF V_FLAG EQ C_1
    IF screen-name = 'ZADVMUTH-ZPACKS'.
      screen-input = 0.
      screen-active = 0.
      MODIFY SCREEN.
    ENDIF.



    IF zadvmuth1-modeoftr = 'Mail'.
      IF screen-group2 = 'GP2'.
        IF screen-name = 'ZADVMUTH-CODET' OR screen-name = 'ZADVMUTH-ZVESSEL' OR
           screen-name = 'ZADVMUTH-ZSBNO' OR screen-name = 'ZADVMUTH-ZSBDAT' OR
           screen-name = 'ZADVMUTH-ZGRNO' OR screen-name = 'ZADVMUTH-ZGRDAT'.
          screen-input = 1.
          MODIFY SCREEN.
        ELSE.
          CLEAR : zadvmuth-zblno1, zadvmuth-zbldat1, zadvmuth-zblno2, zadvmuth-zbldat2,
          zadvmuth-zblno3, zadvmuth-zbldat4, zadvmuth-zblno1, zadvmuth-zbldat4,
          zadvmuth-zcontno1, zadvmuth-zcontno2, zadvmuth-zcontno3, zadvmuth-zcontno4,
          zadvmuth-zairno, zadvmuth-zairdat, zadvmuth1-zairno1, zadvmuth1-zairdat1.
*          zadvmuth-lrno, zadvmuth-lrdt.
          screen-input = 0.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.
    ELSEIF zadvmuth1-modeoftr = 'Truck'.
      IF screen-group2 = 'GP2'.
        IF screen-name = 'ZADVMUTH-LRNO' OR screen-name = 'ZADVMUTH-LRDT'
           OR screen-name = 'ZADVMUTH-ZVESSEL' OR screen-name = 'ZADVMUTH-ZSBNO'
           OR screen-name = 'ZADVMUTH-ZSBDAT' OR screen-name = 'ZADVMUTH-ZGRNO'
           OR screen-name = 'ZADVMUTH-ZGRDAT'.
          screen-input = 1.
          MODIFY SCREEN.
        ELSE.
          CLEAR : zadvmuth-zblno1, zadvmuth-zbldat1, zadvmuth-zblno2, zadvmuth-zbldat2,
          zadvmuth-zblno3, zadvmuth-zbldat4, zadvmuth-zblno1, zadvmuth-zbldat4,
          zadvmuth-zcontno1, zadvmuth-zcontno2, zadvmuth-zcontno3, zadvmuth-zcontno4,
          zadvmuth-zairno, zadvmuth-zairdat, zadvmuth1-zairno1, zadvmuth1-zairdat1.

          screen-input = 0.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.
    ELSEIF zadvmuth1-modeoftr = 'Air'.
      IF screen-group2 = 'GP2'.
        IF screen-name = 'ZADVMUTH-ZAIRNO' OR screen-name = 'ZADVMUTH-ZAIRDAT'
        OR screen-name = 'ZADVMUTH1-ZAIRNO1' OR screen-name = 'ZADVMUTH1-ZAIRDAT1'
        OR screen-name = 'ZADVMUTH-ZVESSEL' OR screen-name = 'ZADVMUTH-ZSBNO'
        OR screen-name = 'ZADVMUTH-ZSBDAT' OR screen-name = 'ZADVMUTH-ZGRNO'
        OR screen-name = 'ZADVMUTH-ZGRDAT'.
          screen-input = 1.
          MODIFY SCREEN.
        ELSE.
          CLEAR :
          zadvmuth-zblno1, zadvmuth-zbldat1, zadvmuth-zblno2, zadvmuth-zbldat2,
          zadvmuth-zblno3, zadvmuth-zbldat4, zadvmuth-zblno1, zadvmuth-zbldat4,
          zadvmuth-zcontno1,
          zadvmuth-zcontno3, zadvmuth-zcontno4,
*          zadvmuth-lrno,          "+ Uncomment By Rajesh_rathod on 09.10.23
*          zadvmuth-lrdt.          "+ Uncomment By Rajesh_rathod on 09.10.23
           zadvmuth-zcontno2,

           zadvmuth-codet.
          screen-input = 0.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.

    ELSEIF zadvmuth1-modeoftr = 'Sea'.
      IF screen-group2 = 'GP2'.
        IF screen-name = 'ZADVMUTH-ZAIRNO' OR screen-name = 'ZADVMUTH-ZAIRDAT'
        OR screen-name = 'ZADVMUTH1-ZAIRNO1' OR screen-name = 'ZADVMUTH1-ZAIRDAT1'
        OR screen-name = 'ZADVMUTH-LRNO' OR screen-name = 'ZADVMUTH-LRDT'
        OR screen-name = 'ZADVMUTH-CODET'.
*          CLEAR : zadvmuth-lrno, zadvmuth-lrdt, zadvmuth-codet.
          screen-input = 0.
          MODIFY SCREEN.
        ELSE.
          screen-input = 1.
          MODIFY SCREEN.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDLOOP.


  IF NOT zadvmuth-zcnf IS INITIAL.
    CLEAR v_zcnf.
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

  IF t_editor1 IS INITIAL.
*   create control container
    CREATE OBJECT t_editor_container1
      EXPORTING
        container_name              = 'LONGTEXT1'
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
    CREATE OBJECT t_editor1
      EXPORTING
        parent                     = t_editor_container1
        wordwrap_mode              = cl_gui_textedit=>wordwrap_at_fixed_position
        wordwrap_position          = 10
        wordwrap_to_linebreak_mode = cl_gui_textedit=>true.

  ENDIF.                                       " IF t_editor IS INITIAL.

  IF t_editor2 IS INITIAL.
*   create control container
    CREATE OBJECT t_editor_container2
      EXPORTING
        container_name              = 'LONGTEXT2'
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
    CREATE OBJECT t_editor2
      EXPORTING
        parent                     = t_editor_container2
        wordwrap_mode              = cl_gui_textedit=>wordwrap_at_fixed_position
        wordwrap_position          = 10
        wordwrap_to_linebreak_mode = cl_gui_textedit=>true.

  ENDIF.                                       " IF t_editor IS INITIAL.
*--END :  FOR LONG TEXT
  IF v_flag = 0.
    REFRESH i_mytable1.
    IF t_editor1 IS NOT INITIAL.
      CALL METHOD t_editor1->set_text_as_r3table
        EXPORTING
          table = i_mytable1.
    ENDIF.
    REFRESH i_mytable2.
    IF t_editor2 IS NOT INITIAL.
      CALL METHOD t_editor2->set_text_as_r3table
        EXPORTING
          table = i_mytable2.
    ENDIF.
  ENDIF.

  CLEAR wa_mytable1.
  CLEAR i_lines1.
  REFRESH i_lines1.
  CLEAR wa_lines1.

  CLEAR wa_mytable2.
  CLEAR i_lines2.
  REFRESH i_lines2.
  CLEAR wa_lines2.

  IF v_flag = c_1.
    IF t_editor1 IS NOT INITIAL.
      CALL METHOD t_editor1->set_text_as_r3table
        EXPORTING
          table = i_mytable1.


      CALL METHOD t_editor1->set_readonly_mode
        EXPORTING
          readonly_mode          = 0
        EXCEPTIONS
          error_cntl_call_method = 1
          invalid_parameter      = 2
          OTHERS                 = 3.
    ENDIF.
    IF t_editor2 IS NOT INITIAL.
      CALL METHOD t_editor2->set_text_as_r3table
        EXPORTING
          table = i_mytable2.


      CALL METHOD t_editor2->set_readonly_mode
        EXPORTING
          readonly_mode          = 0
        EXCEPTIONS
          error_cntl_call_method = 1
          invalid_parameter      = 2
          OTHERS                 = 3.
    ENDIF.
  ELSE.
    IF t_editor1 IS NOT INITIAL.
      CALL METHOD t_editor1->set_readonly_mode
        EXPORTING
          readonly_mode          = 1
        EXCEPTIONS
          error_cntl_call_method = 1
          invalid_parameter      = 2
          OTHERS                 = 3.
    ENDIF.
    IF t_editor2 IS NOT INITIAL.
      CALL METHOD t_editor2->set_readonly_mode
        EXPORTING
          readonly_mode          = 1
        EXCEPTIONS
          error_cntl_call_method = 1
          invalid_parameter      = 2
          OTHERS                 = 3.
    ENDIF.
  ENDIF.

  DATA : temp2 TYPE zadvmuth1.   "+ BOC added by Rajesh_Rathod on 16.01.2024
  temp2 = zadvmuth1.


  "+BOC added by Rajesh on 04.12.2023

  IF zadvmuth-zlity = 'RODT'.
*    SELECT SINGLE zairdat1 , zairno1 , modeoftr
    SELECT SINGLE zairdat1 , zairno1
*           INTO ( @zadvmuth1-zairdat1 , @zadvmuth1-zairno1, @zadvmuth1-modeoftr )
           INTO ( @zadvmuth1-zairdat1 , @zadvmuth1-zairno1 )
     FROM zadvmuth1
    WHERE vbeln EQ @zadvmuth-vbeln "
    AND zlity  = 'DBK'.
  ENDIF.

  "+ Boc added by rajesh_rathod on 26.12.2023
  IF zadvmuth-zlity NE 'RODT'.
    IF zadvmuth-zlity NE 'DBK' .
*      SELECT SINGLE zairdat1 , zairno1 , modeoftr

      "+ BOC on 19.02.2024
*      SELECT SINGLE zairdat1 , zairno1
**             INTO ( @zadvmuth1-zairdat1 , @zadvmuth1-zairno1, @zadvmuth1-modeoftr )
*             INTO ( @zadvmuth1-zairdat1 , @zadvmuth1-zairno1 )
*         FROM zadvmuth1
*        WHERE vbeln EQ @zadvmuth-vbeln "
*        AND zlity  = 'DBK'.
"+ EOC  on 19.02.2024

      DATA : temp1 TYPE zadvmuth.
*      DATA : temp2 TYPE zadvmuth1.
      temp1 = zadvmuth.
*      temp2 = zadvmuth1.



      SELECT SINGLE
        zvessel
        zsbno zgrno zsbdat zgrdat
        zblno1 zbldat1
        zblno2 zbldat2
        zblno3 zbldat3
        zblno4 zbldat4
        zcontno1 zcontno3  lexpdt lrno lrdt zcontno2 banka
*              ZLOAD ZRVPLACE ZFDEST ZDEST zairno zairdat
        zcontno4  "zpcar zpdis zcttst
        codet
 FROM zadvmuth INTO CORRESPONDING FIELDS OF zadvmuth WHERE vbeln = zadvmuth-vbeln AND zlity  = 'DBK'.

      "+ on 05.01.2024
      IF zadvmuth1-vatno IS INITIAL.
        IF zadvmuth1-trsp3 IS INITIAL.
*          SELECT SINGLE vatno, trsp3, conl1, conl2, portl1, portl2, vasl1, etal1, edtl1
          SELECT SINGLE vatno, trsp3, vasl1, etal1, edtl1
            INTO  ( @zadvmuth1-vatno,  @zadvmuth1-trsp3 ,
*                    @zadvmuth1-conl1, @zadvmuth1-conl2,
*                    @zadvmuth1-portl1 , @zadvmuth1-portl2,
                    @zadvmuth1-vasl1, @zadvmuth1-etal1, @zadvmuth1-edtl1 )
            FROM zadvmuth1
                   WHERE vbeln EQ @zadvmuth-vbeln
                   AND zlity  = 'DBK'.
        ENDIF.
      ENDIF.

      "+ BOC added on 11.01.2024
      IF zadvmuth1-conl1 IS INITIAL .
        IF zadvmuth1-conl2 IS INITIAL.
          SELECT SINGLE  conl1, conl2, portl1, portl2
            INTO  ( @zadvmuth1-conl1, @zadvmuth1-conl2,
                    @zadvmuth1-portl1 , @zadvmuth1-portl2
                     )
            FROM zadvmuth1
                   WHERE vbeln EQ @zadvmuth-vbeln
                   AND zlity  = 'DBK'.
        ENDIF.
      ENDIF.


      IF zadvmuth1-conl3 IS INITIAL.
        IF zadvmuth1-conl4 IS INITIAL.
          SELECT SINGLE  conl3, conl4, portl3, portl4

            INTO  ( @zadvmuth1-conl3, @zadvmuth1-conl4,
                    @zadvmuth1-portl3 , @zadvmuth1-portl4
                     )
            FROM zadvmuth1
                   WHERE vbeln EQ @zadvmuth-vbeln
                   AND zlity  = 'DBK'.
        ENDIF.
      ENDIF.
      "+ EOC added on 11.01.2024

      "+ BOC added by rajesh_rathod on 04.01.2024

*IF  zadvmuth-zload  is INITIAL and temp1-zload is not INITIAL.
      zadvmuth-zload    = temp1-zload.
*ENDIF.

      zadvmuth-zrvplace = temp1-zrvplace.
      zadvmuth-zfdest   = temp1-zfdest.
      zadvmuth-zpcar    = temp1-zpcar.
      zadvmuth-zpdis    = temp1-zpdis.
      zadvmuth-zcttst   = temp1-zcttst.
      zadvmuth-zsbno    = temp1-zsbno.
      zadvmuth-zgrno    = temp1-zgrno.
      zadvmuth-zsbdat   = temp1-zsbdat.
      zadvmuth-zgrdat   = temp1-zgrdat.
      zadvmuth-zvessel  = temp1-zvessel.
      zadvmuth-trsp1    = temp1-trsp1.
      zadvmuth-trsp2    = temp1-trsp2.
      zadvmuth-lexpdt    = temp1-lexpdt.   "+ on 11.01.2024

*      IF  zadvmuth-lrno is NOT INITIAL.
      zadvmuth-lrno    = temp1-lrno.   "+ on 16.01.2024
      zadvmuth-lrdt    = temp1-lrdt.   "+ on 16.01.2024
*      ENDIF.


"+ BOC added by rajesh_rathod on 19.01.2024

ZADVMUTH-ZBLNO1     = temp1-ZBLNO1  .
ZADVMUTH-ZBLDAT1    = temp1-ZBLDAT1 .
ZADVMUTH-ZBLNO2     = temp1-ZBLNO2  .
ZADVMUTH-ZBLDAT2    = temp1-ZBLDAT2 .
ZADVMUTH-ZBLNO3     = temp1-ZBLNO3  .
ZADVMUTH-ZBLDAT3    = temp1-ZBLDAT3 .
ZADVMUTH-ZBLNO4     = temp1-ZBLNO4  .
ZADVMUTH-ZBLDAT4    = temp1-ZBLDAT4 .
ZADVMUTH-ZCONTNO1   = temp1-ZCONTNO1.
ZADVMUTH-ZCONTNO2   = temp1-ZCONTNO2.
ZADVMUTH-ZCONTNO3   = temp1-ZCONTNO3.
"+ EOC added by rajesh_rathod on 19.01.2024













      IF zadvmuth-zairno IS NOT INITIAL.
        zadvmuth-zairno = temp1-zairno.
      ENDIF.

      IF zadvmuth-zairdat IS NOT INITIAL.
        zadvmuth-zairdat = temp1-zairdat.
      ENDIF.

*      IF zadvmuth1-vatno IS NOT INITIAL.      "+ commited on 08.01.2024
*        zadvmuth1-vatno    = temp2-vatno.      .
*
*      ENDIF.
      "+ EOC added by rajesh_rathod on 04.01.2024

    ENDIF.
  ENDIF.

  "+ BOC added by rajesh_rathod on 16.01.2024
  zadvmuth1-zairno1 = temp2-zairno1.
  zadvmuth1-zairdat1 = temp2-zairdat1.
* + EOC added by rajesh_rathod on 16.01.2024

*  zadvmuth1-modeoftr =  wa-bezei.

*IF  zadvmuth-zlity = 'DBK' .
*        SELECT zload, zrvplace, zdest, zfdest
*          FROM zadvmuth INTO @DATA(zadvmuth_d1) WHERE vbeln = @zadvmuth-vbeln AND zlity = 'DBK'.
*          "+Boc added by Rajesh Rathod on 21.12.2023
*          IF sy-subrc = 0.
*            IF zadvmuth-zload IS INITIAL.
*              zadvmuth-zload = zadvmuth_d1-zload.
*
*            ENDIF.
*          ENDIF.
*        ENDSELECT.
*ENDIF.

  "+EOC added byRajesh on 04.12.2023

  "+BOC added by Rajesh_Rathod on 10/10/23
***    DATA :
****      lv_ZLOAD    TYPE zadvmuth-zload,
***      lv_ZDEST    TYPE zadvmuth-zdest,
***      lv_ZFDEST   TYPE zadvmuth-zfdest,
***      lv_ZPDIS    TYPE zadvmuth-zpdis,
***      lv_ZCTTST   TYPE zadvmuth-zcttst,
***      lv_ZSBNO    TYPE zadvmuth-zsbno,
***      lv_ZSBDAT   TYPE zadvmuth-zsbdat,
***      lv_ZCONTNO2 TYPE zadvmuth-zcontno2,
***      lv_LRDT     TYPE zadvmuth-lrdt,
***      lv_LRNO     TYPE zadvmuth-lrno,
***      lv_ZAIRNO   TYPE zadvmuth-zairno,
***      lv_LEXPDT   TYPE zadvmuth-lexpdt.
***
***    DATA :
***      lv_ZAIRNO1    TYPE zadvmuth1-zairno1,
***      lv_MODEOFTR   TYPE zadvmuth1-modeoftr,
***      lv_BSTDK      TYPE zadvmuth1-bstdk,
***      lv_ZAIRDAT1   TYPE zadvmuth1-zairdat1,
***      lv_ZNBNAME    TYPE zadvmuth1-znbname,
***      lv_ZNBSTREET2 TYPE zadvmuth1-znbstreet2,
***      lv_ZNBSTREET3 TYPE zadvmuth1-znbstreet3,
***      lv_ZNBORT     TYPE zadvmuth1-znbort,
***      lv_ZNBSWIFT   TYPE zadvmuth1-znbswift,
***      lv_ZNBACNO    TYPE zadvmuth1-znbacno.
****
****
***    DATA :
***      lv_CHANO  TYPE  zadvmuth2-chano,
***      lv_NETAMT TYPE  zadvmuth2-netamt,
***      lv_TAXAMT TYPE  zadvmuth2-taxamt,
***      lv_TOTAMT TYPE  zadvmuth2-totamt.
***
***
***IF lv_ZAIRNO1 is not INITIAL.
***    SELECT SINGLE
****                 zload
***                 zdest
***                 zfdest
***                 zpdis
***                 zcttst
***                 zsbno
***                 zsbdat
***                 zcontno2
***                 lrdt
***                 lrno
***                 zairno
***                 lexpdt
***       FROM zadvmuth INTO
***          (
****      lv_ZLOAD ,
***            lv_ZDEST,
***            lv_ZFDEST,
***            lv_ZPDIS,
***            lv_ZCTTST,
***            lv_ZSBNO,
***            lv_ZSBDAT,
***            lv_ZCONTNO2,
***            lv_LRDT,
***            lv_LRNO,
***            lv_ZAIRNO,
***            lv_LEXPDT )
***       WHERE vbeln =  zadvmuth-vbeln
***       AND zlity = 'DBK'.
***
****    zadvmuth-zload     = lv_ZLOAD .
***    zadvmuth-zdest     = lv_ZDEST.
***    zadvmuth-zfdest    = lv_ZFDEST.
***    zadvmuth-zpdis     = lv_ZPDIS.
***    zadvmuth-zcttst    = lv_ZCTTST.
***    zadvmuth-zsbno     = lv_ZSBNO.
***    zadvmuth-zsbdat    = lv_ZSBDAT.
***    zadvmuth-zcontno2  = lv_ZCONTNO2.
***    zadvmuth-lrdt      = lv_LRDT.
***    zadvmuth-lrno      = lv_LRNO.
***    zadvmuth-zairno    = lv_ZAIRNO.
***    zadvmuth-lexpdt    = lv_LEXPDT .
***
***
***    SELECT SINGLE
***           zairno1
***           modeoftr
***           bstdk
***           zairdat1
***           znbname
***           znbstreet2
***           znbstreet3
***           znbort
***           znbswift
***           znbacno
***       FROM zadvmuth1 INTO
***        ( lv_ZAIRNO1   ,
***         lv_MODEOFTR  ,
***         lv_BSTDK     ,
***         lv_ZAIRDAT1  ,
***         lv_ZNBNAME   ,
***         lv_ZNBSTREET2,
***         lv_ZNBSTREET3,
***         lv_ZNBORT    ,
***         lv_ZNBSWIFT  ,
***         lv_ZNBACNO   )
***      WHERE vbeln =  zadvmuth-vbeln
***      AND zlity = 'DBK'.
***
***    zadvmuth1-zairno1    =  lv_ZAIRNO1    .
***    zadvmuth1-modeoftr   =  lv_MODEOFTR  .
***    zadvmuth1-bstdk      =  lv_BSTDK     .
***    zadvmuth1-zairdat1   =  lv_ZAIRDAT1  .
***    zadvmuth1-znbname    =  lv_ZNBNAME   .
***    zadvmuth1-znbstreet2 =  lv_ZNBSTREET2.
***    zadvmuth1-znbstreet3 =  lv_ZNBSTREET3.
***    zadvmuth1-znbort     =  lv_ZNBORT    .
***    zadvmuth1-znbswift   =  lv_ZNBSWIFT  .
***    zadvmuth1-znbacno    =  lv_ZNBACNO   .
***
***
***    SELECT SINGLE
***             chano
***             netamt
***             taxamt
***             totamt
***           FROM zadvmuth2 INTO
***            ( lv_CHANO ,
***              lv_NETAMT,
***              lv_TAXAMT ,
***              lv_TOTAMT )
***      WHERE vbeln =  zadvmuth-vbeln.
****      AND zlity = 'DBK'..
***
***zadvmuth2-chano   =    lv_CHANO .
***zadvmuth2-netamt  =    lv_NETAMT.
***zadvmuth2-taxamt  =    lv_TAXAMT.
***zadvmuth2-totamt  =    lv_TOTAMT.
***ENDIF.
  "+EOC added by Rajesh_Rathod on 10/10/23


  "+ BOC added by Rajesh_rathod on 09/10/23
* SELECT SINGLE * from zadvmuth INTO zadvmuth WHERE vbeln =  zadvmuth-vbeln.
ENDMODULE.                 " STATUS_0110_3003  OUTPUT
