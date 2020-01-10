within TransHeat.Media.Functions.SingleComponent.VolumetricApproach.Tester;
model Test_CharCurve_Arctan_dAdW
  "Tester for derivative dAdW of arctan-approach"
  extends Modelica.Icons.Example;

  //
  // Definition of parameters
  //
  final parameter Real[4] c={5.072313e-4,1.305531e5,-8.492403e4,4.128962e-6}
    "Coefficients for characteristic curve";
  final parameter Modelica.SIunits.SpecificEnergy dW = 1e-12
    "Infinitesimal change of adsorption potential";

  //
  // Definition of variables
  //
  Modelica.SIunits.SpecificEnergy A
    "Adsorption potential";
  Modelica.SIunits.SpecificVolume W
    "Specific volume of adsorbate";

  Real dAdW(unit="J/m3")
    "Derivative of adsorption potential A wrt to specific volume of adsorbate W";
  Real dAdW_num(unit="J/m3")
    "Numerical derivative of adsorption potential A wrt to specific volume of adsorbate W";

  Real diff_dAdW(unit="J/m3") = dAdW - dAdW_num
    "Difference of derivative of adsorption potential A wrt to specific volume of adsorbate W";

equation
  A = 1e2 + time*1e4;
  W = VolumetricApproach.CharCurve_Arctan(A, c);

  dAdW = VolumetricApproach.CharCurve_Arctan_dAdW(W, c);
  dAdW_num = (VolumetricApproach.CharCurve_Arctan_inverse(W+0.5*dW, c) -
    VolumetricApproach.CharCurve_Arctan_inverse(W-0.5*dW, c))/dW;

  annotation (experiment(StopTime=100));
end Test_CharCurve_Arctan_dAdW;
