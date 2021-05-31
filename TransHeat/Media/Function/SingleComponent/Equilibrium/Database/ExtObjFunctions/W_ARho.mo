within TransHeat.Media.Function.SingleComponent.Equilibrium.Database.ExtObjFunctions;
function W_ARho
  "Function that calculates volumetric loading depending on adsorption potential and saturated liquid density of adsorpt"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Real A(unit="J/mol")
    "Adsorption potential"
    annotation(Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.Density rho_l
    "Saturated liquid density of adsorpt"
    annotation(Dialog(tab="General", group="Inputs"));
  input ExtObj extObj
    "External working pair object"
    annotation (Dialog(tab="General", group = "Inputs"));

  //
  // Definition of outputs
  //
  output Real W(unit="m3/kg")
    "Volumetric loading";

  //
  // Function call
  //
  external"C" W = iso_W_ARho(A, rho_l, extObj)
    annotation (Include = "#include \"workingPair.h\"",
                Library = "workingPair",
                IncludeDirectory = "modelica://TransHeat/Resources/Include/",
                LibraryDirectory = "modelica://TransHeat/Resources/Library/");

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  December 10, 2020, by Mirko Engelpracht:<br/>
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
end W_ARho;
