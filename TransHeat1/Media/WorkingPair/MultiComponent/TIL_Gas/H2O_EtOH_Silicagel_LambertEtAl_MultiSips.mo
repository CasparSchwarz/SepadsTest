within TransHeat.Media.WorkingPair.MultiComponent.TIL_Gas;
model H2O_EtOH_Silicagel_LambertEtAl_MultiSips
  "H2O and EtOH / Silicagel, individually measured by Lambrecht et al. (1931),
   individually fitted by Postweiler (2020), multi-component equilibrium 
   calculated via IAST by Postweiler (2020), and finally fitted by Engelpracht
   (2020)"
  extends ParameterizedModels.H2O_EtOH_Silicagel_LambertEtAl(
    final use_SpecVolumeAdsorpt=false,
    type_SpecEnthalpySorptive=
      Internals.Types.SpecificEnthalpySorptive.Media_pT,
    type_SpecHeatCapacityAdsorpt=
      Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor,
    final type_Media=Internals.Types.MediaModel.TIL_IG,
    redeclare final model MediaModel =
      MediaModels.MultiMediaModel_Surface_N2_TIL_Gas (
        redeclare final Media.TILMediaDefinition.Gas.TILMedia_H2O gasType_comp1,
        redeclare final Media.TILMediaDefinition.Gas.TILMedia_EtOH gasType_comp2),
    final avoid_events = true);

end H2O_EtOH_Silicagel_LambertEtAl_MultiSips;
