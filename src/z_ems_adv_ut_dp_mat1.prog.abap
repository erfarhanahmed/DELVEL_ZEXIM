*&---------------------------------------------------------------------*
*& Module pool       Z_EMS_ADV_UT_CR_MAT1                              *
*&                                                                     *
*&---------------------------------------------------------------------*
*&                                                                     *
*&                                                                     *
*&---------------------------------------------------------------------*


INCLUDE Z_EMS_ADV_UT_DP_MAT1_TOP.
* necessary to flush the automation queue
CLASS cl_gui_cfw DEFINITION LOAD.


INCLUDE Z_EMS_ADV_UT_DP_MAT1_PBO.
INCLUDE Z_EMS_ADV_UT_DP_MAT1_PAI.
INCLUDE Z_EMS_ADV_UT_DP_MAT1_POV.
INCLUDE Z_EMS_ADV_UT_DP_MAT1_3001_PBO.
INCLUDE Z_EMS_ADV_UT_DP_MAT1_3002_PBO.
INCLUDE Z_EMS_ADV_UT_DP_MAT1_3003_PBO.
INCLUDE Z_EMS_ADV_UT_DP_MAT1_3005_PBO.

*--LOAD OF PROGRAM--*
LOAD-OF-PROGRAM.
  MOVE sy-repid TO v_repid.
  MOVE sy-dynnr TO v_dynum.

  SELECT LAND1
         LANDX
    FROM T005T
    INTO TABLE I_LAND
    WHERE SPRAS = 'E'.

*-- selecting Shipment types
  select * from t173t
           into table it_shiptyp
           where SPRAS = 'E'.

INCLUDE Z_EMS_ADV_UT_DP_MAT1_3004_PBO.
INCLUDE Z_EMS_ADV_UT_DP_MAT1_3006_PBO.
INCLUDE Z_EMS_ADV_UT_DP_MAT1_3010_PBO.
INCLUDE Z_EMS_ADV_UT_DP_MAT1_3010_PAI.
INCLUDE Z_EMS_ADV_UT_DP_MAT1_3006_PAI.
INCLUDE Z_EMS_ADV_UT_DP_MAT1_3004_PAI.

INCLUDE Z_EMS_ADV_UT_DP_MAT1_3001_PAI.
*{   INSERT         APDK903130                                        1
*
INCLUDE Z_EMS_ADV_UT_DP_MAT1_3007_PBO.
*}   INSERT

INCLUDE Z_EMS_ADV_UT_DP_MAT1_3003_PAI.

