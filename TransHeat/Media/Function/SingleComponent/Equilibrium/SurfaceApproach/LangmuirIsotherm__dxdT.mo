within TransHeat.Media.Function.SingleComponent.Equilibrium.SurfaceApproach;
function LangmuirIsotherm__dxdT
  "Derivative of Langmuir isotherm with resprect to temperature at constant
   pressure"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Pressure p_adsorpt
    "Equilibrium pressure of adsorpt"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real[2] c
    "Coefficients of Langmuir isotherm (qm, b)"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real[2] dc_dT
    "Derivatives of coefficients of Langmuir isotherm (qm, b) wrt. temperature"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Real dx_adsorpt_dT(unit="kg/(kg.K)")
    "Derivative of loading wrt. temperature in kg/kg/K"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

  //
  // Definition of variables
  //
protected
  Real dx_adsorpt_dc1 = (c[2]*p_adsorpt)/(1 + c[2]*p_adsorpt)
    "Derivative of loading wrt. to first coefficient of Langmuir isotherm";
  Real dx_adsorpt_dc2 = c[1]*p_adsorpt / (1 + c[2]*p_adsorpt) ^2
    "Derivative of loading wrt. to second coefficient of Langmuir isotherm";

algorithm
  //
  // Calculation of derivative of equilibrium loading wrt. temperature
  //
  dx_adsorpt_dT := (dx_adsorpt_dc1 * dc_dT[1]) + (dx_adsorpt_dc2 * dc_dT[2])
    "Derivative of loading wrt. temperature in kg/kg/K";

  //
  // Annotations
  //
  annotation(smoothOrder=2,
             Inline=false, LateInline=true);
end LangmuirIsotherm__dxdT;
