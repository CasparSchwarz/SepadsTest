within TransHeat.Media.WorkingPair.SingleComponent.Tester;
model Test_EtOH_Silicagel_LambertEtAl
  "Test model for working pair H2O / Silicagel 123, measured by Henninger (2020)"
  extends BaseClasses_UC.partialTester(
                        redeclare final model WorkingPair =
        SingleComponent.EtOH_Silicagel_LambertEtAl, workingPair(
    use_pInitial=false,
      use_stateLimiter=true,
      type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse,
    type_AdsorptionEnthalpy=Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron,
      use_state_pT=true,
      calculate_caloric_properties=true),
    sim(redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType1));

  annotation (experiment(StartTime=2, StopTime=20));
end Test_EtOH_Silicagel_LambertEtAl;
