*&---------------------------------------------------------------------*
*&  Include           Z_FMS_APPLICATIONI01
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  GET_CURSOR  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_cursor INPUT.
*--to get the cursor position--*
  GET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line
               AREA  tc_cursor-area.


ENDMODULE.                 " GET_CURSOR  INPUT
*&---------------------------------------------------------------------*
*&      Module  DOCUMENT_CHK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE document_chk INPUT.
*--checking whether entered document is already used by another
*--DEPB Licence application
  SELECT SINGLE vbeln
           INTO v_vbeln
           FROM zdepbapi
          WHERE vbeln EQ zdbtab-vbeln
            AND zlity EQ 'FMS'.

*--error message if yes
  IF sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdbtab-vbeln
    'Already used for FMS Licence'.
  ELSE.

* Check the country
    SELECT SINGLE zsland1 zbrcdt zbrcno
      FROM zadvmuth
      INTO (v_zsland, v_zbrcdt, v_zbrcno )
     WHERE vbeln EQ zdbtab-vbeln.
    IF sy-subrc EQ 0.
      SELECT SINGLE * FROM zcnty  INTO w_zcnty WHERE land1 EQ v_zsland.
      IF sy-subrc NE '0'.
        MESSAGE e037 WITH zdbtab-vbeln
        'Export invoice Country is not under FMS Scheme'.
      ENDIF.
      CLEAR : w_zcnty.
      IF v_zbrcdt IS INITIAL OR v_zbrcno IS INITIAL.
        MESSAGE e037 WITH zdbtab-vbeln
          'Export Invoice BRC details are not maintained'.
      ENDIF.

    ENDIF.

    SELECT SINGLE vbeln
                  zsbno
                  zsbdat
                  zrvdat
                  lexpdt
*                  matnr
*                  maktx
                  fkimg
                  meins
                  zbfob
                  zload
                  posnr
                  fkdat
                  zbrcno
                  zbrcdt
                  zairdat
                  zbldat
                  zbldat1
             INTO CORRESPONDING FIELDS OF zdbtab
             FROM zadvmuth
            WHERE vbeln EQ zdbtab-vbeln
              AND zalno EQ 'FMS'"Added for Checking Value on 6/6/13
              AND bukrs EQ v_bukrs."Added for Checking Value on 6/6/13
    "Added for Checking Value on 6/6/13
*--if not error message
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037 WITH zdbtab-vbeln
      'Export invoice is not under FMS Scheme'.
    ELSE.

*--getting material number and description
      SELECT SINGLE matnr
                    maktx
               FROM zmatdesc
               INTO (zdbtab-matnr, zdbtab-maktx)
              WHERE vbeln EQ zdbtab-vbeln.

*--if yes selecting other details
      SELECT SINGLE waerk
               FROM vbrk
               INTO zdbtab-waers
              WHERE vbeln EQ zdbtab-vbeln.

*--selecting data from material master of add on package
      SELECT SINGLE zpdgrp
                    zdbsno
*                    zvalcap
                    matgrp
               INTO CORRESPONDING FIELDS OF zdbtab
               FROM zmmast
              WHERE matnr EQ zdbtab-matnr.

* Get the FMS rate from master
      IF NOT zdbtab-zairdat IS INITIAL.
        SELECT SINGLE fmsr
            FROM zfms
            INTO zdbtab-zdbrate
          WHERE datab <= zdbtab-zairdat
            AND datbi >= zdbtab-zairdat .
        IF sy-subrc IS NOT INITIAL.
          MESSAGE e067(zems).
        ENDIF.
      ENDIF.
      IF zdbtab-zbldat IS NOT INITIAL.
        SELECT SINGLE fmsr
          FROM zfms
          INTO zdbtab-zdbrate
        WHERE datab <= zdbtab-zbldat
          AND datbi >= zdbtab-zbldat.
        IF sy-subrc IS NOT INITIAL.
          MESSAGE e067(zems).
        ENDIF.
      ENDIF.
    ENDIF.

  ENDIF.            "IF NOT sy-subrc IS INITIAL



*--FOR OBTAINING EXCHANGE RATE FROM MASTER
  IF NOT zdbtab-waers IS INITIAL.
    IF zdbtab-kurrf IS INITIAL.
      CLEAR : it_exch,
              wa_exch.
      SELECT vfrdt
             exleo
        FROM zexmast
        INTO TABLE it_exch
       WHERE curr = zdbtab-waers
         AND vfrdt LE sy-datum.

      IF sy-subrc IS INITIAL.
        IF NOT it_exch IS INITIAL.
          SORT it_exch BY vfrdt DESCENDING.
          READ TABLE it_exch INTO wa_exch INDEX 1.
          MOVE wa_exch-exleo TO zdbtab-kurrf.
        ENDIF.
      ELSE.
*--TO GET EXCHANGE RATE FROM STANDARD SAP
        CLEAR : it_exch,
                wa_exch.
        DATA  v_date1(10).
        DATA v_fin(8) TYPE c.
        DATA v_apdt TYPE sy-datum.

        MOVE sy-datum TO v_apdt.
        SELECT gdatu
               ukurs
          FROM tcurr
          INTO TABLE it_exch_t
         WHERE kurst = 'M'
           AND fcurr = zdbtab-waers
           AND tcurr = 'INR'.
