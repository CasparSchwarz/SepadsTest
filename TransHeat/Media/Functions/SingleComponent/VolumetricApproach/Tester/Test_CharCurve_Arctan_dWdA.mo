within TransHeat.Media.Functions.SingleComponent.VolumetricApproach.Tester;
model Test_CharCurve_Arctan_dWdA
  "Tester for derivative dWdA of arctan-approach"
  extends Modelica.Icons.Example;

  //
  // Definition of parameters
  //
  final parameter Real[4] c={5.072313e-4,1.305531e5,-8.492403e4,4.128962e-6}
    "Coefficients for characteristic curve";
  final parameter Modelica.SIunits.SpecificEnergy dA = 1
    "Infinitesimal change of adsorption potential";

  //
  // Definition of variables
  //
  Modelica.SIunits.SpecificEnergy A
    "Adsorption potential";
  Real dWdA(unit="m3/J")
    "Derivative of specific volume of adsorbate W wrt to adsorption potential A";
  Real dWdA_num(unit="m3/J")
    "Numerical derivative of specific volume of adsorbate W wrt to adsorption potential A";

  Real diff_dWdA(unit="m3/J") = dWdA - dWdA_num
    "Difference of adsorption potential";

equation
  A = 1e2 + time*1e4;

  dWdA = VolumetricApproach.CharCurve_Arctan_dWdA(A, c);
  dWdA_num = (VolumetricApproach.CharCurve_Arctan(A+0.5*dA, c) -
    VolumetricApproach.CharCurve_Arctan(A-0.5*dA, c))/dA;

  annotation (experiment(StopTime=100));
end Test_CharCurve_Arctan_dWdA;
