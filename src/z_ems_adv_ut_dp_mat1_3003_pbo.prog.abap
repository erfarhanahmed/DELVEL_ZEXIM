*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_3003_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  STATUS_0110_3003  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0110_3003 OUTPUT.

  LOOP AT SCREEN.
    IF screen-name = 'ZADVMUTH-ZPACKS'.
      screen-input = 0.
      screen-active = 0.
      MODIFY SCREEN.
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
  IF v_flag1 = 0.
    CALL METHOD t_editor1->set_text_as_r3table
      EXPORTING
        table = i_mytable1.

    CALL METHOD t_editor2->set_text_as_r3table
      EXPORTING
        table = i_mytable2.
  ENDIF.

  CLEAR wa_mytable1.
  CLEAR i_lines1.
  REFRESH i_lines1.
  CLEAR wa_lines1.
  CLEAR wa_mytable2.
  CLEAR i_lines2.
  REFRESH i_lines2.
  CLEAR wa_lines2.

*--To set the editor in read mode only-----*
  CALL METHOD t_editor1->set_readonly_mode
    EXPORTING
      readonly_mode          = 1
    EXCEPTIONS
      error_cntl_call_method = 1
      invalid_parameter      = 2
      OTHERS                 = 3.
*---setting the text into the editor--*
  CALL METHOD t_editor1->set_text_as_r3table
    EXPORTING
      table = i_mytable1.


*--To set the editor in read mode only-----*
  CALL METHOD t_editor2->set_readonly_mode
    EXPORTING
      readonly_mode          = 1
    EXCEPTIONS
      error_cntl_call_method = 1
      invalid_parameter      = 2
      OTHERS                 = 3.
*---setting the text into the editor--*
  CALL METHOD t_editor2->set_text_as_r3table
    EXPORTING
      table = i_mytable2.


*  "+BOC added byRajesh on 05.12.2023
*
* IF zadvmuth-zlity = 'RODT'.
*          SELECT SINGLE zairdat1 , ZAIRNO1 , MODEOFTR
*                 INTO ( @zadvmuth1-zairdat1 , @zadvmuth1-ZAIRNO1, @zadvmuth1-modeoftr )
*                 FROM zadvmuth1
*                WHERE vbeln EQ @zadvmuth-vbeln "
*                AND zlity  = 'DBK'.
* ENDIF.
*
*"+EOC added byRajesh on 05.12.2023


ENDMODULE.                 " STATUS_0110_3003  OUTPUT