*           AND GDATU EQ V_DATE.

        LOOP AT it_exch_t INTO wa_exch_t.
          CALL FUNCTION 'CONVERSION_EXIT_INVDT_OUTPUT'
            EXPORTING
              input  = wa_exch_t-gdatu
            IMPORTING
              output = v_date1.

          CONCATENATE v_date1+6(4) v_date1+3(2) v_date1+0(2)
          INTO v_fin.
          MOVE v_fin TO wa_exch-vfrdt.
          MOVE wa_exch_t-ukurs TO wa_exch-exleo.
          APPEND wa_exch TO it_exch.
          CLEAR wa_exch.
        ENDLOOP.

        IF NOT it_exch IS INITIAL.
          DELETE it_exch WHERE vfrdt GT v_apdt.
          SORT it_exch BY vfrdt DESCENDING.
          READ TABLE it_exch INTO wa_exch INDEX 1.
          MOVE wa_exch-exleo TO zdbtab-kurrf.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.

  IF NOT zdbtab-kurrf IS INITIAL.
    zdbtab-zfobinr = zdbtab-zbfob * zdbtab-kurrf.
    IF NOT zdbtab-fkimg IS INITIAL.
      zdbtab-zfobuom = zdbtab-zfobinr / zdbtab-fkimg.
    ENDIF.
    zdbtab-zdpent = ( zdbtab-zfobinr * zdbtab-zdbrate ) / 100.
    IF zdbtab-zcut IS INITIAL.
      zdbtab-zacent  = zdbtab-zdpent.
    ELSE.
      zdbtab-zacent = zdbtab-zdpent - ( ( zdbtab-zdpent * zdbtab-zcut )
                      / 100 ).
    ENDIF.

  ENDIF.


  DESCRIBE TABLE i_dbtab LINES v_lines.
  IF v_lines < depbtab-current_line.
    IF NOT i_dbtab[] IS INITIAL.
      READ TABLE i_dbtab INTO wa_dbtab WITH
                                 KEY vbeln  = zdbtab-vbeln.
      IF sy-subrc IS INITIAL.
        MESSAGE e037(zems) WITH zdbtab-vbeln
        'Billing Document Already Entered'.
      ENDIF.
    ENDIF.
  ELSE.
    READ TABLE i_dbtab INTO wa_dbtab INDEX
                            depbtab-current_line.
    IF zdbtab-vbeln NE wa_dbtab-vbeln.
      READ TABLE i_dbtab INTO zdbtab WITH KEY
                                  vbeln = zdbtab-vbeln.
      IF sy-subrc IS INITIAL.
        MESSAGE e037(zems) WITH zdbtab-vbeln
        'Billing Document Already Entered'.
      ENDIF.
    ENDIF.

  ENDIF.


ENDMODULE.                 " DOCUMENT_CHK  INPUT
*&---------------------------------------------------------------------*
*&      Module  SHIPPING_BILLDATE_CHK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE shipping_billdate_chk INPUT.
  IF zdbtab-zsbdat LT zdbtab-fkdat.
    MESSAGE e037 WITH
    'SB. Date Cannot Be Less Than Invoice Date'.
  ENDIF.


ENDMODULE.                 " SHIPPING_BILLDATE_CHK  INPUT
*&---------------------------------------------------------------------*
*&      Module  ZBFOB_CHK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE zbfob_chk INPUT.
  IF NOT zdbtab-vbeln IS INITIAL.
    SELECT SINGLE zbinv
             FROM zadvmuth
             INTO v_zbinv
            WHERE vbeln = zdbtab-vbeln.
    IF zdbtab-zbfob GT v_zbinv.
      MESSAGE e053(zems).
      CLEAR v_zbinv.
    ENDIF.
  ENDIF.

ENDMODULE.                 " ZBFOB_CHK  INPUT
*&---------------------------------------------------------------------*
*&      Module  ZCALC_CUT  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE zcalc_cut INPUT.
  zdbtab-zacent = zdbtab-zdpent - ( zdbtab-zdpent * zdbtab-zcut ) / 100.

ENDMODULE.                 " ZCALC_CUT  INPUT
*&---------------------------------------------------------------------*
*&      Module  UPDATE_DBTAB  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_dbtab INPUT.
  DESCRIBE TABLE i_dbtab LINES v_lines.

  IF v_lines < depbtab-current_line.
    zdbtab-posnr = zdbtab-posnr / 10.
    zdbtab-zitem = v_lines + 1.

    APPEND zdbtab TO i_dbtab.
    CLEAR zdbtab.
  ELSE.
    MODIFY i_dbtab FROM zdbtab INDEX depbtab-current_line.
    CLEAR : zdbtab.

  ENDIF.

ENDMODULE.                 " UPDATE_DBTAB  INPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
  CASE ok_code.
