*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_IM_CR_MAT_3003_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3003  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3003 INPUT.
  CASE ok_code.

*----------------------------------------------------------------------*
*--back
*----------------------------------------------------------------------*

    WHEN 'BACK'.
      CLEAR ok_code.
      CLEAR v_totqty.
      LOOP AT i_imtab INTO wa_imtab.
        v_totqty = wa_imtab-fkimg + v_totqty.
      ENDLOOP.

      IF v_totqty NE zadvimi-zrqty.
*--checking whether total entered quantity is same as delivered
*--quantity...if not error message is issued
        IF NOT i_imtab IS INITIAL.
          MESSAGE s037 WITH
         'Received Qty and Attached Qty Should be Same'(004).
        ELSE.
          LEAVE TO SCREEN 0.
        ENDIF.
      ELSE.
        PERFORM licence_tab_update.
        LEAVE TO SCREEN 0.
      ENDIF.


*----------------------------------------------------------------------*
*--when licence type is selected
*----------------------------------------------------------------------*
    WHEN 'LITY'.
      CLEAR ok_code.

*      READ TABLE i_imtab INTO wa_imtab INDEX tc_cursor-line.

*----------------------------------------------------------------------*
*---When enter is pressed
*----------------------------------------------------------------------*
    WHEN 'ENTER'.

*----------------------------------------------------------------------*
*---When details Button is pressed
*----------------------------------------------------------------------*
    WHEN 'TAX'.
      CLEAR ok_code.
      READ TABLE i_imtab  INTO zimtab INDEX tc_cursor-line.
      IF sy-subrc IS INITIAL.
        CALL SCREEN 3004 STARTING AT 35 1 ENDING AT 102 12.
      ENDIF.


  ENDCASE.

ENDMODULE.                 " USER_COMMAND_3003  INPUT
*&---------------------------------------------------------------------*
*&      Module  UPDATE_LICTAB  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE update_lictab INPUT.
  DESCRIBE TABLE i_imtab LINES v_lines.
  REFRESH i_imlict.

  IF v_lines < lictab-current_line.
    zimtab-zlitno = lictab-current_line * 10.
    APPEND zimtab TO i_imtab.
    CLEAR zimtab.
  ELSE.

    IF zimtab-fkimg IS INITIAL.
*--selecting the advance licence details--
      IF zimtab-zlity = 'ADVL'.
        PERFORM attach_advance.
*      ENDIF.                "IF zimtab-zlity = 'ADVL'.
*--selecting the DFRC Licences--*
      ELSEIF zimtab-zlity = 'DFRC'.
        PERFORM attach_dfrc.
*      ENDIF.                "IF zimtab-zlity = 'DFRC'.
*--selecting the DEPB Licences--*
      ELSEIF zimtab-zlity = 'DEPB'.
        PERFORM attach_depb.
*      ENDIF.
*--selecting the EPCG Licences--*
      ELSEIF zimtab-zlity = 'EPCG'.
        PERFORM attach_epcg.
*      ENDIF.
*--selecting the DFCE Licences--*
      ELSEIF zimtab-zlity = 'DFCE'.
        PERFORM attach_dfce.
*      ENDIF.
      ELSEIF zimtab-zlity = 'EPC'.
        PERFORM attach_epc.
      ENDIF.
    ENDIF.              "IF zimtab-fkimg IS INITIAL

    IF ZIMTAB-DCAL = 'X' .
    PERFORM calculate_ogl.
    ENDIF.

    MODIFY i_imtab FROM zimtab INDEX lictab-current_line.
    CLEAR : zimtab,
            v_qty_flag.

  ENDIF.                "IF v_lines < lictab-current_line.


ENDMODULE.                 " UPDATE_LICTAB  INPUT
*&---------------------------------------------------------------------*
*&      Form  save_data_3003
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM save_data_3003 .
  MODIFY zimlic FROM TABLE i_imlic.
  IF NOT sy-subrc IS INITIAL.
    MESSAGE a037 WITH
    'Process Failed....Try Again With Correct Values'(017).
  ENDIF.

ENDFORM.                    " save_data_3003
*&---------------------------------------------------------------------*
*&      Form  licence_tab_update
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM licence_tab_update .
break pmg-abap02.
if V_TOTDTVAL EQ ZADVIMI-ZDTSAVE.
clear V_TOTDTVAL.
endif.
break pmg-abap02.
*--When ever back button or save button is pressed than the contents
*--in table control are moved to the internal table from which data
*--is save into data base table.
*--if the record is not present the internal table than it is append
*--else if any changes r made to the existing records in the table
*--control than they r modifed in the internal table.
  IF NOT i_imtab IS INITIAL.
    CLEAR :zadvimi-zdtsave.
    LOOP AT i_imtab INTO wa_imtab.
      READ TABLE i_imlic INTO wa_imlic WITH KEY
                                      zlitno = wa_imtab-zlitno
