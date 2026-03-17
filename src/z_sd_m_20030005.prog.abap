*&---------------------------------------------------------------------*
*& Module Pool       Z_SD_M_20030005
*&
*&---------------------------------------------------------------------*
*&
*&
*&---------------------------------------------------------------------*


INCLUDE Z_SD_M_20030005_TOP                     .    " global Data

* INCLUDE Z_SD_M_20030005_O01                     .  " PBO-Modules
* INCLUDE Z_SD_M_20030005_I01                     .  " PAI-Modules
* INCLUDE Z_SD_M_20030005_F01                     .  " FORM-Routines

*-- include contains lock object subroutines
INCLUDE z_sd_m_20030005_lock.

*-- includes for PBO & PAI of screens
INCLUDE  z_sd_m_20030005_pbo_3000.
INCLUDE  z_sd_m_20030005_pai_3000.
INCLUDE  z_sd_m_20030005_pbo_3001.
INCLUDE  z_sd_m_20030005_pai_3001.
INCLUDE  z_sd_m_20030005_pbo_3002.
INCLUDE  z_sd_m_20030005_pai_3002.

INCLUDE Z_SD_M_20030005_POV_3000.
