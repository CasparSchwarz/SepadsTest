within TransHeat.Media.Function.SingleComponent.BaseClasses;
partial function partialSurfaceFunction_dT
  "Base function for all partial darivatives with respect to temperature of 
   equilibrium functions based on the surface approach"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.Pressure p_adsorpt
    "Equilibrium pressure of adsorpt"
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
  output Real dx_adsorpt_dT(unit="kg/(kg.K)")
    "Derivative of loading wrt. temperature in kg/kg/K"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

end partialSurfaceFunction_dT;