*                                      zalno  = wa_imtab-zalno
                                      vbeln  = zadvimh-vbeln
                                      posnr  = zadvimi-posnr.


      IF NOT sy-subrc IS INITIAL.
        IF NOT wa_imtab-zlity IS INITIAL AND
           NOT wa_imtab-fkimg IS INITIAL.
          MOVE-CORRESPONDING wa_imtab TO wa_imlic.
          MOVE zadvimi-vbeln TO wa_imlic-vbeln.
          MOVE zadvimi-posnr TO wa_imlic-posnr.
          MOVE v_matgrp TO wa_imlic-matgrp.
          MOVE zadvimh-zinboe TO wa_imlic-zinboe.
          APPEND wa_imlic TO i_imlic.
          CLEAR: wa_imlic,
                 wa_imtab.
        ENDIF.      "if not wa_imtab-zalno is initial
      ELSE.
        MOVE wa_imtab-fkimg     TO   wa_imlic-fkimg.
        MOVE wa_imtab-zalno     TO   wa_imlic-zalno.
        MOVE wa_imtab-zlity     TO   wa_imlic-zlity.
        MOVE wa_imtab-zcdamt    TO   wa_imlic-zcdamt.
        MOVE wa_imtab-zcvdamt   TO   wa_imlic-zcvdamt.
        MOVE wa_imtab-zsadamt   TO   wa_imlic-zsadamt.
        MOVE wa_imtab-zedamt    TO   wa_imlic-zedamt.
        MOVE wa_imtab-zsadamt   TO   wa_imlic-zsadamt.
        MOVE wa_imtab-ZECTD     TO   wa_imlic-ZECTD.
        MOVE wa_imtab-ZSECCVD   TO   wa_imlic-ZSECCVD.
        MOVE wa_imtab-ZSECTD    TO   wa_imlic-ZSECTD.
        MOVE wa_imtab-ZADTAM    TO   wa_imlic-ZADTAM.
        MOVE wa_imtab-zcvdcash  TO   wa_imlic-zcvdcash.
        MOVE zadvimh-zinboe     TO   wa_imlic-zinboe.
        MOVE wa_imtab-icno      TO   wa_imlic-icno.
        MOVE wa_imtab-icdt      TO   wa_imlic-icdt.
        MODIFY i_imlic FROM wa_imlic INDEX sy-tabix.
        CLEAR wa_imlic.
      ENDIF.    "if not sy-subrc is initial.
    ENDLOOP.
  ENDIF.      "IF NOT i_imtab IS INITIAL

  CLEAR :zadvimi-zdtsave,
         zadvimi-zdecrd.


*---looping i_imlic to calculate the duty saved---*
  LOOP AT i_imlic INTO wa_imlic WHERE zlity NE 'OGL' AND
                                      vbeln EQ zadvimh-vbeln AND
                                      posnr EQ zadvimi-posnr.
*    IF wa_imlic-zlity NE 'DEPB' AND
*       wa_imlic-zlity NE 'EPCG'.         " Commented By Srikanth
    IF wa_imlic-zlity EQ 'DEPB' OR
       wa_imlic-zlity EQ 'ADVL' OR
       wa_imlic-zlity EQ 'FMS'  OR
       wa_imlic-zlity EQ 'SES'  OR
       wa_imlic-zlity EQ 'FSB'  .
.
      zadvimi-zdtsave = zadvimi-zdtsave + wa_imlic-zcdamt
                        + wa_imlic-zcvdamt + wa_imlic-zedamt + wa_imlic-zadtam
                        + wa_imlic-zectd + wa_imlic-zseccvd + wa_imlic-zsectd.
      v_totdtval = v_totdtval + zadvimi-zdtsave.
    ELSEIF wa_imlic-zlity EQ 'EPCG'.
      zadvimi-zdtsave = zadvimi-zdtsave + wa_imlic-zcdamt
                        + wa_imlic-zcvdamt + wa_imlic-zedamt + wa_imlic-zadtam
                         + wa_imlic-zectd  + wa_imlic-zseccvd + wa_imlic-zsectd.
         v_totdtval = v_totdtval + zadvimi-zdtsave.

    ELSEIF wa_imlic-zlity EQ 'DEPB'.
      IF wa_imlic-zcvdcash EQ c_space.
        zadvimi-zdecrd = zadvimi-zdecrd + wa_imlic-zcdamt
                        + wa_imlic-zcvdamt + wa_imlic-zedamt + wa_imlic-zadtam.
      ELSEIF wa_imlic-zcvdcash EQ 'X'.
        zadvimi-zdecrd = zadvimi-zdecrd + wa_imlic-zcdamt
                        + wa_imlic-zedamt + wa_imlic-zadtam.
      ENDIF.
      v_depbcr = zadvimi-zdecrd.
