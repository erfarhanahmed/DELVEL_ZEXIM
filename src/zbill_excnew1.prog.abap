REPORT  zbill_excnew1.
*----------------------------------------------------------------------*
* Program           :                                                  *
* Description       :                                                  *
* Date              :                                                  *
* Programmer        :                                                  *
* Funtional Contact :                                                  *
* Technical Contact :                                                  *
* Company           :                                                  *
*----------------------------------------------------------------------*
*                                                                      *
*                                                                      *
*                                                                      *
*                       Modification Log                               *
*----------------------------------------------------------------------*
* Date      Request #   User                   Description             *
*-----      ---------   ----                   -----------             *
*                                                                      *
*                                                                      *
*----------------------------------------------------------------------*

*----------------------------------------------------------------------*
*                       Tables                                         *
*----------------------------------------------------------------------*
TABLES:
 zadvuth,
 zadvuti,
 vbrk,
 t001.

DATA:
 i_bill   TYPE   TABLE OF zadvmuth,
 i_bill1  TYPE   TABLE OF zadvmuth,

 wa_bill  TYPE   zadvmuth,
 wa_bill1 TYPE   zadvmuth,

*----------------------------------------------------------------------*
*                       work variables                                 *
*----------------------------------------------------------------------*
*--declaration of work variables--*
 v_vbeln  TYPE   vbrk-vbeln,
 v_brcno  TYPE   zadvmuth-zbrcno,
 v_werks  TYPE   vbrp-werks,
 v_bukrs  TYPE   vbrk-bukrs,
 v_repid  TYPE   sy-repid,
 v_dynnr  TYPE   sy-dynnr,
 v_netwr  TYPE   zadvmuth-netwr,

 w_op     TYPE   ssfcompop,
 w_con    TYPE   ssfctrlop,
*DATA : v_form            TYPE      tdsfname VALUE 'ZBILL_EXCHNGE1',
*       v_form1            TYPE      tdsfname VALUE 'ZBILL_EXCHNGE2',

 v_form   TYPE   tdsfname VALUE 'Z_SD_SSF_BOE',
 v_form1  TYPE   tdsfname VALUE 'Z_SD_SSF_BOE1',
 v_fmname TYPE   rs38l_fnam.


*----------------------------------------------------------------------*
*                       Types                                          *
*----------------------------------------------------------------------*
TYPES:
 BEGIN OF tt_vbeln,
  vbeln     TYPE    vbrk-vbeln,
  fkdat     TYPE    vbrk-fkdat,
  kunag     TYPE    vbrk-kunag,
  name1     TYPE    kna1-name1,
  netwr     TYPE    vbrk-netwr,
  waerk     TYPE    vbrk-waerk,
 END OF tt_vbeln,

 BEGIN OF tt_vbrp,
  vbeln     TYPE    vbrp-vbeln,
  arktx     TYPE    vbrp-arktx,
  fkimg     TYPE    vbrp-fkimg,
  vrkme     TYPE    vbrp-vrkme,
 END OF tt_vbrp,

 BEGIN OF tt_kna1,
  kunnr     TYPE    kna1-kunnr,
  name1     TYPE    kna1-name1,
 END OF tt_kna1,

 BEGIN OF tt_del,
  vbeln     TYPE  zadvmuth-vbeln,
  fkdat     TYPE  zadvmuth-fkdat,
 END OF tt_del,

 BEGIN OF t_zadvmuth1,
  vbeln     TYPE zadvmuth1-vbeln,
  lcno      TYPE zadvmuth1-lcno,
  zboedt    TYPE zadvmuth1-zboedt,
 END OF t_zadvmuth1.


DATA:
 ii_vbeln     TYPE TABLE OF tt_vbeln,
 ii_vbeln1    TYPE TABLE OF tt_vbeln,
 ii_vbrp      TYPE TABLE OF tt_vbrp,
 ii_kna1      TYPE TABLE OF tt_kna1,
 i_zadvmuth1  TYPE TABLE OF  t_zadvmuth1,
 ii_del       TYPE TABLE OF tt_del.


DATA:
 ww_vbeln     TYPE tt_vbeln,
 ww_vbrp      TYPE tt_vbrp,
 ww_kna1      TYPE tt_kna1,
 wa_zadvmuth1 TYPE t_zadvmuth1,
 ww_del       TYPE tt_del.

