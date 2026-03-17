*&---------------------------------------------------------------------*
*&  Include           ZXMBCU01
*&---------------------------------------------------------------------*
*- requierment: to trigger the email at the time of GRN
*- with respect to Purchase order & process order.
*
*DATA: lt_mailsubject TYPE sodocchgi1.
*DATA: lt_mailrecipients TYPE STANDARD TABLE OF somlrec90
*                             WITH HEADER LINE.
*DATA: lt_mailtxt TYPE STANDARD TABLE OF soli
*                             WITH HEADER LINE.
*DATA: lv_smtp_addr TYPE adr6-smtp_addr.
*DATA: lv_subject   TYPE string.
*DATA: lv_datum(10) TYPE c.
*DATA: wa_lfa1      TYPE lfa1.
*DATA: wa_ekko      TYPE ekko.
*DATA: wa_ekpo      TYPE ekpo.
*DATA: wa_makt      TYPE makt.
*DATA: wa_qamb      TYPE qamb.
*DATA: lv_menge(20) TYPE c.
*DATA: lv_str       TYPE string.
*DATA: wa_aufk      TYPE aufk.
*DATA: lv_mtart     TYPE mara-mtart.
*DATA: lv_ernam     TYPE eban-ernam.
*DATA: lv_banfn     TYPE eban-banfn.
*
*DATA: it_mail      TYPE zta_gr_mail OCCURS 0 WITH HEADER LINE.
*DATA: addsmtp      TYPE bapiadsmtp  OCCURS 0 WITH HEADER LINE.
*DATA: it_return    TYPE bapiret2    OCCURS 0 WITH HEADER LINE.
*
*DATA: l_tab_lines LIKE sy-tabix. "No. of lines
*
*DATA: l_len TYPE i.
*
**DATA: endless_loop(1).
**
**DO.
**  IF NOT endless_loop IS INITIAL.
**    EXIT.
**  ENDIF.
**ENDDO.
*
*REFRESH: it_mail, addsmtp.
*
*READ TABLE xmkpf INDEX 1.
*IF sy-subrc = 0.
*
*  READ TABLE xmseg WITH KEY mblnr = xmkpf-mblnr
*                            mjahr = xmkpf-mjahr.
*  IF sy-subrc = 0.
*    IF xmseg-bwart = '101' AND xmseg-ebeln IS NOT INITIAL.
*
**- get material type
*      IF xmseg-matnr IS NOT INITIAL.
*        SELECT SINGLE mtart FROM mara INTO lv_mtart
*                            WHERE matnr = xmseg-matnr.
**- Get mail IDs...
**- Considering first line material type for getting mail IDs
*        REFRESH: it_mail. CLEAR: it_mail.
*        SELECT * FROM zta_gr_mail INTO TABLE it_mail
*                 WHERE ordtyp = 'PO'
*                 AND   mtart  = lv_mtart.
*      ENDIF.
*
**- To consider PR creator’s user ID ...
**      IF xmseg-ebeln IS NOT INITIAL.
**        SELECT SINGLE banfn FROM ekpo INTO lv_banfn
**                            WHERE ebeln = xmseg-ebeln
**                            AND   ebelp = xmseg-ebelp.
**        IF lv_banfn IS NOT INITIAL.
**          SELECT SINGLE ernam FROM eban INTO lv_ernam
**                        WHERE banfn = lv_banfn.
**
**          CALL FUNCTION 'BAPI_USER_GET_DETAIL'
**            EXPORTING
**              username = lv_ernam
**            TABLES
**              return   = it_return
**              addsmtp  = addsmtp.
**
**          LOOP AT addsmtp.
**            lt_mailrecipients-rec_type = 'U'.
**            lt_mailrecipients-receiver = addsmtp-e_mail.
**            APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
**          ENDLOOP.
**        ENDIF.
**      ENDIF.
*
**- mail subject
*      CLEAR: lv_subject.
*      lt_mailsubject-obj_name  = 'GR'.
*      lt_mailsubject-obj_langu = sy-langu.
*
*      CONCATENATE 'GRN with respect to PO:' xmseg-ebeln
*                INTO lv_subject SEPARATED BY space.
*      lt_mailsubject-obj_descr = lv_subject.
*
*
**- mail content...
*      lt_mailtxt-line = 'Dear SAP Team,<BR>'.
*      APPEND lt_mailtxt. CLEAR lt_mailtxt.
*
*      lt_mailtxt-line = '<BR>'.
*      APPEND lt_mailtxt. CLEAR lt_mailtxt.
*
*      lt_mailtxt-line = 'Please find the below GRN details<BR>'.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*      lt_mailtxt-line = '<BR>'.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*      SELECT SINGLE * FROM ekko INTO wa_ekko
*                      WHERE ebeln = xmseg-ebeln.
*
*      IF xmseg-lifnr IS NOT INITIAL.
*        SELECT SINGLE * FROM lfa1 INTO wa_lfa1
*                     WHERE lifnr = xmseg-lifnr.
*      ENDIF.
*
*      CALL FUNCTION 'CONVERSION_EXIT_PDATE_OUTPUT'
*        EXPORTING
*          input  = xmkpf-budat
*        IMPORTING
*          output = lv_datum.
*
*      CONCATENATE 'Material Doc. / Date:' xmseg-mblnr '/' lv_datum '<BR>'
*                INTO lv_str SEPARATED BY space.
*      lt_mailtxt-line = lv_str.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str, lv_datum.
*
*      lt_mailtxt-line = '<BR>'.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*      CALL FUNCTION 'CONVERSION_EXIT_PDATE_OUTPUT'
*        EXPORTING
*          input  = wa_ekko-bedat
*        IMPORTING
*          output = lv_datum.
*
*      CONCATENATE 'Purchase order No. / Date:' xmseg-ebeln '/' lv_datum
*         '<BR>'  INTO lv_str SEPARATED BY space.
*      lt_mailtxt-line = lv_str.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*      lt_mailtxt-line = '<BR>'.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*      IF wa_lfa1 IS NOT INITIAL.
*        CONCATENATE 'Vendor Code & Name:' wa_lfa1-lifnr '&' wa_lfa1-name1
*          '<BR>' INTO lv_str SEPARATED BY space.
*        lt_mailtxt-line = lv_str.
*        APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*      ENDIF.
*
*      lt_mailtxt-line = '<BR>'.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*      CONCATENATE 'GRN done in plant ' xmseg-werks ' for:' '<BR>'
*                INTO lv_str SEPARATED BY space.
*      lt_mailtxt-line = lv_str.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*      lt_mailtxt-line = '<BR>'.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*      LOOP AT xmseg.
*
*        CONCATENATE 'Line Item:' xmseg-zeile '<BR>'
*                  INTO lv_str SEPARATED BY space.
*        lt_mailtxt-line = lv_str.
*        APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*        CLEAR: wa_makt.
*        IF xmseg-matnr IS NOT INITIAL.
*          SELECT SINGLE * FROM makt INTO wa_makt
*                          WHERE matnr = xmseg-matnr.
*
*          CONCATENATE 'Material code / Description:' xmseg-matnr '/'
*           wa_makt-maktx '<BR>' INTO lv_str SEPARATED BY space.
*          lt_mailtxt-line = lv_str.
*          APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*        ENDIF.
*
*        IF xmseg-charg IS NOT INITIAL.
*          CONCATENATE 'Batch No.:' xmseg-charg '<BR>'
*          INTO lv_str SEPARATED BY space.
*          lt_mailtxt-line = lv_str.
*          APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*        ENDIF.
*
*        lv_menge = xmseg-menge.
*        CONCATENATE 'Quantity / UOM:' lv_menge '/'
*         xmseg-meins '<BR>' INTO lv_str SEPARATED BY space.
*        lt_mailtxt-line = lv_str.
*        APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*        SELECT SINGLE * FROM qamb INTO wa_qamb
*                        WHERE mblnr = xmseg-mblnr
*                        AND   mjahr = xmseg-mjahr
*                        AND   zeile = xmseg-zeile.
*        IF sy-subrc = 0.
*          CONCATENATE 'Inspection Lot No.:'  wa_qamb-prueflos '<BR>'
*            INTO lv_str SEPARATED BY space.
*          lt_mailtxt-line = lv_str.
*          APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*        ELSE.
*          READ TABLE xvm07m WITH KEY zeilv = xmseg-zeile.
*          IF xvm07m-qplos IS NOT INITIAL.
*            CONCATENATE 'Inspection Lot No.:'  xvm07m-qplos '<BR>'
*              INTO lv_str SEPARATED BY space.
*            lt_mailtxt-line = lv_str.
*            APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*          ENDIF.
*        ENDIF.
*
*        lt_mailtxt-line = '<BR>'.
*        APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*      ENDLOOP.
*
*      CONCATENATE 'Created By: ' sy-uname '<BR>'
*                INTO lv_str SEPARATED BY space.
*      lt_mailtxt-line = lv_str.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
**- creating entry
*      DESCRIBE TABLE lt_mailtxt LINES l_tab_lines.
*
*
**- mail recipients..
*      LOOP AT it_mail.
*        lt_mailrecipients-rec_type = 'U'.
*        lt_mailrecipients-receiver = it_mail-smtp1.
*        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
*
*        lt_mailrecipients-rec_type = 'U'.
*        lt_mailrecipients-receiver = it_mail-smtp2.
*        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
*
*        lt_mailrecipients-rec_type = 'U'.
*        lt_mailrecipients-receiver = it_mail-smtp3.
*        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
*
*        lt_mailrecipients-rec_type = 'U'.
*        lt_mailrecipients-receiver = it_mail-smtp4.
*        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
*
*        lt_mailrecipients-rec_type = 'U'.
*        lt_mailrecipients-receiver = it_mail-smtp5.
*        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
*
*        lt_mailrecipients-rec_type = 'U'.
*        lt_mailrecipients-receiver = it_mail-smtp6.
*        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
*
*        lt_mailrecipients-rec_type = 'U'.
*        lt_mailrecipients-receiver = it_mail-smtp7.
*        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
*
*        lt_mailrecipients-rec_type = 'U'.
*        lt_mailrecipients-receiver = it_mail-smtp8.
*        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
*
*        lt_mailrecipients-rec_type = 'U'.
*        lt_mailrecipients-receiver = it_mail-smtp9.
*        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
*      ENDLOOP.
*
*      DELETE lt_mailrecipients WHERE receiver IS INITIAL.
*      SORT lt_mailrecipients BY receiver.
*      DELETE ADJACENT DUPLICATES FROM lt_mailrecipients COMPARING receiver.
*
**- Send mail...
*      IF lt_mailrecipients[] IS NOT INITIAL.
*
*        CALL FUNCTION 'SO_NEW_DOCUMENT_SEND_API1'
*          EXPORTING
*            document_data              = lt_mailsubject
*            document_type              = 'HTM'   " RAW
*            put_in_outbox              = 'X'
*          TABLES
*            object_content             = lt_mailtxt
*            receivers                  = lt_mailrecipients
*          EXCEPTIONS
*            too_many_receivers         = 1
*            document_not_sent          = 2
*            document_type_not_exist    = 3
*            operation_no_authorization = 4
*            parameter_error            = 5
*            x_error                    = 6
*            enqueue_error              = 7
*            OTHERS                     = 8.
*        IF sy-subrc = 0.
**          COMMIT WORK.
**- push mail out from SAP outbox..
**          submit  rsconn01  with mode = 'INT' AND RETURN.
*
*        ENDIF.
*
*      ENDIF.
*    ELSEIF xmseg-bwart = '101' AND xmseg-aufnr IS NOT INITIAL.
**- get material type
*      IF xmseg-matnr IS NOT INITIAL.
*        SELECT SINGLE mtart FROM mara INTO lv_mtart
*                            WHERE matnr = xmseg-matnr.
**- Get mail IDs...
**- Considering first line material type for getting mail IDs
*        REFRESH: it_mail. CLEAR: it_mail.
*        SELECT * FROM zta_gr_mail INTO TABLE it_mail
*                 WHERE ordtyp = 'PROD'
*                 AND   mtart  = lv_mtart.
*      ENDIF.
*
**- To consider Process order creator’s user ID ...
**      SELECT SINGLE ernam FROM aufk INTO lv_ernam
**             WHERE aufnr = xmseg-aufnr.
**
**      CALL FUNCTION 'BAPI_USER_GET_DETAIL'
**        EXPORTING
**          username = lv_ernam
**        TABLES
**          return   = it_return
**          addsmtp  = addsmtp.
**
**      LOOP AT addsmtp.
**        lt_mailrecipients-rec_type = 'U'.
**        lt_mailrecipients-receiver = addsmtp-e_mail.
**        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
**      ENDLOOP.
*
**- mail subject
*      CLEAR: lv_subject.
*      lt_mailsubject-obj_name  = 'GR'.
*      lt_mailsubject-obj_langu = sy-langu.
*
*      CONCATENATE 'GRN with respect to Prod.Order:' xmseg-aufnr
*                INTO lv_subject SEPARATED BY space.
*      lt_mailsubject-obj_descr = lv_subject.
*
**- mail content...
*      lt_mailtxt-line = 'Dear SAP Team,<BR>'.
*      APPEND lt_mailtxt. CLEAR lt_mailtxt.
*
*      lt_mailtxt-line = '<BR>'.
*      APPEND lt_mailtxt. CLEAR lt_mailtxt.
*
*      lt_mailtxt-line = 'Please find the below GRN details<BR>'.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*      lt_mailtxt-line = '<BR>'.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*      SELECT SINGLE * FROM aufk INTO wa_aufk
*                      WHERE aufnr = xmseg-aufnr.
*
*      IF xmseg-lifnr IS NOT INITIAL.
*        SELECT SINGLE * FROM lfa1 INTO wa_lfa1
*                     WHERE lifnr = xmseg-lifnr.
*      ENDIF.
*
*      CALL FUNCTION 'CONVERSION_EXIT_PDATE_OUTPUT'
*        EXPORTING
*          input  = xmkpf-budat
*        IMPORTING
*          output = lv_datum.
*
*      CONCATENATE 'Material Doc. / Date:' xmseg-mblnr '/' lv_datum
*           '<BR>'   INTO lv_str SEPARATED BY space.
*      lt_mailtxt-line = lv_str.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str, lv_datum.
*
*      lt_mailtxt-line = '<BR>'.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*      CALL FUNCTION 'CONVERSION_EXIT_PDATE_OUTPUT'
*        EXPORTING
*          input  = wa_aufk-erdat
*        IMPORTING
*          output = lv_datum.
*
*      CONCATENATE 'Production order No. / Date:' xmseg-aufnr '/' lv_datum
*            '<BR>'  INTO lv_str SEPARATED BY space.
*      lt_mailtxt-line = lv_str.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*      lt_mailtxt-line = '<BR>'.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*      IF wa_lfa1 IS NOT INITIAL.
*        CONCATENATE 'Vendor Code & Name:' wa_lfa1-lifnr '&' wa_lfa1-name1
*              '<BR>'  INTO lv_str SEPARATED BY space.
*        lt_mailtxt-line = lv_str.
*        APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*      ENDIF.
*
*      lt_mailtxt-line = '<BR>'.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*      CONCATENATE 'GRN done in plant ' xmseg-werks ' for:' '<BR>'
*                INTO lv_str SEPARATED BY space.
*      lt_mailtxt-line = lv_str.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*      lt_mailtxt-line = '<BR>'.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*      LOOP AT xmseg.
*
*        CONCATENATE 'Line Item:' xmseg-zeile '<BR>'
*                  INTO lv_str SEPARATED BY space.
*        lt_mailtxt-line = lv_str.
*        APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*        CLEAR: wa_makt.
*        IF xmseg-matnr IS NOT INITIAL.
*          SELECT SINGLE * FROM makt INTO wa_makt
*                          WHERE matnr = xmseg-matnr.
*
*          CONCATENATE 'Material code / Description:' xmseg-matnr '/'
*           wa_makt-maktx '<BR>' INTO lv_str SEPARATED BY space.
*          lt_mailtxt-line = lv_str.
*          APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*        ENDIF.
*
*        IF xmseg-charg IS NOT INITIAL.
*          CONCATENATE 'Batch No.:' xmseg-charg '<BR>'
*          INTO lv_str SEPARATED BY space.
*          lt_mailtxt-line = lv_str.
*          APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*        ENDIF.
*
*        lv_menge = xmseg-menge.
*        CONCATENATE 'Quantity / UOM:' lv_menge '/'
*         xmseg-meins '<BR>' INTO lv_str SEPARATED BY space.
*        lt_mailtxt-line = lv_str.
*        APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*        SELECT SINGLE * FROM qamb INTO wa_qamb
*                        WHERE mblnr = xmseg-mblnr
*                        AND   mjahr = xmseg-mjahr
*                        AND   zeile = xmseg-zeile.
*        IF sy-subrc = 0.
*          CONCATENATE 'Inspection Lot No.:'  wa_qamb-prueflos '<BR>'
*            INTO lv_str SEPARATED BY space.
*          lt_mailtxt-line = lv_str.
*          APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*        ELSE.
*          READ TABLE xvm07m WITH KEY zeilv = xmseg-zeile.
*          IF xvm07m-qplos IS NOT INITIAL.
*            CONCATENATE 'Inspection Lot No.:'  xvm07m-qplos '<BR>'
*              INTO lv_str SEPARATED BY space.
*            lt_mailtxt-line = lv_str.
*            APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*          ENDIF.
*        ENDIF.
*
*        lt_mailtxt-line = '<BR>'.
*        APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
*      ENDLOOP.
*
*      CONCATENATE 'Created By: ' sy-uname '<BR>'
*                INTO lv_str SEPARATED BY space.
*      lt_mailtxt-line = lv_str.
*      APPEND lt_mailtxt. CLEAR: lt_mailtxt, lv_str.
*
**- mail recipients..
*      LOOP AT it_mail.
*        lt_mailrecipients-rec_type = 'U'.
*        lt_mailrecipients-receiver = it_mail-smtp1.
*        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
*
*        lt_mailrecipients-rec_type = 'U'.
*        lt_mailrecipients-receiver = it_mail-smtp2.
*        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
*
*        lt_mailrecipients-rec_type = 'U'.
*        lt_mailrecipients-receiver = it_mail-smtp3.
*        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
*
*        lt_mailrecipients-rec_type = 'U'.
*        lt_mailrecipients-receiver = it_mail-smtp4.
*        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
*
*        lt_mailrecipients-rec_type = 'U'.
*        lt_mailrecipients-receiver = it_mail-smtp5.
*        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
*
*        lt_mailrecipients-rec_type = 'U'.
*        lt_mailrecipients-receiver = it_mail-smtp6.
*        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
*
*        lt_mailrecipients-rec_type = 'U'.
*        lt_mailrecipients-receiver = it_mail-smtp7.
*        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
*
*        lt_mailrecipients-rec_type = 'U'.
*        lt_mailrecipients-receiver = it_mail-smtp8.
*        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
*
*        lt_mailrecipients-rec_type = 'U'.
*        lt_mailrecipients-receiver = it_mail-smtp9.
*        APPEND lt_mailrecipients. CLEAR: lt_mailrecipients.
*      ENDLOOP.
*
*      DELETE lt_mailrecipients WHERE receiver IS INITIAL.
*      SORT lt_mailrecipients BY receiver.
*      DELETE ADJACENT DUPLICATES FROM lt_mailrecipients COMPARING receiver.
*
**- Send mail...
*      IF lt_mailrecipients[] IS NOT INITIAL.
*
*        CALL FUNCTION 'SO_NEW_DOCUMENT_SEND_API1'
*          EXPORTING
*            document_data              = lt_mailsubject
*            document_type              = 'HTM'   " RAW
*            put_in_outbox              = 'X'
*          TABLES
*            object_content             = lt_mailtxt
*            receivers                  = lt_mailrecipients
*          EXCEPTIONS
*            too_many_receivers         = 1
*            document_not_sent          = 2
*            document_type_not_exist    = 3
*            operation_no_authorization = 4
*            parameter_error            = 5
*            x_error                    = 6
*            enqueue_error              = 7
*            OTHERS                     = 8.
*        IF sy-subrc = 0.
**          COMMIT WORK.
**- push mail out from SAP outbox..
**          submit  rsconn01  with mode = 'INT' AND RETURN.
*
*        ENDIF.
*
*      ENDIF.
*
*
*    ENDIF.
*  ENDIF.
*ENDIF.