***    ELSEIF wa_imlic-zlity EQ 'DEPB'.
***      IF wa_imlic-zcvdcash EQ c_space.
***        zadvimi-zdecrd = zadvimi-zdecrd + wa_imlic-zedamt
***                          + wa_imlic-zcvdamt + wa_imlic-zedamt.
***      ELSE.
***        zadvimi-zdecrd = zadvimi-zdecrd + wa_imlic-zcdamt
***                     + wa_imlic-zedamt.
****        zadvimi-zacpd = zadvimi-zacpd + wa_imlic-zcvdamt.
***      ENDIF.            "IF WA_IMLIC-ZCVDCASH EQ C_SPACE.    ENDIF.
    ENDIF.
    CLEAR : wa_imlic.
  ENDLOOP.


****---looping i_imlic to calculate the duty saved---*
***  LOOP AT i_imlic INTO wa_imlic WHERE zlity NE 'OGL' AND
***                                      vbeln EQ zadvimh-vbeln AND
***                                      posnr EQ zadvimi-posnr.
***    IF wa_imlic-zlity NE 'DEPB'.
****      zadvimi-zdtsave = zadvimi-zdtsave + wa_imlic-zcdamt
****                        + wa_imlic-zcvdamt + wa_imlic-zedamt.
***    ELSE.
***      IF wa_imlic-zcvdcash EQ c_space.
***        zadvimi-zdecrd = zadvimi-zdecrd + wa_imlic-zcdamt
***                          + wa_imlic-zcvdamt + wa_imlic-zedamt.
***      ELSE.
***        zadvimi-zdecrd = zadvimi-zdecrd + wa_imlic-zcdamt
***                     + wa_imlic-zedamt.
****        zadvimi-zacpd = zadvimi-zacpd + wa_imlic-zcvdamt.
***
***      ENDIF.            "IF WA_IMLIC-ZCVDCASH EQ C_SPACE.
***
***    ENDIF.
***    CLEAR : wa_imlic.
***  ENDLOOP.

ENDFORM.                    " licence_tab_update
*&---------------------------------------------------------------------*
*&      Module  save_data_3003  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE save_data_3003 INPUT.
  PERFORM save_data_3003 ON COMMIT.
ENDMODULE.                 " save_data_3003  INPUT


*&---------------------------------------------------------------------*
*&      Module  lic_qty_check  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE lic_qty_check INPUT.
*--local variables--*
  DATA : l_useval  TYPE    zdepbrvh-zfobrv,
         l_balval  TYPE    zdepbrvh-zfobrv,
         l_totdut  TYPE    zdepbrvh-zfobrv,
         l_wcvd    TYPE    zdepbrvh-zfobrv,
         l_wocvd   TYPE    zdepbrvh-zfobrv,
         l_soldamt TYPE    zdepbrvh-zfobrv.

  CLEAR : l_useval,
          l_balval,
          l_totdut,
          l_wcvd,
          l_wocvd,
          l_soldamt.


*--if balance advance licence qty is less than the entered qty
*--than an error message is displayed
*  IF zimtab-zlity EQ 'ADVL'.
*    IF zimtab-fkimg GT wa_advmri-fkimg.
*      MESSAGE e036 WITH
*        'Quantity Greater than Licence Balance Qty'(005).
*    ENDIF.
*  ENDIF.
*
**--if balance depb licence qty is less than the entered qty
**--than an error message is displayed
*  IF zimtab-zlity EQ 'DFRC'.
*    IF zimtab-fkimg GT wa_dfrvi-fkimg.
*      MESSAGE e036 WITH
*        'Quantity Greater than Licence Balance Qty'(005).
*    ENDIF.
*  ENDIF.

*--if it is DEPB than its corresponding values are fetched from
*--the database
  IF zimtab-zlity EQ 'DEPB'.
    SELECT *
      FROM zdepbrvh
      INTO wa_depbrvh
        UP TO 1 ROWS
     WHERE zalno EQ zimtab-zalno.
    ENDSELECT.
    IF sy-subrc IS INITIAL.
      SELECT *
        FROM zimlic
        INTO TABLE i_imlict
       WHERE zalno EQ zimtab-zalno.

