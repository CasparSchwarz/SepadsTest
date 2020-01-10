within TransHeat.Media.Functions.SingleComponent.SurfaceApproach.Tester;
model Test_Langmuir_inverse "Tester for inverse of Langmuir isotherm"
  extends Modelica.Icons.Example;

  //
  // Definition of parameters
  //
  final parameter Modelica.SIunits.Temperature T_adsorpt = 294.5
    "Equilibrium temperature";
  final parameter Real[3] c={7.94*44.0098/1000,3.22e-10,-2.35e4}
    "Coefficients for Langmuir isotherm (qm, b0, dH)";

  //
  // Definition of variables
  //
  Modelica.SIunits.Pressure p_adsorpt
    "Equilibrium pressure";
  Modelica.SIunits.Pressure p_adsorpt_inverse
    "Equilibrium pressure calculated with inverse of Langmuir isotherm";
  Real x_adsorpt(unit="1")
    "Equilibrium loading";

  Real b(unit="1/Pa")
    "Coefficient b of Langmuir isotherm";

equation
  //
  // Calculate equilibrium properties
  //
  p_adsorpt = time*0.85e4
    "Define equilibrium pressure";

  b = c[2]*Modelica.Math.exp(-c[3]/Modelica.Constants.R/T_adsorpt)
    "Calculate second coefficient of Langmuir isotherm";
  x_adsorpt = SurfaceApproach.LangmuirIsotherm(p_adsorpt, {c[1], b})
    "Calculate equilibrium loading";
  p_adsorpt_inverse = SurfaceApproach.LangmuirIsotherm_inverse(x_adsorpt,
    {c[1], b})
    "Calculate equilibrium pressure with inverse Langmuir isotherm";

  annotation (experiment(StopTime=100));
end Test_Langmuir_inverse;
