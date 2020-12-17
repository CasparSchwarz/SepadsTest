within TransHeat.Media.WorkingPair.SingleComponent.TIL_Gas;
model CO2_Zeolite5A_Wang
  "CO2 / Zeolite 5A, published by Wang (2009)"
  extends ParameterizedModels.CO2_Zeolite5A_Wang(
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

end CO2_Zeolite5A_Wang;
