*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_RV_CR_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  file_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE file_help INPUT.
  REFRESH i_help.
  REFRESH i_del.
  REFRESH i_zalno.

  SELECT zalno
    FROM zadlr
    INTO CORRESPONDING FIELDS OF TABLE i_del
   WHERE bukrs EQ v_bukrs
     AND znomo EQ '12'.

  SELECT zalno
         zflno
         zfldt
         zexdat
         maktx
         fkimg
         zradat
    FROM zadvmrh
    INTO CORRESPONDING FIELDS OF TABLE i_zalno
   WHERE zalno NE space
     and zlity eq 'DFIA'
     AND bukrs EQ v_bukrs.

  LOOP AT i_zalno INTO wa_zalno.
    DELETE i_zalno WHERE zradat NE '00000000'.
  ENDLOOP.


  LOOP AT i_zalno INTO wa_zalno.
    READ TABLE i_del INTO wa_del WITH KEY zalno = wa_zalno-zalno.
    IF sy-subrc IS INITIAL.
      DELETE i_zalno.
    ENDIF.
  ENDLOOP.

  LOOP AT i_zalno INTO wa_zalno.
    MOVE-CORRESPONDING wa_zalno TO wa_help.
    APPEND wa_help TO i_help.
    CLEAR : wa_zalno,
            wa_help.
  ENDLOOP.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZALNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'WA_ADVRH-ZALNO'
      window_title    = 'License Number'
      value_org       = 'S'
    TABLES
      value_tab       = i_help
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.


ENDMODULE.                 " file_help  INPUT

*&---------------------------------------------------------------------*
*&      Module  company_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE company_help INPUT.
  SELECT bukrs
      FROM zprofile
      INTO TABLE i_bukrs.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'V_BUKRS'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'V_BUKRS'
      window_title    = 'Company Profiles'
      value_org       = 'S'
    TABLES
      value_tab       = i_bukrs
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.
ENDMODULE.                 " company_help  INPUT
