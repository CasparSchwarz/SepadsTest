within TransHeat.Media.VLE.GibbsExcess.FlashCalculation.TIL_VLE.Tester;
model test_WatherEthanol_WilsonAspen "Test model for all flash models using activities calculated according to 
  Wilson approach using Aspen approach for temperature dependancy"
  extends test_WaterEthanol_IdealActivities(
    redeclare final model ActivityModel =
      ActivityCoefficient.Wilson.ParametrizedModels.AspenApproach_WaterEthanol,
        Flash_pTz(
          q_start=1,
          v_avg_m_start=10,
          u_avg_m_start=130000),
        Flash_phz(
          q_start=5,
          T_start=T + 10,
          v_avg_m_start=10,
          u_avg_m_start=130000),
        Flash_uvz(
          q_start=5,
          p_start=min(p_sat),
          T_start=T + 10));

  //
  // Annotations
  //
  annotation (experiment(StopTime=100));
end test_WatherEthanol_WilsonAspen;
