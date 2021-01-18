within TransHeat.Media.WorkingPair.SingleComponent.TIL_Gas;
model N2_Zeolite13X_Dantas
  "N2 / Zeolite 13X, published by Dantas (2011)"
  extends ParameterizedModels.N2_Zeolite13X_Dantas(
    final use_SpecVolumeAdsorpt=false,
    type_SpecEnthalpySorptive=
      Internals.Types.SpecificEnthalpySorptive.Media_pT,
    type_SpecHeatCapacityAdsorpt=
      Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor,
    final type_Media=Internals.Types.MediaModel.TIL_IG,
    redeclare final model MediaModel =
      MediaModels.SingleMediaModel_Surface_TIL_Gas (
        redeclare final Media.TILMediaDefinition.Gas.TILMedia_N2 gasType),
    final avoid_events=true);

end N2_Zeolite13X_Dantas;
