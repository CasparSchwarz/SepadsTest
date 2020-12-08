within TransHeat.Media.Functions.SingleComponent.SurfaceApproach;
function LangmuirIsotherm_dxdT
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
  output Real dx_dT(unit="kg/(kg.K)")
    "Derivative of loading wrt. temperature in kg/kg/K"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

  //
  // Definition of variables
  //
protected
  Real dx_dc1 = (c[2]*p_adsorpt)/(1 + c[2]*p_adsorpt)
    "Derivative of loading wrt. to first coefficient of Langmuir isotherm";
  Real dx_dc2 = (p_adsorpt / (1 + c[2]*p_adsorpt)) * (c[1] -
    LangmuirIsotherm(p_adsorpt, c))
    "Derivative of loading wrt. to second coefficient of Langmuir isotherm";

algorithm
  //
  // Calculation of equilibrium loading
  //
  dx_dT := (dx_dc1 * dc_dT[1]) + (dx_dc2 * dc_dT[2])
    "Derivative of loading wrt. temperature in kg/kg/K";

  //
  // Annotations
  //
  annotation(smoothOrder=2);
end LangmuirIsotherm_dxdT;
