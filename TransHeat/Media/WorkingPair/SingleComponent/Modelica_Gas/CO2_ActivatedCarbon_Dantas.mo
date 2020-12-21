within TransHeat.Media.WorkingPair.SingleComponent.Modelica_Gas;
model CO2_ActivatedCarbon_Dantas
  "CO2 / Activated Carbon, published by Dantas (2011)"
  extends ParameterizedModels.CO2_ActivatedCarbon_Dantas(
    final use_SpecVolumeAdsorpt=false,
    type_SpecEnthalpySorptive=
      Internals.Types.SpecificEnthalpySorptive.Media_pT,
    type_SpecHeatCapacityAdsorpt=
      Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor,
    final type_Media=Internals.Types.MediaModel.Modelica_IG,
    redeclare final model MediaModel =
    MediaModels.SingleMediaModel_Surface_Modelica_Gas (
      redeclare final package Medium =
        Modelica.Media.IdealGases.SingleGases.CO2),
    final avoid_events=true);

end CO2_ActivatedCarbon_Dantas;