*&---------------------------------------------------------------------*
*--save
*&---------------------------------------------------------------------*

    WHEN 'SAVE'.
      CLEAR: ok_code,
              wa_depbapi.
      MOVE : sy-datum TO zdepbaph-zdate,
             v_bukrs  TO zdepbaph-bukrs,
             'FMS'   TO zdepbaph-zlity.

      v_bukrs1 = v_bukrs." Created on 31/5/13
*      select ZSPEX from ZADVMUTH INTO v_ZSPEX WHERE.

      LOOP AT i_dbtab INTO wa_dbtab.
*        select SINGLE ZSPEX from ZADVMUTH INTO v_SPEX WHERE vbeln = wa_dbtab-vbeln.
*          if v_spex is NOT INITIAL .
*            wa_dbtab-KURRF = v_spex.
*            ENDIF.
        MOVE-CORRESPONDING wa_dbtab TO wa_depbapi.
        MOVE zdepbaph-zapno TO wa_depbapi-zapno.
        MOVE v_bukrs TO wa_depbapi-bukrs.
        MOVE  'FMS' TO wa_depbapi-zlity.
        APPEND wa_depbapi TO i_depbapi.
        CLEAR : wa_depbapi,v_spex,
                wa_dbtab.
      ENDLOOP.
      CLEAR: zdepbaph-zfobusd,
             zdepbaph-zdpent.


      LOOP AT i_dbtab INTO wa_dbtab.
        zdepbaph-zfobusd = zdepbaph-zfobusd + wa_dbtab-zfobinr.
        zdepbaph-zdpent = zdepbaph-zdpent + wa_dbtab-zdpent.
      ENDLOOP.

      IF NOT i_depbapi IS INITIAL.
        INSERT zdepbaph.
        IF sy-subrc IS INITIAL.
          INSERT zdepbapi FROM TABLE i_depbapi.
          IF sy-subrc IS INITIAL.
            MESSAGE s037 WITH zdepbaph-zapno
            'FMS Export Application Created Successfully!'.
            CLEAR:  zdepbaph,
*                    v_bukrs, "commented on 31/5/13
                    zdepbapi.
            REFRESH : i_dbtab,
                      i_depbapi.
            LEAVE TO SCREEN 0.
          ELSE.
            MESSAGE a037 WITH zdepbapi-zapno
            'FMS Export Application Not Created'.

          ENDIF.
        ELSE.
          MESSAGE a037 WITH zdepbapi-zapno
          'FMS Export Application Not Created'.
        ENDIF.
      ELSE.
        MESSAGE e037 WITH
        'No Billing Document Attached'.
      ENDIF.      "IF NOT I_DEPBAPI IS INITIAL
*&---------------------------------------------------------------------*
*--back
*&---------------------------------------------------------------------*

    WHEN 'BACK'.
      CLEAR ok_code.
      CLEAR v_zbinv.
      LEAVE TO SCREEN 0.

*&---------------------------------------------------------------------*
*--enter
*&---------------------------------------------------------------------*
    WHEN 'ENTER'.

*--for port description
      SELECT SINGLE zdesc
               INTO zetport-zdesc
               FROM zetport
              WHERE zport EQ zdepbaph-zport.
      CLEAR: zdepbaph-zfobusd,
             zdepbaph-zdpent.


             SELECT VBELN
                   POSNR
                   PARVW
                   KUNNR
                   LAND1 from vbpa INTO TABLE i_vbpa FOR ALL ENTRIES IN i_dbtab
                 WHERE vbeln = i_dbtab-vbeln and
*                       posnr = i_dbtab-posnr
                         parvw = 'WE'.

           READ TABLE i_vbpa INTO wa_vbpa INDEX 1.
          select SINGLE FMS from ZCNTY INTO v_fms WHERE LAND1 = wa_vbpa-land1.

*--calculating total fob in inr and Total entitlement

      LOOP AT i_dbtab INTO wa_dbtab.
          select SINGLE ZSPEX from ZADVMUTH INTO v_SPEX WHERE vbeln = wa_dbtab-vbeln.
          if v_spex is NOT INITIAL .
            wa_dbtab-KURRF = v_spex.
            ENDIF.
        wa_dbtab-ZFOBINR =    wa_dbtab-ZBFOB * wa_dbtab-KURRF.

        zdepbaph-zfobusd = zdepbaph-zfobusd + wa_dbtab-zfobinr.
        zdepbaph-zdpent = zdepbaph-zdpent + wa_dbtab-zdpent.
               if wa_dbtab-ZDBRATE is INITIAL.
         zdepbaph-zdpent = ( v_fms * wa_dbtab-zfobinr ) / 100.
         wa_dbtab-ZDBRATE = v_fms.
         wa_dbtab-zdpent = ( v_fms * wa_dbtab-zfobinr ) / 100.
         ZDBTAB-ZDBRATE = v_fms.
         ZDBTAB-ZDPENT = ( v_fms * wa_dbtab-zfobinr ) / 100.
*         zdepbaph-ZDBRATE = v_fms.
*         wa_dbtab-ZFOBINR = zdepbaph-zdpent.
         modify  i_dbtab FROM wa_dbtab INDEX sy-tabix.
         else.
           modify  i_dbtab FROM wa_dbtab INDEX sy-tabix.
        ENDIF.
      ENDLOOP.
