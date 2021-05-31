within TransHeat.Publications.Paper2019_AdHT_AdsorberDesign.BasesClasses;
partial model PartialModelicaTester
  "Base model to execute MUSCOD models in Modelica"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  Components.Controller.PhaseTimeController.AdsorptionHeatTransformer.IdealAdsorptionHeatTransformer_CycleCount
    cycleController
    "Cycle controller for phase times"
    annotation (Placement(transformation(extent={{-80,-30},{-20,30}})));
  replaceable PartialIdealHeatTransformer idealHeatTransformer(
    final openEvaporator=cycleController.openEvaporator,
    final openCondenser=cycleController.openCondenser,
    final V_flow_ads=cycleController.V_flow_A,
    final T_ads=cycleController.T_A,
    final T_low=cycleController.T_low,
    final T_medium=cycleController.T_medium,
    final T_hot=cycleController.T_hot)
    "Ideal heat transformer model"
    annotation (Placement(transformation(extent={{20,-30},{80,30}})));

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 28, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
xxx
</p>
<h4>Assumptions and limitations</h4>
<p>
xxx
</p>
<h4>Typical use and important parameters</h4>
<p>
xxx
</p>
<h4>Options</h4>
<p>
xxx
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>Implementation</h4>
<p>
xxx
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end PartialModelicaTester;
