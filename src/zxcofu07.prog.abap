*&---------------------------------------------------------------------*
*&  Include           ZXCOFU07
*&---------------------------------------------------------------------*


*&---------------------------------------------------------------------*
*&  Include           ZXCOFU07
*&---------------------------------------------------------------------*
*Purpose:
*Standard SAP allows confirmation of process order without issuing any
*raw materials.
*The system should not be allowed to do the confirmation of the process
*order if the system status is not GMPS(Goods Movement posted)
*&---------------------------------------------------------------------*
*Processing Logic:
*After the creation and release of process order goods issue should be
*done against the process order. After GI PO system status is updated as
*GMPS.
*After the issuannce of materials to order confirmation of the process
*order will be done.
*If the system status is not GMPS the user should not be allowed
*To confirm the process order in transaction code COHVPI.
*&---------------------------------------------------------------------*
* Check the status of the Process Order
data : v_objnr type jest-objnr,
       lv_stat type jest-stat.


clear : v_objnr,lv_stat.
move : caufvd_imp-objnr to v_objnr.


if caufvd_imp-objnr is not initial.
  select single stat
                       from jest
                       into lv_stat
                       where objnr = caufvd_imp-objnr
                       and   stat  = 'I0321'
                       and   inact ne 'X'.
  if lv_stat = 'I0321'.

  else.
    message e000(zmsg).
  endif.
endif.

**********************************************************************************
*In standard  scenarios the manufacturing date of  a bulk product  has to be entered
*manually  and there can be errors ,hence a  enhancement build in  for Bulk
* manufacturing  date , i.e.  the date when the  first operation is confirmed
*   for a bulk batch  is  automatically  taken  as the manufacturing date
*   for that Bulk Material
*---Updating Batch Manufacturing date as First confirmation date
case caufvd_imp-auart.

  when 'ZP01' or
       'ZP02' or
       'ZP03' or
       'ZP04' or
       'ZP05' or
       'ZP06' or
       'ZP07' or
       'ZP08' or
       'ZP09' or
       'ZP10' or
       'ZP11' or
       'ZP12' or
       'ZP13' or
       'ZP14' or
       'ZP15' or
       'ZP16' or
       'ZP17' or
       'ZP18' or
       'ZP19' or
       'ZP20' or
       'ZP21' or
       'ZP22' or
       'ZP23' or
       'ZP24' or
       'ZP25' or
       'ZP26' or
       'ZP27' or
       'ZP28' or
       'ZP29' or
       'ZP30' or
       'ZP31' or
       'ZP32' .



data: wa_afpo  type afpo,
      wa_mch1  type mch1,
      db_mat   type mara.

    select single * from afpo into wa_afpo
                      where aufnr = caufvd_imp-aufnr.

    select single * from mch1
              into wa_mch1
          where matnr = wa_afpo-matnr
          and   charg = wa_afpo-charg.

    if sy-subrc is initial and wa_mch1-hsdat is initial.

      select single * from mara into db_mat
                  where matnr = wa_afpo-matnr.


*      call function 'ZUPDATE_MANF_DATE_BLK_ORDER' in update task
*        exporting
*          db_mat  = db_mat
*          budat   = afrud_imp-budat
*          wa_mch1 = wa_mch1.

    endif.
endcase.





