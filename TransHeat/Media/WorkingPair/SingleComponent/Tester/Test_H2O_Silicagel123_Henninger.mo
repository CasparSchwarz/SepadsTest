within TransHeat.Media.WorkingPair.SingleComponent.Tester;
model Test_H2O_Silicagel123_Henninger
  "Test model for working pair H2O / Silicagel 123, measured by Henninger (2020)"
  extends WillBeRemovedSoon.partialTester(
                        redeclare final model WorkingPair =
        SingleComponent.H2O_Silicagel123_Henninger, workingPair(
    use_pInitial=false,
      use_stateLimiter=true,
      type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
    type_AdsorptionEnthalpy=Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron,
      use_state_pT=true,
      calculate_caloric_properties=true));

  annotation (experiment(StartTime=2, StopTime=20));
end Test_H2O_Silicagel123_Henninger;