*&---------------------------------------------------------------------*
*--cut
*&---------------------------------------------------------------------*

    WHEN 'CUT'.
      LOOP AT i_dbtab INTO zdbtab WHERE sel = 'X'.
        DELETE i_dbtab.
      ENDLOOP.

*&---------------------------------------------------------------------*
*--tran
*&---------------------------------------------------------------------*
    WHEN 'TRAN'.
*      IF zfmsaph-ztrans = 'X'.
*        MOVE 'Transferrable' to v_tran.
*      ELSE.
*        MOVE 'Not Transferrable' to v_tran.
*      ENDIF.


  ENDCASE.

ENDMODULE.                 " USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*&      Module  DOCUMENT_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE document_help INPUT.
*--getting the invoice from export fullfilment table for
*--that particular company code
*Added on 31/5/13
  DATA: i_zdepbapi TYPE TABLE OF zdepbapi,"Added on 4/6/13
        w_zdepbapi TYPE zdepbapi.
  v_repid = sy-repid.
  v_dynum = sy-dynnr.
  GET PARAMETER ID 'BUK' FIELD v_bukrs.
*Code Ended
  FREE : i_zcnty, w_zcnty, w_vbeln, i_vbeln.
  SELECT vbeln
         maktx
         fkimg
         zlity "Added for FMS/FPS on 4/6/13
         meins
         netwr
         zsland1
         zbrcdt
         zbrcno
    FROM zadvmuth
    INTO CORRESPONDING FIELDS OF TABLE i_vbeln
   WHERE bukrs EQ v_bukrs
    AND  zalno EQ 'FMS'."Added for FMS/FPS on 6/6/13
  IF i_vbeln[] IS NOT INITIAL.
*    DELETE i_vbeln WHERE zbrcdt IS INITIAL
*                     AND zbrcno IS INITIAL.
* Added to delete the invoice no where application created for it
    SELECT *
      INTO TABLE i_zdepbapi
      FROM zdepbapi
      FOR ALL ENTRIES IN i_vbeln
      WHERE vbeln EQ i_vbeln-vbeln
      AND bukrs EQ v_bukrs.
*      AND zlity EQ 'FMS'.

    LOOP AT i_vbeln INTO w_vbeln.
      v_count = sy-tabix.
      READ TABLE i_zdepbapi INTO w_zdepbapi
                            WITH KEY vbeln =  w_vbeln-vbeln.
      IF sy-subrc EQ 0.
        DELETE i_vbeln INDEX v_count.
      ENDIF.
    ENDLOOP.
* Code Ended

    SELECT * FROM zcnty
    INTO TABLE i_zcnty.
    LOOP AT i_zcnty INTO w_zcnty.
      w_vbeln-flag = 'X'.
      MODIFY i_vbeln FROM w_vbeln TRANSPORTING flag WHERE zsland1 = w_zcnty-land1.
    ENDLOOP.
    DELETE i_vbeln WHERE flag = space.
  ENDIF.


  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'VBELN'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZDBTAB-VBELN'
      window_title    = 'Billing Documents Numbers'
      value_org       = 'S'
    TABLES
      value_tab       = i_vbeln
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.



ENDMODULE.                 " DOCUMENT_HELP  INPUT
*&---------------------------------------------------------------------*
*&      Module  APPLICATION_HELP  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE application_help INPUT.
*added on 31/5/13
  v_repid = sy-repid.
  v_dynum = sy-dynnr.
  GET PARAMETER ID 'BUK' FIELD v_bukrs.
*Code Ended
  SELECT zapno
          zdate
          zdpent
     FROM zdepbaph
     INTO TABLE i_apno
    WHERE bukrs EQ v_bukrs
      AND zlity EQ 'FMS'.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ZAPNO'
      dynpprog        = v_repid
      dynpnr          = v_dynum
      dynprofield     = 'ZDEPBAPH-ZAPNO'
      window_title    = 'DEPB Appliction Numbers'
      value_org       = 'S'
    TABLES
      value_tab       = i_apno
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.

ENDMODULE.                 " APPLICATION_HELP  INPUT
*&---------------------------------------------------------------------*
*&      Module  APPLICATION_CHK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE application_chk INPUT.

  SELECT SINGLE zapno
            INTO zdepbaph-zapno
            FROM zdepbaph
           WHERE zapno EQ zdepbaph-zapno
           AND   zlity EQ 'FMS'.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdepbaph-zapno
    'Application Does Not Exists'.
  ENDIF.

ENDMODULE.                 " APPLICATION_CHK  INPUT
*&---------------------------------------------------------------------*
*&      Module  FILE_CHK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE file_chk INPUT.
  SELECT SINGLE zflno
           INTO zdepbaph-zflno
           FROM zdepbaph
          WHERE zflno EQ zdepbaph-zflno
           AND  zlity EQ 'FMS'.
  IF sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdepbaph-zflno
    'File Number Aleady Exists'.
  ENDIF.
