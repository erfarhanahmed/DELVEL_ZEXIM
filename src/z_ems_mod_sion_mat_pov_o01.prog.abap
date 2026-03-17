*----------------------------------------------------------------------*
***INCLUDE Z_EMS_MOD_SION_MAT_POV_O01 .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  matgrp_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE matgrp_help INPUT.

  lt_dynpfields-fieldname = 'WA_SION-BUKRS'.
  APPEND lt_dynpfields.
  CLEAR lt_dynpfields.
*function module to read values entered in the screen before any PAI
  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
      dyname               = 'Z_EMS_MOD_SION_CR_MAT'
      dynumb               = '3000'
    TABLES
      dynpfields           = lt_dynpfields
    EXCEPTIONS
      invalid_abapworkarea = 1
      invalid_dynprofield  = 2
      invalid_dynproname   = 3
      invalid_dynpronummer = 4
      invalid_request      = 5
      no_fielddescription  = 6
      invalid_parameter    = 7
      undefind_error       = 8
      double_conversion    = 9
      stepl_not_found      = 10
      OTHERS               = 11.
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

  READ TABLE lt_dynpfields WITH KEY fieldname = 'WA_SION-BUKRS'.
  IF sy-subrc EQ 0.
    MOVE lt_dynpfields-fieldvalue TO wa_sion-bukrs.
  ENDIF.
******************end of red dymp
  SELECT matgrp
         zdesc
    FROM zmgrp
    INTO TABLE i_matgrp
    WHERE bukrs EQ wa_sion-bukrs.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'MATGRP'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_SION-MATGRP'
      window_title    = 'Material Groups'
      value_org       = 'S'
    TABLES
      value_tab       = i_matgrp
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.


ENDMODULE.                 " matgrp_help  INPUT
*&---------------------------------------------------------------------*
*&      Module  MATGRP1-HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE matgrp1-help INPUT.

  lt_dynpfields-fieldname = 'WA_SION-BUKRS'.
  APPEND lt_dynpfields.
  CLEAR lt_dynpfields.

*function module to read values entered in the screen before any PAI
  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
      dyname               = 'Z_EMS_MOD_SION_CR_MAT'
      dynumb               = '3000'
    TABLES
      dynpfields           = lt_dynpfields
    EXCEPTIONS
      invalid_abapworkarea = 1
      invalid_dynprofield  = 2
      invalid_dynproname   = 3
      invalid_dynpronummer = 4
      invalid_request      = 5
      no_fielddescription  = 6
      invalid_parameter    = 7
      undefind_error       = 8
      double_conversion    = 9
      stepl_not_found      = 10
      OTHERS               = 11.
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

  READ TABLE lt_dynpfields WITH KEY fieldname = 'WA_SION-BUKRS'.
  IF sy-subrc EQ 0.
    MOVE lt_dynpfields-fieldvalue TO wa_sion-bukrs.
  ENDIF.
******************end of red dymp

  SELECT matgrp
         zdesc
    FROM zmgrp
    INTO TABLE i_matgrp
    WHERE bukrs EQ wa_sion-bukrs.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'MATGRP'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_SIONI-MATGRP'
      window_title    = 'Material Groups'
      value_org       = 'S'
    TABLES
      value_tab       = i_matgrp
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.


ENDMODULE.                 " MATGRP1-HELP  INPUT
*&---------------------------------------------------------------------*
*&      Module  SION_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE sion_help INPUT.
** Added by Ramchander Rao.K
  REFRESH lt_dynpfields.
  lt_dynpfields-fieldname = 'WA_SION-BUKRS'.
  APPEND lt_dynpfields.
  CLEAR lt_dynpfields.

*function module to read values entered in the screen before any PAI
  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
      dyname               = 'Z_EMS_MOD_SION_CR_MAT'
      dynumb               = '3000'
    TABLES
      dynpfields           = lt_dynpfields
    EXCEPTIONS
      invalid_abapworkarea = 1
      invalid_dynprofield  = 2
      invalid_dynproname   = 3
      invalid_dynpronummer = 4
      invalid_request      = 5
      no_fielddescription  = 6
      invalid_parameter    = 7
      undefind_error       = 8
      double_conversion    = 9
      stepl_not_found      = 10
      OTHERS               = 11.
  IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

  READ TABLE lt_dynpfields WITH KEY fieldname = 'WA_SION-BUKRS'.
  IF sy-subrc EQ 0.
    MOVE lt_dynpfields-fieldvalue TO wa_sion-bukrs.
  ENDIF.
