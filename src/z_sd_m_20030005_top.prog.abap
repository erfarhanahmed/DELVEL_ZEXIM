*&---------------------------------------------------------------------*
*&  Include           Z_SD_M_20030005_TOP                              *
*&---------------------------------------------------------------------*

PROGRAM z_sd_20030005.

TABLES : vbrk,         " Billing Document    "#EC NEEDED
         zsdtannxinv,  "Annexsure for Invoice
         stxh,
         zadvmuth,
         zadvmuth1,
         zsafipreship,
         lfa1.

CONTROLS zsafii TYPE TABLEVIEW USING SCREEN 3001.
*-- constants
CONSTANTS : c_1       VALUE '1',
            c_2       VALUE '2',
            c_3       VALUE '3',
            c_4       VALUE '4'.
CONSTANTS :  c_3000 TYPE i VALUE 3000.


**********code added by Radhika.

CONSTANTS :
               c_0      TYPE      i VALUE 0,
*               c_one    TYPE      c VALUE '1',
*               c_zero   TYPE      c VALUE '0',
*               c_x      TYPE      c VALUE 'X',
               c_space  TYPE      c VALUE ' ',
               c_kschl  TYPE    konv-kschl VALUE 'ZCIF'.

DATA: prnt_up TYPE c,
      dn_up TYPE c.

DATA : v_zcnf  TYPE lfa1-name1,
       v_fwdag TYPE lfa1-name1,
       v_markno(11),
       v_nokind(11).

DATA : v_bukrs1 TYPE t001-bukrs.

*--- Internal table declaration
*--  To store the data from editor
DATA :
       i_lines                   LIKE TABLE OF tline,
       i_mytable(256)            TYPE c OCCURS 0,
       i_lines1                  LIKE TABLE OF tline,
       i_mytable1(256)           TYPE c OCCURS 0,
       i_lines2                  LIKE TABLE OF tline,
       i_mytable2(256)           TYPE c OCCURS 0.


DATA :
*   reference to wrapper class of control
    t_editor                     TYPE REF TO cl_gui_textedit,
*   reference to custom container: necessary to bind TextEdit Control
    t_editor_container           TYPE REF TO cl_gui_custom_container,
*   reference to wrapper class of control
    t_editor1                    TYPE REF TO cl_gui_textedit,
*   reference to custom container: necessary to bind TextEdit Control
    t_editor_container1          TYPE REF TO cl_gui_custom_container,
*   reference to wrapper class of control
    t_editor2                    TYPE REF TO cl_gui_textedit,
*   reference to custom container: necessary to bind TextEdit Control
    t_editor_container2          TYPE REF TO cl_gui_custom_container.


*********end of code.


*-- Types
TYPES : BEGIN OF t_vbrk,
         vbeln        LIKE vbrk-vbeln,
         fkdat        LIKE vbrk-fkdat,
         kunrg        LIKE vbrk-kunrg,
         waerk        LIKE vbrk-waerk,
         netwr        LIKE vbrk-netwr,
         inco1        LIKE vbrk-inco1,
         inco2        LIKE vbrk-inco2,
         zterm        LIKE vbrk-zterm,
         lcnum        LIKE vbrk-lcnum,
         bukrs        LIKE vbrk-bukrs,
         land1        LIKE vbrk-land1,
         kurrf        LIKE vbrk-kurrf,
         END OF t_vbrk,

        BEGIN OF t_vbrp,
         vbeln        LIKE vbrp-vbeln,
         posnr        LIKE vbrp-posnr,
         ntgew        LIKE vbrp-ntgew,
         brgew        LIKE vbrp-brgew,
         aubel        LIKE vbrp-aubel, "Sale Order Number
                                       "Added on 21.02.2008 By PS
        END OF t_vbrp,
                BEGIN OF t_konv,
          kposn  TYPE  konv-kposn,
          kbetr  TYPE  konv-kbetr,
          waers  TYPE  konv-waers,
        END OF t_konv,

        BEGIN OF t_bank,
          banka TYPE zbank-banka,
        END OF t_bank,

        BEGIN OF t_zvbap,
          vbeln TYPE zvbap-vbeln,
          posnr TYPE zvbap-posnr,
          mpack TYPE zvbap-mpack,
          ipack TYPE zvbap-ipack,
        END OF t_zvbap.

*-------internal tables
DATA: it_vbrp TYPE STANDARD TABLE OF t_vbrp,
      it_aubel TYPE STANDARD TABLE OF t_vbrp,
      i_konv TYPE TABLE OF t_konv.