*--to calculate duties
      PERFORM calculate_ogl.

      IF NOT i_imlict IS INITIAL.
*--looping to calculate the utilized depb value
        LOOP AT i_imlict INTO wa_imlict.

*--if cvd amount is payed with depb licence
          IF wa_imlict-zcvdcash = ' '.
            l_useval = l_useval +  wa_imlict-zcdamt +
                        wa_imlict-zcvdamt + wa_imlict-zsadamt +
                       wa_imlict-zedamt.
          ELSE.
*--if cvd amount is payed by cash
            l_useval = l_useval +  wa_imlict-zcdamt +
                        wa_imlict-zsadamt +  wa_imlict-zedamt.

          ENDIF.      "IF wa_imlict-zcvdcash = ' '.

        ENDLOOP.    "LOOP AT i_imlict INTO wa_imlict.
      ENDIF.      "IF NOT i_imlict IS INITIAL.
*--Added By Rajesh For Considering the DEPB Sale Amount
      CLEAR l_soldamt.
      SELECT SINGLE zfobso
               FROM zdepbrvh
               INTO l_soldamt
              WHERE zalno EQ zimtab-zalno
                AND zsold EQ 'X'.
*--getting the balance licence value
*      l_balval = wa_depbrvh-zfobrv - l_useval.
      l_balval = wa_depbrvh-zfobrv - ( l_useval + l_soldamt ).

    ENDIF.        "IF sy-subrc IS INITIAL.
*--for duty amount with cvd amount
    l_wcvd = zimtab-zcdamt  +  zimtab-zcvdamt +
             zimtab-zsadamt +  zimtab-zedamt.
*--duty amount with out cvd amount
    l_wocvd = zimtab-zcdamt + zimtab-zsadamt + zimtab-zedamt.


*--if balance depb value is less than duty value with out cvd
*-- amount than an error message is displayed
    IF l_balval LT l_wocvd.
      MESSAGE e037 WITH
      'Insufficient DEPB Licence Value'(006).
    ELSEIF l_balval GE l_wocvd AND
           l_balval LT l_wcvd.
      MESSAGE w037 WITH
      'Insufficient DPEB Value...CVD Amount Will Be Payed'(008)
      'By Cash'(007).
*--If enter is pressed than the cvd amt is payed by cash
      IF ok_code EQ 'ENTER'.
        CLEAR ok_code.
        MOVE 'X' TO zimtab-zcvdcash.
      ENDIF.
    ENDIF.        "if v_balval lt l_wocvd.


  ENDIF.        "IF zimtab-zlity EQ 'DEPB'.


ENDMODULE.                 " lic_qty_check  INPUT
*&---------------------------------------------------------------------*
*&      Form  calculate_ogl
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM calculate_ogl .
  break pmg-abap02.
***  CLEAR v_acesval.
***    CLEAR : V_CDSAVE,
***            V_CVDSAVE,
***            V_EDUSAVE.
***  v_acesval = ( zadvimi-zacsval / zadvimi-zrqty )
***                  * zimtab-fkimg  .
***
***
***  v_cdsave = ( v_acesval * v_zcd ) / 100.
***  v_cvdsave = ( ( v_acesval + v_cdsave )  * v_zcvd ) / 100.
***  v_edusave = ( ( v_cdsave + v_cvdsave ) * v_educess ) / 100.
***
***  IF zimtab-zlity = 'EPCG'.
***    CLEAR : V_CDSAVE,
***            V_CVDSAVE,
***            V_EDUSAVE.
***    V_CDSAVE = ( v_acesval * v_zEcd ) / 100.
***    V_CVDSAVE = ( ( v_acesval + V_CDSAVE ) * V_ZCTM ) / 100.
***    v_edusave = ( ( V_CDSAVE + V_CVDSAVE ) * V_ZECOC ) / 100.
***
***
***  ENDIF.
***
****----added on 16.08.2004
***  MOVE v_cdsave TO zimtab-zcdamt.
***  MOVE v_cvdsave TO zimtab-zcvdamt.
***  MOVE v_edusave TO zimtab-zedamt.
****--end of addtition
***  IF zimtab-zlity = 'OGL'.
***    v_acpd = v_acpd + v_cdsave + v_cvdsave + v_edusave.
***  ENDIF.
***
***  IF zimtab-zlity = 'DEPB'.
***    IF zimtab-zcvdcash = 'X'.
***      v_acpd1 = v_acpd1 + v_cvdsave.
***    ENDIF.
***  ENDIF.
***  zadvimi-zacpd = v_acpd + v_acpd1.
***
***  CLEAR : v_cdsave,
***          v_cvdsave,
***          v_edusave.

  CLEAR : v_acesval,
          v_cdsave,
          v_cvdsave,
          v_edusave,
          tx_zcdamt,
          tx_zcvdamt,
          tx_zedamt,
          v_teducess,
          v_tecess,
          v_tsad.
