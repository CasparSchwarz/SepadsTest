within TransHeat.Media.Functions.SingleComponent.SurfaceApproach.Tester;
model Test_Toth_inverse "Tester for inverse of Toth isotherm"
  extends Modelica.Icons.Example;

  //
  // Definition of parameters
  //
  final parameter Modelica.SIunits.Temperature T_adsorpt = 273.15
    "Equilibrium temperature";
  final parameter Real[5] c={1.106e-11*0.01802,4.714e-13,9.955e3,
    3.548e-1,-5.114e1}
    "Coefficients for Toth isotherm (a0, b0, E, t0, c)";

  //
  // Definition of variables
  //
  Modelica.SIunits.Pressure p_adsorpt
    "Equilibrium pressure";
  Modelica.SIunits.Pressure p_adsorpt_inverse
    "Equilibrium pressure calculated with inverse of Toth isotherm";
  Real x_adsorpt(unit="1")
    "Equilibrium loading";

  Real a(unit="kg/(kg.Pa)")
    "Coefficient a of Toth isotherm";
  Real b(unit="1/Pa")
    "Coefficient b of Toth isotherm";
  Real t(unit="1")
    "Coefficient t of Toth isotherm";

equation
  //
  // Calculate equilibrium properties
  //
  p_adsorpt = 0 + time*2930
    "Define equilibrium pressure";

  a = c[1] * Modelica.Math.exp(c[3]/T_adsorpt)
    "Calculate first coefficient of Toth isotherm";
  b = c[2] * Modelica.Math.exp(c[3]/T_adsorpt)
    "Calculate second coefficient of Toth isotherm";
  t = c[4] + c[5]/T_adsorpt
    "Calculate third coefficient of Toth isotherm";
  x_adsorpt = SurfaceApproach.TothIsotherm(p_adsorpt, {a, b, t})
    "Calculate equilibrium loading";
  p_adsorpt_inverse = SurfaceApproach.TothIsotherm_inverse(x_adsorpt, {a, b, t})
    "Calculate equilibrium pressure with inverse of Toth isotherm";

  annotation (experiment(StopTime=100));
end Test_Toth_inverse;
