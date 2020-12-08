within TransHeat.Media.Functions.SingleComponent.SurfaceApproach;
function LangmuirIsotherm_dxdp
  "Derivative of Langmuir isotherm with resprect to pressure at constant 
   temperature"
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

  //
  // Definition of outputs
  //
  output Real dx_dp(unit="kg/(kg.Pa)")
    "Derivative of loading wrt. pressure in kg/kg/Pa"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

algorithm
  //
  // Calculation of equilibrium loading
  //
  dx_dp := ((c[1]*c[2])/(1 + c[2]*p_adsorpt)) -
    ((c[1]*c[2]*c[2]*p_adsorpt)/(1 + c[2]*p_adsorpt)^2)
    "Derivative of loading wrt. pressure in kg/kg/Pa";

  //
  // Annotations
  //
  annotation(smoothOrder=2);
end LangmuirIsotherm_dxdp;
