within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.Tester.TILMediaLibrary.UseCaseVaporization;
model TwoBedAdHT_MR_EqualPHPD_SHPmax
  "Parametrization leading to maximum SHP_tot"
  extends TwoBedAdHT_MR_EqualPHPD(
    cycleController(
      final t_ph_pc=49.23853269,
      final t_use_des=229.771887,
      final t_recovery=3.013738228),
    twoBedAdHT(
      final V_flow_ads=0.00025,
      final scale_evap=1.344193906,
      final scale_cond=0.4797550553,
      final n_fin_outer=345.5899619,
      final h_fin_outer=0.006500898022,
      final t_fin_outer = 0.00012,
      AdHT(
        final rhoInitial_evap_VLE = 75.169930678883,
        final rhoInitial_cond_VLE = 150.322211396867,
        final xInitial_Wpair_ads1 = (0.0526887118216977+0.148147054880901)/2,
        final xInitial_Wpair_ads2 = (0.0526887118216977+0.148147054880901)/2)));

  annotation (experiment(
      StopTime=14072,
      __Dymola_NumberOfIntervals=14072,
      Tolerance=1e-08,
      __Dymola_Algorithm="Dassl"));
end TwoBedAdHT_MR_EqualPHPD_SHPmax;
