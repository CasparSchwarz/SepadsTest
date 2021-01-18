within TransHeat.Media.Function.SingleComponent.BaseClasses;
partial function partialSurfaceFunction_inverse
  "Base function for all inverse functions of equilibrium functions based on the
   surface approach"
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

end partialSurfaceFunction_inverse;
