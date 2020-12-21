within TransHeat.Media.WorkingPair.SingleComponent.Modelica_Gas.Tester;
model test_CO2_Zeolite5A_Wang
  "Test model for working pair CO2 / Zeolite 5A, published by Wang (2009)"
  extends BaseClasses.partialTester(
    redeclare final model WorkingPair =
      CO2_Zeolite5A_Wang,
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
end test_CO2_Zeolite5A_Wang;
