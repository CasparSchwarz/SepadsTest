within TransHeat.Media.VLE.GibbsExcess.FlashCalculation.TIL_VLE.Tester;
model test_WatherEthanol_NRTLAspen "Test model for all flash models using activities calculated according to 
   NRTL approach using Aspen approach for temperature dependancy"
  extends test_WaterEthanol_IdealActivities(
    redeclare final model ActivityModel =
      ActivityCoefficient.NRTL.ParametrizedModels.AspenApproach_WaterEthanol,
        Flash_pTz(
          K_start={1,10},
          q_start=5,
          v_avg_m_start=10,
          u_avg_m_start=130000),
        Flash_phz(
          K_start={1,10},
          q_start=5,
          T_start=T + 10,
          v_avg_m_start=10,
          u_avg_m_start=130000),
        Flash_uvz(
          K_start={1,10},
          q_start=5,
          p_start=min(p_sat),
          T_start=T + 10));

  //
  // Annotations
  //
  annotation (experiment(StopTime=100));
end test_WatherEthanol_NRTLAspen;
