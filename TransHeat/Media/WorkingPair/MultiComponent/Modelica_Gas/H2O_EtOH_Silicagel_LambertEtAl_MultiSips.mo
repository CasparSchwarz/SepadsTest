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
    redeclare final model MediaModels =
      SingleComponent.MediaModels.MediaModel_Surface_Modelica_Gas,
    final avoid_events = true,
    mediaModels(redeclare package Medium =
          Modelica.Media.IdealGases.SingleGases.C2H5OH));

// (
//         redeclare final package Medium =
//           [Modelica.Media.IdealGases.SingleGases.H2O,
//            Modelica.Media.IdealGases.SingleGases.C2H5OH]
  replaceable package Medium = Modelica.Media.IdealGases.SingleGases.H2O;
end H2O_EtOH_Silicagel_LambertEtAl_MultiSips;