*          zimtab-zseccvd,
*          zimtab-zectd,
*          zimtab-zsectd,
*          zimtab-zcdamt,
*          zimtab-zcvdamt,
*          zadvimi-zacpd,
*          zimtab-zadtam.

  v_acesval = ( zadvimi-zacsval / zadvimi-zrqty )
                  * zimtab-fkimg  .

  IF zimtab-zlity = 'EPCG'.
*--basic customs duty
    IF  zimtab-zcdamt IS INITIAL.
      zimtab-zcdamt  = ( v_acesval * v_zcd ) / 100.
    ENDIF.
*--CVD Amount
    IF  zimtab-zcvdamt IS INITIAL.
      zimtab-zcvdamt = ( ( v_acesval + zimtab-zcdamt ) * v_zcvd ) / 100.
    ENDIF.
*--Ecess
*--Ecess on CVD
    IF  zimtab-zedamt IS INITIAL.
      zimtab-zedamt   =  ( ( zimtab-zcvdamt ) * v_educess ) / 100.
    ENDIF.
*--SEcess on CVD
    IF zimtab-zseccvd IS INITIAL.
      zimtab-zseccvd  =  ( ( zimtab-zcvdamt ) * v_zseccvd ) / 100.
    ENDIF.
*--Ecess on customs
*--Ecess on Total Duties
    IF zimtab-zectd IS INITIAL.
      zimtab-zectd = ( ( zimtab-zcdamt + zimtab-zcvdamt + zimtab-zedamt
                       + zimtab-zseccvd ) * v_zectd ) / 100.
    ENDIF.
*--SEcess on Total Duties
    IF zimtab-zsectd  IS INITIAL.
     zimtab-zsectd = ( ( zimtab-zcdamt + zimtab-zcvdamt + zimtab-zedamt
                      + zimtab-zseccvd ) * v_zsectd ) / 100.
    ENDIF.
*--additional duty amount
    IF zimtab-zadtam IS INITIAL.
      zimtab-zadtam = ( ( v_acesval + zimtab-zcdamt + zimtab-zcvdamt
                   + zimtab-zedamt + zimtab-zseccvd + zimtab-zectd
                   + zimtab-zsectd ) * v_zaddty ) / 100.
    ENDIF.
*--Actual Duty Paid
*--Actual Duty Paid
*    zadvimi-zacpd = zimtab-zcdamt + zimtab-zcvdamt + zimtab-zedamt.

  ELSEIF zimtab-zlity = 'DFCE' OR
         zimtab-zlity = 'DEPB' OR
         zimtab-zlity = 'ADVL' OR
         zimtab-zlity = 'FMS' OR
         zimtab-zlity = 'SES' OR
         zimtab-zlity = 'FSB' OR
         zimtab-zlity = 'EPC'.
* Commented By Srikanth
**--basic customs duty
*    zimtab-zcdamt  = ( v_acesval * v_zcd ) / 100.
**--CVD Amount
*    zimtab-zcvdamt = ( ( v_acesval + zimtab-zcdamt ) * V_ZCVD ) / 100.
**--Ecess
*    v_tecess = ( ( v_acesval + zimtab-zcdamt ) * v_zecess ) / 100.
**--Ecess on CVD
*    v_teducess =  ( ( zimtab-zcvdamt + v_tecess ) * v_educess ) / 100.
**--Ecess on customs
*    v_tsad = ( ( zimtab-zcdamt + zimtab-zcvdamt
*                 + v_tecess + v_teducess ) * v_zsad ) / 100.
**--additional duty amount
*    zimtab-zadtam = ( ( v_acesval + zimtab-zcdamt + zimtab-zcvdamt
*                 + v_tecess + v_teducess + v_tsad ) * v_zaddty ) / 100.
**--education cess
*    zimtab-zedamt = v_tecess + v_teducess + v_tsad.

*--basic customs duty
    IF  zimtab-zcdamt IS INITIAL.
      zimtab-zcdamt  = ( v_acesval * v_zcd ) / 100.
    ENDIF.
