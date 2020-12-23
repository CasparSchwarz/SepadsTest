within TransHeat.Media.WorkingPair.SingleComponent.Modelica_Gas.Tester;
model test_EtOH_Silicagel_LambertEtAl
  "Test model for working pair EtOH / Silicagel, measured by Lambrecht et al.
   (1931) and fitted by Postweiler (2020)"
  extends BaseClasses.partialTester(
    redeclare final model WorkingPair =
      EtOH_Silicagel_LambertEtAl,
    workingPair(
      type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
      calculate_caloric_properties=true,
      type_SpecEnthalpySorptive=
        TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
      type_SpecHeatCapacityAdsorpt=
        TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.GasVapor));

  //
  // Annotations
  //
  annotation (experiment(StopTime=15));
end test_EtOH_Silicagel_LambertEtAl;
