TYPES:BEGIN OF t_anla,
  bukrs TYPE anla-bukrs,
  anln1 TYPE anla-anln1,
  anln2 TYPE anla-anln2,
  anlkl TYPE anla-anlkl,
  aktiv TYPE anla-aktiv,
  invnr TYPE anla-invnr,
  txt50 TYPE anla-txt50,
  gjahr TYPE anlc-gjahr,
END OF t_anla,

BEGIN OF t_anlz,
  bukrs TYPE anlz-bukrs,
  anln1 TYPE anlz-anln1,
  anln2 TYPE anlz-anln2,
  kostl TYPE anlz-kostl,
  werks TYPE anlz-werks,
  stort TYPE anlz-stort,
  raumn TYPE anlz-raumn,
END OF t_anlz,

BEGIN OF t_output,
  anln1 TYPE anla-anln1,
  anln2 TYPE anla-anln2,
  txt50 TYPE anla-txt50,
  invnr TYPE anla-invnr,
  anlkl TYPE anla-anlkl,
  werks TYPE anlz-werks,
  kostl TYPE anlz-kostl,
  aktiv TYPE anla-aktiv,
  raumn TYPE anlz-raumn,
  stort TYPE anlz-stort,
  V_QRCODE TYPE STRING,
END OF t_output.



















