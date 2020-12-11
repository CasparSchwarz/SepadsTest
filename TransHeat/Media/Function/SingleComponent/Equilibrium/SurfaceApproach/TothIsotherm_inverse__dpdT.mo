within TransHeat.Media.Function.SingleComponent.Equilibrium.SurfaceApproach;
function TothIsotherm_inverse__dpdT
  "Derivative of inverse of Toth isotherm with respect to temperature at constant
   loading"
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
  input Real[3] dcdT
    "Derivatives of coefficients of Toth isotherm (a, b, t) wrt temperature"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Real dp_adsorpt_dT(final unit="Pa/K")
    "Derivative of equilibrium pressure of adsorpt wrt temperature"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

  //
  // Definition of variables
  //
protected
  Real x_adsorpt_eff(min=0, unit="1") = max(x_adsorpt,Modelica.Constants.small)
    "Effective loading to avoid errors";

  Real dp_adsorpt_dc1 = -x_adsorpt_eff * c[1]^(c[3]-1) *
    (c[1]^c[3]-(c[2]*x_adsorpt_eff)^c[3])^(-1/c[3]-1)
    "Derivative of equilibrium pressure of adsorpt wrt. coefficient 1";
  Real dp_adsorpt_dc2 = x_adsorpt_eff/c[2] * (c[2]*x_adsorpt_eff)^c[3] *
    (c[1]^c[3]-(c[2]*x_adsorpt_eff)^c[3])^(-1/c[3]-1)
    "Derivative of equilibrium pressure of adsorpt wrt. coefficient 2";
  Real dp_adsorpt_dc3 = x_adsorpt_eff * (
    log(c[1]^c[3]-(c[2]*x_adsorpt_eff)^c[3]) / c[3]^2 -
    (c[1]^c[3] * log(c[1]) - (c[2]*x_adsorpt_eff)^c[3] *
    log(c[2]*x_adsorpt_eff)) /
    ((c[1]^c[3]-(c[2]*x_adsorpt_eff)^c[3])*c[3])) /
    ((c[1]^c[3]-(c[2]*x_adsorpt_eff)^c[3])^(1/c[3]))
    "Derivative of equilibrium pressure of adsorpt wrt. coefficient 3";

algorithm
  //
  // Calculation of derivative of equilibrium pressure wrt. temperature
  //
  dp_adsorpt_dT := dp_adsorpt_dc1*dcdT[1] + dp_adsorpt_dc2*dcdT[2] +
    dp_adsorpt_dc3*dcdT[3]
    "Derivative of equilibrium pressure of adsorpt wrt. temperature";

  //
  // Annotations
  //
  annotation (smoothOrder=2,
              Inline=false, LateInline=true);
end TothIsotherm_inverse__dpdT;
