within TransHeat.Media.Function.MultiComponent.Equilibrium.SurfaceApproach;
function SipsIsotherm_inverse
  "Inverse of Multi-Sips isotherm"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Integer no_components
    "Number of components"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real[3,no_components] c
    "Coefficients of Multi-Sips isotherm"
    annotation (Dialog(tab="General", group="Inputs"));

  input Real[no_components] x_adsorpt(min=0, unit="1")
    "Loadings in kg_i/kg_sor"
    annotation (Dialog(tab="General", group="Inputs"));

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

end SipsIsotherm_inverse;