*********---Declaration of Types
********
********TYPES:BEGIN OF ty_matnr,
********      matnr TYPE mara-matnr,
********      mtart TYPE mara-mtart,
********      END   OF ty_matnr,
********
********  BEGIN OF ty_aufm,
********      mblnr TYPE aufm-mblnr,
********      mjahr TYPE aufm-mjahr,
********      zeile TYPE aufm-zeile,
********      bwart TYPE aufm-bwart,
********      matnr TYPE aufm-matnr,
********      werks TYPE aufm-werks,
********      lgort TYPE aufm-lgort,
********      charg TYPE aufm-charg,
********      shkzg TYPE aufm-shkzg,
********      menge TYPE aufm-menge,
********      meins TYPE aufm-meins,
********      aufnr TYPE aufm-aufnr,
********      rsnum TYPE aufm-rsnum,
********      rspos TYPE aufm-rspos,
********  END OF ty_aufm.
********
*********---Declaration of Variables
********DATA:gv_gmnga    TYPE afru-gmnga,
********     gv_tabix    TYPE sy-tabix,
********     gv_netqty   TYPE aufm-menge,
********     vfdat       TYPE mch1-vfdat,
********     gv_oldyield TYPE afru-lmnga,
********
********     wa_afru     TYPE afru.
********
*********---Declaration of Internal tables
********DATA:it_matnr TYPE TABLE OF ty_matnr,
********     it_afru  TYPE TABLE OF afru,
********     it_aufm  TYPE TABLE OF ty_aufm,
********     it_afvv  TYPE TABLE OF afvv,
********     it_afvc  TYPE TABLE OF afvc,
********     it_afvu  TYPE TABLE OF afvu.
********
*********---Declaration of Work areas
********DATA:wa_matnr TYPE ty_matnr,
********     wa_aufm  TYPE ty_aufm,
********     wa_afpo  TYPE afpo,
********     wa_mch1  TYPE mch1,
********     wa_aufk  TYPE aufk,
********     db_mat   TYPE mara,
********     wa_afvv  TYPE afvv,
********     wa_afvc  TYPE afvc,
********     wa_afvu  TYPE afvu.
********
*********Fetch Operation within an order
********SELECT * FROM afvc INTO TABLE it_afvc
********                   WHERE aufpl = caufvd_imp-aufpl
********                   AND   phflg = 'X'
********                   AND   loekz = space
********                   AND   steus <> 'PI04'.
********
********SELECT * FROM afvu INTO TABLE it_afvu
********              WHERE aufpl = caufvd_imp-aufpl.
********
********SORT it_afvc BY vornr ASCENDING.
********
********
********READ TABLE it_afvu INTO wa_afvu WITH KEY
********                  aufpl = wa_afvc-aufpl
********                  aplzl = wa_afvc-aplzl.
********
********
********
********READ TABLE it_afvc INTO wa_afvc
********               WITH KEY vornr = afrud_imp-vornr.
********
********IF sy-subrc IS INITIAL.
********
********  MOVE sy-tabix TO gv_tabix.
********
********  CASE gv_tabix.
********    WHEN 1.
***********   First operaion
********      SELECT * FROM afru INTO TABLE it_afru
********             WHERE aufnr = caufvd_imp-aufnr
********             AND   vornr = wa_afvc-vornr
********             AND   stokz = space
********             AND   stzhl = '00000000'.
********
********      IF it_afru[] IS INITIAL.
********
********        IF  afrud_imp-lmnga GT caufvd_imp-gamng .
*********          sy-subrc = 1.
*********          MESSAGE e005(ZMSG)  WITH afrud_imp-lmnga caufvd_imp-gamng.
********        ENDIF.
********
********      ELSE.
*********---    Net confirmed qty so far
********        LOOP AT it_afru INTO wa_afru.
********          gv_gmnga = gv_gmnga + wa_afru-gmnga.
********        ENDLOOP.
********
********        gv_gmnga = gv_gmnga + afrud_imp-lmnga.
********
********        IF gv_gmnga GT caufvd_imp-gamng.
********          gv_gmnga = gv_gmnga - afrud_imp-lmnga.
********          sy-subrc = 1.
********          MESSAGE e004(zmsg) WITH gv_gmnga afrud_imp-lmnga caufvd_imp-gamng.
********        ENDIF.
********
********      ENDIF.
********
********    WHEN OTHERS.
*********----Other operations
********      SELECT * FROM afru INTO TABLE it_afru
********               WHERE aufnr = caufvd_imp-aufnr
********               AND   vornr = wa_afvc-vornr
********               AND   stokz = space
********               AND   stzhl = '00000000'.
********
********      LOOP AT it_afru INTO wa_afru.
********        gv_gmnga = gv_gmnga + wa_afru-gmnga.
********      ENDLOOP.
********
********      gv_gmnga = gv_gmnga + afrud_imp-lmnga.
********      gv_tabix = gv_tabix - 1.
********
********      READ TABLE it_afvc INTO wa_afvc INDEX gv_tabix.
********
********      SELECT * FROM afru INTO TABLE it_afru
********         WHERE aufnr = caufvd_imp-aufnr
********         AND   vornr = wa_afvc-vornr
********         AND   stokz = space
********         AND   stzhl = '00000000'.
********
********      IF it_afru[] IS INITIAL.
********        sy-subrc = 1.
********        MESSAGE e006(zmsg) WITH wa_afvc-vornr.
********      ELSE."if it_afru[] is INITIAL.
*********---     Net confirmed qty so far
********        LOOP AT it_afru INTO wa_afru.
********          gv_oldyield = gv_oldyield + wa_afru-gmnga.
********        ENDLOOP.
********        IF gv_gmnga GT gv_oldyield.
********          gv_gmnga = gv_gmnga - afrud_imp-lmnga.
********          IF gv_gmnga EQ 0.
********            sy-subrc = 1.
********            MESSAGE e008(zmsg)  WITH  afrud_imp-lmnga  gv_oldyield.
********          ELSE.
********            sy-subrc = 1.
********            MESSAGE e007(zmsg)   WITH gv_gmnga afrud_imp-lmnga  gv_oldyield.
********          ENDIF.
********        ENDIF.
********      ENDIF.
********  ENDCASE.
********ENDIF.
