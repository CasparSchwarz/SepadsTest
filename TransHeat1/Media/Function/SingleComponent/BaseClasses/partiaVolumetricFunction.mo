within TransHeat.Media.Function.SingleComponent.BaseClasses;
partial function partiaVolumetricFunction
  "Base function for all equilibrium functions based on the volumetric approach"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.SpecificEnergy A
    "Adsorption potential"
    annotation(Dialog(tab = "General", group= "Inputs"));
  input Real c[:]
    "Coefficients for characteristic curve";

end partiaVolumetricFunction;
