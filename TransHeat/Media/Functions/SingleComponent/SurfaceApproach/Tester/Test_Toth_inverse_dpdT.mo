within TransHeat.Media.Functions.SingleComponent.SurfaceApproach.Tester;
model Test_Toth_inverse_dpdT
  "Tester for derivative of inverse of Toth isotherm with respect to temperature"
  extends Modelica.Icons.Example;

  //
  // Definition of parameters
  //
  final parameter Modelica.SIunits.Temperature T_adsorpt = 273.15
    "Equilibrium temperature";
  final parameter Modelica.SIunits.Temperature T_adsorpt_pdT = T_adsorpt + 1e-6
    "Equilibrium temperature + dT";
  final parameter Modelica.SIunits.Temperature T_adsorpt_mdT = T_adsorpt - 1e-6
    "Equilibrium temperature - dT";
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

  Real dp_adsorpt_inverse_dT(unit="Pa/K")
    "Derivative of equilibrium pressure of inverse of Toth isotherm wrt temperature";
  Real dp_adsorpt_inverse_dT_num(unit="Pa/K")
    "Derivative of equilibrium pressure of inverse of Toth isotherm wrt temperature";

  Real a(unit="kg/(kg.Pa)")
    "Coefficient a of Toth isotherm";
  Real b(unit="1/Pa")
    "Coefficient b of Toth isotherm";
  Real t(unit="1")
    "Coefficient t of Toth isotherm";

protected
  Real a_pdT(unit="kg/(kg.Pa)")
    "Coefficient a of Toth isotherm at T+dT";
  Real b_pdT(unit="1/Pa")
    "Coefficient b of Toth isotherm at T+dT";
  Real t_pdT(unit="1")
    "Coefficient t of Toth isotherm at T+dT";
  Real a_mdT(unit="kg/(kg.Pa)")
    "Coefficient a of Toth isotherm at T-dT";
  Real b_mdT(unit="1/Pa")
    "Coefficient b of Toth isotherm at T-dT";
  Real t_mdT(unit="1")
    "Coefficient t of Toth isotherm at T-dT";

  Real dadT(unit="kg/(kg.Pa.K)")
    "Derivative of coefficient a of Toth isotherm wrt temperature";
  Real dbdT(unit="1/(Pa.K)")
    "Derivative of coefficient b of Toth isotherm wrt temperature";
  Real dtdT(unit="1/K")
    "Derivative of coefficient t of Toth isotherm wrt temperature";

equation
  //
  // Calculate equilibrium properties
  //
  p_adsorpt = 1e-12 + time*2930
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

  a_pdT = c[1] * Modelica.Math.exp(c[3]/T_adsorpt_pdT)
    "Calculate first coefficient of Toth isotherm at T+dT";
  b_pdT = c[2] * Modelica.Math.exp(c[3]/T_adsorpt_pdT)
    "Calculate second coefficient of Toth isotherm at T+dT";
  t_pdT = c[4] + c[5]/T_adsorpt_pdT
    "Calculate third coefficient of Toth isotherm at T+dT";
  a_mdT = c[1] * Modelica.Math.exp(c[3]/T_adsorpt_mdT)
    "Calculate first coefficient of Toth isotherm at T-dT";
  b_mdT = c[2] * Modelica.Math.exp(c[3]/T_adsorpt_mdT)
    "Calculate second coefficient of Toth isotherm at T-dT";
  t_mdT = c[4] + c[5]/T_adsorpt_mdT
    "Calculate third coefficient of Toth isotherm at T-dT";

  dadT = -a * c[3]/T_adsorpt^2
    "Calculate derivative of first coefficient of Toth isotherm wrt temperature";
  dbdT = -b * c[3]/T_adsorpt^2
    "Calculate derivative of second coefficient of Toth isotherm wrt temperature";
  dtdT = -c[5]/T_adsorpt^2
    "Calculate derivative of third coefficient of Toth isotherm wrt temperature";

  dp_adsorpt_inverse_dT = TothIsotherm_inverse_dpdT(x_adsorpt, {a, b, t},
    {dadT, dbdT, dtdT})
    "Calculate derivative of equilibrium pressure of inverse of Toth isotherm wrt temperature";
  dp_adsorpt_inverse_dT_num =
    (SurfaceApproach.TothIsotherm_inverse(x_adsorpt, {a_pdT, b_pdT, t_pdT})-
    SurfaceApproach.TothIsotherm_inverse(x_adsorpt, {a_mdT, b_mdT, t_mdT}))/
    2e-6
    "Calculate derivative of equilibrium pressure of inverse of Toth isotherm wrt temperature";

  annotation (experiment(StopTime=100));
end Test_Toth_inverse_dpdT;
