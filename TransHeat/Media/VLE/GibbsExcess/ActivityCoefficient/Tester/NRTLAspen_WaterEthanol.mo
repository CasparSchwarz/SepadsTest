within TransHeat.Media.VLE.GibbsExcess.ActivityCoefficient.Tester;
model NRTLAspen_WaterEthanol "Compares VLE of water/ethanol mixture calculated using NRTL approach with
  RefProp VLE data"
  extends WilsonAspen_WaterEthanol(redeclare final model ActivityModel =
    NRTL.ParametrizedModels.binaryMixture_AspenApproach_WaterEthanol);

  annotation (experiment(StopTime=100));
end NRTLAspen_WaterEthanol;