ENDMODULE.                 " FILE_CHK  INPUT
*&---------------------------------------------------------------------*
*&      Module  GET_PORT_DESC  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_port_desc INPUT.
  SELECT SINGLE zdesc
         FROM zetport
         INTO zetport-zdesc
        WHERE zport EQ zdepbaph-zport.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdepbaph-zport
    'Please Enter a Valid Port'.
  ENDIF.


ENDMODULE.                 " GET_PORT_DESC  INPUT
*&---------------------------------------------------------------------*
*&      Module  DOCUMENT_CHK_CH  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE document_chk_ch INPUT.
*--checking whether entered document is already used by another
*--DEPB Licence application
  SELECT SINGLE vbeln
           INTO v_vbeln
           FROM zdepbapi
          WHERE vbeln EQ zdbtab-vbeln
            AND zapno EQ zdepbapi-zapno
            AND bukrs EQ v_bukrs
            AND zlity EQ 'FMS'.
*--error message if yes
  IF sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdbtab-vbeln
    'Already used for FMS Licence'.
  ELSE.

    SELECT SINGLE zsland1 zbrcdt zbrcno
       FROM zadvmuth
       INTO (v_zsland, v_zbrcdt, v_zbrcno )
      WHERE vbeln EQ zdbtab-vbeln.
    IF sy-subrc EQ 0.
      SELECT SINGLE * FROM zcnty  INTO w_zcnty WHERE land1 EQ v_zsland.
      IF sy-subrc NE '0'.
        MESSAGE e037 WITH zdbtab-vbeln
        'Export invoice Country is not under FMS Scheme'.
      ENDIF.
      CLEAR : w_zcnty.
      IF v_zbrcdt IS INITIAL OR v_zbrcno IS INITIAL.
        MESSAGE e037 WITH zdbtab-vbeln
          'Export Invoice BRC details are not maintained'.
      ENDIF.

    ENDIF.


*--if not checking whether enter is valid in DEPB Scheme
    SELECT SINGLE vbeln
                  posnr
                  fkdat
                  zsbno
                  zsbdat
                  zbrcno
                  zbrcdt
                  matnr
                  maktx
                  fkimg
                  meins
                  zbfob
                  zairdat
                  zbldat1
             INTO CORRESPONDING FIELDS OF zdbtab
             FROM zadvmuth
            WHERE vbeln EQ zdbtab-vbeln
              AND zalno EQ 'FMS'
              AND bukrs EQ v_bukrs.

*--if not error message
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037 WITH zdbtab-vbeln
      'Is Not Under FMS Scheme'.
    ELSE.
*--if yes selecting other details
      SELECT SINGLE waerk
               FROM vbrk
               INTO zdbtab-waers
              WHERE vbeln EQ zdbtab-vbeln.

      SELECT SINGLE zpdgrp
                    zdbsno
                    zvalcap
               INTO CORRESPONDING FIELDS OF zdbtab
               FROM zmmast
              WHERE matnr EQ zdbtab-matnr.

* Get the FMS rate from master
      IF NOT zdbtab-zairdat IS INITIAL.
        SELECT SINGLE fmsr
            FROM zfms
            INTO zdbtab-zdbrate
          WHERE datab <= zdbtab-zairdat
            AND datbi >= zdbtab-zairdat .
        IF sy-subrc IS NOT INITIAL.
          MESSAGE e067(zems).
        ENDIF.
      ELSEIF zdbtab-zbldat1 IS NOT INITIAL.
        SELECT SINGLE fmsr
          FROM zfms
          INTO zdbtab-zdbrate
        WHERE datab <= zdbtab-zbldat1
          AND datbi >= zdbtab-zbldat1.
        IF sy-subrc IS NOT INITIAL.
          MESSAGE e067(zems).
        ENDIF.
      ENDIF.

    ENDIF.            "IF NOT sy-subrc IS INITIAL
  ENDIF.          "IF sy-subrc IS INITIAL



  DESCRIBE TABLE i_dbtab LINES v_lines.
  IF v_lines < depbtab-current_line.
    IF NOT i_dbtab[] IS INITIAL.
      READ TABLE i_dbtab INTO wa_dbtab WITH
                                 KEY vbeln  = zdbtab-vbeln.
      IF sy-subrc IS INITIAL.
        MESSAGE e037(zems) WITH zdbtab-vbeln
        'Billing Document Already Entered'.
      ENDIF.
    ENDIF.
  ELSE.
    READ TABLE i_dbtab INTO wa_dbtab INDEX
                            depbtab-current_line.
    IF zdbtab-vbeln NE wa_dbtab-vbeln.
      READ TABLE i_dbtab INTO zdbtab WITH KEY
                                  vbeln = zdbtab-vbeln.
      IF sy-subrc IS INITIAL.
        MESSAGE e037(zems) WITH zdbtab-vbeln
        'Billing Document Already Entered'.
      ENDIF.
    ENDIF.

  ENDIF.

