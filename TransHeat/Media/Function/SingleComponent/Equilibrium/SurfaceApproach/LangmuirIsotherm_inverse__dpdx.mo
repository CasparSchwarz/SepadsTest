within TransHeat.Media.Function.SingleComponent.Equilibrium.SurfaceApproach;
function LangmuirIsotherm_inverse__dpdx
  "Derivative of inverse of Langmuir isotherm with respect to loading at 
   constant temperature"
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

  //
  // Definition of outputs
  //
  output Real dp_adsorpt_dx(unit="kg.Pa/kg")
    "Derivative of equilibrium pressure of adsorpt wrt. loading"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

algorithm
  //
  // Calculation of derivative of equilibrium pressure wrt. loading
  //
  dp_adsorpt_dx := c[1] / ((x_adsorpt-c[1])^2 * c[2])
    "Derivative of equilibrium pressure of adsorpt wrt. loading";

  //
  // Annotations
  //
  annotation(smoothOrder=2,
             Inline=false, LateInline=true);
end LangmuirIsotherm_inverse__dpdx;