DATA: i_bank  TYPE TABLE OF t_bank,
      i_bank1 TYPE TABLE OF t_bank,
      i_zvbap TYPE TABLE OF t_zvbap,
      i_zvbap2 TYPE TABLE OF t_zvbap.
DATA: wa_bank LIKE LINE OF i_bank,
      wa_zvbap LIKE LINE OF i_zvbap,
      wa_zvbap2 LIKE LINE OF i_zvbap2.

*-- work areas
DATA : wa_zsdtannxinv TYPE zsdtannxinv,
       wa_zsafipreship TYPE zsafipreship,
       wa_vbrk        TYPE t_vbrk,
       wa_thead      LIKE   thead,
       wa_vbrp       LIKE LINE OF it_vbrp,
       wa_vbrp1      LIKE LINE OF it_aubel,
       wa_adrc1      TYPE adrc,
       wa_adrc2      TYPE adrc,
       w_konv TYPE t_konv,
       wa_adrc       TYPE adrc,
        wa_mytable    LIKE   LINE OF i_mytable,
        wa_lines      LIKE   LINE OF i_lines,
        wa_mytable1   LIKE   LINE OF i_mytable1,
        wa_lines1     LIKE   LINE OF i_lines1,
        wa_mytable2   LIKE   LINE OF i_mytable2,
        wa_lines2     LIKE   LINE OF i_lines2.



*-- variables
DATA : ok_code(6),
       v_flag         TYPE i,
       v_tflag1       TYPE  i,
       v_name1        TYPE kna1-name1,
       v_text         TYPE string,
       v_baanr        TYPE akkb-baanr,
       v_tname        TYPE thead-tdname,
       v_kunnr        TYPE kna1-kunnr,
       v_adrnr        TYPE kna1-adrnr,
       v_adrnr1        TYPE kna1-adrnr,
       v_butxt        TYPE t001-butxt,
       v_ntgew        TYPE vbrp-ntgew,
       v_brgew        TYPE vbrp-brgew,
       rad1,
       rad2,
       v_ind          TYPE c VALUE '1',
       v_i(2)            TYPE c,
       v_address2     TYPE zprofile-address2,
       v_city1        TYPE zprofile-city1,
       v_city2        TYPE zprofile-city2,
       v_pin          TYPE zprofile-pin.

DATA: v_revision TYPE zsdtannxinv-revision.

*-----text editor
*CLASS event_handler DEFINITION.
*  PUBLIC SECTION.
*    METHODS: handle_f1 FOR EVENT f1 OF cl_gui_textedit
*             IMPORTING sender,
*             handle_f4 FOR EVENT f4 OF cl_gui_textedit
*             IMPORTING sender.
*ENDCLASS.

DATA: save_ok LIKE sy-ucomm.
*ok_code LIKE sy-ucomm,
DATA: init,
      init1,
      init2,
      container TYPE REF TO cl_gui_custom_container,
      editor    TYPE REF TO cl_gui_textedit.

DATA: event_tab TYPE cntl_simple_events,
      event     TYPE cntl_simple_event.

DATA:
*       i_lines     LIKE TABLE OF tline,
      line(256)   TYPE c,
*      text_tab    LIKE STANDARD TABLE OF line,
      text_tab(256) TYPE c OCCURS 0,
      text_tab1(256) TYPE c OCCURS 0,
      text_tab2(256) TYPE c OCCURS 0,
      it_text     TYPE TABLE OF tline,
      it_text1    TYPE TABLE OF tline,
      it_mtext    TYPE TABLE OF tline,
      wa_mtext    LIKE LINE OF it_mtext,
      field       LIKE line,
*      wa_lines    LIKE LINE OF i_lines,
      wa_text     LIKE LINE OF it_text,
      wa_text1    LIKE LINE OF it_text1,
      wa_text_tab LIKE LINE OF text_tab,
      wa_text_tab1 LIKE LINE OF text_tab1,
      wa_text_tab2 LIKE LINE OF text_tab2.

*--for controling cursor
DATA: BEGIN OF tc_cursor,
        line     TYPE i,
        field    TYPE scrfname,
        area     LIKE dd03l-fieldname,
      END OF tc_cursor,
      BEGIN OF it_zprofile OCCURS 0,
        burks TYPE zprofile-bukrs,
        butxt TYPE zprofile-butxt,
      END OF it_zprofile,
      tc_cursor_line    TYPE i,
      tc_lines          TYPE i.

