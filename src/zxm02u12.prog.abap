*&---------------------------------------------------------------------*
*&  Include           ZXM02U12
*&---------------------------------------------------------------------*
* Types Declaration
TYPES : BEGIN OF lt_aufk,
          aufnr     TYPE aufk-aufnr,
          auart     TYPE aufk-auart,
          autyp     TYPE aufk-autyp,
        END OF lt_aufk.
TYPES : BEGIN OF lt_mara,
          matnr     TYPE mara-matnr,
          mtart     TYPE mara-mtart,
        END OF lt_mara.
* Internal Tables Declaration
DATA : lt_aufk      TYPE TABLE OF lt_aufk,
       lt_iodt      TYPE TABLE OF zmiodt,
       lt_pdmt      TYPE TABLE OF zmpdmt,
       lt_mara      TYPE TABLE OF lt_mara,
* Work Area Declaration
       lw_eban      LIKE LINE  OF im_t_eban,
       lw_ebkn      LIKE LINE  OF im_t_ebkn,
       lw_aufk      LIKE LINE  OF lt_aufk,
       lw_mara      LIKE LINE  OF lt_mara,
       lw_pdmt      LIKE LINE  OF lt_pdmt,
       lw_iodt      LIKE LINE  OF lt_iodt,
       lw_mess      LIKE LINE  OF ex_messages.
* Checking whether data exists in internal tables im_t_ebkn and
* im_t_eban
IF NOT im_t_ebkn[] IS INITIAL AND
   NOT im_t_eban[] IS INITIAL.
* Fetching the data from ZMIODT table related current document type
  SELECT *
    FROM zmiodt
    INTO TABLE lt_iodt
     FOR ALL ENTRIES IN im_t_eban
   WHERE bstyp EQ 'B'
    AND  bsart EQ im_t_eban-bsart.
* Checking for presence of entries in internal table lt_iodt
  IF NOT lt_iodt[] IS INITIAL.
* Fetching the details related to orders entered in account
* Assignment tab
    SELECT aufnr
           auart
           autyp
      FROM aufk
      INTO TABLE lt_aufk
       FOR ALL ENTRIES IN im_t_ebkn
     WHERE aufnr EQ im_t_ebkn-aufnr.
* Clearing Work Area
    CLEAR : lw_ebkn.
* Processing the entries of im_t_ebkn for which order is maintained
    LOOP AT im_t_ebkn INTO lw_ebkn WHERE aufnr NE ''.
* Clearing Work Area
      CLEAR : lw_eban.
* Reading entry from im_t_eban related to current PR Document and
* Line Item
      READ TABLE im_t_eban INTO lw_eban
                           WITH KEY banfn = lw_ebkn-banfn
                                    bnfpo = lw_ebkn-bnfpo.
* Checking whether item is not deleted
      IF lw_eban-loekz IS INITIAL AND
         lw_eban-knttp NE 'K'     AND
         sy-subrc      IS INITIAL.
* Clearing Work Area
        CLEAR : lw_aufk.
* Reading entry from internal table lt_aufk related to current
* Order
        READ TABLE lt_aufk INTO lw_aufk
                           WITH KEY aufnr = lw_ebkn-aufnr.
* Checking whether read statement is successful or not
        IF sy-subrc IS INITIAL.
* Checking whether Order Category is not "01"
          IF lw_aufk-autyp NE '01'.
* Message Type
            lw_mess-type       = 'E'.
* Message ID
            lw_mess-id         = 'ZMSG'.
* Message Number
            lw_mess-number     = '008'.
* Message to be Displayed
            lw_mess-message_v1 = 'Only Internal Order allowed'.
* Appending Work Area to Internal Table
            APPEND lw_mess TO ex_messages.
* Clearing Work Area
            CLEAR : lw_mess.
          ELSE.
* Clearing Work Area
            CLEAR : lw_iodt.
* Reading entry in internal table lt_iodt related to current order type
            READ TABLE lt_iodt INTO lw_iodt
                               WITH KEY auart = lw_aufk-auart.
* If read statement is not successful
            IF NOT sy-subrc IS INITIAL.
* Message Type
              lw_mess-type         = 'E'.
* Message ID
              lw_mess-id           = 'ZMSG'.
* Message Number
              lw_mess-number       = '008'.
* Message to be Displayed
              lw_mess-message_v1 = 'Enter Valid Internal Order'.
