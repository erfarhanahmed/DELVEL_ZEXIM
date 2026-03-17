*----------------------------------------------------------------------*
***INCLUDE Z_EMS_DEPB_AP_CT_3000_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3000 INPUT.
  CASE ok_code.
*&---------------------------------------------------------------------*
*--save
*&---------------------------------------------------------------------*

    WHEN 'SAVE'.
      CLEAR: ok_code,
             wa_depbapi.
      MOVE sy-datum TO zdepbaph-zdate.
      MOVE v_bukrs TO zdepbaph-bukrs.
      LOOP AT i_dbtab INTO wa_dbtab.
        MOVE-CORRESPONDING wa_dbtab TO wa_depbapi.
        MOVE zdepbaph-zapno TO wa_depbapi-zapno.
        MOVE v_bukrs TO wa_depbapi-bukrs.
        APPEND wa_depbapi TO i_depbapi.
        CLEAR : wa_depbapi,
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
            'DEPB Application Created Successfully!'.
            CLEAR:  zdepbaph,
                    v_bukrs,
                    zdepbapi.
            REFRESH : i_dbtab,
                      i_depbapi.
            LEAVE TO SCREEN 0.
          ELSE.
            MESSAGE a037 WITH zdepbapi-zapno
            'DEPB Application Not Created'.

          ENDIF.
        ELSE.
          MESSAGE a037 WITH zdepbapi-zapno
          'DEPB Application Not Created'.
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
*--calculating total fob in inr and Total entitlement

      LOOP AT i_dbtab INTO wa_dbtab.
        zdepbaph-zfobusd = zdepbaph-zfobusd + wa_dbtab-zfobinr.
        zdepbaph-zdpent = zdepbaph-zdpent + wa_dbtab-zdpent.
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
*      IF zdepbaph-ztrans = 'X'.
*        MOVE 'Transferrable' to v_tran.
*      ELSE.
*        MOVE 'Not Transferrable' to v_tran.
*      ENDIF.


  ENDCASE.

ENDMODULE.                 " USER_COMMAND_3000  INPUT

*&---------------------------------------------------------------------*
*&      Module  EXIT_COMMAND  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_command INPUT.

  LEAVE TO SCREEN 0.

ENDMODULE.                 " EXIT_COMMAND  INPUT
*&---------------------------------------------------------------------*
*&      Module  update_dbtab  INPUT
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

**    IF zdbtab-zvalcap IS INITIAL.
**      zdbtab-zdpent = ( zdbtab-zfobinr * zdbtab-zdbrate ) / 100.
**    ELSE.
***    zdbtab-zdpent = ( zdbtab-zfobinr * zdbtab-zdbrate ) / 100.
**    zdbtab-zacent = zdbtab-ZDPENT - ( zdbtab-ZDPENT * zdbtab-zcut )
**                   / 100.
**    ENDIF.
*--If CUT is not entered then Actual DEPB Entitlement EQ DEPB
*--Entitlement.
    IF zdbtab-zcut IS INITIAL.
      zdbtab-zacent  = zdbtab-zdpent.
    ELSE.
*--If CUT is entered then Actual DEPB Entitlement EQ
*--DEPB Entitlement - CUT.
*      zdbtab-zacent = zdbtab-zdpent - zdbtab-zcut.
      zdbtab-zacent = zdbtab-zdpent - ( ( zdbtab-zdpent * zdbtab-zcut )
                      / 100 ).

    ENDIF.


    MODIFY i_dbtab FROM zdbtab INDEX depbtab-current_line.
    CLEAR : zdbtab.

  ENDIF.
ENDMODULE.                 " update_dbtab  INPUT
*&---------------------------------------------------------------------*
*&      Module  document_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE document_chk INPUT.
*--checking whether entered document is already used by another
*--DEPB Licence application
  SELECT SINGLE vbeln
           INTO v_vbeln
           FROM zdepbapi
          WHERE vbeln EQ zdbtab-vbeln.

*--error message if yes
  IF sy-subrc IS INITIAL.
    MESSAGE e037 WITH zdbtab-vbeln
    'Already used for DEPB Licence'.
  ELSE.
*--if not checking whether enter is valid in DEPB Scheme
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
             INTO CORRESPONDING FIELDS OF zdbtab
             FROM zadvmuth
            WHERE vbeln EQ zdbtab-vbeln
              AND zlity EQ 'DEPB'.

*--if not error message
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e037 WITH zdbtab-vbeln
      'Does Not Come DEPB Incentive Scheme'.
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

      SELECT SINGLE zdbrate
                    zpdgrp
                    zdbsno
                    zvalcap
               INTO (zdbtab-zdbrate,
                     zdbtab-zpdgrp,
                     zdbtab-zdbsno,
                     zdbtab-zvalcap)
               FROM zdepbsr
              WHERE matnr EQ zdbtab-matnr AND
                    ( validfr <= zdbtab-lexpdt AND
                      validto >= zdbtab-lexpdt ).

      IF sy-subrc IS NOT INITIAL.
* please check letexport date no match with depb master to get depb rate
*            message e067(zems).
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

ENDMODULE.                 " document_chk  INPUT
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
*&      Module  shipping_billdate_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE shipping_billdate_chk INPUT.
  IF zdbtab-zsbdat LT zdbtab-fkdat.
    MESSAGE e037 WITH
    'SB. Date Cannot Be Less Than Invoice Date'.
  ENDIF.

ENDMODULE.                 " shipping_billdate_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  zbfob_chk  INPUT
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
ENDMODULE.                 " zbfob_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  zcalc_cut  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE zcalc_cut INPUT.

  zdbtab-zacent = zdbtab-zdpent - ( zdbtab-zdpent * zdbtab-zcut ) / 100.

ENDMODULE.                 " zcalc_cut  INPUT