*{   INSERT         EBDK904536                                        1
*&---------------------------------------------------------------------*
*&      Module  SCREEN_MODIFY  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE screen_modify OUTPUT.

  DATA lv_edbka(25) TYPE c.   "+ BOC Added By Rajesh_Rathod on 13.09.23
  DATA lv_scra1(25) TYPE c.   "+ BOC Added By Rajesh_Rathod on 13.09.23
  DATA lv_scra2(25) TYPE c.   "+ BOC Added By Rajesh_Rathod on 13.09.23
  DATA lv_scra3(25) TYPE c.   "+ BOC Added By Rajesh_Rathod on 13.09.23
  DATA lv_bdbk1(25) TYPE c.   "+ BOC Added By Rajesh_Rathod on 13.09.23
  DATA lv_bdbk2(25) TYPE c.   "+ BOC Added By Rajesh_Rathod on 13.09.23
  DATA lv_bdbk3(25) TYPE c.   "+ BOC Added By Rajesh_Rathod on 13.09.23
  DATA lv_dbksb(25) TYPE c.   "+ BOC Added By Rajesh_Rathod on 13.09.23

  LOOP AT SCREEN.
    IF screen-name = 'DBK_RECEIVED' OR screen-name = 'POST_TO_ACCOUNTING'.
      screen-input = 0.
      MODIFY SCREEN.
    ENDIF.

*    IF zadvmuth-zlity = 'DBK'.
*        lv_EDBKA = 'Eligible DBK Amount'.
*    ELSEIF zadvmuth-zlity = 'RODT'.
*        lv_EDBKA = 'Eligible RODTEP Amount'.
*    ENDIF.

    "+ BOC Added By Rajesh_Rathod on 13.09.23
    IF zadvmuth-zlity = 'DBK'.
      lv_EDBKA = 'Eligible DBK Amount'.
      lv_scra1 = 'DKB.Scroll Amount 1'.
      lv_scra2 = 'DKB.Scroll_Amount_2'.
      lv_scra3 = 'DKB.Scroll_Amount_3'.
      lv_bdbk1 = 'Balance DBK Amount 1'.
      lv_bdbk2 = 'Balance DBK Amount 2'.
      lv_bdbk3 = 'Balance DBK Amount 3'.
      lv_dbksb = 'DBK_Amount_Asper_SB'.

    ELSEIF zadvmuth-zlity = 'RODT'.
      lv_EDBKA = 'Eligible RODTEP Amount'.
      lv_scra1 = 'RODTEP.Scroll Amount 1'.
      lv_scra2 = 'RODTEP.Scroll_Amount_2'.
      lv_scra3 = 'RODTEP.Scroll_Amount_3'.
      lv_bdbk1 = 'Balance RODTEP Amount 1'.
      lv_bdbk2 = 'Balance RODTEP Amount 2'.
      lv_bdbk3 = 'Balance RODTEP Amount 3'.
      lv_dbksb = 'RODTEP_Amount_Asper_SB'.
    ENDIF.
    "+ EOC Added By Rajesh_Rathod on 13.09.23
  ENDLOOP.


  "+ BOC Added By Rajesh_Rathod on 28.09.23

  IF zadvmuth-zlity = 'DBK'.
    SELECT SINGLE * FROM zadvmuth1 INTO zadvmuth1 WHERE vbeln = zadvmuth-vbeln AND zlity = 'DBK'.

    "+ BOC Added By Rajesh_Rathod on 05.12.2023
    SELECT SINGLE * FROM zadvmuth INTO zadvmuth WHERE vbeln = zadvmuth-vbeln AND zlity = 'DBK'.
    "+ EOC Added By Rajesh_Rathod on 05.12.2023

  ENDIF.

  IF zadvmuth-zlity = 'RODT'.
    SELECT SINGLE * FROM zadvmuth1 INTO zadvmuth1 WHERE vbeln = zadvmuth-vbeln AND zlity = 'RODT'.
*    SELECT SINGLE * FROM zadvmuth1 INTO zadvmuth1 WHERE vbeln = zadvmuth-vbeln AND zlity = 'DBK'.


    "+ BOC Added By Rajesh_Rathod on 05.12.2023
*    SELECT SINGLE * FROM zadvmuth INTO zadvmuth WHERE vbeln = zadvmuth-vbeln AND zlity = 'DBK'.
    "+ EOC Added By Rajesh_Rathod on 05.12.2023
  ENDIF.
  "+ EOC Added By Rajesh_Rathod on 28.09.23


  "+BOC added byRajesh on 05.12.2023

*  IF zadvmuth-zlity = 'RODT'.
  SELECT SINGLE zairdat1 , zairno1 , modeoftr
       INTO ( @zadvmuth1-zairdat1 , @zadvmuth1-zairno1, @zadvmuth1-modeoftr    )
       FROM zadvmuth1
       WHERE vbeln EQ @zadvmuth-vbeln "
       AND zlity  = 'DBK'.

  "+ BOC added by rajesh_rathod on 10.01.2024
  SELECT SINGLE conl1, conl2, portl1, portl2,
                conl3, conl4, portl3, portl4
    INTO ( @zadvmuth1-conl1, @zadvmuth1-conl2, @zadvmuth1-portl1, @zadvmuth1-portl2,
           @zadvmuth1-conl3, @zadvmuth1-conl4, @zadvmuth1-portl3, @zadvmuth1-portl4 )
      FROM zadvmuth1
     WHERE vbeln EQ @zadvmuth-vbeln "
     AND zlity  = 'DBK'.

  "+ EOC added by rajesh_rathod on 10.01.2024

  SELECT SINGLE lrno ,
      lrdt ,
      zsbno   ,
      zvessel ,
      zgrno   ,
      zblno1  ,
      zblno2  ,
      zblno3  ,
      zblno4  ,
      zsbdat  ,
      zgrdat  ,
      zbldat1 ,
      zbldat2 ,
      zbldat3 ,
      zbldat4 ,
      zcontno4,
      zairdat ,
      zcontno2,
      zairno,
      lexpdt
    INTO ( @zadvmuth-lrno , @zadvmuth-lrdt ,
      @zadvmuth-zsbno    ,
      @zadvmuth-zvessel  ,
      @zadvmuth-zgrno    ,
      @zadvmuth-zblno1   ,
      @zadvmuth-zblno2   ,
      @zadvmuth-zblno3   ,
      @zadvmuth-zblno4   ,
      @zadvmuth-zsbdat   ,
      @zadvmuth-zgrdat   ,
      @zadvmuth-zbldat1  ,
      @zadvmuth-zbldat2  ,
      @zadvmuth-zbldat3  ,
      @zadvmuth-zbldat4  ,
      @zadvmuth-zcontno4 ,
      @zadvmuth-zairdat  ,
      @zadvmuth-zcontno2 ,
      @zadvmuth-zairno ,
      @zadvmuth-lexpdt )
    FROM zadvmuth
      WHERE vbeln EQ @zadvmuth-vbeln
      AND zlity  = 'DBK'.

  IF zadvmuth-zlity = 'DBK'.
    SELECT SINGLE
         edbka , edbka, edbka
INTO ( @zadvmuth1-bdbk1, @zadvmuth1-bdbk2, @zadvmuth1-bdbk3 )
FROM zadvmuth1
WHERE vbeln EQ @zadvmuth-vbeln "
AND zlity  = 'DBK'.

  ENDIF.

  IF zadvmuth-zlity = 'RODT'.
      SELECT SINGLE
                 edbka , edbka, edbka
       INTO (
                @zadvmuth1-bdbk1, @zadvmuth1-bdbk2, @zadvmuth1-bdbk3 )
       FROM zadvmuth1
       WHERE vbeln EQ @zadvmuth-vbeln "
       AND zlity  = 'RODT'.

  ENDIF.

  "+EOC added byRajesh on 05.12.2023

ENDMODULE.                 " SCREEN_MODIFY  OUTPUT

*}   INSERT
