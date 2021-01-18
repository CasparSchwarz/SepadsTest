within TransHeat.Media.WorkingPair.SingleComponent.TIL_Gas;
model H2O_Zeolite5A_Wang
  "H2O / Zeolite 5A, published by Wang (2009)"
  extends ParameterizedModels.H2O_Zeolite5A_Wang(
    final use_SpecVolumeAdsorpt=false,
    type_SpecEnthalpySorptive=
      Internals.Types.SpecificEnthalpySorptive.Media_pT,
    type_SpecHeatCapacityAdsorpt=
      Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor,
    final type_Media=Internals.Types.MediaModel.TIL_IG,
    redeclare final model MediaModel =
      MediaModels.SingleMediaModel_Surface_TIL_Gas (
        redeclare final Media.TILMediaDefinition.Gas.TILMedia_H2O gasType),
    final avoid_events=true);

end H2O_Zeolite5A_Wang;
