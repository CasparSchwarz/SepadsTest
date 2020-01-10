within TransHeat.Media.Functions.SingleComponent.VolumetricApproach.Tester;
model Test_CharCurve_Arctan_Summary
  "Tester for summary model of arctan-functions"
  extends Modelica.Icons.Example;

  //
  // Definition of parameters
  //
  final parameter Real[4] c={5.072313e-4,1.305531e5,-8.492403e4,4.128962e-6}
    "Coefficients for characteristic curve";

  parameter Modelica.SIunits.Temperature T_adsorpt = 273.15 + 60
    "Temperature of adsorpt";
  parameter Real beta_adsorpt(final unit="1/K") = 0.000523293
    "Liquid isobaric expansion coefficient";

  //
  // Definition of models
  //
  CharCurve_Arctan_Summary summary_classical(
    final T_adsorpt=T_adsorpt,
    final beta_adsorpt=beta_adsorpt,
    final A_input=A,
    final W_input=0,
    final type_charCurve=Internals.Types.Isotherm.Classical,
    final c=c)
    "Summary model using classical approach for characteristic curve"
    annotation (Placement(transformation(extent={{-10,20},{10,40}})));
  CharCurve_Arctan_Summary summary_inverse(
    final T_adsorpt=T_adsorpt,
    final beta_adsorpt=beta_adsorpt,
    final c=c,
    final A_input=0,
    final W_input=summary_classical.W_output,
    final type_charCurve=Internals.Types.Isotherm.Inverse)
    "Summary model using inverse approach for characteristic curve"
    annotation (Placement(transformation(extent={{-10,-40},{10,-20}})));

  //
  // Definition of variables
  //
  Modelica.SIunits.SpecificEnergy A
    "Adsorption potential";

equation
  A = 1e2 + time*1e4;

  annotation (experiment(StopTime=100));
end Test_CharCurve_Arctan_Summary;