*{   INSERT         ESDK902297                                        1
*&---------------------------------------------------------------------*
*& Module STATUS_3011_DBK_OUTPUT OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_3011_dbk_output OUTPUT.
* SET PF-STATUS 'xxxxxxxx'.
** SET TITLEBAR 'xxx'.
*
*   TYPES:BEGIN OF ts_belnr_ptac,
*          belnr TYPE bseg-belnr,
*        END OF ts_belnr_ptac,
*
*        BEGIN OF ts_bschl_ptac,
*          bschl TYPE bseg-bschl,
*        END OF ts_bschl_ptac.
*
*  DATA :it_belnr_ptac TYPE STANDARD TABLE OF ts_belnr_ptac,
*        it_bschl_ptac TYPE STANDARD TABLE OF ts_bschl_ptac,
*        v_vbeln_ptac  TYPE vbrk-vbeln.
*
*  REFRESH: it_belnr_ptac,it_bschl_ptac.
*  CLEAR:v_vbeln_ptac.
*
*  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
*    EXPORTING
*      input  = zadvmuth-vbeln
*    IMPORTING
*      output = v_vbeln_ptac.
*
*
*  IF zadvmuth-zlity = 'DBK'.
*             SELECT SINGLE *
*                 INTO zadvmuth1
*                 FROM zadvmuth1
*                WHERE vbeln EQ zadvmuth-vbeln AND zlity = 'DBK'.
*    IF v_vbeln_ptac IS NOT INITIAL.        " +Commited  By Rajesh_Rathod on 20.09.2023
**  IF v_vbeln_ptac IS INITIAL.             " +BOC added By Rajesh_Rathod on 20.09.2023
*      SELECT belnr
*        FROM bkpf
*        INTO TABLE it_belnr_ptac
*        WHERE xblnr = v_vbeln_ptac.
*      IF sy-subrc = 0.
*        SELECT bschl
*               FROM bseg
*               INTO TABLE it_bschl_ptac
*               FOR ALL ENTRIES IN it_belnr_ptac
*               WHERE belnr = it_belnr_ptac-belnr
*               AND   bschl = '40'
*               AND ( hkont = '0024540100' OR
*                     hkont = '0024540110' OR
*                     hkont = '0024540111' OR
*                     hkont = '0024540112' OR
*                     hkont = '0024540150' OR   " +BOC Added By Rajesh_Rathod on 20.09.2023
*                     hkont = '0032010151' OR   " +BOC Added By Rajesh_Rathod on 20.09.2023
*                     hkont = '0024540113'). "Added by chakradhar 19-04-2022
*        IF sy-subrc NE 0.
*          REFRESH :it_bschl_ptac.
*        ENDIF.
*      ENDIF.
*
*      LOOP AT SCREEN.
**      IF screen-name = 'POST_TO_ACCOUNTING'AND it_bschl_ptac IS NOT INITIAL.   " +Commited  By Rajesh_Rathod on 20.09.2023
*        IF screen-name = 'POST_TO_ACCOUNTING'AND it_bschl_ptac IS INITIAL.        " +BOC Added By Rajesh_Rathod on 20.09.2023
*          screen-input = 0.
*        ENDIF.
*        MODIFY SCREEN.
*      ENDLOOP.
*    ENDIF.
*
*  ELSEIF zadvmuth-zlity = 'RODT'.
*             SELECT SINGLE *
*                 INTO zadvmuth1
*                 FROM zadvmuth1
*                WHERE vbeln EQ zadvmuth-vbeln AND zlity = 'RODT'.
*    IF v_vbeln_ptac IS NOT INITIAL.        " +Commited  By Rajesh_Rathod on 20.09.2023
**  IF v_vbeln_ptac IS INITIAL.             " +BOC added By Rajesh_Rathod on 20.09.2023
*      SELECT belnr
*        FROM bkpf
*        INTO TABLE it_belnr_ptac
*        WHERE xblnr = v_vbeln_ptac.
*      IF sy-subrc = 0.
*        SELECT bschl
*               FROM bseg
*               INTO TABLE it_bschl_ptac
*               FOR ALL ENTRIES IN it_belnr_ptac
*               WHERE belnr = it_belnr_ptac-belnr
*               AND   bschl = '40'
*               AND ( hkont = '0024540100' OR
*                     hkont = '0024540110' OR
*                     hkont = '0024540111' OR
*                     hkont = '0024540112' OR
*                     hkont = '0024540150' OR   " +BOC Added By Rajesh_Rathod on 20.09.2023
*                     hkont = '0032010151' OR   " +BOC Added By Rajesh_Rathod on 20.09.2023
*                     hkont = '0024540113'). "Added by chakradhar 19-04-2022
*        IF sy-subrc NE 0.
*          REFRESH :it_bschl_ptac.
*        ENDIF.
*      ENDIF.
*
*      LOOP AT SCREEN.
*        IF screen-name = 'POST_TO_ACCOUNTING'AND it_bschl_ptac IS NOT INITIAL.   " +Commited  By Rajesh_Rathod on 20.09.2023
**      IF screen-name = 'POST_TO_ACCOUNTING'AND it_bschl_ptac Is INITIAL.        " +BOC Added By Rajesh_Rathod on 20.09.2023
*          screen-input = 0.
*        ENDIF.
*        MODIFY SCREEN.
*      ENDLOOP.
*    ENDIF.
*  ENDIF.
*
*
*
*
**EOC BY SS ON DATED 26-03-21
*
*  LOOP AT i_invdet INTO wa_invdet.
*    BREAK spddev01.
*
*    IF zadvmuth-zlity = 'DBK'.
*
*      SELECT SINGLE MAX( validfr ) FROM zdbksr INTO v_datefrom
*      WHERE validfr LE zadvmuth-lexpdt
*      AND   matnr  EQ  wa_invdet-matnr  .
*
*      SELECT SINGLE zdbrate
*                    FROM zdbksr INTO v_dbkrate
*                                WHERE validfr = v_datefrom
*                                 AND   matnr  EQ  wa_invdet-matnr.
*      IF sy-subrc IS INITIAL.
*        IF  v_fobinr1 = '0.00'.
*          v_dbkamount1  = ( zadvmuth-zspfob * zadvmuth-zspex * v_dbkrate ) / 100   .
*        ELSE.
*          v_dbkamount1  = ( v_fobinr1 * v_dbkrate ) / 100.
*        ENDIF.
*      ENDIF.
*
*      SELECT SINGLE zvalcap FROM zdbksr INTO v_dbkvalue
*                                WHERE validfr = v_datefrom
*                                AND   matnr  EQ  wa_invdet-matnr.
*      IF sy-subrc IS INITIAL.
*
*        v_dbkamount2  = wa_invdet-fkimg * v_dbkvalue  .
*
*      ENDIF.
*
*      "+ BOC Added By Rajesh_Rathod on 14.09.2023
*
*    ELSEIF zadvmuth-zlity = 'RODT'.
*      SELECT SINGLE MAX( validfr ) FROM zrodtep INTO v_datefrom
*                                  WHERE validfr LE zadvmuth-lexpdt
*                                  AND   matnr  EQ  wa_invdet-matnr  .
*      SELECT SINGLE zdbrate
*                 FROM zrodtep INTO v_dbkrate
*                             WHERE validfr = v_datefrom
*                              AND   matnr  EQ  wa_invdet-matnr.
*
*      IF sy-subrc IS INITIAL.
*        IF  v_fobinr1 = '0.00'.
*          v_dbkamount1  = ( zadvmuth-zspfob * zadvmuth-zspex * v_dbkrate ) / 100   .
*        ELSE.
*          v_dbkamount1  = ( v_fobinr1 * v_dbkrate ) / 100.
*        ENDIF.
*      ENDIF.
*
*      SELECT SINGLE zvalcap FROM zrodtep INTO v_dbkvalue
*                            WHERE validfr = v_datefrom
*                            AND   matnr  EQ  wa_invdet-matnr.
*      IF sy-subrc IS INITIAL.
*        v_dbkamount2  = wa_invdet-fkimg * v_dbkvalue  .
*      ENDIF.
*    ENDIF.
*    "+ EOC Added By Rajesh_Rathod on 14.09.2023
*
*  ENDLOOP.
*
*
*
*

ENDMODULE.
*}   INSERT
