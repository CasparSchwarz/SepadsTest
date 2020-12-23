within TransHeat.Media.WorkingPair.SingleComponent.Modelica_Gas.Tester;
model test_H2O_Zeolite5A_Wang
  "Test model for working pair H2O / Zeolite 5A published by Wang (2009)"
  extends BaseClasses.partialTester(
    redeclare final model WorkingPair =
      H2O_Zeolite5A_Wang,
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
  annotation (experiment(StopTime=20));
end test_H2O_Zeolite5A_Wang;
