within TransHeat.Media.WorkingPair.SingleComponent.Modelica_VLE.Tester;
model test_H2O_Silicagel123_Henninger
  "Test model for working pair H2O / Silicagel 123, measured by Henninger (2020)"
  extends BaseClasses.partialTester(
    redeclare final model WorkingPair =
      H2O_Silicagel123_Henninger,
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
  annotation (experiment(StartTime=2, StopTime=20));
end test_H2O_Silicagel123_Henninger;
