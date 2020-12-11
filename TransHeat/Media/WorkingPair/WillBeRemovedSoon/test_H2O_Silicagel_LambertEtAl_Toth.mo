within TransHeat.Media.WorkingPair.WillBeRemovedSoon;
model test_H2O_Silicagel_LambertEtAl_Toth
  "Test model for working pair H2O / Silicagel, measured by Lambrecht et al. (1931) and fitted by Postweiler (2020)"
  extends WillBeRemovedSoon.partialTester(
    redeclare final model WorkingPair = H2O_Silicagel_LambertEtAl_Toth,
    workingPair(
      use_state_pT=true,
      p_min(displayUnit="Pa"),
      type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    sim(redeclare TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1));

  annotation (experiment(StopTime=15));
end test_H2O_Silicagel_LambertEtAl_Toth;
