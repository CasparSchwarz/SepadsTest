within TransHeat.Media.Function.SingleComponent.Equilibrium.VolumetricApproach;
function CharCurve_Arctan
  "Function for characteristic curve W(A) using arctan-approach"
  extends Modelica.Icons.Function;

  //
  // Definition of inputs
  //
  input Modelica.SIunits.SpecificEnergy A
    "Adsorption potential"
    annotation(Dialog(tab = "General", group= "Inputs"));
  input Real c[4]
    "Coefficients for arctan-function"
    annotation(Dialog(tab = "General", group= "Inputs"));

  //
  // Definition of outputs
  //
  output Modelica.SIunits.SpecificVolume W
    "Specific volume of adsorbate"
    annotation(Dialog(tab = "General", group= "Outputs", enable=false));

algorithm
  //
  // Calculate specific volume
  //
  W := c[1]/Modelica.Constants.pi * (Modelica.Math.atan(
    (A - c[2])/c[3]) + Modelica.Constants.pi/2) + c[4];

  annotation(smoothOrder=2, inverse(A=CharCurve_Arctan_inverse(W,c)),
             Inline=false, LateInline=true);
end CharCurve_Arctan;