ENDMODULE.                 " DOCUMENT_CHK_CH  INPUT
*&---------------------------------------------------------------------*
*&      Module  UPDATE_DBTAB_CH  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_dbtab_ch INPUT.
  DESCRIBE TABLE i_dbtab LINES v_lines.

  IF v_lines < depbtab1-current_line.
    zdbtab-zitem = v_lines + 1.
    zdbtab-posnr = zdbtab-posnr / 10.
    APPEND zdbtab TO i_dbtab.
    CLEAR zdbtab.
  ELSE.
    zdbtab-zfobinr = zdbtab-zbfob * zdbtab-kurrf.
    IF zdbtab-fkimg IS NOT INITIAL.
      zdbtab-zfobuom = zdbtab-zfobinr / zdbtab-fkimg.
    ENDIF.
*--if value cap is less than fob per uom it is moved to capped value
*--if not fob per uom is moved to capped value
    IF NOT zdbtab-zvalcap IS INITIAL.
      IF zdbtab-zvalcap < zdbtab-zfobuom.
        zdbtab-zcapval = zdbtab-zvalcap.
        zdbtab-zdpent =
        ( zdbtab-zvalcap * zdbtab-fkimg * zdbtab-zdbrate ) / 100.
      ELSEIF zdbtab-zvalcap >= zdbtab-zfobuom.
        zdbtab-zcapval = zdbtab-zfobuom.
        zdbtab-zdpent =
        ( zdbtab-zfobuom * zdbtab-fkimg * zdbtab-zdbrate ) / 100.
      ENDIF.
      zdbtab-zacent =
        zdbtab-zdpent - ( zdbtab-zdpent * zdbtab-zcut ) / 100.
    ELSE.
      zdbtab-zcapval = zdbtab-zfobuom.
      zdbtab-zdpent = ( zdbtab-zfobinr * zdbtab-zdbrate ) / 100.
    ENDIF.        "if not zdbtab-valcap is initial

*--If CUT is not entered then Actual fms Entitlement EQ fms
*--Entitlement.
    IF zdbtab-zcut IS INITIAL.
      zdbtab-zacent  = zdbtab-zdpent.
    ENDIF.

    MODIFY i_dbtab FROM zdbtab INDEX depbtab1-current_line.
    CLEAR : zdbtab.

  ENDIF.





ENDMODULE.                 " UPDATE_DBTAB_CH  INPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0200  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0200 INPUT.
  CASE ok_code.

*----------------------------------------------------------------------*
*--save
*----------------------------------------------------------------------*

    WHEN 'SAVE'.
      CLEAR: ok_code,
             wa_depbapi.


*--looping the records in table control and appending them into
*--final internal table to update the database
      LOOP AT i_dbtab INTO wa_dbtab.
        MOVE-CORRESPONDING wa_dbtab TO wa_depbapi.
        MOVE zdepbaph-zapno TO wa_depbapi-zapno.
        MOVE v_bukrs TO wa_depbapi-bukrs.
        MOVE 'FMS' TO wa_depbapi-zlity.
        APPEND wa_depbapi TO i_depbapi.
        CLEAR : wa_depbapi,
                wa_dbtab.
      ENDLOOP.
      CLEAR: zdepbaph-zfobusd,
                zdepbaph-zdpent.

*--calculating the total fob claimed and entitlment claimed
      LOOP AT i_dbtab INTO wa_dbtab.
        zdepbaph-zfobusd = zdepbaph-zfobusd + wa_dbtab-zfobinr.
        zdepbaph-zdpent = zdepbaph-zdpent + wa_dbtab-zdpent.
      ENDLOOP.

      IF NOT i_dbtab IS INITIAL.
        UPDATE zdepbaph.
        IF sy-subrc IS INITIAL.
          MODIFY zdepbapi FROM TABLE i_depbapi.
          IF sy-subrc IS INITIAL.
            MESSAGE s037 WITH zdepbaph-zapno
            'Application Updated Successfully'.
            CLEAR :zdepbaph,
                   zdepbapi,
                   zetport-zdesc,
                   v_flag.
            REFRESH : i_dbtab,
                      i_depbapi.
*--releasing the lock
            CALL FUNCTION 'DEQUEUE_EYDAPNO'
              EXPORTING
                mode_zdepbaph = 'E'
                mandt         = sy-mandt
                zapno         = zdepbaph-zapno.

          ELSE.
            MESSAGE a037 WITH zdepbaph-zapno
            'Application Not Updated'.
          ENDIF.
        ELSE.
          MESSAGE a037 WITH zdepbaph-zapno
            'Application Not Updated'.
        ENDIF.
      ELSE.
        MESSAGE s037 WITH
        'Attach Billing Document'.
      ENDIF.
*----------------------------------------------------------------------*
*--back
*----------------------------------------------------------------------*


    WHEN 'BACK'.
      CLEAR ok_code.
      v_flag = c_0.
*--releasing the lock
      CALL FUNCTION 'DEQUEUE_EYDAPNO'
        EXPORTING
          mode_zdepbaph = 'E'
          mandt         = sy-mandt
          zapno         = zdepbaph-zapno.

      LEAVE TO SCREEN 0.


*----------------------------------------------------------------------*
*--enter
*----------------------------------------------------------------------*

    WHEN 'ENTER'.