*--CVD Amount
    IF  zimtab-zcvdamt IS INITIAL.
      zimtab-zcvdamt = ( ( v_acesval + zimtab-zcdamt ) * v_zcvd ) / 100.
    ENDIF.
*--Ecess
*--Ecess on CVD
    IF  zimtab-zedamt IS INITIAL.
      zimtab-zedamt   =  ( ( zimtab-zcvdamt ) * v_educess ) / 100.
    ENDIF.
*--SEcess on CVD
    IF zimtab-zseccvd IS INITIAL.
      zimtab-zseccvd  =  ( ( zimtab-zcvdamt ) * v_zseccvd ) / 100.
    ENDIF.
*--Ecess on customs
*--Ecess on Total Duties
    IF zimtab-zectd IS INITIAL.
      zimtab-zectd = ( ( zimtab-zcdamt + zimtab-zcvdamt + zimtab-zedamt
                       + zimtab-zseccvd ) * v_zectd ) / 100.
    ENDIF.
*--SEcess on Total Duties
    IF zimtab-zsectd  IS INITIAL.
     zimtab-zsectd = ( ( zimtab-zcdamt + zimtab-zcvdamt + zimtab-zedamt
                      + zimtab-zseccvd ) * v_zsectd ) / 100.
    ENDIF.
*--additional duty amount
    IF zimtab-zadtam IS INITIAL.
      zimtab-zadtam = ( ( v_acesval + zimtab-zcdamt + zimtab-zcvdamt
                   + zimtab-zedamt + zimtab-zseccvd + zimtab-zectd
                   + zimtab-zsectd ) * v_zaddty ) / 100.
    ENDIF.
****--Actual Duty Paid
***    zadvimi-zacpd = ZIMTAB-ZCDAMT + zimtab-zcvdamt + zimtab-zedamt + zimtab-zadtam.

***  ELSEIF zimtab-zlity = 'DEPB'.
***    IF zimtab-zcvdcash = 'X'.
***      ZIMTAB-ZCDAMT  = ( v_acesval * v_zcd ) / 100.
***      zimtab-zcvdamt = ( ( v_acesval + ZIMTAB-ZCDAMT )  * v_zcvd ) / 100.
***      zimtab-zedamt  = ( ( ZIMTAB-ZCDAMT + zimtab-zcvdamt ) * v_educess ) / 100.
***      zadvimi-zacpd  = ZIMTAB-ZCDAMT + zimtab-zcvdamt + zimtab-zedamt + zimtab-zcvdamt.
***    ENDIF.

  ELSEIF zimtab-zlity = 'OGL'.
    zimtab-zcdamt  = ( v_acesval * v_zcd ) / 100.
    zimtab-zcvdamt = ( ( v_acesval + zimtab-zcdamt )  * v_zcvd ) / 100.
    zimtab-zedamt  = ( ( zimtab-zcdamt + zimtab-zcvdamt ) * v_educess ) / 100.
***    zadvimi-zacpd  = ZIMTAB-ZCDAMT + zimtab-zcvdamt + zimtab-zedamt.
  ELSE.
*--basic customs duty
    zimtab-zcdamt  = ( v_acesval * v_zcd ) / 100.
*--CVD Amount
    zimtab-zcvdamt = ( ( v_acesval + zimtab-zcdamt ) * v_zcvd ) / 100.
*--Ecess
    v_tecess = ( ( v_acesval + zimtab-zcdamt ) * v_zecess ) / 100.
*--Ecess on CVD
    v_teducess =  ( ( zimtab-zcvdamt + v_tecess ) * v_educess ) / 100.
*--Ecess on customs
    v_tsad = ( ( zimtab-zcdamt + zimtab-zcvdamt
                 + v_tecess + v_teducess ) * v_zsad ) / 100.
*--additional duty amount
    zimtab-zadtam = ( ( v_acesval + zimtab-zcdamt + zimtab-zcvdamt
                 + v_tecess + v_teducess + v_tsad ) * v_zaddty ) / 100.
*--education cess
    zimtab-zedamt = v_tecess + v_teducess + v_tsad.
***    zadvimi-zacpd  = ZIMTAB-ZCDAMT + zimtab-zcvdamt + zimtab-zedamt.
  ENDIF.


ENDFORM.                    " calculate_ogl
*&---------------------------------------------------------------------*
*&      Form  attach_advance
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM attach_advance .
  IF v_matgrp IS INITIAL.
    SELECT SINGLE matgrp
           INTO v_matgrp
           FROM zmmast
          WHERE matnr EQ zadvimi-matnr.

  ENDIF.
