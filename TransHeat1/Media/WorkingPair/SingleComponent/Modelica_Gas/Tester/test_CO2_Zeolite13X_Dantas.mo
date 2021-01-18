within TransHeat.Media.WorkingPair.SingleComponent.Modelica_Gas.Tester;
model test_CO2_Zeolite13X_Dantas
  "Test model for working pair CO2 / Zeolite 13X, published by Dantas (2011)"
  extends BaseClasses.partialTester(
    redeclare final model WorkingPair =
      CO2_Zeolite13X_Dantas,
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
  annotation (experiment(StopTime=10));
end test_CO2_Zeolite13X_Dantas;