******************end of red dymp
  IF sy-tcode EQ 'ZSNCR1'." OR
*     sy-tcode EQ 'ZSNCH1'.

    SELECT *
      FROM zsionh
      INTO CORRESPONDING FIELDS OF TABLE i_sion
      WHERE bukrs EQ wa_sion-bukrs.

    CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
      EXPORTING
        retfield        = 'ZSION'
        dynpprog        = v_repid
        dynpnr          = v_dynum
        dynprofield     = 'WA_SION-ZSION'
        window_title    = 'Sion Numbers'
        value_org       = 'S'
      TABLES
        value_tab       = i_sion
*        FIELD_TAB       = FTAB[]
      EXCEPTIONS
        parameter_error = 1
        no_values_found = 2
        OTHERS          = 3.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.
** Added By Ramchander Rao.K on 25.10.2010
  ELSEIF sy-tcode = 'ZSNCH1'.
    DATA : ftab TYPE STANDARD TABLE OF dfies WITH HEADER LINE.
    ftab-tabname = 'ZSIONH'.
    ftab-fieldname = 'ZSION'.
*    ftab-dynPfld = 'WA_SION-ZSION'.
    APPEND ftab.
    ftab-tabname = 'ZSIONH'.
    ftab-fieldname = 'MATNR'.
*    ftab-dynPfld = 'WA_SION-MATNR'.
    APPEND ftab.
    TYPES:BEGIN OF ty,
      field1 TYPE char01,
      field2 TYPE char05,
      END OF ty.

    DATA:it TYPE TABLE OF ty,
         wa TYPE ty,
         i_dyn TYPE TABLE OF dynpread,
         wa_dynn1 TYPE dynpread,
         li_index TYPE sy-tabix,
         lf_prg TYPE d020s-prog,
         lf_dynnr TYPE d020s-dnum,
         i_return TYPE TABLE OF ddshretval,
         wa_return TYPE ddshretval.


*    DATA : dy_map TYPE STANDARD TABLE OF dselc WITH HEADER LINE.
*
*    REFRESH dy_map.
*    dy_map-fldname = 'I_SION-ZSION'.
*    dy_map-dyfldname = 'WA_SION-ZSION'.
*    APPEND dy_map.
*    dy_map-fldname = 'I_SION-MATNR'.
*    dy_map-dyfldname = 'WA_SION-MATNR'.
*    APPEND dy_map.
*
*    DATA : BEGIN OF temp_f4  OCCURS 0,
*            zsion TYPE zsion,
*            matnr TYPE matnr,
*      END OF temp_f4.
    SELECT *   FROM zsionh
      INTO CORRESPONDING FIELDS OF TABLE i_sion
      WHERE bukrs EQ wa_sion-bukrs.

    LOOP AT i_sion ."INTO wa_sion.
      CALL FUNCTION 'CONVERSION_EXIT_MATN1_INPUT'
        EXPORTING
          input        = i_sion-matnr
        IMPORTING
          output       = i_sion-matnr
        EXCEPTIONS
          length_error = 1
          OTHERS       = 2.
      MODIFY i_sion TRANSPORTING matnr.
    ENDLOOP.
*    DATA : wa_sion LIKE LINE OF i_sion.
    CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
      EXPORTING
*        DDIC_STRUCTURE = 'ZSIONH'
        retfield        = 'ZSION'
        dynpprog        = v_repid
        dynpnr          = v_dynum
        dynprofield     = 'WA_SION-ZSION'
        window_title    = 'Sion Numbers'
        value_org       = 'S'
*        callback_program = sy-repid
      TABLES
        value_tab       = i_sion
*        field_tab       = ftab[]
*        dynpfld_mapping = dy_map
       return_tab     = i_return[]
      EXCEPTIONS
        parameter_error = 1
        no_values_found = 2
        OTHERS          = 3.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.
  ENDIF.
  READ TABLE i_return INTO wa_return INDEX 1.
  CHECK sy-subrc = 0.
  READ TABLE i_sion WITH KEY zsion = wa_return-fieldval.
  CHECK sy-subrc = 0.
  MOVE 'WA_SION-ZSION' TO wa_dynn1-fieldname.
  MOVE wa_return-fieldval TO  wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.
  break pmg-abap02.
