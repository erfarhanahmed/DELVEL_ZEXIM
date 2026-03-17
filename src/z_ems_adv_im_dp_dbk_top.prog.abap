*&---------------------------------------------------------------------*
*& Include Z_EMS_ADV_IM_DP_DBK_TOP                           Module Pool      Z_EMS_ADV_IM_DP_DBK
*&
*&---------------------------------------------------------------------*

PROGRAM  z_ems_adv_im_dp_dbk.

TABLES : zadvddb.

CONSTANTS :  c_one TYPE c VALUE '1'.

TYPES : BEGIN OF t_zadv,
         zinboe TYPE zadvddb-zinboe,
         ebeln  TYPE zadvddb-ebeln,
         vbeln  TYPE zadvddb-vbeln,
         zdbkno TYPE zadvddb-zdbkno,
        END OF t_zadv.

DATA : i_zadv TYPE TABLE OF t_zadv.

DATA : ok_code TYPE sy-ucomm,
       v_vbeln  TYPE likp-vbeln,
       v_answer TYPE c.
