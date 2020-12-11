within TransHeat.Media.Function.SingleComponent.Equilibrium.SurfaceApproach;
function TothIsotherm_inverse__dpdx
  "Derivative of inverse of Toth isotherm with respect to loading at constant
   temperature"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Real x_adsorpt(min=0, unit="1")
    "Loading in kg/kg"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real[3] c
    "Coefficients of Toth isotherm (a, b, t)"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Real dp_adsorpt_dx(unit="kg.Pa/kg")
    "Derivative of equilibrium pressure of adsorpt wrt. loading"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

  //
  // Definition of variables
  //
protected
  Real x_adsorpt_eff(min=0, unit="1") = max(x_adsorpt,Modelica.Constants.small)
    "Effective loading to avoid errors";

algorithm
  //
  // Calculation of derivative of equilibrium pressure wrt. loading
  //
  dp_adsorpt_dx := -c[1]^c[3] /
    ((c[1]^c[3] - (c[2]*x_adsorpt_eff)^c[3])^(1/c[3]) *
    ((c[2]*x_adsorpt_eff)^c[3] - c[1]^c[3]))
    "Derivative of equilibrium pressure of adsorpt wrt. loading";

  //
  // Annotations
  //
  annotation (smoothOrder=2,
              Inline=false, LateInline=true);
end TothIsotherm_inverse__dpdx;
