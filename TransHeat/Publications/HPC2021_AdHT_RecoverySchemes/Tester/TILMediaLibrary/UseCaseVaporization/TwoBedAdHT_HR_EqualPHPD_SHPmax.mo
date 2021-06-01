within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.Tester.TILMediaLibrary.UseCaseVaporization;
model TwoBedAdHT_HR_EqualPHPD_SHPmax
  "Parametrization leading to maximum SHP_tot"
  extends TwoBedAdHT_HR_EqualPHPD(
    cycleController(
      final t_ph_pc=35.76556856,
      final t_use_des=190.1809534,
      final t_recovery=3.064020717),
    twoBedAdHT(
      final V_flow_ads=0.00025,
      final scale_evap=1.051767255,
      final scale_cond=0.4056740513,
      final n_fin_outer=362.913,
      final h_fin_outer=0.005046270672,
      final t_fin_outer = 0.00012,
      AdHT(
        final rhoInitial_evap_VLE = 75.8903820100299,
        final rhoInitial_cond_VLE = 150.389373735086,
        final xInitial_Wpair_ads1 = (0.051333554178742+0.14700515885938)/2,
        final xInitial_Wpair_ads2 = (0.051333554178742+0.14700515885938)/2)));

  annotation (experiment(
      StopTime=11475,
      __Dymola_NumberOfIntervals=11475,
      Tolerance=1e-08,
      __Dymola_Algorithm="Dassl"));
end TwoBedAdHT_HR_EqualPHPD_SHPmax;
