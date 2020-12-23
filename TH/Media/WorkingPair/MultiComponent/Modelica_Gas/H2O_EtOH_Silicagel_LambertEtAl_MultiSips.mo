within TransHeat.Media.WorkingPair.MultiComponent.Modelica_Gas;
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
    final type_Media=Internals.Types.MediaModel.Modelica_IG,
    redeclare final model MediaModel =
      MultiComponent.MediaModels.MultiMediaModel_Surface_N2_Modelica_Gas,
    final avoid_events=true,
    mediaModel(
      redeclare final package Medium_comp1 =
        Modelica.Media.IdealGases.SingleGases.H2O,
      redeclare final package Medium_comp2 =
        Modelica.Media.IdealGases.SingleGases.C2H5OH));

end H2O_EtOH_Silicagel_LambertEtAl_MultiSips;
