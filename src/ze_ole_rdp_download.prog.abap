*&---------------------------------------------------------------------*
*&  Include           ZE_OLE_RDP_DOWNLOAD
*&-------------9--------------------------------------------------------*

SELECTION-SCREEN BEGIN OF BLOCK b WITH FRAME TITLE text-000.

PARAMETERS : p_prue TYPE qals-prueflos.             " Input

SELECTION-SCREEN END OF BLOCK b.

SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-003.

PARAMETERS : p_rep1 TYPE zta_qm_rdp_01-print1
                         MATCHCODE OBJECT zsh_rdp_reason.
PARAMETERS : p_rep2 TYPE zta_qm_rdp_01-print2
                         MATCHCODE OBJECT zsh_rdp_reason.

SELECTION-SCREEN END OF BLOCK b1.

SELECTION-SCREEN BEGIN OF BLOCK b2 WITH FRAME TITLE text-005.

PARAMETERS : bp    RADIOBUTTON GROUP a DEFAULT 'X',
          ip    RADIOBUTTON GROUP a,
             usp   RADIOBUTTON GROUP a,
           water RADIOBUTTON GROUP a,
             calib RADIOBUTTON GROUP a,
             oth   RADIOBUTTON GROUP a.

SELECTION-SCREEN END OF BLOCK b2.

SELECTION-SCREEN BEGIN OF BLOCK b3 WITH FRAME TITLE text-007.
PARAMETER: inst_no TYPE zqa_instrmt_li-instrmt_no
           MATCHCODE OBJECT zsh_rdp_instrmt_no .
SELECTION-SCREEN END OF BLOCK b3.

SELECTION-SCREEN BEGIN OF BLOCK b4 WITH FRAME TITLE text-006.

PARAMETERS : p_userid TYPE zta_qm_rdp_04-userid OBLIGATORY.
*                         MATCHCODE OBJECT zsh_rdp_user.
PARAMETERS : p_pwd    TYPE zta_qm_rdp_04-pwd OBLIGATORY.

SELECTION-SCREEN END OF BLOCK b4.

AT SELECTION-SCREEN.
  CLEAR: gv_file.
  IF calib  = 'X'.
    IF inst_no IS INITIAL.
      CONCATENATE 'Please enter calibration Instrument Number'
                  ' '
                   INTO
                   gv_file SEPARATED BY space.

      MESSAGE  gv_file TYPE 'I' DISPLAY LIKE 'E'.
*    LEAVE TO SCREEN 0.
      STOP.
    ENDIF.

*- Get Inspection number..
    IF p_prue IS INITIAL.
      IF calib = 'X'.
      ELSE.
        CONCATENATE 'Please enter Inspection Lot Number'
                    ' '
                     INTO
                     gv_file SEPARATED BY space.

        MESSAGE  gv_file TYPE 'I' DISPLAY LIKE 'E'.
        STOP.
      ENDIF.
    ENDIF.
  ENDIF.

*----------------------------------------------------------------------*
*At Selection Screen Output
*----------------------------------------------------------------------*
AT SELECTION-SCREEN OUTPUT.

  LOOP AT SCREEN.
    IF screen-name = 'P_PWD'.
      screen-invisible = 1.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.

*----------------------------------------------------------------------*
*Start of Selection
*----------------------------------------------------------------------*
START-OF-SELECTION.
*  PERFORM sel_valid.
  PERFORM file_download.                        " Perform For downloading the file from DMS server
  PERFORM validation.
  PERFORM ole_replace.                          " Perform for ole Execution
  PERFORM open.                                 " Perform for Opening the File

*&---------------------------------------------------------------------*
*&      Form  SEL_VALID
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM sel_valid .
  CLEAR: gv_file.
  IF calib  = 'X'.
    IF inst_no IS INITIAL.
      CONCATENATE 'Please enter calibration Instrument Number'
                  ' '
                   INTO
                   gv_file SEPARATED BY space.

      MESSAGE  gv_file TYPE 'I' DISPLAY LIKE 'E'.
*    LEAVE TO SCREEN 0.
      STOP.
    ENDIF.
  ENDIF.
ENDFORM.                    " SEL_VALID

FORM file_download.
  CLEAR: ls_draw,
         ls_doc_file,
         ls_phio,
         lv_frontend,
         lv_cout_def,
         ls_fphio.

* ---  GET frontend information

  CALL FUNCTION 'CV120_GET_FRONTEND_TYPE'
