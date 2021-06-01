within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.Tester.TILMediaLibrary.UseCaseVaporization;
model TwoBedAdHT_EqualPHPD_SHPmax
  "Parametrization leading to maximum SHP_tot"
  extends TwoBedAdHT_EqualPHPD(
    cycleController(
      final t_ph_pc=58.06336183,
      final t_use_des=242.6239775),
    twoBedAdHT(
      final V_flow_ads=0.00025,
      final scale_evap=0.4816387052,
      final scale_cond=0.3128288884,
      final n_fin_outer=290.504254,
      final h_fin_outer=0.004463559062));

  annotation (experiment(
      StopTime=15035,
      __Dymola_NumberOfIntervals=15035,
      Tolerance=1e-08,
      __Dymola_Algorithm="Cvode"));
end TwoBedAdHT_EqualPHPD_SHPmax;
