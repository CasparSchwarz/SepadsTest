within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.Tester.TILMediaLibrary.UseCaseVaporization;
model TwoBedAdHT_HR_EqualPHPD_COPmax
  "Parametrization leading to maximum COP_ex"
  extends TwoBedAdHT_HR_EqualPHPD(
    cycleController(
      final t_ph_pc=162.562338,
      final t_use_des=2924.888288,
      final t_recovery=188.2850897),
    twoBedAdHT(
      final V_flow_ads=5.330534025e-05,
      final scale_evap=11.71576638,
      final scale_cond=7.374513197,
      final n_fin_outer=466.5686275,
      final h_fin_outer=0.03,
      final t_fin_outer = 0.00012,
      AdHT(
        final rhoInitial_evap_VLE = 205.0000116141056,
        final rhoInitial_cond_VLE = 149.570116642533,
        final xInitial_Wpair_ads1 = (0.0375208663755349+0.159276872015069)/2,
        final xInitial_Wpair_ads2 = (0.0375208663755349+0.159276872015069)/2)));

  annotation (experiment(
      StopTime=163788,
      __Dymola_NumberOfIntervals=163788,
      Tolerance=1e-08,
      __Dymola_Algorithm="Dassl"));
end TwoBedAdHT_HR_EqualPHPD_COPmax;
