within TransHeat.Media.WorkingPair.SingleComponent.Modelica_VLE.Tester;
model test_H2O_AQSOAZ02_Goldsworthy
  "Test model for working pair H2O / AQSOA Z02, published by Goldsworthy (2014)"
  extends BaseClasses.partialTester(
    redeclare final model WorkingPair =
      H2O_AQSOAZ02_Goldsworthy,
    workingPair(
      type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
      calculate_caloric_properties=true,
      type_SpecEnthalpySorptive=
        TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_pT,
      type_SpecEnthalpyAdsorpt=
        TransHeat.Internals.Types.SpecificEnthalpyAdsorpt.BondEnthalpy,
      type_SpecHeatCapacityAdsorpt=
        TransHeat.Internals.Types.SpecificHeatCapacityAdsorpt.SatLiq));

  //
  // Annotations
  //
  annotation (experiment(StopTime=20));
end test_H2O_AQSOAZ02_Goldsworthy;