DATA:
 v_lcno LIKE zadvmuth1-lcno.


*DATA fname TYPE rs38l_fnam.
*----------------------------------------------------------------------*
*                       Selection Screen                               *
*----------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-t01.

SELECT-OPTIONS:
 s_vbeln FOR vbrk-vbeln MATCHCODE OBJECT vmcf NO-EXTENSION NO INTERVALS,
 s_date  FOR vbrk-fkdat NO-EXTENSION NO INTERVALS,
 s_ort01 FOR  t001-ort01 NO-EXTENSION NO INTERVALS.

PARAMETERS:      p_c1 AS CHECKBOX.

SELECTION-SCREEN END OF BLOCK blk.

LOAD-OF-PROGRAM.

  CLEAR : wa_bill.
  REFRESH : i_bill.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynnr.

*AT SELECTION-SCREEN ON VALUE-REQUEST FOR s_vbeln-low.
*
*  SELECT vbeln
*           fkdat
*           kunag
*           netwr
*           waerk
*       FROM vbrk
*       INTO CORRESPONDING FIELDS OF TABLE ii_vbeln
*      WHERE fkart IN ('ZF50','ZF51', 'ZF52', 'ZF53')
*        and VBELN IN S_VBELN.
*
*  IF NOT ii_vbeln IS INITIAL.
*    SELECT vbeln
*           arktx
*           fkimg
*           vrkme
*      FROM vbrp
*      INTO CORRESPONDING FIELDS OF TABLE ii_vbrp
*       FOR ALL ENTRIES IN ii_vbeln
*     WHERE vbeln EQ ii_vbeln-vbeln
*       AND posnr EQ '10'.
*
*    SELECT kunnr
*           name1
*      INTO TABLE ii_kna1
*      FROM kna1
*       FOR ALL ENTRIES IN ii_vbeln
*     WHERE kunnr EQ ii_vbeln-kunag.
*
*  ENDIF.
*
*  LOOP AT ii_vbeln INTO ww_vbeln.
**    READ TABLE it_vbrp INTO wa_vbrp WITH KEY vbeln = wa_vbeln-vbeln.
**    IF sy-subrc IS INITIAL.
**      MOVE wa_vbrp-arktx TO wa_vbeln-arktx.
**      MOVE wa_vbrp-fkimg TO wa_vbeln-fkimg.
**      MOVE wa_vbrp-vrkme TO wa_vbeln-vrkme.
**    ENDIF.
*    READ TABLE ii_kna1 INTO ww_kna1 WITH KEY kunnr = ww_vbeln-kunag.
*    IF sy-subrc IS INITIAL.
*      MOVE ww_kna1-name1 TO ww_vbeln-name1.
*    ENDIF.
*    MODIFY ii_vbeln FROM ww_vbeln.
*  ENDLOOP.
***--Obtaining already assigned Billing Document Numbers
*  SELECT vbeln
*         fkdat
*    FROM zadvmuth
*    INTO TABLE ii_del.
***--Deleting NOT assigned billing documents from i_vbeln
***--to display only attached billing Documents
*  LOOP AT ii_vbeln INTO ww_vbeln.
*    READ TABLE ii_del INTO ww_del WITH KEY vbeln = ww_vbeln-vbeln.
*    IF sy-subrc IS NOT INITIAL.
*      DELETE ii_vbeln.
*    ENDIF.
*  ENDLOOP.
**
*  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
*    EXPORTING
*      retfield        = 'VBELN'
*      dynpprog        = v_repid
*      dynpnr          = v_dynnr
*      dynprofield     = 'S_VBELN-LOW'
*      window_title    = 'Billing Documents Numbers'
*      value_org       = 'S'
*    TABLES
*      value_tab       = ii_vbeln
*    EXCEPTIONS
*      parameter_error = 1
*      no_values_found = 2
*      OTHERS          = 3.
*  IF sy-subrc <> 0.
*    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
*            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
*  ENDIF.
*
*   ii_vbeln1[] = ii_vbeln[].
*
*CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
*  EXPORTING
*    RETFIELD               = 'VBELN'
**   PVALKEY                = ' '
*    DYNPPROG               = v_repid
*    DYNPNR                 = v_dynnr
*    DYNPROFIELD            = 'S_VBELN-HIGH'
**   STEPL                  = 0
*    WINDOW_TITLE           = 'Billing Documents Numbers'
**   VALUE                  = ' '
*   VALUE_ORG              = 'S'
**   MULTIPLE_CHOICE        = ' '
**   DISPLAY                = ' '
**   CALLBACK_PROGRAM       = ' '
**   CALLBACK_FORM          = ' '
**   MARK_TAB               =
** IMPORTING
**   USER_RESET             =
*  TABLES
*    VALUE_TAB              = ii_vbeln1
**   FIELD_TAB              =
**   RETURN_TAB             =
**   DYNPFLD_MAPPING        =
** EXCEPTIONS
**   PARAMETER_ERROR        = 1
**   NO_VALUES_FOUND        = 2
**   OTHERS                 = 3
*          .
*IF SY-SUBRC <> 0.
** MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
**         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*ENDIF.
*
*----------------------------------------------------------------------*
*                      Start of Selection                              *
*----------------------------------------------------------------------*
START-OF-SELECTION.

  SELECT *
    FROM zadvmuth
    INTO TABLE i_bill
   WHERE vbeln IN s_vbeln.