* EXPORTING
*   PF_CALL_DIALOG          = ' '
*   PF_BATCH                = ' '
*   PF_HOST                 = ' '
    IMPORTING
      pfx_frontend_type = lv_frontend-frontend_type
      pfx_host          = lv_frontend-hostname
      pfx_winsys        = lv_frontend-winsys
    EXCEPTIONS
      error             = 1
      no_valid_frontend = 2
      OTHERS            = 3.
  IF sy-subrc <> 0.
*    MESSAGE i001(z1) WITH 'Frontend information problem.'
*                     DISPLAY LIKE 'A'.
    MESSAGE  'Frontend information problem' TYPE 'I' DISPLAY LIKE 'E'.
    LEAVE TO SCREEN 0.

  ENDIF.

  SELECT SINGLE prueflos herkunft matnr  FROM qals
                INTO (gv_prueflos , gv_herkunft , gv_matnr1)
                WHERE prueflos = p_prue.

*  TO fetch the specific file based on material number
  IF gv_matnr1 IS INITIAL.
    IF calib = 'X'.   " Calibration will not have inspection lot...
    ELSE.
      MESSAGE  'Material Not found for Corresponding Process order'
      TYPE 'I' DISPLAY LIKE 'E'.
      LEAVE TO SCREEN 0.
    ENDIF.
  ENDIF.

  IF gv_matnr1 IS NOT INITIAL.
    gv_matout = gv_matnr1.

    CALL FUNCTION 'CONVERSION_EXIT_MATN1_OUTPUT'
      EXPORTING
        input  = gv_matout
      IMPORTING
        output = gv_matout.

*    IF gv_herkunft = '16'.
*      CONCATENATE 'RDP_16_' gv_matout INTO docnum.      "
*    ELSE.
    CONCATENATE 'RDP_' gv_matout INTO docnum.
*    ENDIF.
  ENDIF.
* --- Get table DRAW information
*    SELECT SINGLE * INTO ls_draw FROM draw WHERE dokar = 'RDP'
*                                             AND doknr = docnum
*                                             AND dokvr = '00'
*                                             AND doktl = '000'.

  IF bp = 'X'.
    CONCATENATE 'RDP_' gv_matout '_BP' INTO docnum.
    CONDENSE docnum.
  ELSEIF ip = 'X'.
    CONCATENATE 'RDP_' gv_matout '_IP' INTO docnum.
    CONDENSE docnum.
  ELSEIF usp = 'X'.
    CONCATENATE 'RDP_' gv_matout '_USP' INTO docnum.
    CONDENSE docnum.
  ELSEIF water = 'X'.
    CLEAR: gv_phynr.

*- Validation to check water ins type = 15
    IF p_prue IS NOT INITIAL.
      SELECT SINGLE * FROM qals WHERE prueflos = p_prue
                                AND   art      = '15'.
      IF sy-subrc <> 0.
        MESSAGE  'Please enter correct Inspection lot number'
        TYPE 'I' DISPLAY LIKE 'E'.
        LEAVE TO SCREEN 0.
      ENDIF.

      SELECT SINGLE phynr FROM qapp INTO gv_phynr
                          WHERE prueflos = p_prue.
*                            ORDER BY PROBENR DESCENDING.
      IF gv_phynr IS INITIAL.
        MESSAGE  'Please check Inspection point'
        TYPE 'I' DISPLAY LIKE 'E'.
        LEAVE TO SCREEN 0.
      ENDIF.
    ENDIF.

    CONCATENATE 'RDP_' gv_phynr INTO docnum.
    CONDENSE docnum.
  ELSEIF calib = 'X'.
    CONCATENATE 'RDP_' inst_no INTO docnum.
    CONDENSE docnum.
  ELSE.  " Others
    CONCATENATE 'RDP_' gv_matout INTO docnum.
    CONDENSE docnum.
  ENDIF.

  SELECT * FROM draw INTO TABLE lt_draw WHERE dokar = 'RDP'
                                       AND doknr = docnum
                                       AND doktl = '000'
                                       ORDER BY dokvr DESCENDING.

  READ TABLE lt_draw INTO ls_draw INDEX 1.
  IF ls_draw-dokst = 'AP'.
  ELSE.
    MESSAGE  'Document is not approved.' TYPE 'I' DISPLAY LIKE 'E'.
    LEAVE TO SCREEN 0.
  ENDIF.


  IF ls_draw IS INITIAL.
    CONCATENATE 'Document not found in Server for' docnum INTO  gv_file SEPARATED BY space.

    MESSAGE  gv_file TYPE 'I' DISPLAY LIKE 'E'.
    LEAVE TO SCREEN 0.

  ENDIF.


