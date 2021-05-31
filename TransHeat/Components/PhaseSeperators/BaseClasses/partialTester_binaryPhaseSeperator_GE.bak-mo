within TransHeat.Components.PhaseSeperators.BaseClasses;
partial model partialTester_binaryPhaseSeperator_GE
  "Base tester for phase seperators of binary mixtures using GE models"
  extends Modelica.Icons.Example;

  //
  // Definition of mixture
  //
  final parameter Integer no_components = 2
    "Number of components"
    annotation(Dialog(tab="General", group="Mixture"));

  parameter Modelica.SIunits.MolarMass[no_components] M=
    {0.01801528, 0.04607}
    "Molar masses of all components"
    annotation(Dialog(tab="General", group="Mixture"));

  //
  // Definition of phase seperator model
  //
  replaceable model PhaseSeperator =
    partialBinaryPhaseSeperator_GE
    constrainedby partialBinaryPhaseSeperator_GE
    "Phase seperator model"
    annotation(Dialog(tab="General", group="Phase seperator"));

  PhaseSeperator phaseSeperator(
    final M=M)
    "Phase seperator model"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}})));

equation
  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=10000),
    Documentation(revisions="<html>
<ul>
  <li>
  January 13, 2021, by Mirko Engelpracht:<br/>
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
end partialTester_binaryPhaseSeperator_GE;
