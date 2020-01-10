within TransHeat.Media.Functions.SingleComponent.VolumetricApproach.Tester;
model Test_CharCurve_Arctan_inverse
  "Tester for inverse of arctan-approach"
  extends Modelica.Icons.Example;

  //
  // Definition of parameters
  //
  final parameter Real[4] c={5.072313e-4,1.305531e5,-8.492403e4,4.128962e-6}
    "Coefficients for characteristic curve";

  //
  // Definition of variables
  //
  Modelica.SIunits.SpecificEnergy A
    "Adsorption potential";
  Modelica.SIunits.SpecificEnergy A_inverse
    "Adsorption potential calculated with inverse function";
  Modelica.SIunits.SpecificVolume W
    "Specific volume of adsorbate";

  Modelica.SIunits.SpecificEnergy diff_A = A_inverse - A
    "Difference of adsorption potential";

equation
  A = 1e2 + time*1e4;
  W = VolumetricApproach.CharCurve_Arctan(A, c);

  A_inverse = VolumetricApproach.CharCurve_Arctan_inverse(W, c);

  annotation (experiment(StopTime=100));
end Test_CharCurve_Arctan_inverse;
