*----------------------------------------------------------------------*
***INCLUDE Z_EMS_ADV_UT_CR_MAT1_PAI .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3000 INPUT.



  CASE ok_code.
    WHEN 'CHNG'.   " when user changes benifit type
      v_question = 'Benifttypeis already assigned,Doyou Really WanttoChange'.

      CLEAR ok_code.

      IF  zadvmuth-zlity = 'FMS'.
        IF NOT zadvmuth-zairdat IS INITIAL.
          SELECT *
          FROM zcnty
          INTO wa_zcnty
          UP TO 1 ROWS
          WHERE land1 = zadvmuth-zsland1
          AND datab <= zadvmuth-zairdat
          AND datbi >= zadvmuth-zairdat.
          ENDSELECT.
          IF NOT sy-subrc IS INITIAL.
            MESSAGE e076(zems) WITH zadvmuth-zsland1.
          ENDIF.

        ELSEIF zadvmuth-zbldat1 IS NOT INITIAL.
          SELECT *
          FROM zcnty
          INTO wa_zcnty
          UP TO 1 ROWS
          WHERE land1 = zadvmuth-zsland1
          AND datab <= zadvmuth-zbldat1
          AND datbi >= zadvmuth-zbldat1.
          ENDSELECT.
          IF NOT sy-subrc IS INITIAL.
            MESSAGE e076(zems) WITH zadvmuth-zsland1.
          ENDIF.
        ENDIF.
      ENDIF.


*--function module to get the confirmation whether to
*--update the application or not
      CALL FUNCTION 'POPUP_TO_CONFIRM'
        EXPORTING
          titlebar       = 'Confirmation'
          text_question  = v_question
          text_button_1  = 'Yes'(001)
          text_button_2  = 'No'(002)
          default_button = '1'
          start_column   = 25
          start_row      = 6
          popup_type     = 'ICON_MESSAGE_QUESTION'
        IMPORTING
          answer         = v_answer
        EXCEPTIONS
          text_not_found = 1
          OTHERS         = 2.
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.

      IF v_answer = 2. " No
        zadvmuth-zlity = v_change_of_benfit_type.
        CLEAR ok_code.
      ENDIF.

    WHEN 'PICK'.
      CLEAR ok_code.
      IF tc_cursor-field IS INITIAL.
        GET CURSOR FIELD tc_cursor-field.
      ENDIF.
      IF tc_cursor-field = 'ZADVMUTH-VBELN'.
        SET PARAMETER ID 'VF' FIELD zadvmuth-vbeln.
        CALL TRANSACTION 'VF03' AND SKIP FIRST SCREEN.
      ENDIF.
      BREAK pmg-abap02.
    WHEN 'DEL'.
      LOOP AT i_advmuti WHERE sel = 'X'.
        DELETE i_advmuti.
        IF sy-subrc IS INITIAL.
          DELETE FROM zadvmuti WHERE vbeln = i_advmuti-vbeln
                                 AND posnr = i_advmuti-posnr.
        ENDIF.
*        CLEAR i_advmuti.
      ENDLOOP.

*----------------------------------------------------------------------*
*--save
*----------------------------------------------------------------------*
    WHEN 'SAVE'.

*      CLEAR :zadvmuth-zbfrt1, zadvmuth-zbins1, zadvmuth-zbcomm1, zadvmuth-zbdis1.

      PERFORM chk_tobank.
      v_question = 'Do you Really Want to Update'.
      CLEAR ok_code.
*--function module to get the confirmation whether to
*--update the application or not
      CALL FUNCTION 'POPUP_TO_CONFIRM'
        EXPORTING
          titlebar       = 'Confirmation'
          text_question  = v_question
          text_button_1  = 'Yes'(001)
          text_button_2  = 'No'(002)
          default_button = '1'
          start_column   = 25
          start_row      = 6
          popup_type     = 'ICON_MESSAGE_QUESTION'
        IMPORTING
          answer         = v_answer
        EXCEPTIONS
          text_not_found = 1
          OTHERS         = 2.
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.
      IF zadvmuth-zlity IS INITIAL.
        MESSAGE 'Please Select License Type' TYPE 'S' DISPLAY LIKE 'E'.
        CLEAR:v_answer.
      ENDIF.
      IF v_answer = c_one.
        CLEAR : v_qty,
              v_qty1.
        CLEAR ok_code.


**----FRESH CODE-----
*--Saving EPCG Licence attachment--*
        PERFORM save_epcg.
        IF zadvmuth-zlity = 'ADVL' OR zadvmuth-zlity = 'DFIA'.
          IF i_advmuti[] IS NOT INITIAL.
            LOOP AT i_advmuti INTO zadvmuti.
              v_qty = v_qty + zadvmuti-fkimg.
            ENDLOOP.

            IF zadvmuth-fkimg NE v_qty.
*            IF zadvmuth-ntgew NE v_qty.
              MESSAGE s037(zems) WITH 'Invoice Quantity And Attached'
                                      'Quantity Should Be Same'.

            ELSE.

              PERFORM fill_data.

              PERFORM update_data.
              PERFORM save_texts.

              PERFORM update_matdesc.

              DATA : c_posnr TYPE zadvmuti-posnr.

              LOOP AT i_advmuti INTO wa_advmuti.
                c_posnr = c_posnr + 10.
                wa_advmuti-posnr = c_posnr.
                MODIFY i_advmuti FROM wa_advmuti TRANSPORTING posnr.
              ENDLOOP.
              CLEAR c_posnr.

              MODIFY zadvmuti FROM TABLE i_advmuti.

              IF i_advmuti2[] NE i_advmuti[].
*                DELETE zadvmuti FROM TABLE i_advmuti2.
*                IF sy-subrc IS INITIAL.
*--releasing the lock on billing document number
                CALL FUNCTION 'DEQUEUE_EYVBELN'
                  EXPORTING
                    mode_zadvmuth = 'E'
                    mandt         = sy-mandt
                    bukrs         = zadvmuth-bukrs
                    vbeln         = zadvmuth-vbeln.

                PERFORM clear_data.

                MESSAGE s036(zems) WITH 'Record Updated Successfully'.
                g_ztabstrip-pressed_tab  = 'ZTABSTRIP_FC1'.
*                ENDIF.      "IF sy-subrc IS INITIAL
              ELSE.
                MESSAGE s036(zems) WITH 'Record Already Saved'.
              ENDIF.    "IF i_advmuti2[] NE i_advmuti[]

            ENDIF.    "IF zadvmuth-fkimg NE v_qty

          ELSE.
            MESSAGE s026(zems).
          ENDIF. "          IF I_ADVMUTI[] IS NOT INITIAL.

*-------
        ELSE.

*--IF NOT ATTACHED WITH ADVANCE LICENCE
          PERFORM chk_data.
          DATA:  lv_lines TYPE i.
          SELECT * FROM zadvmuth1
                   INTO TABLE @DATA(it_ZADVMUTH1_temp) WHERE vbeln = @zadvmuth1-vbeln.
          DESCRIBE TABLE it_zadvmuth1_temp LINES lv_lines.
          IF lv_lines > 1.

            LOOP AT it_ZADVMUTH1_temp INTO DATA(wa_ZADVMUTH1_temp).
              DATA(wa_zadvmuth1_temp2) = wa_ZADVMUTH1_temp.
              DATA(lv_ZLITY) = wa_zadvmuth1_temp-zlity.
              MOVE-CORRESPONDING zadvmuth1 TO wa_ZADVMUTH1_temp.
              wa_ZADVMUTH1_temp-zlity                = lv_ZLITY.
              IF zadvmuth1-zlity <> wa_ZADVMUTH1_temp-zlity.

                wa_ZADVMUTH1_temp-edbka                =     wa_zadvmuth1_temp2-edbka.
              ENDIF.
*
              wa_ZADVMUTH1_temp-scr1                 =     wa_zadvmuth1_temp2-scr1.
              wa_ZADVMUTH1_temp-scra1                =     wa_zadvmuth1_temp2-scra1.
              wa_ZADVMUTH1_temp-dtc1                 =     wa_zadvmuth1_temp2-dtc1.
              wa_ZADVMUTH1_temp-ddno1                =     wa_zadvmuth1_temp2-ddno1.
              wa_ZADVMUTH1_temp-bdbk1                =     wa_zadvmuth1_temp2-bdbk1.
              wa_ZADVMUTH1_temp-suca1                =     wa_zadvmuth1_temp2-suca1.
              wa_ZADVMUTH1_temp-sucfn                =     wa_zadvmuth1_temp2-sucfn.
              wa_ZADVMUTH1_temp-scr2                 =     wa_zadvmuth1_temp2-scr2.
              wa_ZADVMUTH1_temp-scra2                =     wa_zadvmuth1_temp2-scra2.
              wa_ZADVMUTH1_temp-dtc2                 =     wa_zadvmuth1_temp2-dtc2.
              wa_ZADVMUTH1_temp-ddno2                =     wa_zadvmuth1_temp2-ddno2.
              wa_ZADVMUTH1_temp-bdbk2                =     wa_zadvmuth1_temp2-bdbk2.
              wa_ZADVMUTH1_temp-scr3                 =     wa_zadvmuth1_temp2-scr3.
              wa_ZADVMUTH1_temp-scra3                =     wa_zadvmuth1_temp2-scra3.
              wa_ZADVMUTH1_temp-dtc3                 =     wa_zadvmuth1_temp2-dtc3.
              wa_ZADVMUTH1_temp-ddno3                =     wa_zadvmuth1_temp2-ddno3.
              wa_ZADVMUTH1_temp-bdbk3                =     wa_zadvmuth1_temp2-bdbk3.
              wa_ZADVMUTH1_temp-dbksb                =     wa_zadvmuth1_temp2-dbksb.
              wa_ZADVMUTH1_temp-scrd1                =     wa_zadvmuth1_temp2-scrd1.
              wa_ZADVMUTH1_temp-dddt1                =     wa_zadvmuth1_temp2-dddt1.
              wa_ZADVMUTH1_temp-sucd                 =     wa_zadvmuth1_temp2-sucd.
              wa_ZADVMUTH1_temp-sucfd                =     wa_zadvmuth1_temp2-sucfd.
              wa_ZADVMUTH1_temp-scrd2                =     wa_zadvmuth1_temp2-scrd2.
              wa_ZADVMUTH1_temp-dddt2                =     wa_zadvmuth1_temp2-dddt2.
              wa_ZADVMUTH1_temp-scrd3                =     wa_zadvmuth1_temp2-scrd3.
              wa_ZADVMUTH1_temp-dddt3                =     wa_zadvmuth1_temp2-dddt3.


              UPDATE zadvmuth1 FROM wa_ZADVMUTH1_temp.
            ENDLOOP.
          ELSE.
            UPDATE zadvmuth1.
          ENDIF.

          DATA:  lv_lines1 TYPE i.
          SELECT * FROM zadvmuth
                   INTO TABLE @DATA(it_zadvmuth_temp) WHERE vbeln = @zadvmuth-vbeln.
          DESCRIBE TABLE it_zadvmuth_temp LINES lv_lines1.
          IF lv_lines1 > 1.
            LOOP AT it_zadvmuth_temp INTO DATA(wa_zadvmuth_temp).
              DATA(wa_zadvmuth_temp2) = wa_zadvmuth_temp.
              DATA(lv_ZLITY1)         =  wa_zadvmuth_temp-zlity.
              MOVE-CORRESPONDING zadvmuth TO wa_zadvmuth_temp.
              wa_zadvmuth_temp-zlity = lv_ZLITY1.
*BANKA
*ZSUBDAT
*ZBEX
*ZBINV
*NETWR
*ZBFRT1
*ZBINS1
* ZBCOMM1
*ZBDIS1
*KWERT
*
              UPDATE zadvmuth FROM wa_zadvmuth_temp.
              CLEAR:wa_zadvmuth_temp.
            ENDLOOP.
          ELSE.
            UPDATE zadvmuth.
            COMMIT WORK.
          ENDIF.

*          UPDATE zadvmuth1.
          UPDATE zadvmuth2.
          COMMIT WORK.
          PERFORM fill_matdesc.
          UPDATE zmatdesc FROM TABLE i_matdesc.
          UPDATE zadvitm FROM TABLE i_advitm.
          PERFORM save_uprtxt.
          PERFORM save_textsb.
          MESSAGE s022(zems) WITH zadvmuth-vbeln.