* For getting the master data.
  CALL FUNCTION 'CV120_KPRO_MASTER_DATA_GET'
    EXPORTING
      pf_dokar            = ls_draw-dokar
      pf_doknr            = ls_draw-doknr
      pf_dokvr            = ls_draw-dokvr
      pf_doktl            = ls_draw-doktl
      pf_active_only      = ' '
      pf_active_attr_only = ' '
*     PF_COMP_GET         = 'X'
*     PF_BAPI_CALL        =
    TABLES
      ptx_data            = lt_files1
    EXCEPTIONS
      not_found           = 1
      error               = 2
      OTHERS              = 3.
  IF sy-subrc <> 0.
    MESSAGE i254(26) WITH ls_draw-prenr.
    EXIT.
  ENDIF.

* --- Get all document information
  CALL FUNCTION 'CV115_DOC_OPEN_DISPLAY'
    EXPORTING
      pf_dokar     = ls_draw-dokar
      pf_doknr     = ls_draw-doknr
      pf_doktl     = ls_draw-doktl
      pf_dokvr     = ls_draw-dokvr
      pf_read_drat = 'X'
      pf_read_drad = ''
      pf_read_kpro = 'X'
      pf_read_comp = 'X'
      pf_read_drap = ' '
    IMPORTING
      psx_draw     = ls_draw
    TABLES
      ptx_drat     = lt_drat
      ptx_draz     = lt_draz
      ptx_drad     = lt_drad
      ptx_drap     = lt_drap
      ptx_files    = lt_files
    EXCEPTIONS
      not_found    = 1
      no_auth      = 2
      error        = 3
      OTHERS       = 4.
  IF sy-subrc <> 0.
    MESSAGE  'Document information error.' TYPE 'I' DISPLAY LIKE 'E'.
    LEAVE TO SCREEN 0.

  ENDIF.


  DATA: ls_frontend LIKE dms_frontend_data.

  ls_frontend-frontend_type =   lv_frontend-frontend_type.
  ls_frontend-hostname      =   lv_frontend-hostname.
  ls_frontend-winsys        =   lv_frontend-winsys.


  ls_cout_def-kpro_use = 'X'.
  ls_cout_def-comp_get = 'X'.

  READ TABLE lt_files1 WITH KEY dappl = 'WRD'.
  CHECK sy-subrc = 0.
*    pfx_lo_index = sy-tabix.

  READ TABLE lt_files1-tbl_phios INTO psx_phio
  WITH KEY active_version = 'X'
           default_langu  = 'X'.
  CHECK sy-subrc = 0.

  MOVE-CORRESPONDING psx_phio TO ls_phio.

  ls_doc_file-fileno = '1'.
  ls_doc_file-langu  = ls_phio-langu.
  ls_doc_file-dttrg  = ls_phio-dttrg.
  ls_doc_file-dappl  = lt_files-dappl.

  ls_doc_file-revision = ''.

  CALL FUNCTION 'CV120_DOC_CHECKOUT_VIEW'
    EXPORTING
      ps_cout_def = ls_cout_def
      pf_tcode    = 'CV03N'
      ps_doc_file = ls_doc_file
      ps_draw     = ls_draw
      ps_phio     = ls_phio
      ps_frontend = ls_frontend
*     PF_STD_URL  = 'X'
    IMPORTING
      pfx_file    = ls_doc_file-filename
      pfx_url     = ls_doc_file-url
*     PFX_USE_LAST        =
* TABLES
*     PT_COMPONENTS       =
*     PT_DRAZ     =
*     PTX_CONTENT =
    EXCEPTIONS
      error       = 1
      OTHERS      = 2.
  IF sy-subrc <> 0.
    MESSAGE  'Document information error.' TYPE 'I' DISPLAY LIKE 'E'.
    LEAVE TO SCREEN 0.

  ELSE.

    file_exp =  ls_doc_file-filename.
  ENDIF.

ENDFORM.

*   OLE..

