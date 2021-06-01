within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.Tester.TILMediaLibrary.UseCaseVaporization;
model TwoBedAdHT_HMR_EqualPHPD_COPmax
  "Parametrization leading to maximum COP_ex"
  extends TwoBedAdHT_HMR_EqualPHPD(
    cycleController(
      final t_ph_pc=151.4108963,
      final t_use_des=2803.054519,
      final t_recovery=26.80462066),
    twoBedAdHT(
      final V_flow_ads=5.651447351e-05,
      final scale_evap=12.16650051,
      final scale_cond=8.173370455,
      final n_fin_outer=466.569,
      final h_fin_outer=0.03,
      final t_fin_outer = 0.00012,
      AdHT(
        final rhoInitial_evap_VLE = 205.0001472212778,
        final rhoInitial_cond_VLE = 149.570206585099,
        final xInitial_Wpair_ads1 = (0.0509940354223475+0.139217973468785)/2,
        final xInitial_Wpair_ads2 = (0.0509940354223475+0.139217973468785)/2)));

  annotation (experiment(
      StopTime=149064,
      __Dymola_NumberOfIntervals=149064,
      Tolerance=1e-08,
      __Dymola_Algorithm="Dassl"));
end TwoBedAdHT_HMR_EqualPHPD_COPmax;
