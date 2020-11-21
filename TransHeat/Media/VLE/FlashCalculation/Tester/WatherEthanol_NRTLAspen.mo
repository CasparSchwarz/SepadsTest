within TransHeat.Media.VLE.FlashCalculation.Tester;
model WatherEthanol_NRTLAspen
  "Test model for all flash models using activities calculated according to Wilson with NRTL approach"
  extends WaterEthanol_idealActivities(redeclare final model ActivityModel =
    VLE.ActivityCoefficient.NRTL.ParametrizedModels.binaryMixture_AspenApproach_WaterEthanol,
    Flash_uvz(
      K_start={1,10},
              q_start=2,
      T_start=T + 5),
    T = 303.15,
    Flash_pTz(K_start={1,10},
              q_start=2));

  annotation (experiment(StopTime=100));
end WatherEthanol_NRTLAspen;