FORM ole_replace.

  IF file_exp IS NOT INITIAL.
    SELECT SINGLE prueflos matnr charg INTO (gv_prueflos,gv_matnr1,gv_charg)
                  FROM qals WHERE prueflos = p_prue.

    SELECT SINGLE maktx FROM makt INTO gv_maktx
                        WHERE matnr = gv_matnr1.

*- Mismatch of MFG and Exp dates in RDP...
    SELECT SINGLE hsdat vfdat INTO (gv_hsdat , gv_vfdat) FROM mch1
                              WHERE matnr = gv_matnr1
                              AND   charg = gv_charg.

    IF gv_hsdat IS NOT INITIAL.

      CALL FUNCTION 'HR_IN_GET_DATE_COMPONENTS'
        EXPORTING
          idate = gv_hsdat
        IMPORTING
          day   = day
          month = mon
          year  = year
          stext = month.

      CONCATENATE month '.' year+2(2) INTO mfgdat .
    ENDIF.

    IF gv_vfdat IS NOT INITIAL.

      CALL FUNCTION 'HR_IN_GET_DATE_COMPONENTS'
        EXPORTING
          idate = gv_vfdat
        IMPORTING
          day   = day1
          month = mon1
          year  = year1
          stext = month1.
*     LTEXT =
*     USERDATE                            =
      CONCATENATE month1 '.' year1+2(2) INTO expdat .
    ENDIF.
* For changing the date format
    DATA dat TYPE string.
    DATA tim TYPE string.
    DATA tim1 TYPE string.
    DATA tim2 TYPE string.
    CALL FUNCTION 'CONVERT_DATE_TO_EXTERNAL'
      EXPORTING
        date_internal = sy-datum
      IMPORTING
        date_external = dat.



    tim = sy-uzeit+0(2).
    tim1  = sy-uzeit+2(2).

    CONCATENATE tim ':' tim1 INTO tim2.

*    CONCATENATE TEXT-002 sy-uname 'on' dat 'at' tim2 INTO date SEPARATED BY space.

*    CONCATENATE text-004 gv_prueflos 'is Printed by' sy-uname 'on' dat 'at' tim2
*    INTO date SEPARATED BY space.
*    CONCATENATE text-004 gv_prueflos 'is Printed by' wa_userpwd-username 'on'
*                         dat 'at' tim2
*    INTO date SEPARATED BY space.

    CONCATENATE 'Printed by' wa_userpwd-username 'dated' dat 'at' tim2
    INTO date SEPARATED BY space.

*-  requirement mail dated 07 May 2020 to print REPRINT for QA users...
    IF wa_user-zzdept EQ 'PRINT'.
      MOVE ' ' TO reprint.
    ELSE.
      IF calib = 'X'.
      ELSE.
        MOVE 'REPRINT' TO reprint.
      ENDIF.
    ENDIF.

* Create OLE automation object of type Word.Application.
    CREATE OBJECT l_word_basic 'WORD.BASIC' NO FLUSH.
** Open doc
    CALL METHOD OF
        l_word_basic
        'FILEOPEN'

      EXPORTING
        #1           = file_exp.

*Replace Header
    CALL METHOD OF
        l_word_basic
        'ViewHeader'.

*- Inspection lot number
    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$1'
        #02           = gv_prueflos
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

*- This is a computer generated document
*- No Authorized signature is required
    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$2'
        #02           = text-001
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

*- Documented is Printed by User signature id with date time printing
    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$3'
        #02           = date
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

*- We have to save the PRUFLOES in one Z table after execution in ZRDP T-code,
*- While taking RDP print system will check that PRUEFLOES in same Z-Table
*- if PRUFLOES will be there in that Z-table then REPRINT tag will be there on RDP
    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$4'
        #02           = reprint
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$5'
        #02           = gv_maktx
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$6'
        #02           = gv_charg
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$7'
        #02           = mfgdat
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$8'
        #02           = expdat
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.


    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$9'
        #02           = gv_phynr
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.


    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$A'
        #02           = inst_no
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'CloseViewHeaderFooter'.

    CALL METHOD OF
        l_word_basic
        'APPCLOSE'.
* Free Object
    FREE OBJECT l_word_basic.


* Create OLE automation object of type Word.Application.
    CREATE OBJECT l_word_basic 'WORD.BASIC' NO FLUSH.
** Open doc
    CALL METHOD OF
        l_word_basic
        'FILEOPEN'

      EXPORTING
        #1           = file_exp.

*Replace Header.
    CALL METHOD OF
        l_word_basic
        'ViewFooter'.

