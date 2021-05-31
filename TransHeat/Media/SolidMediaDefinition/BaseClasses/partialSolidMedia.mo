within TransHeat.Media.SolidMediaDefinition.BaseClasses;
partial model PartialSolidMedia
  "Base model for all solid media models"
  extends Internals.ClassTypes.Record;

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Density rho = 2700
    "Density of wall material"
    annotation (Dialog(tab = "General", group = "Wall Properties"),
                HideResult = true);

  parameter Modelica.SIunits.SpecificHeatCapacity c_ref = 920
    "Heat capacity of wall material"
    annotation (Dialog(tab = "General", group = "Wall Properties"),
                HideResult = true);
  parameter Modelica.SIunits.ThermalConductivity lambda_ref = 215
    "Thermal conductivity of wall material"
    annotation (Dialog(tab = "General", group = "Wall Properties"),
                HideResult = true);

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Temperature T
    "Temperature of wall material"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Modelica.SIunits.SpecificHeatCapacity c
    "Heat capacity of wall material"
    annotation (Dialog(tab="General", group="Outputs", enable=false));
  output Modelica.SIunits.ThermalConductivity lambda
    "Thermal conductivity of wall material"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  January 25, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
Most important equations (e.g., mass and energy balances).
</p>
<h4>Assumptions and limitations</h4>
<p>
Main assumptions and limitations (e.g., ideal mixture).
</p>
<h4>Typical use</h4>
<p>
Typical use of model (e.g., to calculate mass transfer within sorbent).
</p>
<h4>Important parameters and options</h4>
<p>
Main parameters and options of the model (e.g., description of most important flags).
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
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end PartialSolidMedia;
