
*---------------------------------------------------------------------*
*       FORM Übergabefelder für Dialogbaustein RF_ZEILEN_ANZEIGE      *
*---------------------------------------------------------------------*
data:    begin of buztab occurs 30,
           bukrs             like bseg-bukrs,    " Buchungskreis
           belnr             like bseg-belnr,    " Belegnummer
           gjahr             like bseg-gjahr,    " Geschaeftsjahr
           buzei             like bseg-buzei,    " Buchungszeile
           koart             like bseg-koart,    " Kontoart
           umskz             like bseg-umskz,    " SHB-Kennzeichen
           bschl             like bseg-bschl,    " Buchungsschlüssel
           bstat             like bkpf-bstat,    " Buchungsstatus
           mwart             like bseg-mwart,    " Steuerart,
           mwskz             like skb1-mwskz,    " Steuerkategorie,
           flaen(1)          type c,             " X = Posten geaendert
           budat             like bkpf-budat,    " time-dep split
         end   of buztab.
DATA:    BEGIN OF fblnerrtab OCCURS 10.                     "#EC NEEDED
data:      bukrs             like bkpf-bukrs.    " Buchungskreis
data:      belnr             like bkpf-belnr.    " Belegnummer
data:      gjahr             like bkpf-gjahr.    " Geschäftsjahr
        include structure bdcmsgcoll.
data     end of fblnerrtab.

DATA:    buztab-zeile        LIKE sy-tabix,  "#EC FD_HYPHEN "#EC NEEDED
         x_nochange(1)       TYPE c,      "#EC NEEDED " keine Aenderung
         x_nextl(1)          TYPE c, "#EC NEEDED " Next Line ALRK232386
         x_epab              TYPE c, "#EC NEEDED " FBL+OView ALRK232386
         x_commit(1)         TYPE c.   " Commit ausfuehren

DATA:    BEGIN OF new_doc,           "#EC NEEDED " Next doc  ALRK232386
           bukrs like bkpf-bukrs,                " Company   ALRK232386
           belnr like bkpf-belnr,                " Document  ALRK232386
           gjahr like bkpf-gjahr,                " Fiscal yr ALRK232386
           bvorg like bkpf-bvorg,                " Cross Com ALRK232386
         end of new_doc.                         "           ALRK232386
