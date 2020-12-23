within TransHeat.Media.Function.MultiComponent.BaseClasses;
partial function partialSurfaceFunction_inverse
  "Base function for all inverse functions of equilibrium functions based on the
   surface approach"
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

  input Real[no_components] x_adsorpt(min=0, unit="1")
    "Loadings in kg_i/kg_sor"
    annotation (Dialog(tab="General", group="Inputs"));

end partialSurfaceFunction_inverse;
