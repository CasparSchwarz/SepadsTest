within TransHeat.Publications.AdsorptionHeatTransformer.Paper2021_AdHT_ThermoEconomics.BaseClasses;
partial model PartialModelicaTester
  "Base model for all Modelica testers"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  replaceable PartialAdHT twoBedAdHT
    "Model of the two-bed adsorption heat transformer"
    annotation (Placement(transformation(extent={{20,-30},{80,30}})));

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  Feburary 1, 2021, by Mirko Engelpracht:<br/>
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
