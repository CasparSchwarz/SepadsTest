within TransHeat.Media.Function.SingleComponent.Equilibrium.SurfaceApproach;
function TothIsotherm_inverse__dpdT
  "Derivative of inverse of Toth isotherm with respect to temperature at constant
   loading"
  extends BaseClasses.partialSurfaceFunction_inverse_dT;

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
  dp_adsorpt_dT := dp_adsorpt_dc1*dc_dT[1] + dp_adsorpt_dc2*dc_dT[2] +
    dp_adsorpt_dc3*dc_dT[3]
    "Derivative of equilibrium pressure of adsorpt wrt. temperature";

  //
  // Annotations
  //
  annotation (smoothOrder=2,
              Inline=false, LateInline=true);
end TothIsotherm_inverse__dpdT;
