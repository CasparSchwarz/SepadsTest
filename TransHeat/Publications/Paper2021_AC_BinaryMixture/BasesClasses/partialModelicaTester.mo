within TransHeat.Publications.Paper2021_AC_BinaryMixture.BasesClasses;
partial model PartialModelicaTester
  "Base model for all Modelica testers"
  extends Modelica.Icons.Example;

  //
  // Definition of parameters
  //
  parameter Integer cyclicSteadyState= 50
    "Cycle at which cyclic-steady-state condition is assmued";

  //
  // Definition of models
  //
  replaceable PartialAdsorptionChiller twoBedAdsorptionChiller(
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

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 29, 2021, by Mirko Engelpracht:<br/>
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
