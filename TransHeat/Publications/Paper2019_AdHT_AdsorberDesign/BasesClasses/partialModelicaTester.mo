within TransHeat.Publications.Paper2019_AdHT_AdsorberDesign.BasesClasses;
partial model partialModelicaTester
  "Base model to execute MUSCOD models in Modelica"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.IdealAdsorptionHeatTransformer_CycleCount
    cycleController
    "Cycle controller for phase times"
    annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));
  replaceable partialIdealHeatTransformer idealHeatTransformer(
    final openEvaporator=cycleController.openEvaporator,
    final openCondenser=cycleController.openCondenser,
    final V_flow_ads=cycleController.V_flow_A,
    final T_ads=cycleController.T_A,
    final T_low=cycleController.T_low,
    final T_medium=cycleController.T_medium,
    final T_hot=cycleController.T_hot)
    "Ideal heat transformer model"
    annotation (Placement(transformation(extent={{20,-30},{80,30}})));

end partialModelicaTester;