*SELECT SINGLE  BUKRS INTO V_BUKRS FROM VBRK
*          WHERE VBELN IN S_VBELN.
  SELECT SINGLE lcno
         INTO v_lcno
         FROM zadvmuth1
         WHERE vbeln EQ s_vbeln-low.


****lcno
  SELECT vbeln
         lcno
         zboedt
         FROM zadvmuth1
         INTO TABLE i_zadvmuth1
         FOR ALL ENTRIES IN i_bill
         WHERE vbeln = i_bill-vbeln.


  LOOP AT i_zadvmuth1 INTO wa_zadvmuth1.

*  READ TABLE I_ZADVMUTH1 INTO WA_ZADVMUTH1 WITH KEY VBELN = WA_ZADVMUTH1-VBELN
*                                                     lcno = v_lcno.
    IF wa_zadvmuth1-lcno NE v_lcno.
*   if not sy-subrc is initial.
      MESSAGE 'LC Number is not same in the Billing DOCUMENTS ENTERED' TYPE 'E'.
      LEAVE TO CURRENT TRANSACTION.
*     WRITE : 'LC Number is not same in the Billing DOCUMENTS ENTERED'.
    ENDIF.

  ENDLOOP.

*----------------------------------------------------------------------*
*                      End of Selection                                *
*----------------------------------------------------------------------*
END-OF-SELECTION.

**       MOVE  text-001 TO V_FMNAME.

  IF sy-tcode = 'ZBOEXC'.

    CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
      EXPORTING
        formname           = v_form
*       VARIANT            = ' '
*       DIRECT_CALL        = ' '
      IMPORTING
        fm_name            = v_fmname
      EXCEPTIONS
        no_form            = 1
        no_function_module = 2
        OTHERS             = 3.

    w_op-tddest = 'LP01'.
*    w_con-no_dialog  = 'X'.
    w_op-tdnewid    = 'X'.
    w_op-tdfinal    = 'X'.
*    w_op-tdnoprint  = 'X'.
    w_op-tdsuffix1  = 'LP01'.

    LOOP AT i_bill INTO wa_bill.

      IF sy-tabix = '1'.
        w_con-no_close = 'X'.

      ELSE.
        w_con-no_dialog  = 'X'.
        w_op-tddest = 'LP01'.
        w_con-no_open = 'X'.
      ENDIF.

      AT LAST.
        w_con-no_close = ''.
      ENDAT.


      CALL FUNCTION v_fmname  "'/1BCDWB/SF00000053'
        EXPORTING
         control_parameters         = w_con
         output_options             = w_op
          p_vbeln                    = wa_bill-vbeln
          s_date                     = s_date-low
          s_ort01                    = s_ort01-low
          p_c1                       = p_c1
       EXCEPTIONS
         formatting_error           = 1
         internal_error             = 2
         send_error                 = 3
         user_canceled              = 4
         OTHERS                     = 5
                .
      IF sy-subrc <> 0.
* Implement suitable error handling here
      ENDIF.
    ENDLOOP.
  ELSEIF sy-tcode = 'ZBOEXC2'.

    CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
      EXPORTING
        formname           = v_form1
