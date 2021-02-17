within TransHeat.Media.Function.SingleComponent.Equilibrium.Database.Tester;
model Test_extObj
  "Test model that creates external working pair object and calls its functions"
  extends Modelica.Icons.Example;

  //
  // Definition of parameters
  //
  parameter String path_db=
    "D:/Engelpracht/01-Modelica/01-Bib/TransHeat/TransHeat/Resources/Data/sorpproplib_ValidationCInterface.json"
    "Path to database, i.e. JSON-file of database."
    annotation (Dialog(tab="General", group = "Working pair"));

  parameter String name_sorbent = "zeolite"
    "Name of sorbent, e.g. 'zeolite'"
    annotation (Dialog(tab="General", group = "Working pair"));
  parameter String name_sorbentSubType = "13x"
    "Sub-type of sorbent, e.g. '13x'"
    annotation (Dialog(tab="General", group = "Working pair"));
  parameter String name_refrigerant = "water"
    "Name of refrigerant, e.g. 'water'"
    annotation (Dialog(tab="General", group = "Working pair"));

  parameter String func_isotherm = "toth"
    "Name of functional approach for isotherm, e.g. 'toth'"
    annotation (Dialog(tab="General", group = "Working pair"));
  parameter String func_vapourPressure = "EoS_vapourPressure"
    "Name of functional approach for vapour pressure, e.g. 'EoS_vapourPressure'"
    annotation (Dialog(tab="General", group = "Working pair"));
  parameter String func_saturatedLiquidDensity = "EoS_saturatedLiquidDensity"
    "Name of functional approach for saturated liquid density, e.g. 'EoS_saturatedLiquidDensity'"
    annotation (Dialog(tab="General", group = "Working pair"));
  parameter String func_activityCoefficient = "NoActivityCoefficients"
    "Name of functional approach for activity coefficients, e.g. 'NoActivityCoefficients'"
    annotation (Dialog(tab="General", group = "Working pair"));

  //
  // Definition of external object
  //
  Database.ExtObj extObj=Database.ExtObj(
          path_db,
          name_sorbent,
          name_sorbentSubType,
          name_refrigerant,
          func_isotherm,
          func_vapourPressure,
          func_saturatedLiquidDensity,
          func_activityCoefficient)
    "Initialise external object of working pair by calling its class";

  //
  // Definition of variables
  //
  Modelica.SIunits.Pressure p = 1e5 -250*time
    "Equilibrium pressure";
  Modelica.SIunits.Temperature T = 303.15 + 1*time
    "Equilibrium temperature";
  Real x(unit="kg/kg")
    "Equilibrium loading";

  Modelica.SIunits.Pressure p_inv
    "Equilibrium pressure calculated by inverse";
  Modelica.SIunits.Temperature T_inv
    "Equilibrium temperature calculated by inverse";

  Real dx_dp(unit="kg/(kg.Pa)")
    "Derivative of equilibrium loading wrt pressure";
  Real dx_dT(unit="kg/(kg.K)")
    "Derivative of equilibrium loading wrt temperature";

  Real W(unit="m3/kg")
    "Volumetric loading";

equation
  //
  // Call external functions
  //
  x = Database.ExtObjFunctions.x_pT(
        p,
        T,
        extObj=extObj)
    "Calculate loading depending on pressure and temperature";

  p_inv = Database.ExtObjFunctions.p_xT(
        x,
        T,
        extObj=extObj)
    "Calculate pressure depending on loading and temperature";
  T_inv = Database.ExtObjFunctions.T_px(
        p,
        x,
        extObj=extObj)
    "Calculate temperature depending on pressure and loading";

  dx_dp = Database.ExtObjFunctions.dx_dp_pT(
        p,
        T,
        extObj=extObj)
    "Calculate derivative of equilibrium loading wrt pressure";
  dx_dT = Database.ExtObjFunctions.dx_dT_pT(
        p,
        T,
        extObj=extObj)
    "Calculate derivative of equilibrium loading wrt temperature";

  W = Database.ExtObjFunctions.W_ARho(
        1000,
        10,
        extObj=extObj) "Calculate volumetric loading";

  //
  // Annotations
  //
  annotation (
    experiment(StopTime=100),
    __Dymola_experimentSetupOutput,
    __Dymola_experimentFlags(
      Advanced(GenerateVariableDependencies=false, OutputModelicaCode=false),
      Evaluate=false,
      OutputCPUtime=false,
      OutputFlatModelica=false),
    Documentation(revisions="<html>
<ul>
  <li>
  December 10, 2020, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
Most important equations (e.g., mass and energy balances).
</p>
<h4>Assumptions and limitations</h4>
<p>
Main assumptions and limitations (e.g., ideal mixture).
</p>
<h4>Typical use</h4>
<p>
Typical use of model (e.g., to calculate mass transfer within sorbent).
</p>
<h4>Important parameters and options</h4>
<p>
Main parameters and options of the model (e.g., description of most important flags).
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end Test_extObj;