DATA :v_spart TYPE vbrk-spart,
      v_aubel TYPE vbrp-aubel,
      v_proforma TYPE vbrk-vbeln,
      t_vbeln TYPE vbrk-vbeln,
      v_tflag TYPE c.

DATA : BEGIN OF it_documents OCCURS 0,
          vbeln TYPE vbrk-vbeln,
          fkart TYPE vbrk-fkart,
       END OF it_documents.
*-> Exporter Details
DATA: BEGIN OF it_t001 OCCURS 0,
      bukrs   TYPE t001-bukrs,
      butxt   TYPE t001-butxt,
      END OF it_t001.


LOAD-OF-PROGRAM.
  CLEAR: wa_text_tab,
        text_tab.

  SELECT bukrs
         butxt
     FROM t001
     INTO TABLE it_t001.



*DATA handle TYPE REF TO event_handler.


* Reporting Events ***************************************************

*START-OF-SELECTION.
*
*  line = 'First line in TextEditControl'.
*  APPEND line TO text_tab.
*  line = '--------------------------------------------------'.
*  APPEND line TO text_tab.
*  line = '...'.
*  APPEND line TO text_tab.


*  CLASS event_handler IMPLEMENTATION.
*  METHOD handle_f1.
*    DATA row TYPE i.
*    MESSAGE i888(sabapdocu) WITH text-004.
*    CALL METHOD sender->get_selection_pos
*         IMPORTING from_line = row.
*    CALL METHOD sender->get_line_text
*         EXPORTING line_number = row
*         IMPORTING text = field.
*    CALL METHOD cl_gui_cfw=>set_new_ok_code   "raise PAI for
*         EXPORTING new_code = 'F1'.           "system events
*    CALL METHOD cl_gui_cfw=>flush.
*  ENDMETHOD.
*  METHOD handle_f4.
*    DATA row TYPE i.
*    MESSAGE i888(sabapdocu) WITH text-005.
*    CALL METHOD sender->get_selection_pos
*         IMPORTING from_line = row.
*    CALL METHOD sender->get_line_text
*         EXPORTING line_number = row
*         IMPORTING text = field.
*    CALL METHOD cl_gui_cfw=>flush.
*  ENDMETHOD.
*ENDCLASS.

  DATA : v_repid TYPE sy-repid,
         v_dynnr TYPE sy-dynnr.

  DATA v_vbelv TYPE vbfa-vbelv.
  DATA v_vsart TYPE vbkd-vsart.
  DATA v_lname TYPE lfa1-name1.
  DATA v_adrnr2 TYPE lfa1-adrnr.

  DATA : BEGIN OF wa_address,
           str_suppl1  TYPE adrc-str_suppl1,
           street      TYPE adrc-street,
           city1       TYPE adrc-city1,
           city2       TYPE adrc-city2,
           post_code1  TYPE adrc-post_code1,
          END OF wa_address.

  DATA : BEGIN OF itab OCCURS 0,
           mandt          TYPE  zsafii-mandt,
           bukrs          TYPE  zsafii-bukrs,
           vbeln          TYPE  zsafii-vbeln,
           posnr          TYPE  zsafii-posnr,
           matnr          TYPE  zsafii-matnr,
           arktx          TYPE  zsafii-maktx,
           fkimg          TYPE  zsafii-fkimg,
           meins          TYPE  zsafii-meins,
           grwt           TYPE  zsafii-grwt,
           netwt          TYPE  zsafii-netwt,
           mpack          TYPE  zsafii-mpack,
           ipack          TYPE  zsafii-ipack,
           rweight        TYPE  zsafii-rweight,
           netvol         TYPE  zsafii-netvol,
           sionno         TYPE  zsafii-sionno,
           tarewt         TYPE  zsafii-tarewt,
           quotacategory  TYPE  zsafii-quotacategory,
           description    TYPE  zsafii-description,
           stlno          TYPE  zsafii-stlno,
           bstkd          TYPE  zsafii-bstkd,
           rate           TYPE  zsafii-rate,
           value          TYPE  zsafii-value,
           waerk          TYPE  zsafii-waerk,
           markno         TYPE  zsafii-markno,
           prposnr        TYPE  zsafii-prposnr,
*           revision       type  zsafii-revision,
           sprice         TYPE zsafii-sprice,
           no_of_pack     TYPE zsafii-no_of_pack,
           noprintup      TYPE zsafii-noprintup,
         END OF itab.
  DATA v_line_length TYPE i.
  DATA: lock_flg TYPE c.
** LINE HEADING
  DATA: d_flg TYPE i.
  DATA: v_menge TYPE vbrp-fkimg.
