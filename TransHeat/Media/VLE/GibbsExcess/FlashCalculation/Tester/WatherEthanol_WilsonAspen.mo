within TransHeat.Media.VLE.GibbsExcess.FlashCalculation.Tester;
model WatherEthanol_WilsonAspen
  "Test model for all flash models using activities calculated according to Wilson with Aspen approach"
  extends WaterEthanol_idealActivities(redeclare final model ActivityModel =
        GibbsExcess.ActivityCoefficient.Wilson.ParametrizedModels.binaryMixture_AspenApproach_WaterEthanol,
      Flash_uvz(
      q_start=5,
      p_start=min(p_sat),
      T_start=T + 10));

  annotation (experiment(StopTime=100));
end WatherEthanol_WilsonAspen;