*      data:v_FMS type  ZFMSPER.

      IF v_flag = c_0.
        v_flag = c_1.
        BREAK-POINT.
        SELECT SINGLE *
                 FROM zdepbaph
                 INTO zdepbaph
                WHERE zapno EQ zdepbaph-zapno
                  AND bukrs EQ v_bukrs
                  AND zlity EQ 'FMS'.
        IF sy-subrc IS INITIAL.

          SELECT *
            FROM zdepbapi
            INTO CORRESPONDING FIELDS OF TABLE i_dbtab
           WHERE zapno EQ zdepbaph-zapno
             AND bukrs EQ v_bukrs
             AND zlity EQ 'FMS'.

            SELECT VBELN
                   POSNR
                   PARVW
                   KUNNR
                   LAND1 from vbpa INTO TABLE i_vbpa FOR ALL ENTRIES IN i_dbtab
                 WHERE vbeln = i_dbtab-vbeln and
*                       posnr = i_dbtab-posnr
                         parvw = 'WE'.

           READ TABLE i_vbpa INTO wa_vbpa INDEX 1.
          select SINGLE FMS from ZCNTY INTO v_fms WHERE LAND1 = wa_vbpa-land1.










          SELECT SINGLE zdesc
                   INTO zetport-zdesc
                   FROM zetport
                  WHERE zport EQ zdepbaph-zport.

          DESCRIBE TABLE i_dbtab LINES v_tlines.
*--seting the lock
          CALL FUNCTION 'ENQUEUE_EYDAPNO'
            EXPORTING
              mode_zdepbaph  = 'E'
              mandt          = sy-mandt
              zapno          = zdepbaph-zapno
            EXCEPTIONS
              foreign_lock   = 1
              system_failure = 2
              OTHERS         = 3.
          IF sy-subrc <> 0.
            MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                    WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
          ENDIF.

        ENDIF.
      ENDIF.

*--for port description
      CLEAR: zdepbaph-zfobusd,
             zdepbaph-zdpent.
*--calculating total fob in usd and entitlement

      LOOP AT i_dbtab INTO wa_dbtab.

                  select SINGLE ZSPEX from ZADVMUTH INTO v_SPEX WHERE vbeln = wa_dbtab-vbeln.
          if v_spex is NOT INITIAL .
            wa_dbtab-KURRF = v_spex.
            ENDIF.
        wa_dbtab-ZFOBINR =    wa_dbtab-ZBFOB * wa_dbtab-KURRF.
        zdepbaph-zfobusd = zdepbaph-zfobusd + wa_dbtab-zfobinr.
        zdepbaph-zdpent = zdepbaph-zdpent + wa_dbtab-zdpent.
        if wa_dbtab-ZDBRATE is INITIAL.
         zdepbaph-zdpent = ( v_fms * wa_dbtab-zfobinr ) / 100.
         wa_dbtab-ZDBRATE = v_fms.
         wa_dbtab-zdpent = ( v_fms * wa_dbtab-zfobinr ) / 100.
         ZDBTAB-ZDBRATE = v_fms.
         ZDBTAB-ZDPENT = ( v_fms * wa_dbtab-zfobinr ) / 100.
*         zdepbaph-ZDBRATE = v_fms.
*         wa_dbtab-ZFOBINR = zdepbaph-zdpent.
         modify  i_dbtab FROM wa_dbtab INDEX sy-tabix.
         else.
           modify  i_dbtab FROM wa_dbtab INDEX sy-tabix.
        ENDIF.
      ENDLOOP.


*----------------------------------------------------------------------*
*--clear
*----------------------------------------------------------------------*

    WHEN 'CLEAR'.
*--releasing the lock
      CALL FUNCTION 'DEQUEUE_EYDAPNO'
        EXPORTING
          mode_zdepbaph = 'E'
          mandt         = sy-mandt
          zapno         = zdepbaph-zapno.

*--clearing work areas and internal table and any variables
      CLEAR : zdepbaph,
              zdepbapi,
              v_flag,
              zetport-zdesc.
      REFRESH : i_dbtab.


*----------------------------------------------------------------------*
*--cut
*----------------------------------------------------------------------*
    WHEN 'CUT'.

      CALL FUNCTION 'POPUP_TO_CONFIRM'
        EXPORTING
          titlebar       = 'Confirmation'
          text_question  = 'Are You Sure Want to Delete the Record From Database'
          text_button_1  = 'Yes'(001)
          text_button_2  = 'No'(002)
        IMPORTING
          answer         = v_answer
        EXCEPTIONS
          text_not_found = 1
          OTHERS         = 2.
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.
      IF v_answer = c_one.
        LOOP AT i_dbtab INTO wa_dbtab WHERE sel = 'X'.
          MOVE-CORRESPONDING wa_dbtab TO wa_depbapi.
          APPEND wa_depbapi TO i_deltab.
          DELETE i_dbtab.
          CLEAR wa_dbtab.
          CLEAR wa_depbapi.
        ENDLOOP.

        DELETE  zdepbapi FROM TABLE i_deltab.
        REFRESH i_deltab.

      ENDIF.          "IF v_answer = 'X'

  ENDCASE.