*       VARIANT            = ' '
*       DIRECT_CALL        = ' '
      IMPORTING
        fm_name            = v_fmname
      EXCEPTIONS
        no_form            = 1
        no_function_module = 2
        OTHERS             = 3.

    w_op-tddest = 'LP01'.
*    w_con-no_dialog  = 'X'.
    w_op-tdnewid    = 'X'.
    w_op-tdfinal    = 'X'.
*    w_op-tdnoprint  = 'X'.
    w_op-tdsuffix1  = 'LP01'.

    LOOP AT i_bill INTO wa_bill.

      IF sy-tabix = '1'.
        w_con-no_close = 'X'.

      ELSE.
        w_con-no_dialog  = 'X'.
        w_op-tddest = 'LP01'.
        w_con-no_open = 'X'.
      ENDIF.

      AT LAST.
        w_con-no_close = ''.
      ENDAT.

      CALL FUNCTION v_fmname   "'/1BCDWB/SF00000054'
        EXPORTING
          control_parameters = w_con
          output_options     = w_op
          p_vbeln            = wa_bill-vbeln
          s_date             = s_date-low
          s_ort01            = s_ort01-low
          p_c1               = p_c1
        EXCEPTIONS
          formatting_error   = 1
          internal_error     = 2
          send_error         = 3
          user_canceled      = 4
          OTHERS             = 5.
      IF sy-subrc <> 0.
* Implement suitable error handling here
      ENDIF.
    ENDLOOP.
  ENDIF.


*  CALL FUNCTION v_fmname
*    EXPORTING
**   ARCHIVE_INDEX              =
**   ARCHIVE_INDEX_TAB          =
**   ARCHIVE_PARAMETERS         =
**   CONTROL_PARAMETERS         =
**   MAIL_APPL_OBJ              =
**   MAIL_RECIPIENT             =
**   MAIL_SENDER                =
**   OUTPUT_OPTIONS             =
**   USER_SETTINGS              = 'X'
*      v_bukrs                    = v_bukrs
*      v_vbeln                    = s_vbeln-low
** IMPORTING
**   DOCUMENT_OUTPUT_INFO       =
**   JOB_OUTPUT_INFO            =
**   JOB_OUTPUT_OPTIONS         =
*    TABLES
*      i_bill                     = i_bill
** EXCEPTIONS
**   FORMATTING_ERROR           = 1
**   INTERNAL_ERROR             = 2
**   SEND_ERROR                 = 3
**   USER_CANCELED              = 4
**   OTHERS                     = 5
*            .
*  IF sy-subrc <> 0.
** MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
**         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*  ENDIF.
**
*ELSEIF SY-TCODE = 'ZBOE2'.
*
*
*  CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
*    EXPORTING
*      formname                 = v_form1
**     VARIANT                  = ' '
**     DIRECT_CALL              = ' '
*   IMPORTING
*     FM_NAME                  = v_fmname
*   EXCEPTIONS
*     NO_FORM                  = 1
*     NO_FUNCTION_MODULE       = 2
*     OTHERS                   = 3
*            .
*  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*  ENDIF.
*
*
*
*
*
*  CALL FUNCTION v_fmname
*    EXPORTING
**     ARCHIVE_INDEX              =
**     ARCHIVE_INDEX_TAB          =
**     ARCHIVE_PARAMETERS         =
**     CONTROL_PARAMETERS         =
**     MAIL_APPL_OBJ              =
**     MAIL_RECIPIENT             =
**     MAIL_SENDER                =
**     OUTPUT_OPTIONS             =
**     USER_SETTINGS              = 'X'
*      v_bukrs                    = V_BUKRS
*      v_vbeln                    = S_VBELN-LOW
**   IMPORTING
**     DOCUMENT_OUTPUT_INFO       =
**     JOB_OUTPUT_INFO            =
**     JOB_OUTPUT_OPTIONS         =
*    tables
*      i_bill                     = I_BILL
*   EXCEPTIONS
*     FORMATTING_ERROR           = 1
*     INTERNAL_ERROR             = 2
*     SEND_ERROR                 = 3
*     USER_CANCELED              = 4
*     OTHERS                     = 5
*            .
*  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*  ENDIF.

*ENDIF.