*--releasing the lock on billing document number
          CALL FUNCTION 'DEQUEUE_EYVBELN'
            EXPORTING
              mode_zadvmuth = 'E'
              mandt         = sy-mandt
              bukrs         = zadvmuth-bukrs
              vbeln         = zadvmuth-vbeln.

          PERFORM clear_datab.

          MESSAGE s036(zems) WITH 'Record Updated Successfully'.
          g_ztabstrip-pressed_tab  = 'ZTABSTRIP_FC1'.

        ENDIF.

      ENDIF.    "if v_answer = c_one.

*      g_ztabstrip-pressed_tab = c_ztabstrip-tab8.
*----------------------------------------------------------------------*
*--enter
*----------------------------------------------------------------------*
    WHEN 'ENTER'.
      CLEAR ok_code.


      IF temp_zlity <> zadvmuth-zlity.        "+Added by FR on 11.10.23
        v_flag = 0.
      ENDIF.
      IF v_flag = 0.
        v_flag = 1.

*--selecting the billing document details
        IF temp_zlity IS INITIAL.
          temp_zlity = 'DBK'.
        ELSE.
          temp_zlity =  zadvmuth-zlity.
        ENDIF.

        DATA : temp TYPE zadvmuth.
        DATA : temp_zadvmuth1 TYPE zadvmuth1.
        DATA : temp_zadvmuth2 TYPE zadvmuth2.

        temp = zadvmuth.
        temp_zadvmuth1 = zadvmuth1.  ""+ BOC Added By Rajesh_Rathod on 05.01.2024
        temp_zadvmuth2 = zadvmuth2.  ""+ BOC Added By Rajesh_Rathod on 05.01.2024

        IF  zadvmuth-zlity = 'DBK'.
          IF 1 = 2.
            "+ BOC Added By Rajesh_Rathod on 30/11/23
            SELECT SINGLE *
                     INTO zadvmuth
                     FROM zadvmuth
                    WHERE vbeln EQ zadvmuth-vbeln
                    AND zlity  = temp_zlity.
***                  AND zlity  = 'DBK'. "in ( 'DBK' , 'RODT' ).    " Added By Rajesh_Rathod on 09//10/23
****                AND zlity  in ( 'DBK' , 'RODT' ).    " Added By Rajesh_Rathod on 30/11/23

            "+ BOC added by rajesh_rathod on 04.01.2024

            zadvmuth-zload    = temp-zload.
            zadvmuth-zrvplace = temp-zrvplace.
            zadvmuth-zfdest   = temp-zfdest.
            zadvmuth-zpcar    = temp-zpcar.
            zadvmuth-zpdis    = temp-zpdis.
            zadvmuth-zcttst   = temp-zcttst.
            zadvmuth-zsbno    = temp-zsbno.
            zadvmuth-zgrno    = temp-zgrno.
            zadvmuth-zsbdat   = temp-zsbdat.
            zadvmuth-zgrdat   = temp-zgrdat.
            zadvmuth-zvessel  = temp-zvessel.
            zadvmuth-trsp1    = temp-trsp1.
            zadvmuth-trsp2    = temp-trsp2.
            zadvmuth-zairno   = temp-zairno.
            zadvmuth-zairdat  = temp-zairdat.
            zadvmuth-lexpdt   = temp-lexpdt.    "+ BOC added by rajesh_rathod on 11.01.2024
            zadvmuth-bezei    = temp-bezei.      "+ BOC added by rajesh_rathod on 12.01.2024

            zadvmuth-lrno     = temp-lrno.      "+ BOC added by rajesh_rathod on 16.01.2024
            zadvmuth-lrdt     = temp-lrdt.      "+ BOC added by rajesh_rathod on 16.01.2024

            "+ BOC added by rajesh_rathod on 19.01.2024
            zadvmuth-zblno1    =  temp-zblno1  .
            zadvmuth-zbldat1   =  temp-zbldat1 .
            zadvmuth-zblno2    =  temp-zblno2  .
            zadvmuth-zbldat2   =  temp-zbldat2 .
            zadvmuth-zblno3    =  temp-zblno3  .
            zadvmuth-zbldat3   =  temp-zbldat3 .
            zadvmuth-zblno4    =  temp-zblno4  .
            zadvmuth-zbldat4   =  temp-zbldat4 .
            zadvmuth-zcontno1  =  temp-zcontno1.
            zadvmuth-zcontno2  =  temp-zcontno2.
            zadvmuth-zcontno3  =  temp-zcontno3.

            "+ EOC added by rajesh_rathod on 19.01.2024




            zadvmuth1-vatno = temp_zadvmuth1-vatno.
*          zadvmuth1-modbdate = temp_zadvmuth1-modbdate.



          ENDIF.
          "+ EOC added by rajesh_rathod on 04.01.2024



        ELSEIF zadvmuth-zlity = 'RODT'.

*          SELECT SINGLE zairdat1 , ZAIRNO1
*                 INTO ( @zadvmuth-LRDT , @zadvmuth-lrno )
*                 FROM zadvmuth1
*                WHERE vbeln EQ @zadvmuth-vbeln "
*                AND zlity  = 'DBK'. "in ( 'DBK' , 'RODT' ).    " Added By Rajesh_Rathod on 09//10/23
***                AND zlity  in ( 'DBK' , 'RODT' ).    " Added By Rajesh_Rathod on 30/11/23
*
*            SELECT single LRDT , lrno
*              INTO ( @zadvmuth1-zairdat1 , @zadvmuth1-ZAIRNO1 )
*              from zadvmuth
*              WHERE vbeln EQ @zadvmuth-vbeln
*              AND zlity  = 'DBK'.

*          SELECT SINGLE zairdat1 , zairno1 , modeoftr
          SELECT SINGLE zairdat1 , zairno1                      "+ BOC added on RR 08.01.2024
*                           INTO ( @zadvmuth1-zairdat1 , @zadvmuth1-zairno1, @zadvmuth1-modeoftr )
                           INTO ( @zadvmuth1-zairdat1 , @zadvmuth1-zairno1 )"+ BOC added on RR 08.01.2024
                           FROM zadvmuth1
                          WHERE vbeln EQ @zadvmuth-vbeln "
                          AND zlity  = 'DBK'.


        ENDIF.
        "+ EOC Added By Rajesh_Rathod on 30/11/23

        IF sy-subrc IS INITIAL.
          CLEAR temp_zlity. " Added on 04.06.2008
          MOVE:zadvmuth-zlity TO temp_zlity." Added on 04.06.2008
          IF zadvmuth-zpsel = 'D'.
            rad1 = 'X'.
          ELSEIF zadvmuth-zpsel = 'C'.
            rad2 = 'X'.
          ELSEIF zadvmuth-zpsel = 'T'.
            rad3 = 'X'.
          ENDIF.

          IF zadvmuth-extp = 'X'.
                       mul = 'X'.
            sin = ' '.        "+ By Rajesh_Rathod on 01.12.2023
          ELSE.
             sin = 'X'.
            mul = ' '.       "+ By Rajesh_Rathod on 01.12.2023
          ENDIF.

          SELECT SINGLE *
                 INTO zadvmuth1
                 FROM zadvmuth1
                WHERE vbeln EQ zadvmuth-vbeln
*                 AND ZLITY = 'DBK'.     "added by Rajesh R pn dated 25/09/23
                 AND zlity = temp_zlity. "in ( 'DBK' , 'RODT' ). "added by Rajesh_Rathod on dated 09/10/23
          IF sy-subrc <> 0.
            SELECT SINGLE *
                       INTO zadvmuth1
                       FROM zadvmuth1
                      WHERE vbeln EQ zadvmuth-vbeln.
*                 AND ZLITY = 'DBK'.     "added by Rajesh R pn dated 25/09/23
*                 AND zlity = temp_zlity. "in ( 'DBK' , 'RODT' ). "added by farhan on dated 21.02.2024
          ENDIF.
          "+ boc By Rajesh_Rathod on 06.01.2024
          zadvmuth1-vatno = temp_zadvmuth1-vatno.
*          zadvmuth1-conl1 = temp_zadvmuth1-conl1.
*          zadvmuth1-portl1 = temp_zadvmuth1-portl1.
          zadvmuth1-modeoftr = temp_zadvmuth1-modeoftr.

          zadvmuth1-vtext = temp_zadvmuth1-vtext.         "added by Rajesh_Rathod on dated 12.01.2024

          IF  temp_zadvmuth1 IS NOT INITIAL.
            zadvmuth1-znbname = temp_zadvmuth1-znbname.
          ENDIF.

          IF temp_zadvmuth1-znbstreet2 IS NOT INITIAL.
            zadvmuth1-znbstreet2 = temp_zadvmuth1-znbstreet2.
          ENDIF.

          IF temp_zadvmuth1-znbstreet3 IS NOT INITIAL.
            zadvmuth1-znbstreet3 = temp_zadvmuth1-znbstreet3.
          ENDIF.

          IF temp_zadvmuth1-znbort IS NOT INITIAL.
            zadvmuth1-znbort = temp_zadvmuth1-znbort.
          ENDIF.

          IF temp_zadvmuth1-znbort IS NOT INITIAL.
            zadvmuth1-znbort = temp_zadvmuth1-znbort.
          ENDIF.

          IF temp_zadvmuth1-znbswift IS NOT INITIAL.
            zadvmuth1-znbswift = temp_zadvmuth1-znbswift.
          ENDIF.

          IF temp_zadvmuth1-znbacno IS NOT INITIAL.
            zadvmuth1-znbacno = temp_zadvmuth1-znbacno.
          ENDIF.

           IF temp_zadvmuth1-ZBOEDT IS NOT INITIAL.
            zadvmuth1-ZBOEDT = temp_zadvmuth1-ZBOEDT.
          ENDIF.

          "+ eco By Rajesh_Rathod on 06.01.2024

          SELECT SINGLE *
                 INTO zadvmuth2
                 FROM zadvmuth2
                WHERE vbeln EQ zadvmuth-vbeln.
            IF TEMP_ZADVMUTH2-VBELN <> zadvmuth2-vbeln.
            CLEAR: TEMP_ZADVMUTH2.
            ENDIF.

          "+ BOC ADDED by rajesh_rathod on 05.01.2024
          IF zadvmuth1-vatno IS INITIAL.
            zadvmuth1-vatno    = temp_zadvmuth1-vatno.
          ENDIF.
