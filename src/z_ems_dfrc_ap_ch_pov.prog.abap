*----------------------------------------------------------------------*
***INCLUDE Z_EMS_DFRC_AP_CT_POV .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  application_help  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE application_help INPUT.
  refresh: i_apno,
           i_item1,
           i_item,
           i_f4help.
  SELECT zapno
         zdate
    INTO TABLE i_apno
    FROM zdfaph.
  CHECK sy-subrc IS INITIAL.
    SELECT zapno
           posnr
           maktx
           fkimg
      FROM zdfaphi
      INTO CORRESPONDING FIELDS OF TABLE i_item1
       FOR ALL ENTRIES IN i_apno
     WHERE zapno = i_apno-zapno.
  CHECK sy-subrc IS INITIAL.
  SORT I_ITEM1 BY zapno ASCENDING.

  LOOP AT i_item1.
     MOVE I_ITEM1-posnr TO v_posnr.
     MOVE I_ITEM1-maktx TO v_maktx.
     AT END OF ZAPNO.
        SUM.
*        V_TFKIMG = V_TFKIMG + I_ITEM1-FKIMG.
        MOVE I_ITEM1-ZAPNO TO WA_ITEM-ZAPNO.
        MOVE v_posnr TO WA_ITEM-POSNR.
        MOVE v_maktx TO WA_ITEM-MAKTX.
        MOVE I_ITEM1-FKIMG TO WA_ITEM-FKIMG.
        APPEND WA_ITEM TO I_ITEM.
     ENDAT.
     AT NEW ZAPNO.
        V_TFKIMG = 0.
     ENDAT.
  ENDLOOP.
  LOOP AT I_ITEM INTO WA_ITEM.
     READ TABLE I_APNO INTO WA_APNO WITH KEY ZAPNO = WA_ITEM-ZAPNO.
     IF SY-SUBRC IS INITIAL.
        MOVE WA_APNO-ZAPNO TO WA_F4HELP-ZAPNO.
        MOVE WA_APNO-ZDATE TO WA_F4HELP-ZDATE.
        MOVE WA_ITEM-MAKTX TO WA_F4HELP-MAKTX.
        MOVE WA_ITEM-FKIMG TO WA_F4HELP-FKIMG.
        APPEND WA_F4HELP TO I_F4HELP.
     ENDIF.
  ENDLOOP.
  CHECK sy-subrc IS INITIAL.
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZAPNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZDFAPH-ZAPNO'
      window_title    = 'DFRC Applications'
      value_org       = 'S'
    TABLES
      value_tab       = i_f4help
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.



ENDMODULE.                 " application_help  INPUT
