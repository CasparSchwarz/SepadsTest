within TransHeat.Media.Functions.SingleComponent.VolumetricApproach.Tester;
model Test_CharCurve_Arctan "Tester for arctan-approach"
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
  Modelica.SIunits.SpecificVolume W
    "Specific volume of adsorbate";

equation
  A = 1e2 + time*1e4;

  W = VolumetricApproach.CharCurve_Arctan(A, c);

  annotation (experiment(StopTime=100));
end Test_CharCurve_Arctan;