*- Inspection lot number
    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$1'
        #02           = gv_prueflos
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

*- This is a computer generated document
*- No Authorized signature is required
    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$2'
        #02           = text-001
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

*- Documented is Printed by User signature id with date time printing
    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$3'
        #02           = date
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

*- We have to save the PRUFLOES in one Z table after execution in ZRDP T-code,
*- While taking RDP print system will check that PRUEFLOES in same Z-Table
*- if PRUFLOES will be there in that Z-table then REPRINT tag will be there on RDP
    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$4'
        #02           = reprint
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$5'
        #02           = gv_maktx
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$6'
        #02           = gv_charg
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$7'
        #02           = mfgdat
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$8'
        #02           = expdat
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$9'
        #02           = gv_phynr
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$A'
        #02           = inst_no
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'CloseViewHeaderFooter'.

    CALL METHOD OF
        l_word_basic
        'APPCLOSE'.
* Free Object
    FREE OBJECT l_word_basic.


* FOR MAIN BODY OF WORD.BASIC
    CREATE OBJECT l_word_basic 'WORD.BASIC' NO FLUSH.
** Open doc
    CALL METHOD OF
        l_word_basic
        'FILEOPEN'

      EXPORTING
        #1           = file_exp.
*Replace Main.

*- Inspection lot number
    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$1'
        #02           = gv_prueflos
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

*- This is a computer generated document
*- No Authorized signature is required
    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$2'
        #02           = text-001
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

*- Documented is Printed by User signature id with date time printing
    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$3'
        #02           = date
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

*- We have to save the PRUFLOES in one Z table after execution in ZRDP T-code,
*- While taking RDP print system will check that PRUEFLOES in same Z-Table
*- if PRUFLOES will be there in that Z-table then REPRINT tag will be there on RDP
    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$4'
        #02           = reprint
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$5'
        #02           = gv_maktx
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$6'
        #02           = gv_charg
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$7'
        #02           = mfgdat
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$8'
        #02           = expdat
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$9'
        #02           = gv_phynr
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'EDITREPLACE'

      EXPORTING
        #01           = '#VOID$A'
        #02           = inst_no
        #03           = 0
        #04           = 0
        #05           = 0
        #06           = 0
        #07           = 0
        #08           = 0
        #09           = 0
        #10           = 1
        #11           = 0
        #12           = 1.

    CALL METHOD OF
        l_word_basic
        'CloseViewHeaderFooter'.

    CALL METHOD OF
        l_word_basic
        'APPCLOSE'.
    FREE OBJECT l_word_basic.
  ENDIF.
ENDFORM.
FORM open.
  IF file_exp IS NOT INITIAL.

    DATA: gs_word      TYPE ole2_object,
          gs_documents TYPE ole2_object,
          gs_newdoc    TYPE ole2_object,
          lv_wordadoc  TYPE ole2_object,
          gs_actdoc    TYPE ole2_object.


    CREATE OBJECT gs_word 'WORD.APPLICATION'.

    SET PROPERTY OF gs_word 'Visible' = '0' .
    CALL METHOD OF
        gs_word
        'Documents' = gs_documents.
    CALL METHOD OF
        gs_documents
        'Open'

      EXPORTING
        #1           = file_exp.

    CALL METHOD OF
        gs_word
        'ActiveDocument' = gs_actdoc.
*   CALL METHOD OF gs_actdoc 'ActiveDocument' = lv_wordadoc.

    CALL METHOD OF
        gs_actdoc
        'SaveAs'

      EXPORTING
        #1        = 'C:\temp\RDP.PDF'
        #2        = 17. "save as a PDF file

    CALL METHOD OF
        gs_documents
        'CLOSE'.
*      EXPORTING
*        #1 = file_exp.

    CALL METHOD OF
        gs_word
        'Quit'.

    FREE OBJECT gs_word.

*    file_name  = file_exp.
*
*    CALL FUNCTION 'GUI_DELETE_FILE'
*      EXPORTING
*        file_name = file_name
*      EXCEPTIONS
*        failed    = 1
*        OTHERS    = 2.
*    IF sy-subrc <> 0.
*      WRITE :/ 'Word file Successfully Deleted'.
*    ENDIF.

    FREE: gs_word, gs_actdoc, gs_documents, gs_newdoc .
  ENDIF.

  SUBMIT zg_rdp_print WITH file_exp = file_exp .
