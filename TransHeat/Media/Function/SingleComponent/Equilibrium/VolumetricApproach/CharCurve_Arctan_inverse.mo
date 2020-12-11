within TransHeat.Media.Function.SingleComponent.Equilibrium.VolumetricApproach;
function CharCurve_Arctan_inverse
  "Function for inverse of characteristic curve W(A) using arctan-approach"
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
  output Modelica.SIunits.SpecificEnergy A
    "Adsorption potential"
    annotation(Dialog(tab = "General", group= "Outputs", enable=false));

algorithm
  //
  // Calculate adsorption potential
  //
  A := c[3] * Modelica.Math.tan((W-c[4])/c[1]*Modelica.Constants.pi -
    Modelica.Constants.pi/2)+c[2];

  annotation(smoothOrder=2, inverse(W=CharCurve_Arctan(A,c)),
             Inline=false, LateInline=true);
end CharCurve_Arctan_inverse;
