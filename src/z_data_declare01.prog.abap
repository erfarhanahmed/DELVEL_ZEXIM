*&---------------------------------------------------------------------*
*&  Include           Z_DATA_DECLARE                                   *
*&---------------------------------------------------------------------*
*----------------------------------------------------------------------*
*---    Declaration of tables                                          *
*----------------------------------------------------------------------*
TABLES        :  bkpf,                "account documen header
                 bseg.                "accounting document segment


*----------------------------------------------------------------------*
*---  Declaration of types                                             *
*----------------------------------------------------------------------*
TYPES         :
*type for bkpf
                 BEGIN OF t_bkpf,
                   bukrs       TYPE       bkpf-bukrs,  "company code
                   belnr       TYPE       bkpf-belnr,  "document number
                   gjahr       TYPE       bkpf-gjahr,  "fiscal year
                   blart       TYPE       bkpf-blart,  "document type
                   bldat       TYPE       bkpf-bldat,  "document date
                   waers       TYPE       bkpf-waers,  "currency key
                 END OF t_bkpf,

*type for bseg
                 BEGIN OF t_bseg,
                   bukrs       TYPE       bseg-bukrs,  "company code
                   belnr       TYPE       bseg-belnr,  "document number
                   gjahr       TYPE       bseg-gjahr,  "fiscal year
                   bschl       type       bseg-bschl,
                   wrbtr       TYPE       bseg-wrbtr,   "amount
                   SGTXT       TYPE       bseg-sgtxt,   "narration
                   hkont       TYPE       bseg-hkont,   "G/L account
                   kunnr       TYPE       bseg-kunnr,   "customer
                   lifnr       TYPE       bseg-lifnr,   "vendor
                   prctr       TYPE       bseg-prctr,   "profit center
*********Code added for Display of Credit/Debit Values on 14.08.2007
                   SHKZG       type       bseg-SHKZG,    "credit/Debit indicator.
*********Code added end for Display of Credit/Debit Values on 14.08.2007
                 END OF t_bseg,


*type for f4 help on p_belnr
                 BEGIN OF t_docu_help,
                   belnr       TYPE       bkpf-belnr,   "document number
                   gjahr       TYPE       bkpf-gjahr,   "fiscal year
                 END OF t_docu_help,

*type for skat
                 BEGIN OF t_skat,
                   saknr       TYPE       skat-saknr,   "G/L account
                   txt50       TYPE       skat-txt50,   "text
                 END OF t_skat.


*---------------------------------------------------------------------*
*---  Declaration of internal tables                                  *
*---------------------------------------------------------------------*
DATA     :

*internal table for t_bkpf
           it_bkpf        TYPE       STANDARD TABLE OF t_bkpf,

*internal table for t_bseg
           it_bseg        TYPE       STANDARD TABLE OF t_bseg,

*internal table for f4 help
           it_docu_help   TYPE       STANDARD TABLE OF t_docu_help,

*internal table for t_skat
           it_skat        TYPE       STANDARD TABLE OF t_skat,

*internal table for final output
           it_final       TYPE       STANDARD TABLE OF zfiscdnote.


*---------------------------------------------------------------------*
*---  Declaration of work areas                                       *
*---------------------------------------------------------------------*
DATA    :
*work area for internal table it_bkpf
              wa_bkpf     TYPE       t_bkpf,

*work area for internal table it_bseg
              wa_bseg     TYPE       t_bseg,

*work area for internal table it_skat.
              wa_skat     TYPE       t_skat,

*work area for final internal table.
              wa_final    TYPE       zfiscdnote.

*---------------------------------------------------------------------*
*---  Declaration of constants                                        *
*---------------------------------------------------------------------
CONSTANTS  :

          c_1000         TYPE       skat-ktopl   VALUE   '1000',
          c_spras         TYPE       skat-spras   VALUE    'E',
          c_blart_dr      TYPE       bkpf-blart   VALUE    'DR',
          c_blart_dg      TYPE       bkpf-blart   VALUE    'DG',
          c_blart_kg      TYPE       bkpf-blart   VALUE    'KG',
          c_blart_kr      TYPE       bkpf-blart   VALUE    'KR',
          c_blart_re      TYPE       bkpf-blart   VALUE    'RE',
          c_blart_rv      TYPE       bkpf-blart   VALUE    'RV',
          c_ind           TYPE       i            VALUE      1.

*---------------------------------------------------------------------*
*---  Declaration of work varibles                                    *
*---------------------------------------------------------------------*
DATA   :
          w_repid         TYPE       sy-repid,    "program name
          w_dynum         TYPE       sy-dynnr,    "screen number
          w_adrnr         TYPE       t001-adrnr,  "address number
          w_adrnr1        TYPE       kna1-adrnr,  "address number
          w_total         TYPE       bseg-wrbtr,  "amount
          w_belnr         TYPE       bseg-belnr,  "document number
          w_bldat         TYPE       bkpf-bldat,  "document date
          w_blart         TYPE       bkpf-blart,  "document type
          w_butxt         TYPE       t001-butxt,  "company text
          w_words         TYPE       string,      "amount in words
          w_fm_name       TYPE       rs38l_fnam,  "function module name
          w_formname      TYPE       tdsfname,    "form name
          w_prctr         TYPE       bseg-prctr,  "profit center
          w_hkont         TYPE       bseg-hkont.   "G/L account



*---------------------------------------------------------------------*
*---  Defining selection screen                                       *
*---------------------------------------------------------------------*

SELECTION-SCREEN BEGIN OF BLOCK blk WITH FRAME TITLE text-t01.

PARAMETER         : p_bukrs    LIKE     bkpf-bukrs OBLIGATORY.  "company
"Code
SELECTION-SCREEN SKIP.

PARAMETER         : p_belnr    LIKE    bseg-belnr  OBLIGATORY.
"document number
SELECTION-SCREEN SKIP.

PARAMETER         : p_gjahr    LIKE   bseg-gjahr  DEFAULT sy-datum.
"fiscal year

SELECTION-SCREEN END OF BLOCK blk.
