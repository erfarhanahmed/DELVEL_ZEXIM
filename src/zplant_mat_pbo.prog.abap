*&---------------------------------------------------------------------*
*&  Include           ZPLANT_MAT_PBO
*&---------------------------------------------------------------------*

*----------------------------------------------------------------------*
***INCLUDE ZPLANT_PBO .
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  status_3001  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_3001 OUTPUT.
*--Setting the PF Status
  SET PF-STATUS 'ZPLANT'.
*--Setting the Title Bar
  SET TITLEBAR 'ZPLANT'.
  REFRESH: i_plant,
           i_aplant.
*--Obtaining the plant Details
  SELECT *
    FROM zplant
    INTO TABLE i_plant
    where bukrs = v_bukrs.

  DESCRIBE TABLE i_plant LINES planttab-lines.
  planttab-lines = planttab-lines + 1.

  CASE OK_CODE.
* When Select All
   WHEN 'SALL'.
     LOOP AT i_plant into wa_plant.
       WA_PLANT-SEL = 'X'.
       modify i_plant from wa_plant.
     endloop.
* When DESelect All
   WHEN 'DSALL'.
     LOOP AT i_plant into wa_plant.
       move space to wa_plant-sel .
       modify i_plant from wa_plant.
     endloop.
  ENDCASE.


ENDMODULE.                 " status_3001  OUTPUT
