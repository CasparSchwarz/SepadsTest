within TransHeat.Media.Function.SingleComponent.Equilibrium.SurfaceApproach;
function TothIsotherm__dxdT
  "Derivative of Toth isotherm with respect to temperature at constant pressure"
  extends BaseClasses.partialSurfaceFunction_dT;

  //
  // Definition of variables
  //
protected
  Modelica.SIunits.Pressure p_adsorpt_eff=
    max(p_adsorpt,Modelica.Constants.small)
    "Effective pressure to avoid errors";

  Real dx_adsorpt_dc1 = p_adsorpt_eff /
    ((1 + (c[2]*p_adsorpt_eff)^c[3])^(1/c[3]))
    "Derivative of loading wrt. to first coefficient of Toth isotherm";
  Real dx_adsorpt_dc2 = -p_adsorpt_eff * (c[2]*p_adsorpt_eff)^c[3] / c[2] *
    TransHeat.Media.Function.SingleComponent.Equilibrium.SurfaceApproach.TothIsotherm__dxdp(
    p_adsorpt, c)
    "Derivative of loading wrt. to second coefficient of Toth isotherm";
  Real dx_adsorpt_dc3 = c[1] * dx_adsorpt_dc1 *
    (log((c[2]*p_adsorpt_eff)^c[3] + 1) / c[3]^2 -
    (c[2]*p_adsorpt_eff)^c[3] * log(c[2]*p_adsorpt_eff) /
    (((c[2]*p_adsorpt_eff)^c[3] + 1) * c[3]))
    "Derivative of loading wrt. to third coefficient of Toth isotherm";

algorithm
  //
  // Calculation of derivative of equilibrium loading wrt. temperature
  //
  dx_adsorpt_dT := (dx_adsorpt_dc1 * dc_dT[1]) + (dx_adsorpt_dc2 * dc_dT[2]) +
    (dx_adsorpt_dc3 * dc_dT[3])
    "Derivative of loading wrt. temperature in kg/kg/K";

  //
  // Annotations
  //
  annotation(smoothOrder=2,
             Inline=false, LateInline=true);
end TothIsotherm__dxdT;
