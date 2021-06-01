within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.Tester.TILMediaLibrary.UseCaseVaporization;
model TwoBedAdHT_EqualPHPD_COPmax
  "Parametrization leading to maximum COP_ex"
  extends TwoBedAdHT_EqualPHPD(
    cycleController(
      final t_ph_pc=249.9999999,
      final t_use_des=2499.996268),
    twoBedAdHT(
      final V_flow_ads=2.306947202e-05,
      final scale_evap=1.025125432,
      final scale_cond=0.70080405,
      final n_fin_outer=251.1630629,
      final h_fin_outer=0.01306265138));

  annotation (experiment(
      StopTime=137500,
      __Dymola_NumberOfIntervals=137500,
      Tolerance=1e-08,
      __Dymola_Algorithm="Cvode"));
end TwoBedAdHT_EqualPHPD_COPmax;