* Appending Work Area to Internal Table
              APPEND lw_mess TO ex_messages.
* Clearing Work Area
              CLEAR : lw_mess.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDLOOP.
* Clearing Work Area
    CLEAR : lw_ebkn.
* Processing the entries of im_t_ebkn for which order is not maintained
    LOOP AT im_t_ebkn INTO lw_ebkn WHERE aufnr EQ ''.
* Clearing Work Area
      CLEAR : lw_eban.
* Reading entry from im_t_eban related to current PR Document and
* Line Item
      READ TABLE im_t_eban INTO lw_eban
                           WITH KEY banfn = lw_ebkn-banfn
                                    bnfpo = lw_ebkn-bnfpo.
* Checking whether item is not deleted
      IF lw_eban-loekz IS INITIAL AND
         lw_eban-knttp NE 'K'     AND
         sy-subrc      IS INITIAL.
* Checking whether Account Assignment Category is "K" or not
        IF lw_eban-knttp EQ 'K'.
* Message Type
          lw_mess-type       = 'E'.
* Message ID
          lw_mess-id         = 'ZMSG'.
* Message Number
          lw_mess-number     = '008'.
* Message to be Displayed
          lw_mess-message_v1 = 'Enter Internal Order'.
* Appending Work Area to Internal Table
          APPEND lw_mess TO ex_messages.
* Clearing Work Area
          CLEAR : lw_mess.
        ENDIF.
      ENDIF.
    ENDLOOP.
  ENDIF.
ENDIF.

* Checking whether data exists in internal tables im_t_eban
IF NOT im_t_eban[] IS INITIAL.
* Fetching the data from ZMPDMT table related current document type
  SELECT *
    FROM zmpdmt
    INTO TABLE lt_pdmt
     FOR ALL ENTRIES IN im_t_eban
   WHERE bstyp EQ 'B'
    AND  bsart EQ im_t_eban-bsart.
* Checking for presence of entries in internal table lt_pdmt
  IF NOT lt_pdmt[] IS INITIAL.
* Fetching the material types of the material types entered in Purchase
* Requisition
    SELECT matnr
           mtart
      FROM mara
      INTO TABLE lt_mara
       FOR ALL ENTRIES IN im_t_eban
     WHERE matnr EQ im_t_eban-matnr.
* Clearing Work Area
    CLEAR : lw_eban.
* Processing the entries of im_t_eban for which item is not deleted
    LOOP AT im_t_eban INTO lw_eban WHERE loekz EQ ''.
* Checking whether material number is maintained or not
      IF lw_eban-matnr IS NOT INITIAL.
* Clearing Work Area
        CLEAR : lw_mara.
* Reading entry from internal table lt_mara related to current
* Material Number
        READ TABLE lt_mara INTO lw_mara
                           WITH KEY matnr = lw_eban-matnr.
* Checking whether read statement is successful or not
        IF sy-subrc IS INITIAL.
* Clearing Work Area
          CLEAR : lw_pdmt.
* Reading entry in internal table lt_pdmt related to current material
* type
          READ TABLE lt_pdmt INTO lw_pdmt
                             WITH KEY mtart = lw_mara-mtart.
* If read statement is not successful
          IF NOT sy-subrc IS INITIAL.
* Message Type
            lw_mess-type         = 'E'.
* Message ID
            lw_mess-id           = 'ZMSG'.
* Message Number
            lw_mess-number       = '008'.
* Message to be Displayed
            CONCATENATE 'Enter Valid Material Type for Line item '
                        lw_eban-bnfpo
                   INTO lw_mess-message_v1
              SEPARATED BY space                   .
* Appending Work Area to Internal Table
            APPEND lw_mess TO ex_messages.
* Clearing Work Area
            CLEAR : lw_mess.
          ENDIF.
        ENDIF.
      ELSE.
* Message Type
        lw_mess-type       = 'E'.
* Message ID
        lw_mess-id         = 'ZMSG'.
* Message Number
        lw_mess-number     = '008'.
* Message to be Displayed
        CONCATENATE 'Enter Material Number for Line item '
                    lw_eban-bnfpo
               INTO lw_mess-message_v1
          SEPARATED BY space.
* Appending Work Area to Internal Table
         APPEND lw_mess TO ex_messages.
* Clearing Work Area
         CLEAR : lw_mess.
      ENDIF.
    ENDLOOP.
  ENDIF.
ENDIF.
