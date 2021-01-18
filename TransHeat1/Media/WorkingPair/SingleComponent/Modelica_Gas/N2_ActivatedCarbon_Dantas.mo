within TransHeat.Media.WorkingPair.SingleComponent.Modelica_Gas;
model N2_ActivatedCarbon_Dantas
  "N2 / Activated Carbon, published by Dantas (2011)"
  extends ParameterizedModels.N2_ActivatedCarbon_Dantas(
    final use_SpecVolumeAdsorpt=false,
    type_SpecEnthalpySorptive=
      Internals.Types.SpecificEnthalpySorptive.Media_pT,
    type_SpecHeatCapacityAdsorpt=
      Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor,
    final type_Media=Internals.Types.MediaModel.Modelica_IG,
    redeclare final model MediaModel =
      MediaModels.SingleMediaModel_Surface_Modelica_Gas (
        redeclare final package Medium =
          Modelica.Media.IdealGases.SingleGases.N2),
    final avoid_events=true);

end N2_ActivatedCarbon_Dantas;