ENDFORM.
*&---------------------------------------------------------------------*
*& Form VALIDATION
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM validation .
  DATA: lv_max TYPE zta_qm_rdp_02-rep_count.

*- Delete existing PDF file
  CALL FUNCTION 'GUI_DELETE_FILE'
    EXPORTING
      file_name = 'C:\temp\RDP.PDF' "'C:\dms\_PMGBP07.pdf'"'C:\temp\RDP.PDF'
    EXCEPTIONS
      failed    = 1
      OTHERS    = 2.

*- To check user ID and password...
  CLEAR: wa_userpwd, gv_file.
  SELECT SINGLE * FROM  zta_qm_rdp_04 INTO wa_userpwd
                  WHERE userid  = p_userid
                  AND   pwd     = p_pwd.
  IF sy-subrc <> 0.
    CONCATENATE 'User Id or Password is wrong '
                ' '
                 INTO
                 gv_file SEPARATED BY space.

    MESSAGE  gv_file TYPE 'I' DISPLAY LIKE 'E'.
*    LEAVE TO SCREEN 0.
    STOP.
  ENDIF.

*- To check user maintained with Department...
  CLEAR: gv_file.
  SELECT SINGLE * FROM  zta_qm_rdp INTO wa_user
                  WHERE bname  = sy-uname.
  IF sy-subrc = 0.
    SELECT SINGLE * FROM  zta_qm_rdp_01 INTO wa_print
                    WHERE prueflos  = p_prue.
    IF sy-subrc = 0.
*- To check print taken by QC or QA...
      IF wa_user-zzdept EQ 'PRINT'.
        IF calib = 'X'.
        ELSE.
          CONCATENATE 'Please contact QC Head for reprint'
                      ' '
                       INTO
                       gv_file SEPARATED BY space.

          MESSAGE  gv_file TYPE 'I' DISPLAY LIKE 'E'.
*    LEAVE TO SCREEN 0.
          STOP.
        ENDIF.
      ENDIF.

*- Reason for reprinting only QA users...
      IF p_rep1 IS INITIAL.
        IF calib = 'X'.
        ELSE.
          CONCATENATE 'QC User: Please enter reason for reprint !!!'
                      ' '
                       INTO
                       gv_file SEPARATED BY space.

          MESSAGE  gv_file TYPE 'I' DISPLAY LIKE 'E'.
*    LEAVE TO SCREEN 0.
          STOP.
        ENDIF.
      ENDIF.

      CLEAR wa_reprint.
      SELECT MAX( rep_count ) FROM  zta_qm_rdp_02 INTO lv_max
                      WHERE prueflos  = p_prue.

      lv_max = lv_max + 1.

      wa_reprint-prueflos  = p_prue.
      wa_reprint-rep_count = lv_max.
      wa_reprint-qa_user   = wa_user-bname.
      wa_reprint-reprint1  = p_rep1.
      wa_reprint-reprint2  = p_rep2.
      wa_reprint-cpudt     = sy-datum.
      wa_reprint-cputm     = sy-uzeit.
      MODIFY zta_qm_rdp_02 FROM wa_reprint.

    ELSE.
*- To check print taken by QC or QA...
      IF calib = 'X'.
      ELSE.
        IF wa_user-zzdept EQ 'REPRINT'.
          CONCATENATE 'Please take print through QC Dept'
                      ' '
                       INTO
                       gv_file SEPARATED BY space.

          MESSAGE  gv_file TYPE 'I' DISPLAY LIKE 'E'.
*    LEAVE TO SCREEN 0.
          STOP.
        ENDIF.
      ENDIF.

      CLEAR wa_print.
      wa_print-prueflos  = p_prue.
      wa_print-qc_user   = wa_user-bname.
      wa_print-zzdept    = wa_user-zzdept.
      wa_print-print1    = p_rep1.
      wa_print-print2    = p_rep2.
      wa_print-cpudt     = sy-datum.
      wa_print-cputm     = sy-uzeit.
      MODIFY zta_qm_rdp_01 FROM wa_print.
    ENDIF.
  ELSE.
    CONCATENATE 'Please maintain user department:'
                'Transaction ZRDP_USER'
                 INTO
                 gv_file SEPARATED BY space.

    MESSAGE  gv_file TYPE 'I' DISPLAY LIKE 'E'.
*    LEAVE TO SCREEN 0.
    STOP.
  ENDIF.

ENDFORM.