*          zadvmuth1-modbdate = temp_zadvmuth1-modbdate.
          IF zadvmuth1-trsp3  IS INITIAL.
            zadvmuth1-trsp3    = temp_zadvmuth1-trsp3.
          ENDIF.
          IF zadvmuth1-conl1 IS INITIAL.
             zadvmuth1-conl1    = temp_zadvmuth1-conl1.
          ENDIF.
          IF zadvmuth1-conl2 IS INITIAL.
             zadvmuth1-conl2    = temp_zadvmuth1-conl2.
          ENDIF.
          IF zadvmuth1-conl3 IS INITIAL.
             zadvmuth1-conl3    = temp_zadvmuth1-conl3.   "+ added on 11.01.2024
          ENDIF.
          IF zadvmuth1-conl4  IS INITIAL.
             zadvmuth1-conl4    = temp_zadvmuth1-conl4.    "+ added on 11.01.2024
          ENDIF.
          IF zadvmuth1-portl1  IS INITIAL.
             zadvmuth1-portl1   = temp_zadvmuth1-portl1.
          ENDIF.
          IF zadvmuth1-portl2 IS INITIAL.
             zadvmuth1-portl2   = temp_zadvmuth1-portl2.
          ENDIF.
          IF zadvmuth1-portl3 IS INITIAL.
             zadvmuth1-portl3   = temp_zadvmuth1-portl3.     "+ added on 11.01.2024
          ENDIF.
          IF zadvmuth1-portl4  IS INITIAL.
             zadvmuth1-portl4   = temp_zadvmuth1-portl4.     "+ added on 11.01.2024
          ENDIF.
          IF zadvmuth1-vasl1  IS INITIAL.
             zadvmuth1-vasl1    = temp_zadvmuth1-vasl1.
          ENDIF.
          IF zadvmuth1-etal1 IS INITIAL.
             zadvmuth1-etal1    = temp_zadvmuth1-etal1.
          ENDIF.
          IF zadvmuth1-edtl1 IS INITIAL.
             zadvmuth1-edtl1    = temp_zadvmuth1-edtl1.
          ENDIF.
          IF  zadvmuth1-modbdate IS INITIAL.
              zadvmuth1-modbdate = temp_zadvmuth1-modbdate.
          ENDIF.
          IF zadvmuth1-zairno1 IS INITIAL.
             zadvmuth1-zairno1 = temp_zadvmuth1-zairno1.     "+ added by rajesh_rathod on 16.01.2024
          ENDIF.
          IF zadvmuth1-zairdat1 IS INITIAL.
             zadvmuth1-zairdat1 = temp_zadvmuth1-zairdat1.   "+ added by rajesh_rathod on 16.01.2024
          ENDIF.

         IF temp_zadvmuth2-chano IS NOT INITIAL.
             zadvmuth2-chano   = temp_zadvmuth2-chano.
          ENDIF.
          IF temp_zadvmuth2-netamt IS NOT INITIAL.
             zadvmuth2-netamt  = temp_zadvmuth2-netamt.
          ENDIF.
          IF temp_zadvmuth2-taxamt IS NOT INITIAL.
             zadvmuth2-taxamt  = temp_zadvmuth2-taxamt.
          ENDIF.
          IF  temp_zadvmuth2-chadt IS NOT INITIAL.
              zadvmuth2-chadt   = temp_zadvmuth2-chadt.
          ENDIF.
          IF temp_zadvmuth2-sbcamt IS NOT INITIAL.
             zadvmuth2-sbcamt  = temp_zadvmuth2-sbcamt.
          ENDIF.
          IF temp_zadvmuth2-totamt IS NOT INITIAL.
             zadvmuth2-totamt  = temp_zadvmuth2-totamt.
          ENDIF.
          IF temp_zadvmuth2-ship1 IS NOT INITIAL.
             zadvmuth2-ship1   = temp_zadvmuth2-ship1.
          ENDIF.
          IF temp_zadvmuth2-ship2 IS NOT INITIAL.
             zadvmuth2-ship2   = temp_zadvmuth2-ship2.
          ENDIF.

          "+ EOC ADDED by rajesh_rathod on 05.01.2024



          "+BOC added by Rajesh_rathod on 01.12.2023
*            IF zadvmuth-zlity = 'RODT'.
*          SELECT SINGLE zairdat1 , ZAIRNO1
*                 INTO ( @zadvmuth-LRDT , @zadvmuth-lrno )
*                 FROM zadvmuth1
*                WHERE vbeln EQ @zadvmuth-vbeln "
*                AND zlity  = 'RODT'.
*            endif.

          "+ Commited By rajesh_rathod on 16.01.2024

          IF zadvmuth-zlity = 'RODT'.
*            SELECT SINGLE zairdat1 , zairno1 , modeoftr
*
*                   INTO ( @zadvmuth1-zairdat1 , @zadvmuth1-zairno1, @zadvmuth1-modeoftr )
*
*                   FROM zadvmuth1
*                  WHERE vbeln EQ @zadvmuth-vbeln "
*                  AND zlity  = 'DBK'. "in ( 'DBK' , 'RODT' ).    " Added By Rajesh_Rathod on 09//10/23
**                AND zlity  in ( 'DBK' , 'RODT' ).    " Added By Rajesh_Rathod on 30/11/23
            "+ Commited By rajesh_rathod on 16.01.2024

            DATA : temp_No2 TYPE t173t-bezei.

            SELECT SINGLE modeoftr FROM zadvmuth1 INTO zadvmuth1-modeoftr WHERE  vbeln EQ zadvmuth-vbeln
                                                                           AND zlity  = 'DBK'.

            temp_No2 = zadvmuth1-modeoftr.
            IF temp_no2 CA '1234567890'.
              SELECT SINGLE bezei
                FROM t173t
                INTO @data(wa-bezei2) WHERE vsart = @temp_No2.

              zadvmuth1-modeoftr =  wa-bezei2.
            ENDIF.

*          SELECT SINGLE *
*                 INTO zadvmuth1
*                 FROM zadvmuth1
*                WHERE vbeln EQ zadvmuth-vbeln
*                 AND ZLITY = 'DBK'.     "added by Rajesh R pn dated 25/09/23
**                 AND zlity = temp_zlity.


*            SELECT single LRDT , lrno
*              INTO ( @zadvmuth1-zairdat1 , @zadvmuth1-ZAIRNO1 )
*              from zadvmuth
*              WHERE vbeln EQ @zadvmuth-vbeln
*              AND zlity  = 'DBK'.

          ENDIF.

*             "+EOC added by Rajesh_rathod on 01.12.2023

          IF zadvmuth1-cvat = 'X'.
            aval = 'X'.
            naval = ' '.            "+ By Rajesh_Rathod on 01.12.2023
          ELSE.
            naval = 'X'.
            aval = ' '.             "+ By Rajesh_Rathod on 01.12.2023
          ENDIF.

*--selecting the Invoice item details
          SELECT * FROM zmatdesc
                   INTO CORRESPONDING FIELDS OF TABLE i_matdesc
                   WHERE vbeln = zadvmuth-vbeln.
          IF NOT i_matdesc IS INITIAL.
            SELECT vbeln
                   posnr
                   fkimg
                   meins
              FROM vbrp
              INTO CORRESPONDING FIELDS OF TABLE i_invdet
              FOR ALL ENTRIES IN i_matdesc
              WHERE vbeln = i_matdesc-vbeln AND
                     posnr = i_matdesc-posnr.
          ENDIF.
          LOOP AT i_invdet INTO wa_invdet.
            READ TABLE i_matdesc INTO wa_matdesc
                       WITH KEY vbeln = wa_invdet-vbeln
                                posnr = wa_invdet-posnr.
            IF sy-subrc EQ 0.
              MOVE : wa_matdesc-matnr       TO wa_invdet-matnr,
                     wa_matdesc-maktx       TO wa_invdet-arktx,
                     wa_matdesc-quotacategory TO wa_invdet-quotacategory,
                     wa_matdesc-description TO wa_invdet-description,
                     wa_matdesc-matx1       TO wa_invdet-matx1,
                     wa_matdesc-matx2       TO wa_invdet-matx2,
                     wa_matdesc-matx3       TO wa_invdet-matx3,
                     wa_matdesc-stlno       TO wa_invdet-stlno,
                     wa_matdesc-bstkd       TO wa_invdet-bstkd,
                     wa_matdesc-rate        TO wa_invdet-rate,
                     wa_matdesc-value       TO wa_invdet-value,
                     wa_matdesc-waerk       TO wa_invdet-waerk,
                     wa_matdesc-prposnr     TO wa_invdet-prposnr.
              MODIFY i_invdet FROM wa_invdet TRANSPORTING matnr arktx
                              quotacategory description matx1 matx2 matx3
                              stlno bstkd rate value waerk prposnr
                              WHERE vbeln = wa_matdesc-vbeln
                              AND   posnr = wa_matdesc-posnr.
              CLEAR : wa_invdet,
                      wa_matdesc.
            ENDIF.
          ENDLOOP.

          SELECT SINGLE fkart
                        fkdat
                        knumv
                        waerk
                   FROM vbrk
                   INTO CORRESPONDING FIELDS OF wa_head
                  WHERE vbeln EQ zadvmuth-vbeln.

*--MOVING CURRENCY TO SCREEN FIELDS OF 3004
          MOVE : wa_head-waerk TO v_waerk1,
                 wa_head-waerk TO v_waerk2,
                 wa_head-waerk TO v_waerk3,
                 wa_head-waerk TO v_waerk4,
                 wa_head-waerk TO v_waerk5,
                 wa_head-waerk TO v_waerk6,
                 wa_head-waerk TO v_waerk7,
                 wa_head-waerk TO v_waerk8,
                 'USD' TO v_usd.
          MOVE wa_head-waerk TO: v_1waerk,
                                        v_2waerk,
                                        v_3waerk,
                                        v_4waerk,
                                        v_5waerk,
                                        v_6waerk.


*--MOVING GROSS, NET WEIGHT & VOLUME IN SCREEN 3002

* select vbrp~vbeln   sum( ntgew )
*            sum( brgew ) sum( volum )
*            vbrp~gewei vbrp~voleh
*    into (ZADVMUTH-vbeln,ZADVMUTH-ntgew,ZADVMUTH-brgew,
*          ZADVMUTH-volum,ZADVMUTH-gewei,ZADVMUTH-voleh)
*    from vbrp
*    where vbeln = zadvmuth-vbeln
*    group by vbrp~vbeln vbrp~gewei vbrp~voleh.
* endselect.

          "+ BOC added by Rajesh_Rathod on 04.12.2023
          IF zadvmuth1-modbdate IS INITIAL.

            SELECT SINGLE modbdate FROM zadvmuth1 INTO zadvmuth1-modbdate WHERE  vbeln = zadvmuth-vbeln
                 AND  modbdate NE '00000000'.
*                                                                    and    ZLITY = 'DBK'.
          ENDIF.
          "+ EOC added by Rajesh_Rathod on 04.12.2023




*--selecting material group of the material--*
*--for acl changes on 20.03.2005
          SELECT SINGLE matgrp
                   INTO v_matgrp
                   FROM zmmast
                  WHERE matnr EQ zadvmuth-matnr.

*--selecting the licences details attached to the billing documento
          SELECT *
            FROM zadvmuti
            INTO TABLE i_advmuti
           WHERE vbeln EQ zadvmuth-vbeln.

*--Selecting the rate--*
          SELECT SINGLE kbetr
                   INTO v_kbetr
                   FROM konv
                  WHERE knumv EQ wa_head-knumv
                    AND kposn EQ '10'
                    AND kschl EQ c_kschl.

          SELECT *
            FROM zbrcdet
            INTO CORRESPONDING FIELDS OF TABLE i_brcdet
           WHERE vbeln EQ zadvmuth-vbeln.

          IF sy-subrc IS NOT INITIAL.
            IF NOT zadvmuth-vbeln IS INITIAL.
              SELECT vbeln
                     buzei
                     wrbtr
                     dmbtr
                     budat
                     bldat
                FROM bsid
                INTO CORRESPONDING FIELDS OF TABLE i_brcdet
               WHERE vbeln = zadvmuth-vbeln
                 AND blart = 'DA'.
            ENDIF.
          ENDIF.

* selecting the EPCG LIc Attached
          SELECT * FROM zepcgati INTO TABLE i_zepcgati
                          WHERE vbeln = zadvmuth-vbeln.
          IF i_zepcgati[] IS NOT INITIAL.
            v_chk_epcg = 'X'.
          ELSE.
            v_chk_epcg = ' '.
          ENDIF.
*          MOVE:    zepcgat-zalno TO zepcgh-zalno.

*-- to display shipment type description
          READ TABLE it_shiptyp INTO wa_shiptyp
                     WITH KEY vsart = zadvmuth-zshtyp.
          IF sy-subrc IS INITIAL.
            MOVE wa_shiptyp-bezei TO t173t-bezei.
          ELSE.
            CLEAR t173t-bezei.
          ENDIF.

*--locking the billing document number
          CALL FUNCTION 'ENQUEUE_EYVBELN'
            EXPORTING
              mode_zadvmuth  = 'E'
              mandt          = sy-mandt
              bukrs          = zadvmuth-bukrs
              vbeln          = zadvmuth-vbeln
            EXCEPTIONS
              foreign_lock   = 1
              system_failure = 2
              OTHERS         = 3.
          IF sy-subrc <> c_0.
            IF sy-subrc EQ c_1.
              v_flag = c_0.
            ENDIF.

            MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
                    WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
          ENDIF.


          PERFORM read_text.

          REFRESH i_mytable.
          REFRESH i_lines.
          CLEAR wa_lines.
          CLEAR wa_mytable.

          wa_thead-tdid       = 'ST'.
          wa_thead-tdspras    = 'E'.
          wa_thead-tdobject   = 'TEXT'.
          wa_thead-tdname     = zadvmuth-vbeln.

*--to check whether the standard text is present
*-- r not
          SELECT SINGLE tdname
                   FROM stxh
                   INTO v_tdname
                  WHERE tdname EQ zadvmuth-vbeln
                    AND tdobject EQ 'TEXT'
                    AND tdid EQ 'ST'
                    AND tdspras EQ 'EN'.

