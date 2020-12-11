within TransHeat.Media.Function.SingleComponent.Equilibrium.SurfaceApproach;
function LangmuirIsotherm_inverse__dpdT
  "Derivative of inverse of Langmuir isotherm with respect to temperature at 
   constant loading"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Real x_adsorpt(min=0, unit="1")
    "Loading in kg/kg"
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
  output Real dp_adsorpt_dT(unit="Pa/K")
    "Derivative of equilibrium pressure of adsorpt wrt. temperature"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

  //
  // Definition of variables
  //
protected
  Real dp_adsorpt_dc1 = -x_adsorpt/(c[2] * (c[1]-x_adsorpt)^2)
    "Derivative of pressure wrt. to first coefficient of Langmuir isotherm";
  Real dp_adsorpt_dc2 = x_adsorpt / ((x_adsorpt - c[1]) * c[2]^2)
    "Derivative of pressure wrt. to second coefficient of Langmuir isotherm";

algorithm
  //
  // Calculation of derivative of equilibrium pressure wrt. temperature
  //
  dp_adsorpt_dT := (dp_adsorpt_dc1 * dc_dT[1]) + (dp_adsorpt_dc2 * dc_dT[2])
    "Derivative of equilibrium pressure of adsorpt wrt. temperature";

  //
  // Annotations
  //
  annotation(smoothOrder=2,
             Inline=false, LateInline=true);
end LangmuirIsotherm_inverse__dpdT;
