within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.Tester.TILMediaLibrary.UseCaseVaporization;
model TwoBedAdHT_HMR_EqualPHPD_SHPmax
  "Parametrization leading to maximum SHP_tot"
  extends TwoBedAdHT_HMR_EqualPHPD(
    cycleController(
      final t_ph_pc=31.52524631,
      final t_use_des=187.439289,
      final t_recovery=3.097448306),
    twoBedAdHT(
      final V_flow_ads=0.00025,
      final scale_evap=1.069964585,
      final scale_cond=0.4124249392,
      final n_fin_outer=360.6358504,
      final h_fin_outer=0.005136975227,
      final t_fin_outer = 0.00012,
      AdHT(
        final rhoInitial_evap_VLE = 75.7895329344634,
        final rhoInitial_cond_VLE = 150.413656787625,
        final xInitial_Wpair_ads1 = (0.0568133188296078+0.140568420161899)/2,
        final xInitial_Wpair_ads2 = (0.0568133188296078+0.140568420161899)/2)));

  annotation (experiment(
      StopTime=11103,
      __Dymola_NumberOfIntervals=11103,
      Tolerance=1e-08,
      __Dymola_Algorithm="Dassl"));
end TwoBedAdHT_HMR_EqualPHPD_SHPmax;
