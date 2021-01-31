within TransHeat.Publications.HPC2021_AdHT_RecoverySchemes.Tester.ModelicaMediaLibrary;
model TwoBedAdHT_MR_PreHeating_Smaller_PreDesorption
  "Test model for a two-bed adsorption heat transformer"
  extends BaseClasses.partialModelicaTester(redeclare
      MUSCOD.ModelicaMediaLibrary.TwoBedAdHT_MR
                                             twoBedAdHT(
      activateAdsorberVolumeFlow_ads1=cycleController.V_flow_A1,
      openEvaporator_ads1=cycleController.openEvaporator_ads1,
      openCondenser_ads1=cycleController.openCondenser_ads1,
      T_input_ads1=cycleController.T_A1,
      activateAdsorberVolumeFlow_ads2=cycleController.V_flow_A2,
      openEvaporator_ads2=cycleController.openEvaporator_ads2,
      openCondenser_ads2=cycleController.openCondenser_ads2,
      T_input_ads2=cycleController.T_A2,
      T_low=cycleController.T_low,
      T_med=cycleController.T_medium,
      T_hot=cycleController.T_hot,
      massRecovery=cycleController.openMassRecoveryValves));

  //
  // Definition of models
  //
  Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.TwoBedlAdsorptionHeatTransformer_MR_8Phases_PDgPH_CycleCount
    cycleController
    "Model of the phase time controller"
    annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

  //
  // Annotations
  //
  annotation (experiment(StopTime=25000));
end TwoBedAdHT_MR_PreHeating_Smaller_PreDesorption;