*--reading the long text entered in the editor
          DATA v_line_length TYPE i.
          IF sy-subrc IS INITIAL.
            CALL FUNCTION 'READ_TEXT'
              EXPORTING
                client   = sy-mandt
                id       = wa_thead-tdid
                language = wa_thead-tdspras
                name     = wa_thead-tdname
                object   = wa_thead-tdobject
              TABLES
                lines    = i_lines.
          ENDIF.

*          DELETE i_lines WHERE tdline = '#'.
          LOOP AT i_lines INTO wa_lines.
            wa_mytable = wa_lines-tdline.
*           to truncate last character(#) which was added when save
            v_line_length = strlen( wa_mytable ).
*            v_line_length = v_line_length - 1.
            IF v_line_length > 0.
              wa_mytable = wa_mytable+0(v_line_length).
            ENDIF.
            CLEAR v_line_length.
*           end of truncation
            APPEND wa_mytable TO i_mytable.
          ENDLOOP.


          REFRESH i_mytable1.
          REFRESH i_lines1.
          CLEAR wa_lines1.
          CLEAR wa_mytable1.
          CLEAR v_markno.
          CLEAR v_line_length.

          CONCATENATE zadvmuth-vbeln 'S' INTO v_markno.
          wa_thead-tdid       = 'ST'.
          wa_thead-tdspras    = 'E'.
          wa_thead-tdobject   = 'TEXT'.
          wa_thead-tdname     = v_markno.

*--to check whether the standard text is present
*-- r not
          SELECT SINGLE tdname
                   FROM stxh
                   INTO v_tdname
                  WHERE tdname EQ v_markno
                    AND tdobject EQ 'TEXT'
                    AND tdid EQ 'ST'
                    AND tdspras EQ 'EN'.

*--reading the long text entered in the editor
*          data v_line_length type i.
          IF sy-subrc IS INITIAL.
            CALL FUNCTION 'READ_TEXT'
              EXPORTING
                client   = sy-mandt
                id       = wa_thead-tdid
                language = wa_thead-tdspras
                name     = wa_thead-tdname
                object   = wa_thead-tdobject
              TABLES
                lines    = i_lines1.
          ENDIF.

          DELETE i_lines1 WHERE tdline = '#'.
          LOOP AT i_lines1 INTO wa_lines1.
            wa_mytable1 = wa_lines1-tdline.
*           to truncate last character(#) which was added when save
            v_line_length = strlen( wa_mytable1 ).
            v_line_length = v_line_length - 1.
            IF v_line_length > 0.
              wa_mytable1 = wa_mytable1+0(v_line_length).
            ENDIF.
            CLEAR v_line_length.
*           end of truncation
            APPEND wa_mytable1 TO i_mytable1.
          ENDLOOP.

          REFRESH i_mytable2.
          REFRESH i_lines2.
          CLEAR wa_lines2.
          CLEAR wa_mytable2.
          CLEAR v_nokind.
          CLEAR v_line_length.

          CONCATENATE zadvmuth-vbeln 'N' INTO v_nokind.
          wa_thead-tdid       = 'ST'.
          wa_thead-tdspras    = 'E'.
          wa_thead-tdobject   = 'TEXT'.
          wa_thead-tdname     = v_nokind.

*--to check whether the standard text is present
*-- r not
          SELECT SINGLE tdname
                   FROM stxh
                   INTO v_tdname
                  WHERE tdname EQ v_nokind
                    AND tdobject EQ 'TEXT'
                    AND tdid EQ 'ST'
                    AND tdspras EQ 'EN'.

*--reading the long text entered in the editor
*          data v_line_length type i.
          IF sy-subrc IS INITIAL.
            CALL FUNCTION 'READ_TEXT'
              EXPORTING
                client   = sy-mandt
                id       = wa_thead-tdid
                language = wa_thead-tdspras
                name     = wa_thead-tdname
                object   = wa_thead-tdobject
              TABLES
                lines    = i_lines2.
          ENDIF.

          DELETE i_lines2 WHERE tdline = '#'.
          LOOP AT i_lines2 INTO wa_lines2.
            wa_mytable2 = wa_lines2-tdline.
*           to truncate last character(#) which was added when save
            v_line_length = strlen( wa_mytable2 ).
            v_line_length = v_line_length - 1.
            IF v_line_length > 0.
              wa_mytable2 = wa_mytable2+0(v_line_length).
            ENDIF.
            CLEAR v_line_length.
*           end of truncation
            APPEND wa_mytable2 TO i_mytable2.
          ENDLOOP.

        ENDIF.
      ENDIF.


      IF v_flag = c_1.

        zadvmuth-total = zadvmuth-brgew * zadvmuth-rate.
        zadvmuth-zbfob = ( zadvmuth-zbinv + zadvmuth-zbinv2 +
                           zadvmuth-zbinv3 + zadvmuth-zbinv4 )
                       - ( zadvmuth-zbfrt + zadvmuth-zbins +
                           zadvmuth-zbcomm + zadvmuth-zbdis ).
        IF zadvmuth1-modinvamt IS NOT INITIAL.
          zadvmuth-zspfob = zadvmuth1-modinvamt - ( zadvmuth-zspfrt +
                             zadvmuth-zspin + zadvmuth-zspcom +
                             zadvmuth-zspdis )
                             - ( zadvmuth-tstchg + zadvmuth-fincst +
                             zadvmuth-pckchg + zadvmuth-ddelchg +
                             zadvmuth-regchg + zadvmuth-zduty ). "+ zadvmuth1-text_chrg ).
        ELSE.
          zadvmuth-zspfob = zadvmuth-netwr - ( zadvmuth-zspfrt +
                             zadvmuth-zspin + zadvmuth-zspcom +
                             zadvmuth-zspdis )
                             - ( zadvmuth-tstchg + zadvmuth-fincst +
                             zadvmuth-pckchg + zadvmuth-ddelchg +
                             zadvmuth-regchg + zadvmuth-zduty ). "" zadvmuth1-text_chrg ).
          "" comment on 21.01.2014
        ENDIF.
        zadvmuth-zbfobusd = zadvmuth-usexrt * zadvmuth-zbfob.
        v_amtinr  = zadvmuth-zbinv * zadvmuth-zbex.
*--Added for multiple currencies in BRC Tab
        v_amtinr2 = zadvmuth-zbinv2 * zadvmuth-zbex2.
        v_amtinr3 = zadvmuth-zbinv3 * zadvmuth-zbex3.
        v_amtinr4 = zadvmuth-zbinv4 * zadvmuth-zbex4.
*--end of addition

***--- Previous Code Commented on 09-07-2014 by Santosh
**        v_frtinr  = zadvmuth-zbfrt * zadvmuth-zbfrt1.
**        v_insinr  = zadvmuth-zbins * zadvmuth-zbins1.
**        v_cominr  = zadvmuth-zbcomm * zadvmuth-zbcomm1.
**        v_disinr  = zadvmuth-zbdis * zadvmuth-zbdis1.
***--- Previous Code Commented ended on 09-07-2014 by Santosh

*--- New Code Added on 09-07-2014 by Santosh
*      IF zadvmuth-zbfrt IS NOT INITIAL AND
*         zadvmuth-zbfrt1 IS NOT INITIAL.
*        v_frtinr  = zadvmuth-zbfrt * zadvmuth-zbfrt1.
*      ENDIF.
*      IF zadvmuth-zbins IS NOT INITIAL AND
*             zadvmuth-zbins1 IS NOT INITIAL.
*        v_insinr  = zadvmuth-zbins * zadvmuth-zbins1.
*      ENDIF.
*      IF zadvmuth-zbcomm  IS NOT INITIAL AND
*             zadvmuth-zbcomm1 IS NOT INITIAL .
*        v_cominr  = zadvmuth-zbcomm * zadvmuth-zbcomm1.
*      ENDIF.
*      IF zadvmuth-zbdis  IS NOT INITIAL AND
*             zadvmuth-zbdis1 IS NOT INITIAL .
*        v_disinr  = zadvmuth-zbdis * zadvmuth-zbdis1.
*      ENDIF.
*        v_fobinr  = ( v_amtinr + v_amtinr2 + v_amtinr3 + v_amtinr4 ) -
*                    ( v_frtinr + v_insinr + v_cominr + v_disinr ).

*--- New Code Ended on 09-07-2014 by Santosh

*--- New Code Added on 17-07-2014 by Santosh

        v_fobinr  = ( v_amtinr + v_amtinr2 + v_amtinr3 + v_amtinr4 ) -
                    ( zadvmuth-zbfrt1 + zadvmuth-zbins1
                      + zadvmuth-zbcomm1 + zadvmuth-zbdis1 ).

*--- New Code Ended on 17-07-2014 by Santosh

        v_amtinr1 = zadvmuth-netwr  * zadvmuth-zbex.
        v_frtinr1 = zadvmuth-zspfrt * zadvmuth-zbex.
        v_insinr1 = zadvmuth-zspin  * zadvmuth-zbex.
        v_cominr1 = zadvmuth-zspcom * zadvmuth-zbex.
        v_disinr1 = zadvmuth-zspdis * zadvmuth-zbex.
        v_fobinr1 = zadvmuth-zspfob * zadvmuth-zbex.

        v_tstchg  = zadvmuth-tstchg  * zadvmuth-zspex.
        v_fincst  = zadvmuth-fincst  * zadvmuth-zspex.
        v_pckchg  = zadvmuth-pckchg  * zadvmuth-zspex.
        v_delchg  = zadvmuth-ddelchg * zadvmuth-zspex.
        v_regchg  = zadvmuth-regchg  * zadvmuth-zspex.
        v_duty    = zadvmuth-zduty   * zadvmuth-zspex.


        v_fobinr1 = zadvmuth-zspfob   * zadvmuth-zspex.
* end of addition 28/03/2005

      ENDIF.

      zadvmuth1-bdbk1 = zadvmuth1-edbka - zadvmuth1-scra1.
      zadvmuth1-bdbk2 = zadvmuth1-bdbk1 - zadvmuth1-scra2.
      zadvmuth1-bdbk3 = zadvmuth1-bdbk2 - zadvmuth1-scra3.





*----------------------------------------------------------------------*
*--back
*----------------------------------------------------------------------*
    WHEN 'BACK'.
      CLEAR ok_code.

*--releasing the lock on billing document number
      CALL FUNCTION 'DEQUEUE_EYVBELN'
        EXPORTING
          mode_zadvmuth = 'E'
          mandt         = sy-mandt
          bukrs         = zadvmuth-bukrs
          vbeln         = zadvmuth-vbeln.

      LEAVE TO SCREEN 0.


*----------------------------------------------------------------------*
*--clear
*----------------------------------------------------------------------*
    WHEN 'CLEAR'.

*--releasing the lock on billing document number
      CALL FUNCTION 'DEQUEUE_EYVBELN'
        EXPORTING
          mode_zadvmuth = 'E'
          mandt         = sy-mandt
          bukrs         = zadvmuth-bukrs
          vbeln         = zadvmuth-vbeln.


*--WHEN REFRESH BUTTON IS PRESSED
      PERFORM clear_data.
      CLEAR:  ok_code,
              zadvmuth,
              zadvmuti,
              v_flag,
              v_tflag,
              v_nblandl1,
              v_nblandl2,
              v_ialandl1,
              v_ialandl2,
              v_landl1,
              v_landl2,
              v_landl3,
              v_landl4,
              v_landl5,
              v_landl6,
              v_landl7,
              v_landl8,
              v_landl9,
              v_landl10,
              rad1,
              rad2,
              rad3,
              aval,
              naval,
              sin,
              mul,
              v_frtinr,
              v_insinr,
              v_cominr,
              v_disinr,
              v_fobinr,
              v_amtinr,
              v_amtinr2,
              v_amtinr3,
              v_amtinr4,
              v_fobinr,
              v_tab1,
              v_tab,
              v_markno,
              v_zcnf,
              v_fwdag.
      REFRESH : i_advmuti,
                i_advmuti1,
                i_licences,
                i_mytable1,
                i_lines1,
                i_mytable,
                i_lines.

*      g_ztabstrip-pressed_tab  = 'ZTABSTRIP_FC1'.
*----------------------------------------------------------------------*
*--lic
*----------------------------------------------------------------------*
      BREAK pmg-abap02.
    WHEN 'LIC'.
      CLEAR ok_code.
      REFRESH : i_licences,
                i_advmuti2.
      i_advmuti2[] = i_advmuti[].
      CLEAR wa_licences.
      CALL SCREEN '3010' STARTING AT 05 10 ENDING AT 140 25.

*----------------------------------------------------------------------*
*--conv
*----------------------------------------------------------------------*
*--when to local button is pressed in screen brc details tab
    WHEN 'CONV'.
      CLEAR ok_code.
      CLEAR : v_amtinr,
*--Added for multiple currencies in BRC Tab
              v_amtinr2,
              v_amtinr3,
              v_amtinr4,
*--end of addition
              v_frtinr,
              v_insinr,
              v_cominr,
              v_disinr,
              v_fobinr.

      v_amtinr  = zadvmuth-zbinv * zadvmuth-zbex.
*--Added for multiple currencies in BRC Tab
      v_amtinr2 = zadvmuth-zbinv2 * zadvmuth-zbex2.
      v_amtinr3 = zadvmuth-zbinv3 * zadvmuth-zbex3.
      v_amtinr4 = zadvmuth-zbinv4 * zadvmuth-zbex4.
*--end of addition
*
*--- New Code Added on 17-07-2014 by Santosh
*      v_frtinr  = zadvmuth-zbfrt * zadvmuth-zbfrt1.
*      v_insinr  = zadvmuth-zbins * zadvmuth-zbins1.
*      v_cominr  = zadvmuth-zbcomm * zadvmuth-zbcomm1.
*      v_disinr  = zadvmuth-zbdis * zadvmuth-zbdis1.
*      v_fobinr  = ( v_amtinr + v_amtinr2 + v_amtinr3 + v_amtinr4 ) -
*                  ( v_frtinr + v_insinr + v_cominr + v_disinr ).

      v_fobinr  = ( v_amtinr + v_amtinr2 + v_amtinr3 + v_amtinr4 ) -
                  ( zadvmuth-zbfrt1 + zadvmuth-zbins1
                    + zadvmuth-zbcomm1 + zadvmuth-zbdis1 ).

*--- New Code Ended on 17-07-2014 by Santosh


*----------------------------------------------------------------------*
*--conv1
*----------------------------------------------------------------------*
*--When conversion button is pressed in shiping details tab
    WHEN 'CONV1'.
      CLEAR : ok_code,
              v_amtinr1,
              v_frtinr1,
              v_insinr1,
              v_cominr1,
              v_disinr1,
              v_fobinr1.
*      v_amtinr1 = zadvmuth-netwr * zadvmuth-zspex.
*      v_frtinr1 = zadvmuth-zspfrt * zadvmuth-zspex.
*      v_insinr1 = zadvmuth-zspin * zadvmuth-zspex.
*      v_cominr1 = zadvmuth-zspcom * zadvmuth-zspex.
*      v_disinr1 = zadvmuth-zspdis * zadvmuth-zspex.
*      v_fobinr1 = zadvmuth-zspfob * zadvmuth-zspex.

*code added by ravi kiran

      v_inr1 = zadvmuth1-modinvamt * zadvmuth-zspex.
      v_inr2 = zadvmuth-netwr * zadvmuth-zspex.
      v_inr3 = zadvmuth-zspfrt * zadvmuth-zspex.
      v_inr4 = zadvmuth-zspin * zadvmuth-zspex.
      v_inr5 = zadvmuth-zspcom * zadvmuth-zspex.
      v_inr6 = zadvmuth-zspdis * zadvmuth-zspex.

      v_inr7  = zadvmuth-tstchg * zadvmuth-zspex.
      v_inr8  = zadvmuth-fincst * zadvmuth-zspex.
      v_inr9  = zadvmuth-pckchg * zadvmuth-zspex.
      v_inr10 = zadvmuth-ddelchg * zadvmuth-zspex.
      v_inr11 = zadvmuth-regchg  * zadvmuth-zspex.
      v_inr12 = zadvmuth-zduty * zadvmuth-zspex.
      v_inr13 = zadvmuth1-text_chrg  * zadvmuth-zspex.
      v_inr14 = zadvmuth-zspfob * zadvmuth-zspex.
* end of addition


      v_tstchg  = zadvmuth-tstchg  * zadvmuth-zspex.
      v_fincst  = zadvmuth-fincst  * zadvmuth-zspex.
      v_pckchg  = zadvmuth-pckchg  * zadvmuth-zspex.
      v_delchg  = zadvmuth-ddelchg * zadvmuth-zspex.
      v_regchg  = zadvmuth-regchg  * zadvmuth-zspex.
      v_duty    = zadvmuth-zduty   * zadvmuth-zspex.

      zadvmuth-zspfob = zadvmuth-netwr - ( zadvmuth-zspfrt +
                               zadvmuth-zspin + zadvmuth-zspcom +
                               zadvmuth-zspdis )
                               - ( zadvmuth-tstchg + zadvmuth-fincst +
                               zadvmuth-pckchg + zadvmuth-ddelchg +
                               zadvmuth-regchg + zadvmuth-zduty ).

      v_fobinr1 = zadvmuth-zspfob   * zadvmuth-zspex.

*----------------------------------------------------------------------*
*--ztabstrip_fc5
*----------------------------------------------------------------------*

*--when long text tab is pressed--*
    WHEN 'ZTABSTRIP_FC5'.
      v_tab = c_1.
    WHEN 'ZTABSTRIP_FC3'.
      v_tab1 = c_1.
    WHEN OTHERS.

  ENDCASE.

**************************************added on 21.01.2014
  BREAK pmg-bp.
  TYPES : BEGIN OF ty_konv,
            knumv TYPE konv-knumv,
*        KPOSN TYPE konv-KPOSN,
            kschl TYPE konv-kschl,
            kwert TYPE konv-kwert,
          END OF ty_konv.

  DATA : it_konv TYPE TABLE OF ty_konv,
         it_coll TYPE TABLE OF ty_konv,
         wa_konv TYPE ty_konv,
         wa_coll TYPE ty_konv.

  DATA : v_kwert TYPE konv-kwert,
         v_knumv TYPE vbrk-knumv.

  SELECT SINGLE knumv FROM vbrk INTO v_knumv WHERE vbeln = v_vbeln.
*SELECT SINGLE KWERT FROM KONV INTO V_KWERT WHERE KNUMV = V_KNUMV AND KSCHL = 'ZP11'.
  IF zadvmuth1-text_chrg IS INITIAL.
    SELECT
           knumv
           kschl
           kwert
           FROM konv
           INTO TABLE it_konv
           WHERE knumv = v_knumv
             AND kschl = 'ZP11'.

    LOOP AT it_konv INTO wa_konv.

      MOVE-CORRESPONDING wa_konv TO wa_coll.
      COLLECT wa_coll INTO it_coll.
      CLEAR wa_coll.
    ENDLOOP.

    READ TABLE it_coll INTO wa_coll INDEX 1.

    MOVE wa_coll-kwert TO v_kwert.
***endif. "Commented By Teja

    zadvmuth1-text_chrg = v_kwert .
  ENDIF."Added by Teja for getting double the Service Tax
*************************************END ADDED

  DATA : v_augbl   TYPE bsad-augbl,
         v_augbl1  TYPE bsad-augbl,
         v_belnr   TYPE bsid-belnr,
         v_belnr_e TYPE bsid-belnr,
         v_wrbtr   TYPE bseg-wrbtr,
         v_bldat   TYPE bkpf-bldat,
         v_kursf   TYPE bkpf-kursf,
         v_gjahr   TYPE bsad-gjahr.
  TYPES : BEGIN OF ty_bsid,
            bukrs TYPE bsid-bukrs,
            gjahr TYPE bsid-gjahr,
            belnr TYPE bsid-belnr,
            wrbtr TYPE bsid-wrbtr,
            budat TYPE bsid-budat,
          END OF ty_bsid.
  DATA : it_bsid  TYPE TABLE OF ty_bsid,
         it_bseg1 TYPE TABLE OF ty_bsid,
         wa_bsid  TYPE ty_bsid.

  DATA : lv_belnr TYPE bsid-belnr,
         lv_amt   TYPE bsid-wrbtr,
         lv_gjahr TYPE bsid-gjahr.

  SELECT SINGLE augbl gjahr  INTO (v_augbl, v_gjahr) FROM bsad WHERE belnr = zadvmuth-vbeln
                                               AND bukrs = zadvmuth-bukrs.
  IF v_augbl IS NOT INITIAL.
    SELECT SINGLE augbl INTO (v_augbl1) FROM bsad WHERE belnr = v_augbl
                                                    AND bukrs = zadvmuth-bukrs
                                                    AND umsks = 'W'.
    IF v_augbl1 IS NOT INITIAL.
      CLEAR : lv_belnr, lv_gjahr.
      SELECT SINGLE belnr gjahr INTO (lv_belnr, lv_gjahr) FROM bsad WHERE belnr = v_augbl1
                                                                      AND bukrs = zadvmuth-bukrs
                                                                      AND umsks = 'W'
                                                                      AND blart = 'DA'.
      IF sy-subrc = 0.
        CLEAR : v_wrbtr, v_bldat, v_kursf.
        SELECT SINGLE bldat kursf INTO (v_bldat, v_kursf) FROM bkpf WHERE belnr = lv_belnr
                                                                    AND bukrs = zadvmuth-bukrs
                                                                    AND blart = 'DA'
                                                                    AND gjahr = lv_gjahr.

        SELECT SINGLE wrbtr INTO (v_wrbtr) FROM bseg WHERE belnr     = lv_belnr
                                                       AND bukrs     = zadvmuth-bukrs
                                                       AND gjahr     = lv_gjahr
*                                                 and buzei     = '001'
                                                       AND bschl     = '40'.
        zadvmuth-zbramt   = v_wrbtr.
        zadvmuth-zrvdat2  = v_bldat.
        zadvmuth-zbr_rate = v_kursf.

      ENDIF.

    ELSE.
      CLEAR : v_belnr_e.
      SELECT SINGLE belnr INTO (v_belnr_e) FROM bsad WHERE belnr = v_augbl
                                                   AND bukrs = zadvmuth-bukrs
                                                   AND gjahr = v_gjahr
                                                   AND hkont = '0023430010'.
      IF v_belnr_e IS INITIAL.
        SELECT SINGLE bldat kursf INTO (v_bldat, v_kursf) FROM bkpf WHERE belnr = v_augbl
                                                                      AND bukrs = zadvmuth-bukrs
                                                                      AND blart = 'DZ'
                                                                      AND gjahr = v_gjahr.
        IF sy-subrc = 0.
          SELECT SINGLE wrbtr INTO (v_wrbtr) FROM bseg     WHERE belnr = v_augbl
                                                            AND bukrs = zadvmuth-bukrs
                                                            AND gjahr = v_gjahr
                                                            AND buzei = '001'
                                                            AND bschl = '40'.
          zadvmuth-zbramt   = V_wrbtr.
          zadvmuth-zrvdat2  = V_bldat.
          zadvmuth-zbr_rate = V_kursf.
        ELSE.
          SELECT bukrs gjahr belnr wrbtr budat FROM bsad  INTO CORRESPONDING FIELDS OF TABLE
                                                         it_bsid WHERE augbl = v_augbl
                                                                   AND bukrs = zadvmuth-bukrs
*                                                          and gjahr = v_gjahr
                                                                   AND blart = 'DZ'
                                                                   AND umsks = 'A'.
*                                               and wrbtr = v_wrbtr.
          IF it_bsid IS NOT INITIAL.
            SELECT bukrs gjahr belnr wrbtr FROM bseg  INTO CORRESPONDING FIELDS OF TABLE it_bseg1
                                       FOR ALL ENTRIES IN it_bsid WHERE belnr = it_bsid-belnr
                                                                    AND bukrs = it_bsid-bukrs
                                                                    AND gjahr = it_bsid-gjahr
                                                                    AND buzei = '001'
                                                                    AND bschl = '40'.
          ENDIF.
          IF sy-subrc = 0.
            SORT it_bsid BY budat.
            LOOP AT it_bseg1 INTO wa_bsid.
              zadvmuth-zbramt   =  zadvmuth-zbramt + wa_bsid-wrbtr.

              CLEAR : wa_bsid, lv_belnr, lv_gjahr.
            ENDLOOP.
            LOOP AT it_bsid INTO wa_bsid.
              zadvmuth-zbramt   =  zadvmuth-zbramt + wa_bsid-wrbtr.
              lv_belnr = wa_bsid-belnr.
              lv_gjahr = wa_bsid-gjahr.

              AT LAST.
                SELECT SINGLE bldat kursf INTO (v_bldat, v_kursf) FROM bkpf WHERE belnr = lv_belnr
                                                                              AND bukrs = zadvmuth-bukrs
                                                                              AND blart = 'DZ'
                                                                              AND gjahr = lv_gjahr.
                zadvmuth-zrvdat2  = V_bldat.
                zadvmuth-zbr_rate = V_kursf.
                CLEAR : v_bldat , v_kursf.
              ENDAT.
              CLEAR : wa_bsid, lv_belnr, lv_gjahr.
            ENDLOOP.
          ENDIF.

        ENDIF.
      ENDIF.
    ENDIF.
  ELSE.
    CLEAR : v_belnr, v_gjahr.
    SELECT SINGLE belnr gjahr INTO (v_belnr, v_gjahr) FROM bsid WHERE belnr = zadvmuth-vbeln
                                                                  AND bukrs = zadvmuth-bukrs
                                                                  AND blart = 'DZ'.
    IF v_belnr IS NOT INITIAL.
      CLEAR : v_belnr_e.
      SELECT SINGLE belnr INTO (v_belnr_e) FROM bseg
                                                    WHERE vbeln = v_belnr
                                                      AND gjahr = v_gjahr
                                                      AND bukrs = zadvmuth-bukrs
                                                      AND hkont = '0023430010'.
      IF v_belnr_e IS INITIAL.
        SELECT bukrs gjahr belnr wrbtr FROM bsid INTO CORRESPONDING FIELDS OF TABLE it_bsid
                                                        WHERE vbeln = zadvmuth-vbeln
                                                         AND bukrs  = zadvmuth-bukrs
                                                         AND blart  = 'DZ'.
        IF sy-subrc = 0.

          LOOP AT it_bsid INTO wa_bsid.
            lv_belnr = wa_bsid-belnr.
            lv_amt   = wa_bsid-wrbtr.
            lv_gjahr = wa_bsid-gjahr.
            AT LAST.
              zadvmuth-zbramt   = lv_amt.
              v_augbl = lv_belnr.
              v_gjahr = lv_gjahr.
            ENDAT.
            CLEAR : wa_bsid, lv_belnr, lv_amt, lv_gjahr.
          ENDLOOP.
          SELECT SINGLE bldat kursf INTO (v_bldat, v_kursf) FROM bkpf WHERE belnr = v_augbl
                                                                      AND bukrs = zadvmuth-bukrs
                                                                      AND gjahr = v_gjahr
                                                                      AND blart = 'DZ'.
          zadvmuth-zrvdat2  = V_bldat.
          zadvmuth-zbr_rate = V_kursf.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.







ENDMODULE.                 " USER_COMMAND_3000  INPUT

*&SPWIZARD: INPUT MODULE FOR TS 'ZTABSTRIP'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: GETS ACTIVE TAB
MODULE ztabstrip_active_tab_get INPUT.
  ok_code = sy-ucomm.
  CASE ok_code.
    WHEN c_ztabstrip-tab1.
      g_ztabstrip-pressed_tab = c_ztabstrip-tab1.
    WHEN c_ztabstrip-tab2.
      g_ztabstrip-pressed_tab = c_ztabstrip-tab2.
    WHEN c_ztabstrip-tab3.
      g_ztabstrip-pressed_tab = c_ztabstrip-tab3.
    WHEN c_ztabstrip-tab4.
      g_ztabstrip-pressed_tab = c_ztabstrip-tab4.
    WHEN c_ztabstrip-tab5.
      g_ztabstrip-pressed_tab = c_ztabstrip-tab5.
    WHEN c_ztabstrip-tab6.
      g_ztabstrip-pressed_tab = c_ztabstrip-tab6.
    WHEN c_ztabstrip-tab7.
      g_ztabstrip-pressed_tab = c_ztabstrip-tab7.
    WHEN c_ztabstrip-tab8.
      g_ztabstrip-pressed_tab = c_ztabstrip-tab8.

    WHEN OTHERS.
*&SPWIZARD:      DO NOTHING
  ENDCASE.
ENDMODULE.                    "ZTABSTRIP_ACTIVE_TAB_GET INPUT
*&---------------------------------------------------------------------*
*&      Module  get_cursor  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE get_cursor INPUT.
*--to get the cursor position--*
  GET CURSOR FIELD tc_cursor-field
               LINE  tc_cursor-line
               AREA  tc_cursor-area.

ENDMODULE.                 " get_cursor  INPUT
*&---------------------------------------------------------------------*
*&      Module  document_chk  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE document_chk INPUT.
  IF NOT zadvmuth-vbeln IS INITIAL.
    SELECT SINGLE waerk
           INTO f_waerk
           FROM vbrk
           WHERE vbeln = zadvmuth-vbeln.
    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
      EXPORTING
        input  = zadvmuth-vbeln
      IMPORTING
        output = zadvmuth-vbeln.
*** Added On 17/01/2011
    DATA : lv_vbeln TYPE zadvmuth-vbeln.
    CLEAR lv_vbeln.
    SELECT SINGLE vbeln
    FROM zadvmuth
    INTO lv_vbeln
    WHERE vbeln EQ zadvmuth-vbeln.
*AND ZLITY = 'DBK'.
    IF sy-subrc IS NOT INITIAL.
      MESSAGE 'Export Invoice was not created' TYPE 'E'.
    ENDIF.
*** Ended

    SELECT SINGLE vbeln
                  fkart
             FROM vbrk
             INTO (v_vbeln,
                   v_fkart)
            WHERE vbeln EQ zadvmuth-vbeln.
    IF NOT sy-subrc IS INITIAL.
      MESSAGE e018(zems) WITH zadvmuth-vbeln.
    ELSE.
      BREAK obtdev1.
      IF NOT ( v_fkart EQ 'ZF50'
               OR v_fkart EQ 'ZF51'
               OR v_fkart EQ 'ZF52'
               OR v_fkart EQ 'ZF53'
               OR v_fkart EQ 'ZIIW'
               OR v_fkart EQ 'ZMWF'
               OR v_fkart EQ 'ZSMP'
               OR v_fkart EQ 'ZISW'
               OR v_fkart EQ 'ZMSF'
               OR v_fkart EQ 'ZPRO'
               OR v_fkart EQ 'ZPST').

*        MESSAGE e019(zems) WITH zadvmuth-vbeln.
      ELSE.
        CLEAR : v_vbeln, v_excl.
*--checking whether the enter billing document is attached with
*--licence or not
        SELECT SINGLE vbeln
                      excl
                 FROM zadvmuth
                 INTO (v_vbeln, v_excl)
                WHERE vbeln EQ zadvmuth-vbeln.
        IF NOT sy-subrc IS INITIAL.
          MESSAGE e036(zems) WITH 'Licence not Yet Attached'.
        ELSE.
          IF v_excl = 'X'.
            MESSAGE e036(zems) WITH 'Exp.Invoice Closed. Changes are not allowed'.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.

  ENDIF.

  DATA: v_aubel TYPE vbrp-aubel.

  SELECT SINGLE aubel
           FROM vbrp
           INTO v_aubel
          WHERE vbeln EQ zadvmuth-vbeln.
  CLEAR: vbak.
  SELECT SINGLE vbeln
                erdat
                 FROM vbak
                 INTO (vbak-vbeln,vbak-erdat)
                WHERE vbeln EQ v_aubel.

  SELECT SINGLE * FROM zvbak
                  WHERE vbeln EQ vbak-vbeln.

  SELECT SINGLE * FROM zvbap
                  WHERE vbeln EQ vbak-vbeln.
  REFRESH i_advitm.

  SELECT * FROM zadvitm
           INTO TABLE i_advitm
          WHERE vbeln EQ zadvmuth-vbeln
              AND posnr = '10'.   "+ BOC added on 09.01.2024
  SELECT SINGLE modeoftr FROM zsdtannxinv
                INTO v_modeoftr
                WHERE vbeln = zadvmuth-vbeln.
  PERFORM get_lc_details.

ENDMODULE.                 " document_chk  INPUT
*&---------------------------------------------------------------------*
*&      Module  EXIT_COMMAND  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE exit_command INPUT.
  IF ok_code NE 'TBANK'.
    LEAVE TO SCREEN 0.
  ENDIF.
ENDMODULE.                 " EXIT_COMMAND  INPUT
*&---------------------------------------------------------------------*
*&      Module  MANDT_CNAME  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE mandt_cname INPUT.
  IF zadvmuth-zcname IS INITIAL.
    MESSAGE 'Enter Name. Field is mandatory' TYPE 'E'.
  ENDIF.
ENDMODULE.                 " MANDT_CNAME  INPUT
*&---------------------------------------------------------------------*
*&      Module  CHK_TOBANK  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE chk_tobank INPUT.
*  IF zadvmuth-to_bank IS NOT INITIAL.
*    IF   zadvmuth-zcadd1 IS INITIAL
*      OR zadvmuth-zcadd2 IS INITIAL
*      OR zadvmuth-zcadd3 IS INITIAL.
**      OR zadvmuth-zctel IS INITIAL
**      OR zadvmuth-zcfax IS INITIAL
**      OR zadvmuth-zcswift IS INITIAL
**      OR zadvmuth-zcattn_per IS INITIAL.
*
*      MESSAGE 'Fill up the Bank Details' TYPE 'E'.
*    ENDIF.
*  ENDIF.

ENDMODULE.                 " CHK_TOBANK  INPUT
*&---------------------------------------------------------------------*
*&      Form  SAVE_UPRTXT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM save_uprtxt .

  IF fl_uptxt IS NOT INITIAL.

    CLEAR: wa_mytable, wa_lines, i_uplines[], i_uptable[].
    IF t_upper_txt IS NOT INITIAL.
      CALL METHOD t_upper_txt->get_text_as_r3table
        IMPORTING
          table = i_uptable.
    ENDIF.

    wa_thead-tdid       = 'ST'.
    wa_thead-tdspras    = 'E'.
    wa_thead-tdobject   = 'TEXT'.
    CONCATENATE zadvmuth-vbeln 'U' INTO wa_thead-tdname.

    LOOP AT i_uptable INTO wa_mytable.
*    CONCATENATE wa_mytable '#' INTO wa_mytable.
      wa_lines-tdline = wa_mytable.
      wa_lines-tdformat = '*'.
      APPEND wa_lines TO i_uplines.
    ENDLOOP.

    CALL FUNCTION 'SAVE_TEXT'
      EXPORTING
        client          = sy-mandt
        header          = wa_thead
        insert          = ''
        savemode_direct = ''
      TABLES
        lines           = i_uplines
      EXCEPTIONS
        id              = 1
        language        = 2
        name            = 3
        object          = 4
        OTHERS          = 5.

    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER
      sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.                     " IF sy-subrc <> 0.

  ENDIF.

  REFRESH: i_uplines, i_uptable.

* DI instructions

  CLEAR: wa_mytable, wa_lines, i_uplines[], i_uptable[], i_ditable[],
         i_dilines[].
  IF t_di_txt IS NOT INITIAL.
    CALL METHOD t_di_txt->get_text_as_r3table
      IMPORTING
        table = i_ditable.

    wa_thead-tdid       = 'ST'.
    wa_thead-tdspras    = 'E'.
    wa_thead-tdobject   = 'TEXT'.
    CONCATENATE zadvmuth-vbeln 'D' INTO wa_thead-tdname.

    LOOP AT i_ditable INTO wa_ditable.
      wa_lines-tdline = wa_ditable.
      wa_lines-tdformat = '*'.
      APPEND wa_lines TO i_dilines.
    ENDLOOP.

    CALL FUNCTION 'SAVE_TEXT'
      EXPORTING
        client          = sy-mandt
        header          = wa_thead
        insert          = ''
        savemode_direct = ''
      TABLES
        lines           = i_dilines
      EXCEPTIONS
        id              = 1
        language        = 2
        name            = 3
        object          = 4
        OTHERS          = 5.

    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER
      sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.                     " IF sy-subrc <> 0.

  ENDIF.

ENDFORM.                    " SAVE_UPRTXT
*&---------------------------------------------------------------------*
*&      Form  READ_TEXT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM read_text .
  REFRESH i_uptable.
  REFRESH i_uplines.
  CLEAR wa_lines.
  CLEAR wa_mytable.
  BREAK obtdev1.
  wa_thead-tdid       = 'ST'.
  wa_thead-tdspras    = 'E'.
  wa_thead-tdobject   = 'TEXT'.
  CONCATENATE zadvmuth-vbeln 'U' INTO wa_thead-tdname.

*--to check whether the standard text is present
*-- r not
  SELECT SINGLE tdname
           FROM stxh
           INTO v_tdname
          WHERE tdname EQ wa_thead-tdname
            AND tdobject EQ 'TEXT'
            AND tdid EQ 'ST'
            AND tdspras EQ 'EN'.

*--reading the long text entered in the editor
  DATA v_line_length TYPE i.
  IF sy-subrc IS INITIAL.
    CALL FUNCTION 'READ_TEXT'
      EXPORTING
        client   = sy-mandt
        id       = wa_thead-tdid
        language = wa_thead-tdspras
        name     = wa_thead-tdname
        object   = wa_thead-tdobject
      TABLES
        lines    = i_uplines.
  ENDIF.

*  DELETE i_uplines WHERE tdline = '#'.
  LOOP AT i_uplines INTO wa_lines.
    wa_mytable = wa_lines-tdline.
*           to truncate last character(#) which was added when save
    v_line_length = strlen( wa_mytable ).
*    v_line_length = v_line_length - 1.
    IF v_line_length > 0.
      wa_mytable = wa_mytable+0(v_line_length).
    ENDIF.
    CLEAR v_line_length.
*           end of truncation
    APPEND wa_mytable TO i_uptable.
  ENDLOOP.

  REFRESH i_ditable.
  REFRESH i_dilines.
  CLEAR wa_lines.
  CLEAR wa_ditable.
  wa_thead-tdid       = 'ST'.
  wa_thead-tdspras    = 'E'.
  wa_thead-tdobject   = 'TEXT'.
  CONCATENATE zadvmuth-vbeln 'D' INTO wa_thead-tdname.

*--to check whether the standard text is present
*-- r not
  SELECT SINGLE tdname
           FROM stxh
           INTO v_tdname
          WHERE tdname EQ wa_thead-tdname
            AND tdobject EQ 'TEXT'
            AND tdid EQ 'ST'
            AND tdspras EQ 'EN'.

*--reading the long text entered in the editor
  CLEAR v_line_length .
  IF sy-subrc IS INITIAL.
    CALL FUNCTION 'READ_TEXT'
      EXPORTING
        client   = sy-mandt
        id       = wa_thead-tdid
        language = wa_thead-tdspras
        name     = wa_thead-tdname
        object   = wa_thead-tdobject
      TABLES
        lines    = i_dilines.
  ENDIF.

*  DELETE i_uplines WHERE tdline = '#'.
  LOOP AT i_dilines INTO wa_lines.
    wa_ditable = wa_lines-tdline.
*           to truncate last character(#) which was added when save
    v_line_length = strlen( wa_ditable ).
*    v_line_length = v_line_length - 1.
    IF v_line_length > 0.
      wa_ditable = wa_ditable+0(v_line_length).
    ENDIF.
    CLEAR v_line_length.
*           end of truncation
    APPEND wa_ditable TO i_ditable.
  ENDLOOP.

ENDFORM.                    " READ_TEXT

*&---------------------------------------------------------------------*
*&      Form  CHK_TOBANK
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM chk_tobank .
  IF zadvmuth-to_bank IS NOT INITIAL.
    IF   zadvmuth-zcadd1 IS INITIAL
      OR zadvmuth-zcadd2 IS INITIAL
      OR zadvmuth-zcadd3 IS INITIAL.
*      OR zadvmuth-zctel IS INITIAL
*      OR zadvmuth-zcfax IS INITIAL
*      OR zadvmuth-zcswift IS INITIAL
*      OR zadvmuth-zcattn_per IS INITIAL.

*      MESSAGE 'Fill up the Bank Details in General Details Tab' TYPE 'E'.
    ENDIF.
  ENDIF.


  IF fl_chk IS INITIAL.
    MESSAGE 'Please go to Order Details Tab atleast once' TYPE 'E'.
  ENDIF.
ENDFORM.                    " CHK_TOBANK
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_3005  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_3005 INPUT.
  REFRESH: i_mytable, i_uptable.
  IF t_editor IS NOT INITIAL.
    CALL METHOD t_editor->get_text_as_r3table
      IMPORTING
        table = i_mytable.
  ENDIF.
  IF t_upper_txt IS NOT INITIAL.
    CALL METHOD t_upper_txt->get_text_as_r3table
      IMPORTING
        table = i_uptable.
  ENDIF.
  IF t_di_txt IS NOT INITIAL.
    CALL METHOD t_di_txt->get_text_as_r3table
      IMPORTING
        table = i_ditable.
  ENDIF.
ENDMODULE.                 " USER_COMMAND_3005  INPUT
*&---------------------------------------------------------------------*
*&      Form  SAVE_EPCG
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM save_epcg .
  IF v_chk_epcg EQ 'X'.
*    MOVE:  zadvmuth-vbeln TO zepcgat-vbeln,
*           sy-datum       TO zepcgat-doatt,
*           zepcgh-zalno     TO zepcgat-zalno.
    DATA : v_ati TYPE i.

    LOOP AT i_zepcgati INTO w_zepcgati.
      v_ati = v_ati + 1.
      MOVE :  zadvmuth-vbeln     TO zepcgati-vbeln,
              sy-datum           TO zepcgati-doatt,
              w_zepcgati-zalno   TO zepcgati-zalno,
              v_ati              TO zepcgati-posnr.
      MODIFY zepcgati.
    ENDLOOP.
    CLEAR : v_ati.
*    MODIFY zepcgat.
  ENDIF.
ENDFORM.                    " SAVE_EPCG
*&---------------------------------------------------------------------*
*&      Form  FILL_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fill_data .
  IF rad1 = 'X'.
    zadvmuth-zpsel = 'D'.
  ELSEIF rad2 = 'X'.
    zadvmuth-zpsel = 'C'.
  ELSEIF rad3 = 'X'.
    zadvmuth-zpsel = 'T'.
  ENDIF.

  IF sin = 'X'.
    zadvmuth-extp = 'X'.
  ELSEIF mul = 'X'.
    zadvmuth-extp = ''.
  ENDIF.

ENDFORM.                    " FILL_DATA
*&---------------------------------------------------------------------*
*&      Form  UPDATE_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM update_data .
  UPDATE zadvmuth.
  IF aval = 'X'.
    zadvmuth1-cvat = 'X'.
  ELSEIF naval = 'X'.
*    zadvmuth1-cvat = ''.  "+commited by Rajesh on 01.12.2023
    zadvmuth1-cvat = 'X'.
  ENDIF.
  UPDATE zadvmuth1.
  UPDATE zadvmuth2.

  UPDATE zadvitm FROM TABLE i_advitm.
ENDFORM.                    " UPDATE_DATA
*&---------------------------------------------------------------------*
*&      Form  CLEAR_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM clear_data .
  CLEAR:  zadvmuth,
          zadvmuti,
          zadvmuth2,
          wa_mytable,
          i_mytable[],
          wa_mytable1,
          i_mytable1[],
          wa_mytable2,
          wa_advitm,
          i_mytable2[],
          v_flag,
          v_tab,
          v_nblandl1,
          v_nblandl2,
          v_ialandl1,
          v_ialandl2,
          v_landl1,
          v_landl2,
          v_landl3,
          v_landl4,
          v_landl5,
          v_landl6,
          v_landl7,
          v_landl8,
          v_landl9,
          v_landl10,
          rad1,
          rad2,
          rad3,
          aval,
          naval,
          sin,
          mul,
          v_frtinr,
          v_insinr,
          v_cominr,
          v_disinr,
          v_fobinr,
          v_amtinr,
          v_amtinr2,
          v_amtinr3,
          v_amtinr4,
          v_fobinr,
          v_zcnf,
          v_fwdag,
          v_tstchg,
          v_fincst,
          v_pckchg,
          v_delchg,
          v_regchg,
          v_duty,
          v_1waerk,
          v_2waerk,
          v_3waerk,
          v_4waerk,
          v_5waerk,
          fl_chk,
          v_6waerk,
          zvbap,
          zvbak.
  REFRESH : i_advmuti,
            i_advmuti2,
            i_mytable,
            i_mytable1,
            i_uptable,
            i_lines,
            i_uplines,
            i_advitm,
            i_brcdet,
            i_lines,
            i_advmuti.

  .
ENDFORM.                    " CLEAR_DATA
*&---------------------------------------------------------------------*
*&      Form  UPDATE_MATDESC
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM update_matdesc .
  LOOP AT i_invdet INTO wa_invdet.
    READ TABLE i_matdesc INTO wa_matdesc
                        WITH KEY vbeln = wa_invdet-vbeln
                                 posnr = wa_invdet-posnr.
    IF sy-subrc IS INITIAL.
      MOVE : wa_invdet-arktx TO wa_matdesc-maktx,
             wa_invdet-matx1       TO wa_matdesc-matx1,
             wa_invdet-matx2       TO wa_matdesc-matx2,
             wa_invdet-matx3       TO wa_matdesc-matx3,
             wa_invdet-rate        TO wa_matdesc-rate,
             wa_invdet-prposnr     TO wa_matdesc-prposnr.
      MODIFY i_matdesc FROM wa_matdesc INDEX sy-tabix.
      CLEAR : wa_invdet,
              wa_matdesc.
    ENDIF.
  ENDLOOP.

  UPDATE zmatdesc FROM TABLE i_matdesc.
ENDFORM.                    " UPDATE_MATDESC
*&---------------------------------------------------------------------*
*&      Form  SAVE_TEXTS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM save_texts .
  PERFORM save_uprtxt.
  IF v_tab EQ c_1.
*--saving the long text
    CLEAR: i_mytable[], i_lines[].
    IF t_editor IS NOT INITIAL.
      CALL METHOD t_editor->get_text_as_r3table
        IMPORTING
          table = i_mytable.
    ENDIF.

    wa_thead-tdid       = 'ST'.
    wa_thead-tdspras    = 'E'.
    wa_thead-tdobject   = 'TEXT'.
    wa_thead-tdname     = zadvmuth-vbeln.
    LOOP AT i_mytable INTO wa_mytable.
*      CONCATENATE wa_mytable '#' INTO wa_mytable.
      wa_lines-tdline = wa_mytable.
      APPEND wa_lines TO i_lines.
    ENDLOOP.

    CALL FUNCTION 'SAVE_TEXT'
      EXPORTING
        client          = sy-mandt
        header          = wa_thead
        insert          = ''
        savemode_direct = ''
      TABLES
        lines           = i_lines
      EXCEPTIONS
        id              = 1
        language        = 2
        name            = 3
        object          = 4
        OTHERS          = 5.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.                     " IF sy-subrc <> 0.
  ENDIF.      "IF V_TAB EQ C_1

  IF v_tab1 EQ c_1.
*--saving the long text
    CLEAR: i_mytable1[], i_lines1[].
    IF t_editor1 IS NOT INITIAL.
      CALL METHOD t_editor1->get_text_as_r3table
        IMPORTING
          table = i_mytable1.
    ENDIF.
    CONCATENATE zadvmuth-vbeln 'S' INTO v_markno.

    wa_thead-tdid       = 'ST'.
    wa_thead-tdspras    = 'E'.
    wa_thead-tdobject   = 'TEXT'.
    wa_thead-tdname     = v_markno.

    LOOP AT i_mytable1 INTO wa_mytable1.
*      CONCATENATE wa_mytable1 '#' INTO wa_mytable1.
      wa_lines1-tdline = wa_mytable1.
      APPEND wa_lines1 TO i_lines1.
    ENDLOOP.

    CALL FUNCTION 'SAVE_TEXT'
      EXPORTING
        client          = sy-mandt
        header          = wa_thead
        insert          = ''
        savemode_direct = ''
      TABLES
        lines           = i_lines1
      EXCEPTIONS
        id              = 1
        language        = 2
        name            = 3
        object          = 4
        OTHERS          = 5.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.                     " IF sy-subrc <> 0.

*--saving the long text
    CLEAR : i_mytable2[],i_lines2[].
    IF t_editor2 IS NOT INITIAL.
      CALL METHOD t_editor2->get_text_as_r3table
        IMPORTING
          table = i_mytable2.
    ENDIF.
    CONCATENATE zadvmuth-vbeln 'N' INTO v_nokind.

    wa_thead-tdid       = 'ST'.
    wa_thead-tdspras    = 'E'.
    wa_thead-tdobject   = 'TEXT'.
    wa_thead-tdname     = v_nokind.

    LOOP AT i_mytable2 INTO wa_mytable2.
*      CONCATENATE wa_mytable2 '#' INTO wa_mytable2.
      wa_lines2-tdformat = '*'.
      wa_lines2-tdline = wa_mytable2.
      APPEND wa_lines2 TO i_lines2.
    ENDLOOP.

    CALL FUNCTION 'SAVE_TEXT'
      EXPORTING
        client          = sy-mandt
        header          = wa_thead
        insert          = ''
        savemode_direct = ''
      TABLES
        lines           = i_lines2
      EXCEPTIONS
        id              = 1
        language        = 2
        name            = 3
        object          = 4
        OTHERS          = 5.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.                     " IF sy-subrc <> 0.
  ENDIF.      "IF V_TAB1 EQ C_1
ENDFORM.                    " SAVE_TEXTS
*&---------------------------------------------------------------------*
*&      Form  CHK_DATA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM chk_data .
  IF rad1 = 'X'.
    zadvmuth-zpsel = 'D'.
  ELSEIF rad2 = 'X'.
    zadvmuth-zpsel = 'C'.
  ELSEIF rad3 = 'X'.
    zadvmuth-zpsel = 'T'.
  ENDIF.

  IF sin = 'X'.
    zadvmuth-extp = 'X'.
  ELSEIF mul = 'X'.
    zadvmuth-extp = ''.
  ENDIF.

  IF aval = 'X'.
    zadvmuth1-cvat = 'X'.
  ELSEIF naval = 'X'.
*    zadvmuth1-cvat = ''.   "+commited by Rajesh on 01.12.2023
    zadvmuth1-cvat = 'X'.
  ENDIF.
ENDFORM.                    " CHK_DATA
*&---------------------------------------------------------------------*
*&      Form  FILL_MATDESC
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM fill_matdesc .
  LOOP AT i_invdet INTO wa_invdet.
    READ TABLE i_matdesc INTO wa_matdesc
                        WITH KEY vbeln = wa_invdet-vbeln
                                 posnr = wa_invdet-posnr.
    IF sy-subrc IS INITIAL.
      MOVE : wa_invdet-arktx TO wa_matdesc-maktx,
             wa_invdet-matx1       TO wa_matdesc-matx1,
             wa_invdet-matx2       TO wa_matdesc-matx2,
             wa_invdet-matx3       TO wa_matdesc-matx3,
             wa_invdet-rate        TO wa_matdesc-rate,
             wa_invdet-prposnr     TO wa_matdesc-prposnr.
      MODIFY i_matdesc FROM wa_matdesc INDEX sy-tabix.
      CLEAR : wa_invdet,
              wa_matdesc.
    ENDIF.
  ENDLOOP.
ENDFORM.                    " FILL_MATDESC
*&---------------------------------------------------------------------*
*&      Form  SAVE_TEXTSB
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM save_textsb .
  IF v_tab EQ c_1.
*--saving the long text
    IF t_editor IS NOT INITIAL.
      CALL METHOD t_editor->get_text_as_r3table
        IMPORTING
          table = i_mytable.
    ENDIF.

    wa_thead-tdid       = 'ST'.
    wa_thead-tdspras    = 'E'.
    wa_thead-tdobject   = 'TEXT'.
    wa_thead-tdname     = zadvmuth-vbeln.
    LOOP AT i_mytable INTO wa_mytable.
*      CONCATENATE wa_mytable '#' INTO wa_mytable.
      wa_lines-tdline = wa_mytable.
      APPEND wa_lines TO i_lines.
    ENDLOOP.

    CALL FUNCTION 'SAVE_TEXT'
      EXPORTING
        client          = sy-mandt
        header          = wa_thead
        insert          = ''
        savemode_direct = ''
      TABLES
        lines           = i_lines
      EXCEPTIONS
        id              = 1
        language        = 2
        name            = 3
        object          = 4
        OTHERS          = 5.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.                     " IF sy-subrc <> 0.
  ENDIF.      "IF V_TAB EQ C_1

  IF v_tab1 EQ c_1.
*--saving the long text
    IF t_editor1 IS NOT INITIAL.
      CALL METHOD t_editor1->get_text_as_r3table
        IMPORTING
          table = i_mytable1.
    ENDIF.
    CONCATENATE zadvmuth-vbeln 'S' INTO v_markno.

    wa_thead-tdid       = 'ST'.
    wa_thead-tdspras    = 'E'.
    wa_thead-tdobject   = 'TEXT'.
    wa_thead-tdname     = v_markno.

    LOOP AT i_mytable1 INTO wa_mytable1.
*      CONCATENATE wa_mytable1 '#' INTO wa_mytable1.
      wa_lines1-tdline = wa_mytable1.
      APPEND wa_lines1 TO i_lines1.
    ENDLOOP.

    CALL FUNCTION 'SAVE_TEXT'
      EXPORTING
        client          = sy-mandt
        header          = wa_thead
        insert          = ''
        savemode_direct = ''
      TABLES
        lines           = i_lines1
      EXCEPTIONS
        id              = 1
        language        = 2
        name            = 3
        object          = 4
        OTHERS          = 5.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.                     " IF sy-subrc <> 0.

*--saving the long text
    IF t_editor2 IS NOT INITIAL.
      CALL METHOD t_editor2->get_text_as_r3table
        IMPORTING
          table = i_mytable2.
    ENDIF.
    CONCATENATE zadvmuth-vbeln 'N' INTO v_nokind.

    wa_thead-tdid       = 'ST'.
    wa_thead-tdspras    = 'E'.
    wa_thead-tdobject   = 'TEXT'.
    wa_thead-tdname     = v_nokind.

    LOOP AT i_mytable2 INTO wa_mytable2.
*      CONCATENATE wa_mytable2 '#' INTO wa_mytable2.
      wa_lines2-tdline = wa_mytable2.
      APPEND wa_lines2 TO i_lines2.
    ENDLOOP.

    CALL FUNCTION 'SAVE_TEXT'
      EXPORTING
        client          = sy-mandt
        header          = wa_thead
        insert          = ''
        savemode_direct = ''
      TABLES
        lines           = i_lines2
      EXCEPTIONS
        id              = 1
        language        = 2
        name            = 3
        object          = 4
        OTHERS          = 5.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.                     " IF sy-subrc <> 0.
  ENDIF.      "IF V_TAB1 EQ C_1

  CLEAR: zadvmuth,
         zadvmuth1,
         zadvmuti.

  REFRESH : i_advmuti.
  CLEAR wa_mytable.
  CLEAR i_mytable.
  REFRESH i_mytable.
  CLEAR wa_mytable1.
  CLEAR i_mytable1.
  REFRESH i_mytable1.
  CLEAR wa_mytable2.
  CLEAR i_mytable2.
  REFRESH i_mytable2.
  CLEAR v_flag.
  CLEAR v_tab1.
ENDFORM.                    " SAVE_TEXTSB
*&---------------------------------------------------------------------*
*&      Form  CLEAR_DATAB
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM clear_datab .
  CLEAR : v_tflag,
          v_nblandl1, v_nblandl2, v_ialandl1,
          v_ialandl2, v_landl1,   v_landl2,
          v_landl3,   v_landl4,   v_landl5,
          v_landl6,   v_landl7,   v_landl8,
          v_landl9,   v_landl10,  v_frtinr,
          v_insinr,
          v_cominr,
          v_disinr,
          v_fobinr,
          v_amtinr,
          v_amtinr2,
          v_amtinr3,
          v_amtinr4,
          v_fobinr,
          rad1,
          rad2,
          rad3,
          aval,
          naval,
          sin,
          mul,
          v_zcnf,
          v_fwdag,
          v_tstchg,
          v_fincst,
          v_pckchg,
          v_delchg,
          v_regchg,
          v_duty,
          v_1waerk,
          v_2waerk,
          v_3waerk,
          v_4waerk,
          v_5waerk,
          fl_chk,
          v_fkart,
          v_6waerk.
  CLEAR v_tab1.
  REFRESH : i_advmuti,
            i_advmuti2,
            i_mytable,
            i_mytable1,
            i_uptable,
            i_uplines,
            i_mytable2,
            i_advitm,
            i_brcdet,
            i_lines,
            i_advmuti.

ENDFORM.                    " CLEAR_DATAB
*&---------------------------------------------------------------------*
*&      Form  CREATE_TXT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM create_txt .
  IF t_uptxt_container  IS INITIAL.
*   create control container
    CREATE OBJECT t_uptxt_container
      EXPORTING
        container_name              = 'UPRTXT'
      EXCEPTIONS
        cntl_error                  = 1
        cntl_system_error           = 2
        create_error                = 3
        lifetime_error              = 4
        lifetime_dynpro_dynpro_link = 5.
    IF sy-subrc IS INITIAL.
      CREATE OBJECT t_upper_txt
        EXPORTING
*         max_number_chars           =
*         style                      = 0
          wordwrap_mode              = cl_gui_textedit=>wordwrap_at_fixed_position
          wordwrap_to_linebreak_mode = cl_gui_textedit=>true
          parent                     = t_uptxt_container
*         lifetime                   =
*         name                       =
        .
    ENDIF.
  ENDIF.


  IF t_editor IS INITIAL.
*   create control container
    CREATE OBJECT t_editor_container
      EXPORTING
        container_name              = 'LONGTEXT'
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
    CREATE OBJECT t_editor
      EXPORTING
        parent                     = t_editor_container
        wordwrap_mode              = cl_gui_textedit=>wordwrap_at_fixed_position
        wordwrap_position          = 256
        wordwrap_to_linebreak_mode = cl_gui_textedit=>true.

  ENDIF.                                       " IF t_editor IS INITIAL.
ENDFORM.                    " CREATE_TXT
*&---------------------------------------------------------------------*
*&      Module  Check_lic  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE check_lic INPUT.
  IF zadvmuth-zlity NE temp_zlity.
    IF temp_zlity = 'ADVL' OR temp_zlity = 'DFIA'.
      DELETE FROM zadvmuti WHERE vbeln = zadvmuth-vbeln.
    ELSEIF temp_zlity = 'DBK'.
** Code to be added for DBK.
      CLEAR:  zadvmuth1-edbka,
              zadvmuth1-dbksb,
              zadvmuth1-scr1,
              zadvmuth1-scrd1,
              zadvmuth1-scra1,
              zadvmuth1-dtc1,
              zadvmuth1-ddno1,
              zadvmuth1-dddt1,
              zadvmuth1-bdbk1,
              zadvmuth1-suca1,
              zadvmuth1-sucd,
              zadvmuth1-sucfn,
              zadvmuth1-sucfd,
              zadvmuth1-scr2,
              zadvmuth1-scrd2,
              zadvmuth1-scra2,
              zadvmuth1-dtc2,
              zadvmuth1-ddno2,
              zadvmuth1-dddt2,
              zadvmuth1-bdbk2,
              zadvmuth1-scr3,
              zadvmuth1-scrd3,
              zadvmuth1-scra3,
              zadvmuth1-dtc3,
              zadvmuth1-ddno3,
              zadvmuth1-dddt3,
              zadvmuth1-bdbk3.

    ENDIF.
  ENDIF.
ENDMODULE.                 " Check_lic  INPUT
*&---------------------------------------------------------------------*
*&      Module  MODIFY_DATA  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE modify_data INPUT.
  DATA : v_lines TYPE i.

  DESCRIBE TABLE i_zepcgati LINES v_lines.
  IF epcgati-current_line GT v_lines.
    APPEND w_zepcgati TO i_zepcgati.
  ELSE.
    MODIFY i_zepcgati FROM w_zepcgati INDEX epcgati-current_line.
  ENDIF.
ENDMODULE.                 " MODIFY_DATA  INPUT