*  MOVE 'WA_SION-MATNR' TO wa_dynn1-fieldname.
  MOVE wa_sion-matgrp TO wa_dynn1-fieldname.
*  MOVE i_sion-matnr TO wa_dynn1-fieldvalue.
  MOVE i_sion-matgrp TO wa_dynn1-fieldvalue.
  APPEND wa_dynn1 TO i_dyn.
  lf_prg = sy-repid.
  lf_dynnr = sy-dynnr.

  CALL FUNCTION 'DYNP_VALUES_UPDATE'
    EXPORTING
      dyname               = lf_prg
      dynumb               = lf_dynnr
    TABLES
      dynpfields           = i_dyn[]
    EXCEPTIONS
      invalid_abapworkarea = 01
      invalid_dynprofield  = 02
      invalid_dynproname   = 03
      invalid_dynpronummer = 04
      invalid_request      = 05
      no_fielddescription  = 06
      undefind_error       = 07.


ENDMODULE.                 " SION_HELP  INPUT

*{   INSERT         APDK901097                                        1
*&---------------------------------------------------------------------*
*&      Module  F4_MATNR  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE f4_matnr INPUT.
  DATA : BEGIN OF f4_matnr OCCURS 0,
          bukrs TYPE bukrs,
          matnr TYPE matnr,
          matgrp TYPE matkl,
    END OF f4_matnr.

  DATA : dynpread TYPE STANDARD TABLE OF dynpread WITH HEADER LINE.
  REFRESH dynpread.
  dynpread-fieldname = 'WA_SION-BUKRS'.
  APPEND dynpread.

  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
      dyname                               = sy-repid
      dynumb                               = sy-dynnr
     translate_to_upper                   = 'X'
*     REQUEST                              = ' '
*     PERFORM_CONVERSION_EXITS             = ' '
*     PERFORM_INPUT_CONVERSION             = ' '
*     DETERMINE_LOOP_INDEX                 = ' '
*     START_SEARCH_IN_CURRENT_SCREEN       = ' '
*     START_SEARCH_IN_MAIN_SCREEN          = ' '
*     START_SEARCH_IN_STACKED_SCREEN       = ' '
*     START_SEARCH_ON_SCR_STACKPOS         = ' '
*     SEARCH_OWN_SUBSCREENS_FIRST          = ' '
*     SEARCHPATH_OF_SUBSCREEN_AREAS        = ' '
    TABLES
      dynpfields                           = dynpread
   EXCEPTIONS
     invalid_abapworkarea                 = 1
     invalid_dynprofield                  = 2
     invalid_dynproname                   = 3
     invalid_dynpronummer                 = 4
     invalid_request                      = 5
     no_fielddescription                  = 6
     invalid_parameter                    = 7
     undefind_error                       = 8
     double_conversion                    = 9
     stepl_not_found                      = 10
     OTHERS                               = 11
            .
  IF sy-subrc = 0.
    READ TABLE dynpread WITH KEY fieldname = 'WA_SION-BUKRS'.
    IF sy-subrc = 0.
      SELECT bukrs matnr matgrp
         FROM zmmast
         INTO TABLE f4_matnr
         WHERE bukrs = dynpread-fieldvalue.
      IF sy-subrc = 0.
        CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
          EXPORTING
*           DDIC_STRUCTURE         = ' '
            retfield               = 'MATNR'
*           PVALKEY                = ' '
           dynpprog               = sy-repid
           dynpnr                 = sy-dynnr
           dynprofield            = 'WA_SION-MATNR'
*           STEPL                  = 0
*           WINDOW_TITLE           =
*           VALUE                  = ' '
           value_org              = 'S'
*           MULTIPLE_CHOICE        = ' '
*           DISPLAY                = ' '
*           CALLBACK_PROGRAM       = ' '
*           CALLBACK_FORM          = ' '
*           MARK_TAB               =
*         IMPORTING
*           USER_RESET             =
          TABLES
            value_tab              = f4_matnr
*           FIELD_TAB              =
*           RETURN_TAB             =
*           DYNPFLD_MAPPING        =
         EXCEPTIONS
           parameter_error        = 1
           no_values_found        = 2
           OTHERS                 = 3
                  .
        IF sy-subrc <> 0.
* MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
        ENDIF.

      ENDIF.

    ENDIF.
  ENDIF.



ENDMODULE.                 " F4_MATNR  INPUT

*}   INSERT
