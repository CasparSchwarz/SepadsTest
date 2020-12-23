within TransHeat.Media.Function.SingleComponent.BaseClasses;
partial function partialSurfaceFunction_inverse_dT
  "Base function for all partial darivatives with respect to temperature of 
   inverse functions of equilibrium functions based on the surface approach"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Real x_adsorpt(min=0, unit="1")
    "Loading in kg/kg"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real[:] c
    "Coefficients of isotherm"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real[:] dc_dT
    "Derivatives of coefficients of Lisotherm wrt. temperature"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Real dp_adsorpt_dT(unit="Pa/K")
    "Derivative of equilibrium pressure of adsorpt wrt. temperature"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

end partialSurfaceFunction_inverse_dT;
