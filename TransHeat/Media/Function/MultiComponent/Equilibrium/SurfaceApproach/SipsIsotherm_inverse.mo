within TransHeat.Media.Function.MultiComponent.Equilibrium.SurfaceApproach;
function SipsIsotherm_inverse
  "Inverse of Multi-Sips isotherm"
  extends BaseClasses.PartialSurfaceFunction_inverse;

  //
  // Definition of outputs
  //
  output Modelica.SIunits.Pressure p_total
    "Total equilibrium pressure"
    annotation (Dialog(tab="General", group="Outputs", enable=false));
  output Modelica.SIunits.MoleFraction[no_components-1] y_i
    "Mole fractions of independent components in vapor or gas phase"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

  //
  // Definition of variables
  //
protected
  Real[no_components, no_components] A
    "Matrix A of A*z = -x_adsorpt";
  Real[no_components] z
    "Vector z of A*z = -x_adsorpt";

  Modelica.SIunits.Pressure[no_components] p_i
    "Partial pressures of all components";

algorithm
  //
  // Set up matrix A and solve system of linear equations
  //
  for ind in 1:no_components loop
    A[ind,:] := fill(x_adsorpt[ind], no_components)
      "First, fill row with correct loading";
    A[ind,ind] := x_adsorpt[ind]-c[1,ind]
      "Second, correct diagonale";
  end for;

  z := Modelica.Math.Matrices.solve(A, -1 .* x_adsorpt)
    "Third, solve system of linear equations";

  //
  // Calculate partial pressures
  //
  for ind in 1:no_components loop
    p_i[ind] := (z[ind]/c[2,ind]) ^c[3,ind]
      "Resubstituate values";
  end for;

  //
  // Calculate outputs
  //
  p_total := sum(p_i)
    "Total pressure";

  for ind in 1:no_components-1 loop
    y_i[ind] := p_i[ind] / p_total
      "Mole fractions of independent components";
  end for;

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
end SipsIsotherm_inverse;