*--getting the advance licence import details if the
*--selected benefit scheme is advance licence
  SELECT *
    FROM zadvmri
    INTO wa_advmri
      UP TO 1 ROWS
   WHERE zalno EQ zimtab-zalno
     AND matgrp EQ v_matgrp.
  ENDSELECT.

  IF sy-subrc IS INITIAL.
*--to check whether this advance licence is already
*--attahced to any other document.if so the balance
*--quantity available for attachment is displayed
    SELECT *
      FROM zimlic
      INTO TABLE i_imlict
     WHERE zalno EQ zimtab-zalno
       AND matgrp EQ v_matgrp.

    LOOP AT i_imlict INTO wa_imlict.
      wa_advmri-fkimg = wa_advmri-fkimg - wa_imlict-fkimg.
      CLEAR wa_imlict.
    ENDLOOP.
    zimtab-fkimg = wa_advmri-fkimg.
    zimtab-zmeins = wa_advmri-zmeins.

    SELECT zapno
           zdate
      FROM zadvmrh
      INTO CORRESPONDING FIELDS OF zimtab
       UP TO 1 ROWS
     WHERE zalno EQ zimtab-zalno.
    ENDSELECT.
    MOVE zadvimi-zrqty  TO zimtab-fkimg.
    MOVE zadvimi-rmeins TO zimtab-zmeins.
  ENDIF.
ENDFORM.                    " attach_advance
*&---------------------------------------------------------------------*
*&      Form  attach_dfrc
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM attach_dfrc .
*--getting the material group of the import material
  IF v_matgrp IS INITIAL.
    SELECT matgrp
      INTO v_matgrp
      FROM zmmast
        UP TO 1 ROWS
     WHERE matnr EQ zadvimi-matnr.
    ENDSELECT.
  ENDIF.
  SELECT *
    FROM zdfrvi
    INTO wa_dfrvi
      UP TO 1 ROWS
   WHERE zalno EQ zimtab-zalno
     AND matgrp EQ v_matgrp.
  ENDSELECT.
  IF sy-subrc IS INITIAL.
    SELECT *
      FROM zimlic
      INTO TABLE i_imlict
     WHERE zalno EQ zimtab-zalno
       AND matgrp EQ v_matgrp.

    LOOP AT i_imlict INTO wa_imlict.
      wa_dfrvi-fkimg = wa_dfrvi-fkimg - wa_imlict-fkimg.
      CLEAR wa_imlict.
    ENDLOOP.
    zimtab-fkimg = wa_dfrvi-fkimg.
    zimtab-zmeins = wa_dfrvi-zmeins.

    SELECT  zapno
*           zdate
      FROM  zdfrvh
      INTO CORRESPONDING FIELDS OF zimtab
        UP TO 1 ROWS
     WHERE zalno EQ zimtab-zalno.
    ENDSELECT.
    MOVE zadvimi-zrqty  TO zimtab-fkimg.
    MOVE zadvimi-rmeins TO zimtab-zmeins.
  ENDIF.
ENDFORM.                    " attach_dfrc
*&---------------------------------------------------------------------*
*&      Module  licence_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE licence_chk INPUT.
*--if advance licence than it is checked whether entered licence
*--number is a valid one or not
  IF NOT zimtab-zalno IS INITIAL.
    IF zimtab-zlity EQ 'ADVL'.
      CLEAR v_radat.
      SELECT zalno
             zradat
        FROM zadvmrh
        INTO (zimtab-zalno, v_radat)
          UP TO 1 ROWS
       WHERE zalno = zimtab-zalno.
      ENDSELECT.
      IF NOT sy-subrc IS INITIAL.
        MESSAGE e037 WITH zimtab-zalno
        'Is Invalid Licence Number'(009).
      ELSE.
        IF NOT v_radat IS INITIAL.
          MESSAGE e037 WITH zimtab-zalno
          'Is Already Redeemed, So Cannot Use it'.
        ELSE .
          CLEAR : zimtab-fkimg.
          MODIFY i_imtab FROM zimtab INDEX lictab-current_line.
        ENDIF.
      ENDIF.
*--if DFRC Licence number is entered than it is checked whether entered
*--licence number is a valid one or not
    ELSEIF zimtab-zlity EQ 'DFRC'.
      SELECT zalno
        FROM zdfrvh
        INTO zimtab-zalno
          UP TO 1 ROWS
       WHERE zalno = zimtab-zalno.
      ENDSELECT.
      IF NOT sy-subrc IS INITIAL.
        MESSAGE e037 WITH zimtab-zalno
        'Is Invalid Licence Number'(009).
      ELSE.
        CLEAR : zimtab-fkimg.
        MODIFY i_imtab FROM zimtab INDEX lictab-current_line.

      ENDIF.
