within TransHeat.Publications.Paper2021_AC_BinaryMixture.BasesClasses;
partial model partialModelicaTester
  "Base model for all Modelica testers"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  replaceable partialAdsorptionChiller twoBedAdsorptionChiller(
    final T_input_ads1=cycleController.T_input_ads1,
    final T_input_ads2=cycleController.T_input_ads2,
    final T_low=cycleController.T_low,
    final T_med=cycleController.T_med,
    final T_hot=cycleController.T_hot)
    "Model of the two-bed Adsorption chiller"
    annotation (Placement(transformation(extent={{20,-30},{80,30}})));
  Components.Controller.PhaseTimeController.AdsorptionChiller.TwoBedAdsorptionChiller_CycleCount
    cycleController(
    T_low=283.15,
    T_med=293.15,
    T_hot=358.15,
    t_firstHalfe=250,
    final t_secondHalfe=cycleController.t_firstHalfe)
    "Model of the phase time controller"
    annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));

end partialModelicaTester;
