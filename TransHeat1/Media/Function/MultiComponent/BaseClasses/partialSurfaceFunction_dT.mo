within TransHeat.Media.Function.MultiComponent.BaseClasses;
partial function partialSurfaceFunction_dT
  "Base function for all partial darivatives with respect to temperature of 
   equilibrium functions based on the surface approach"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Integer no_components
    "Number of components"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real[:,no_components] c
    "Coefficients of isotherm"
    annotation (Dialog(tab="General", group="Inputs"));
  input Real[:,no_components] dc_dT
    "Derivatives of coefficients of isotherm wrt. temperature"
    annotation (Dialog(tab="General", group="Inputs"));

  input Modelica.SIunits.Pressure p_total
    "Total equilibrium pressure"
    annotation (Dialog(tab="General", group="Inputs"));
  input Modelica.SIunits.MoleFraction[no_components-1] y_i
    "Mole fractions of independent components in vapor or gas phase"
    annotation (Dialog(tab="General", group="Inputs"));

  //
  // Definition of outputs
  //
  output Real[no_components] dx_adsorpt_dT(unit="kg/(kg.K)")
    "Derivatives of loadings wrt. temperature in kg/kg/K"
    annotation (Dialog(tab="General", group="Outputs", enable=false));

end partialSurfaceFunction_dT;
