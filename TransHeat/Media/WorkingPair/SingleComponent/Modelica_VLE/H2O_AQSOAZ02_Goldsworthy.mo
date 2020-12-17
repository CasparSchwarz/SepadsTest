within TransHeat.Media.WorkingPair.SingleComponent.Modelica_VLE;
model H2O_AQSOAZ02_Goldsworthy
  "H2O / AQSOA Z02, published by Goldsworthy (2014)"
  extends ParameterizedModels.H2O_AQSOAZ02_Goldsworthy(
    final type_Media=Internals.Types.MediaModel.Modelica_VLE,
    redeclare final model MediaModel =
      MediaModels.SingleMediaModel_Volumetric_Modelica_VLE (
        redeclare final package Medium =
          Modelica.Media.Water.WaterIF97_ph),
    avoid_events=true,
    final use_stateLimiter=true,
    final p_min=611.657 + 1);

end H2O_AQSOAZ02_Goldsworthy;
