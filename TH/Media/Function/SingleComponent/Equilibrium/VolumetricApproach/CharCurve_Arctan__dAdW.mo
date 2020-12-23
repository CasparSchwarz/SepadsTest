within TransHeat.Media.Function.SingleComponent.Equilibrium.VolumetricApproach;
function CharCurve_Arctan__dAdW
  "Function for derivative dAdW of characteristic curve W(A) using arctan-approach"
  extends BaseClasses.partiaVolumetricFunction_inverse;

  //
  // Definition of outputs
  //
  output Real dAdW(unit="J/m3")
    "Derivative of adsorption potential A wrt to specific volume of adsorbate W"
    annotation(Dialog(tab = "General", group= "Outputs", enable=false));

algorithm
  //
  // Calculate derivative
  //
  dAdW := c[3]*Modelica.Constants.pi /
    (c[1]*cos((W-c[4])/c[1]*Modelica.Constants.pi-Modelica.Constants.pi/2)^2);

  //
  // Annotations
  //
  annotation(smoothOrder=2,
             Inline=false, LateInline=true);
end CharCurve_Arctan__dAdW;
