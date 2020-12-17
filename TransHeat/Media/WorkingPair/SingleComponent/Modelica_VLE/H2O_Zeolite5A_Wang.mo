within TransHeat.Media.WorkingPair.SingleComponent.Modelica_VLE;
model H2O_Zeolite5A_Wang
  "H2O / Zeolite 5A, published by Wang (2009)"
  extends ParameterizedModels.H2O_Zeolite5A_Wang(
    final type_Media=Internals.Types.MediaModel.Modelica_VLE,
    redeclare final model MediaModel =
    MediaModels.SingleMediaModel_Surface_Modelica_VLE (
        redeclare final package Medium =
          Modelica.Media.Water.WaterIF97_ph),
    final use_stateLimiter=true,
    final p_min=611.657 + 1);

end H2O_Zeolite5A_Wang;
