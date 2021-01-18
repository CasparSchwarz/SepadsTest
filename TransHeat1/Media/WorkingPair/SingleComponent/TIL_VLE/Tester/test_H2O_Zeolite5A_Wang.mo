within TransHeat.Media.WorkingPair.SingleComponent.TIL_VLE.Tester;
model test_H2O_Zeolite5A_Wang
  "Test model for working pair H2O / Zeolite 5A published by Wang (2009)"
  extends BaseClasses.partialTester(
    redeclare final model WorkingPair =
    TIL_VLE.H2O_Zeolite5A_Wang, workingPair(
      type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
      calculate_caloric_properties=true,
      type_SpecEnthalpySorptive=
        TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
      type_SpecHeatCapacityAdsorpt=
        TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.SatLiq));

  //
  // Annotations
  //
  annotation (experiment(StopTime=20));
end test_H2O_Zeolite5A_Wang;
