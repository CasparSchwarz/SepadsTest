within TransHeat.Media.WorkingPair.SingleComponent.Tester;
model Test_H2O_AQSOAZ02_Goldsworthy
  "Test model for working pair H2O / AQSOA Z02 published by Goldsworthy (2014)"
  extends BaseClasses_UC.partialTester(
                        redeclare final model WorkingPair =
        SingleComponent.H2O_AQSOAZ02_Goldsworthy, workingPair(
    use_pInitial=false,
      use_stateLimiter=true,
    type_isotherm=Internals.Types.Isotherm.Inverse,
    type_AdsorptionEnthalpy=Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron,
      use_state_pT=true,
      calculate_caloric_properties=true));

  annotation (experiment(StopTime=20));
end Test_H2O_AQSOAZ02_Goldsworthy;
