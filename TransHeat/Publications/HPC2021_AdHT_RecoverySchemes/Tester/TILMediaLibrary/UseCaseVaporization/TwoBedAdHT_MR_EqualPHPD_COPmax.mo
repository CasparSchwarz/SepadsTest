within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.Tester.TILMediaLibrary.UseCaseVaporization;
model TwoBedAdHT_MR_EqualPHPD_COPmax
  "Parametrization leading to maximum COP_ex"
  extends TwoBedAdHT_MR_EqualPHPD(
    cycleController(
      final t_ph_pc=150.2959273,
      final t_use_des=2891.355577,
      final t_recovery=173.7888153),
    twoBedAdHT(
      final V_flow_ads=4.834926988e-05,
      final scale_evap=11.85926457,
      final scale_cond=8.879594269,
      final n_fin_outer=466.5687326,
      final h_fin_outer=0.03,
      final t_fin_outer = 0.00012,
      AdHT(
        final rhoInitial_evap_VLE = 205.0000107384868,
        final rhoInitial_cond_VLE = 149.570116388529,
        final xInitial_Wpair_ads1 = (0.0559305799047663+0.141501712175584)/2,
        final xInitial_Wpair_ads2 = (0.0559305799047663+0.141501712175584)/2)));

  annotation (experiment(
      StopTime=160772,
      __Dymola_NumberOfIntervals=160772,
      Tolerance=1e-08,
      __Dymola_Algorithm="Dassl"));
end TwoBedAdHT_MR_EqualPHPD_COPmax;
