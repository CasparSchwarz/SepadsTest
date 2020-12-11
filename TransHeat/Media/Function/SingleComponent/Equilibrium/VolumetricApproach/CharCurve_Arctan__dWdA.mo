within TransHeat.Media.Function.SingleComponent.Equilibrium.VolumetricApproach;
function CharCurve_Arctan__dWdA
  "Function for derivative dWdA of characteristic curve W(A) using arctan-approach"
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
  output Real dWdA(unit="m3/J")
    "Derivative of specific volume of adsorbate W wrt to adsorption potential A"
    annotation(Dialog(tab = "General", group= "Outputs", enable=false));

algorithm
  //
  // Calculate derivative
  //
  dWdA := c[1]/(Modelica.Constants.pi*c[3]*(1 + (A
     - c[2])^2/c[3]^2));

  annotation(smoothOrder=2,
             Inline=false, LateInline=true);
end CharCurve_Arctan__dWdA;
