within TransHeat.Media.Functions.SingleComponent.VolumetricApproach;
function CharCurve_Arctan_dAdW
  "Function for derivative dAdW of characteristic curve W(A) using arctan-approach"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.SpecificVolume W
    "Specific volume of adsorbate"
    annotation(Dialog(tab = "General", group= "Inputs"));
  input Real c[4]
    "Coefficients for arctan-function"
    annotation(Dialog(tab = "General", group= "Inputs"));

  //
  // Definition of outputs
  //
  output Real dAdW(unit="J/m3")
    "Derivative of adsorption potential A wrt to specific volume of adsorbate W";

algorithm
  //
  // Calculate derivative
  //
  dAdW := c[3]*Modelica.Constants.pi /
    (c[1]*cos((W-c[4])/c[1]*Modelica.Constants.pi-Modelica.Constants.pi/2)^2);

    annotation(Dialog(tab = "General", group= "Inputs"),
               Dialog(tab = "General", group= "Outputs"),
             smoothOrder=2);
end CharCurve_Arctan_dAdW;