ENDMODULE.                 " USER_COMMAND_0200  INPUT
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0300  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0300 INPUT.
  CASE ok_code.
*&---------------------------------------------------------------------*
*--save
*&---------------------------------------------------------------------*

*----------------------------------------------------------------------*
*--back
*----------------------------------------------------------------------*
    WHEN 'BACK'.
      CLEAR ok_code.
      v_flag = c_0.
*--releasing the lock
      CALL FUNCTION 'DEQUEUE_EYDAPNO'
        EXPORTING
          mode_zdepbaph = 'E'
          mandt         = sy-mandt
          zapno         = zdepbaph-zapno.

      LEAVE TO SCREEN 0.


*----------------------------------------------------------------------*
*--enter
*----------------------------------------------------------------------*
    WHEN 'ENTER'.

      IF v_flag = c_0.
        v_flag = c_1.
        SELECT SINGLE *
                 FROM zdepbaph
                 INTO zdepbaph
                WHERE zapno EQ zdepbaph-zapno
                  AND bukrs EQ v_bukrs
                  AND zlity EQ 'FMS'.
        IF sy-subrc IS INITIAL.

          SELECT *
            FROM zdepbapi
            INTO CORRESPONDING FIELDS OF TABLE i_dbtab
           WHERE zapno EQ zdepbaph-zapno
             AND bukrs EQ v_bukrs.

          SELECT SINGLE zdesc
                   INTO zetport-zdesc
                   FROM zetport
                  WHERE zport EQ zdepbaph-zport.

          DESCRIBE TABLE i_dbtab LINES v_tlines.
*--seting the lock
          CALL FUNCTION 'ENQUEUE_EYDAPNO'
            EXPORTING
              mode_zdepbaph  = 'E'
              mandt          = sy-mandt
              zapno          = zdepbaph-zapno
            EXCEPTIONS
              foreign_lock   = 1
              system_failure = 2
              OTHERS         = 3.
          IF sy-subrc <> 0.
            MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                    WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
          ENDIF.

        ENDIF.
      ENDIF.

*--for port description
      CLEAR: zdepbaph-zfobusd,
             zdepbaph-zdpent.
*--calculating total fob in usd and entitlement

      LOOP AT i_dbtab INTO wa_dbtab.
        zdepbaph-zfobusd = zdepbaph-zfobusd + wa_dbtab-zfobinr.
        zdepbaph-zdpent = zdepbaph-zdpent + wa_dbtab-zdpent.
      ENDLOOP.


*----------------------------------------------------------------------*
*--clear
*----------------------------------------------------------------------*

    WHEN 'CLEAR'.
*--releasing the lock
      CALL FUNCTION 'DEQUEUE_EYDAPNO'
        EXPORTING
          mode_zdepbaph = 'E'
          mandt         = sy-mandt
          zapno         = zdepbaph-zapno.

*--clearing work areas and internal table and any variables
      CLEAR : zdepbaph,
              zdepbapi,
              v_flag,
              zetport-zdesc.
      REFRESH : i_dbtab.


  ENDCASE.



ENDMODULE.                 " USER_COMMAND_0300  INPUT
*&---------------------------------------------------------------------*
*&      Module  APPLICATION_CHK_CH  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE application_chk_ch INPUT.
  SELECT SINGLE zapno
            FROM zdepbrvh
            INTO v_zapno
           WHERE zapno EQ zdepbaph-zapno
             AND bukrs EQ v_bukrs.
  IF sy-subrc IS INITIAL.
    MESSAGE e037 WITH v_zapno
    'Licence is already Received, No Changes Allowed'.
  ELSE.
    SELECT SINGLE zapno
             INTO zdepbaph-zapno
             FROM zdepbaph
            WHERE zapno EQ zdepbaph-zapno
              AND bukrs EQ v_bukrs
              AND zlity EQ 'FMS'.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037 WITH zdepbaph-zapno
      'Application Does Not Exists'.
    ENDIF.
  ENDIF.

ENDMODULE.                 " APPLICATION_CHK_CH  INPUT
*&---------------------------------------------------------------------*
*&      Module  FILE_CHK_CH  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE file_chk_ch INPUT.
  SELECT SINGLE zflno
            INTO zdepbaph-zflno
            FROM zdepbaph
           WHERE zflno EQ zdepbaph-zflno
            AND  zlity EQ 'FMS'.
  IF sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdepbaph-zflno
    'File Number Aleady Exists'.
  ENDIF.

ENDMODULE.                 " FILE_CHK_CH  INPUT
*&---------------------------------------------------------------------*
*&      Module  EXIT_COMMAND  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_command INPUT.
*--releasing the lock
  CALL FUNCTION 'DEQUEUE_EYDAPNO'
    EXPORTING
      mode_zdepbaph = 'E'
      mandt         = sy-mandt
      zapno         = zdepbaph-zapno.

  LEAVE TO SCREEN 0.


ENDMODULE.                 " EXIT_COMMAND  INPUT
