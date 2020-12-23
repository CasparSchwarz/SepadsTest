within TransHeat.Media.WorkingPair.SingleComponent.TIL_Gas;
model CO2_Zeolite13X_Dantas
  "CO2 / Zeolite 13X, published by Dantas (2011)"
  extends ParameterizedModels.CO2_Zeolite13X_Dantas(
    final use_SpecVolumeAdsorpt=false,
    type_SpecEnthalpySorptive=
      Internals.Types.SpecificEnthalpySorptive.Media_pT,
    type_SpecHeatCapacityAdsorpt=
      Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor,
    final type_Media=Internals.Types.MediaModel.TIL_IG,
    redeclare final model MediaModel =
      MediaModels.SingleMediaModel_Surface_TIL_Gas (
        redeclare final Media.TILMediaDefinition.Gas.TILMedia_CO2 gasType),
    final avoid_events=true);

end CO2_Zeolite13X_Dantas;
