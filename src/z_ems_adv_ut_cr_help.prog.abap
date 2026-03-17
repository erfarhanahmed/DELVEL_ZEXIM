*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_HELP .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  doc_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*module doc_help input.
*
*SELECT * FROM ZLICMAST
*         INTO TABLE I_ZLICMAST.
*CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
*  EXPORTING
**   DDIC_STRUCTURE         = ' '
*    retfield               = 'LITY'
**   PVALKEY                = ' '
*   DYNPPROG               = v_repid
*   DYNPNR                 = v_dynum
*   DYNPROFIELD            = 'WA_ZLICMAST-ZLICTY'
**   STEPL                  = 0
**   WINDOW_TITLE           =
**   VALUE                  = ' '
*   VALUE_ORG              = 'S'
**   MULTIPLE_CHOICE        = ' '
**   DISPLAY                = ' '
**   CALLBACK_PROGRAM       = ' '
**   CALLBACK_FORM          = ' '
**   MARK_TAB               =
** IMPORTING
**   USER_RESET             =
*  tables
*    value_tab              = I_ZLICMAST
**   FIELD_TAB              =
**   RETURN_TAB             =
**   DYNPFLD_MAPPING        =
** EXCEPTIONS
**   PARAMETER_ERROR        = 1
**   NO_VALUES_FOUND        = 2
**   OTHERS                 = 3
*          .
*IF sy-subrc <> 0.
** MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
**         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*ENDIF.
*
*endmodule.                 " doc_help  INPUT
