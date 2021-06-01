within TransHeat.Publications.AdsorptionHeatTransformer.Paper2021_AdHT_ThermoEconomics.Tester.TILMediaLibrary.UseCaseVaporization;
model TwoBedAdHT_EqualPHPD_SHPmax_Tau
  extends TwoBedAdHT_EqualPHPD(
    final cycleController(
      final t_ph_pc=65.07990962737804,
      final t_use_des=239.1799352423034,
      final t_pc_ph=65.07990962737804,
      final t_des_use=239.1799352423034),
    final twoBedAdHT(
      final V_flow_evap=11.5/60/1000,
      final V_flow_cond=6.7/60/1000,
      final V_flow_ads=10/60/1000,
      final V_flow_des=10/60/1000,
      final V_flow_rel_condRecooler=0.5,
      final scale_evap=1,
      final scale_cond=1,
      final scale_ads=1,
      final scale_condCooler=0.025,
      final n_fin_outer=350,
      final t_fin_outer=0.12/1000,
      final h_fin_outer=7.5/1000,
      final AdHT(
        final rhoInitial_evap_VLE=24.9999999882077,
        final rhoInitial_cond_VLE=150.883224758055,
        final xInitial_Wpair_ads1=(0.0441587372867963+0.146825373692626)/2,
        final xInitial_Wpair_ads2=(0.0441587372867963+0.146825373692626)/2)));

  //
  // Annotations
  //
  annotation (experiment(
      StopTime=15860,
      __Dymola_NumberOfIntervals=15860,
      __Dymola_Algorithm="Dassl"));
end TwoBedAdHT_EqualPHPD_SHPmax_Tau;
