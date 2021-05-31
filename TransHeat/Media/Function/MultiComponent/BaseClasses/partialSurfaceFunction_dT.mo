within TransHeat.Media.Function.MultiComponent.BaseClasses;
partial function PartialSurfaceFunction_dT "Base function for all partial darivatives with respect to temperature of 
   equilibrium functions based on the surface approach"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Integer no_components
    "Number of components"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real[:,no_components] c
    "Coefficients of isotherm"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real[:,no_components] dc_dT
    "Derivatives of coefficients of isotherm wrt. temperature"
    annotation (Dialog(tab="General", group="Inputs"));

  input Modelica.SIunits.Pressure p_total
    "Total equilibrium pressure"
    annotation (Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.MoleFraction[no_components-1] y_i
    "Mole fractions of independent components in vapor or gas phase"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Real[no_components] dx_adsorpt_dT(unit="kg/(kg.K)")
    "Derivatives of loadings wrt. temperature in kg/kg/K"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

  //
  // Annotations
  //
  annotation (Documentation(revisions="<html>
<ul>
  <li>
  December 11, 2020, by Mirko Engelpracht:<br/>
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
end PartialSurfaceFunction_dT;
