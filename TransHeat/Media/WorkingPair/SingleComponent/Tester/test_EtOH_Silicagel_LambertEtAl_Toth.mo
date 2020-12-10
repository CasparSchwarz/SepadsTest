within TransHeat.Media.WorkingPair.SingleComponent.Tester;
model test_EtOH_Silicagel_LambertEtAl_Toth
  "Test model for working pair EtOH / Silicagel, measured by Lambrecht et al. (1931) and fitted by Postweiler (2020)"
  extends BaseClasses_UC.partialTester(
    redeclare final model WorkingPair =
      SingleComponent.EtOH_Silicagel_LambertEtAl_Toth,
    workingPair(use_state_pT=true,
      p_min(displayUnit="Pa"),
      type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    sim(redeclare TILMedia.VLEFluidTypes.TILMedia_Ethanol vleFluidType1));

  annotation (experiment(StopTime=15));
end test_EtOH_Silicagel_LambertEtAl_Toth;