*--if DEPB Licence number is entered than it is checked whether entered
*--licence number is a valid one or not
    ELSEIF zimtab-zlity EQ 'DEPB'.
      SELECT zalno
        FROM zdepbrvh
        INTO zimtab-zalno
          UP TO 1 ROWS
       WHERE zalno = zimtab-zalno.
      ENDSELECT.
      IF NOT sy-subrc IS INITIAL.
        MESSAGE e037 WITH zimtab-zalno
        'Is Invalid Licence Number'(009).
      ELSE.
        CLEAR : zimtab-fkimg.
        MODIFY i_imtab FROM zimtab INDEX lictab-current_line.
      ENDIF.
*--if the incentive scheme is EPCG licence, it is checked whether
*--entered licence is valid one or not
    ELSEIF zimtab-zlity EQ 'EPCG'.
      CLEAR v_radat.
      SELECT zalno
             aprdt
        FROM zepcgh
        INTO (zimtab-zalno, v_radat)
          UP TO 1 ROWS
       WHERE zalno = zimtab-zalno.
      ENDSELECT.
      IF NOT sy-subrc IS INITIAL.
        MESSAGE e037 WITH zimtab-zalno
        'Is Invalid Licence Number'(009).
      ELSE.
        IF NOT v_radat IS INITIAL.
          MESSAGE e037 WITH zimtab-zalno
          'Is Already Redeemed, So Cannot Use it'.
        ELSE.
          CLEAR : zimtab-fkimg.
          MODIFY i_imtab FROM zimtab INDEX lictab-current_line.
        ENDIF.
      ENDIF.
*--if the incentive scheme is DFCE licence, it is checked whether
*--entered licence is valid one or not
    ELSEIF zimtab-zlity EQ 'DFCE'.
      SELECT zalno
        FROM zdfceh
        INTO zimtab-zalno
          UP TO 1 ROWS
       WHERE zalno = zimtab-zalno.
      ENDSELECT.
      IF NOT sy-subrc IS INITIAL.
        MESSAGE e037 WITH zimtab-zalno
        'Is Invalid Licence Number'(009).
      ELSE.
        CLEAR : zimtab-fkimg.
        MODIFY i_imtab FROM zimtab INDEX lictab-current_line.
      ENDIF.
    ENDIF.
  ENDIF.
ENDMODULE.                 " licence_chk  INPUT
*&---------------------------------------------------------------------*
*&      Form  ATTACH_DEPB
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM attach_depb .
*getting the licence application number and licence issue date
  SELECT zapno
         zlsdt
   FROM  zdepbrvh
    INTO CORRESPONDING FIELDS OF zimtab
      UP TO 1 ROWS
   WHERE zalno EQ zimtab-zalno.
  ENDSELECT.
  MOVE zadvimi-zrqty  TO zimtab-fkimg.
  MOVE zadvimi-rmeins TO zimtab-zmeins.

ENDFORM.                    " ATTACH_DEPB
*&---------------------------------------------------------------------*
*&      Form  attach_EPCG
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM attach_epcg .
  SELECT zapno
         zdate
   FROM  zepcgh
    INTO (zimtab-zapno, zimtab-zdate)
      UP TO 1 ROWS
   WHERE zalno EQ zimtab-zalno.
  ENDSELECT.
  MOVE zadvimi-zrqty  TO zimtab-fkimg.
  MOVE zadvimi-rmeins TO zimtab-zmeins.
ENDFORM.                    " attach_EPCG
*&---------------------------------------------------------------------*
*&      Form  attach_DFCE
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM attach_dfce .
  SELECT SINGLE zapno
         zapdt
   FROM  zdfceh
    INTO (zimtab-zapno, zimtab-zdate)
   WHERE zalno EQ zimtab-zalno.
  MOVE zadvimi-zrqty  TO zimtab-fkimg.
  MOVE zadvimi-rmeins TO zimtab-zmeins.
ENDFORM.                    " attach_DFCE

*&---------------------------------------------------------------------*
*&      Form  attach_EPC
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM attach_epc .
  SELECT SINGLE zapno
         zapdt
   FROM  zepch
    INTO (zimtab-zapno, zimtab-zdate)
   WHERE zalno EQ zimtab-zalno.
  MOVE zadvimi-zrqty  TO zimtab-fkimg.
  MOVE zadvimi-rmeins TO zimtab-zmeins.
ENDFORM.                    " attach_EPC
