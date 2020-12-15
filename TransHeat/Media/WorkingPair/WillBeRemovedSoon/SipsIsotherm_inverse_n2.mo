within TransHeat.Media.WorkingPair.WillBeRemovedSoon;
function SipsIsotherm_inverse_n2
  "Inverse of Multi-Sips isotherm for two components (i.e., no_components = 2)"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  final input Integer no_components = 2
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
  Real[no_components] Z;
  Real[no_components] p_i;

algorithm

  Z[1] := (-x_adsorpt[1] - (x_adsorpt[1]*x_adsorpt[2]) / (c[1,2]-x_adsorpt[2])) / (x_adsorpt[1] + (x_adsorpt[1]*x_adsorpt[2]) / (c[1,2]-x_adsorpt[2]) - c[1,1]);

  Z[2] := x_adsorpt[2] / (c[1,2]-x_adsorpt[2]) * (1 + Z[1]);

  p_i[1] := (Z[1]/c[2,1]) ^c[3,1];
  p_i[2] := (Z[2]/c[2,2]) ^c[3,2];

   p_total := sum(p_i);

   y_i[1] := p_i[1] / p_total;

end SipsIsotherm_inverse_n2;
