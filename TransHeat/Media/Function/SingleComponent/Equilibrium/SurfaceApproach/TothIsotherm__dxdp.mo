within TransHeat.Media.Function.SingleComponent.Equilibrium.SurfaceApproach;
function TothIsotherm__dxdp
  "Derivative of Toth isotherm with respect to pressure at constant temperature"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Pressure p_adsorpt
    "Equilibrium pressure of adsorpt"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real[3] c
    "Coefficients of Toth isotherm (a, b, t)"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Real dx_adsorpt_dp(unit="kg/(kg.Pa)")
    "Derivative of loading wrt. pressure in kg/kg/Pa"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

  //
  // Definition of variables
  //
protected
  Modelica.SIunits.Pressure p_adsorpt_eff=
    max(p_adsorpt,Modelica.Constants.small)
    "Effective pressure to avoid errors";

algorithm
  //
  // Calculation of derivative of equilibrium loading wrt. pressure
  //
  dx_adsorpt_dp := c[1] * (1 + (c[2]*p_adsorpt_eff)^c[3]) ^(-1/c[3] - 1)
    "Derivative of loading wrt. pressure in kg/kg/Pa";

  //
  // Annotations
  //
  annotation(smoothOrder=2,
             Inline=false, LateInline=true);
end TothIsotherm__dxdp;
