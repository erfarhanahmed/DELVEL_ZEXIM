
TYPES : BEGIN OF T_ZPROFILE ,
BUTXT TYPE ZPROFILE-BUTXT,
ORT01 TYPE ZPROFILE-ORT01,
ADDRESS2 TYPE ZPROFILE-ADDRESS2,
CITY2 TYPE ZPROFILE-CITY2,
city1 type zprofile-city1,
pin   type zprofile-pin,
landX Type T005T-landX,
END OF T_ZPROFILE,

begin of t_matdesc,
VBELN type zmatdesc-VBELN ,
stlno type zmatdesc-stlno,
bstkd type zmatdesc-bstkd,
rate  type zmatdesc-rate,
prposnr type zmatdesc-prposnr,
value type zmatdesc-value,
fkimg  type vbrp-fkimg,
vrkme  type  vbrp-vrkme ,
MSEHL  TYPE T006A-MSEHL ,
end of t_matdesc,
begin of t_vbrp,
vbeln type vbrp-vbeln,
fkimg type vbrp-fkimg,
end of t_vbrp.























