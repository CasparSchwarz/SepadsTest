within TransHeat.Media.WorkingPair.SingleComponent.TIL_Gas;
model EtOH_Silicagel_LambertEtAl
  "EtOH / Silicagel, measured by Lambrecht et al. (1931) and fitted by
   Postweiler (2020)"
  extends ParameterizedModels.EtOH_Silicagel_LambertEtAl(
    final use_SpecVolumeAdsorpt=false,
    type_SpecEnthalpySorptive=
      Internals.Types.SpecificEnthalpySorptive.Media_pT,
    type_SpecHeatCapacityAdsorpt=
      Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor,
    final type_Media=Internals.Types.MediaModel.TIL_IG,
    redeclare final model MediaModel =
      MediaModels.SingleMediaModel_Surface_TIL_Gas (
        redeclare final Media.TILMediaDefinition.Gas.TILMedia_EtOH gasType),
    final avoid_events=true);

end EtOH_Silicagel_LambertEtAl;
