within TransHeat.Media.Function.SingleComponent.BaseClasses;
partial function partiaVolumetricFunction_inverse
  "Base function for all inverse functions of equilibrium functions based on 
   the volumetric approach"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.SpecificVolume W
    "Specific volume of adsorbate"
    annotation(Dialog(tab = "General", group= "Inputs"));
  input Real c[:]
    "Coefficients for characteristic curve";

end partiaVolumetricFunction_inverse;
