within TransHeat.Media.WorkingPair.WillBeRemovedSoon;
partial model partialWorkingPair_Gas
  "Base model for all working pairs using gas media models"

  //
  // Definition of inputs
  //
  input Real x_adsorpt(unit="kg/kg", start=1e-4)
    "Water mass fraction in kg_adsorpt/kg_sorbent"
    annotation(Dialog(tab = "General", group = "Inputs"));
  input Modelica.SIunits.Temperature T_adsorpt
    "Temperature of adsorpt"
    annotation(Dialog(tab = "General", group = "Inputs"));

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.SpecificHeatCapacity c_sorbent = 1000
    "Constant heat capacity of sorbent"
    annotation(Dialog(tab = "General", group = "Sorbens"));

  parameter Boolean use_pInitial = false
    "= true, if initial value for pressure is used for calculations"
    annotation(Dialog(group = "General", tab = "Initialisation"));
  parameter Modelica.SIunits.Pressure pInitial = 5000
    "Initial value for adsorpt pressure"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation",
      enable = use_pInitial));

  parameter TILMedia.GasTypes.BaseGas
    gasType = sim.gasType1
    "VLE type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.gasType1 "Gas 1 as defined in SIM",
               choice = sim.gasType2 "Gas 2 as defined in SIM",
               choice = sim.gasType3 "Gas 3 as defined in SIM"));

  parameter Boolean calculate_caloric_properties=true
    "= true, if caloric properties (e.g. u_adsorpt, h_adsorpt, ...) are calculated"
    annotation (Dialog(tab="Advanced", group="General"));
  parameter Internals.Types.Isotherm type_isotherm=
    Internals.Types.Isotherm.Classical
    "Form of isotherm"
    annotation (Dialog(tab="Advanced", group="General"));

  parameter Boolean use_stateLimiter = true
    "= true, if limiter is used for pressure of media object *_pT"
    annotation(Dialog(group = "Numerics", tab = "Advanced",
      enable = use_state_pT and calculate_caloric_properties));

  parameter Internals.Types.AdsorptionEnthalpy type_AdsorptionEnthalpy=
    Internals.Types.AdsorptionEnthalpy.Bonding
    "Calculation approach for adsorption enthalpy"
    annotation(Dialog(tab="Advanced",group="Adsorption Enthalpy",
               enable=calculate_caloric_properties));
  parameter Real dT(unit="1") = 0.01
    "Infinitesimale change of temperature for calculation of adsorption enthalpy
    with Clausius-Clapeyron approach: T_adsorpt-dT and T_adsorpt+dT"
    annotation(Dialog(tab="Advanced",group="Adsorption Enthalpy",
      enable = (type_AdsorptionEnthalpy==
      Internals.Types.AdsorptionEnthalpy.ClausiusClapeyron)
      and calculate_caloric_properties));

  parameter Modelica.SIunits.Pressure p_min = 10
    "Minimal pressure used as state variable for *_pT media models"
    annotation(Dialog(tab = "Advanced", group = "Limits",
      enable = use_state_pT and calculate_caloric_properties and use_stateLimiter));

  //
  // Definition of system information manager
  //
protected
  outer TIL.SystemInformationManager sim
    "System information manager"
     annotation(Placement(transformation(extent={{80,80},{100,100}},
                                                                  rotation=0)));

  //
  // Definition of media models
  //
public
  TILMedia.Gas_pT sorptive(
    final gasType=gasType,
    final computeTransportProperties=false,
    final p= if use_stateLimiter then noEvent(max(p_min, p_adsorpt))
      else p_adsorpt,
    final T=T_adsorpt)
    "Fluid properties of sorptive"
    annotation (Placement(transformation(extent={{-10,30},{10,50}})));

  //
  // Definition of variables
  //
  Modelica.SIunits.SpecificEnthalpy h_adsorpt
    "Specific enthalpy of adsorpt";

  Modelica.SIunits.SpecificEnthalpy dh_bond
    "Bonding enthalpy";
  Modelica.SIunits.SpecificEnthalpy dh_ads
    "Adsorption enthalpy";
  Real ddh_ads_dT(unit="J/(kg.K)")
    "Derivative of adsorption enthalpy wrt temperature";

  final Modelica.SIunits.SpecificHeatCapacity R_adsorpt=
    Modelica.Constants.R/sorptive.M
    "Specific gas constant of adsorpt";

  //
  // Definition of outputs
  //
  output Modelica.SIunits.Pressure p_adsorpt(start=500)
    "Pressure of adsorpt"
    annotation(Dialog(tab = "General", group = "Outputs", enable = false));
  output Modelica.SIunits.SpecificInternalEnergy u_adsorpt
    "Internal energy of adsorpt"
    annotation(Dialog(tab = "General", group = "Outputs", enable = false));
  output Real dudT_x(unit="J/(kg.K)")
    "Partial derivative of u_adsorbat wrt T at constant x_adsorpt"
    annotation(Dialog(tab = "General", group = "Outputs", enable = false));

  //
  // Definition of internal variables
  //
protected
  Modelica.Blocks.Interfaces.RealInput cp_sorptive_calcProp(final unit="J/(kg.K)")=
    sorptive.cp if calculate_caloric_properties
    "Specific heat capacity of sorptive";
  Modelica.Blocks.Interfaces.RealInput cp_sorptive_notCalcProp(final unit="J/(kg.K)")=
    -1 if not calculate_caloric_properties
    "Specific heat capacity of sorptive";
  Modelica.Blocks.Interfaces.RealOutput cp_sorptive(final unit="J/(kg.K)")
    "Specific heat capacity of sorptive depending on calculation-approach";

  Modelica.Blocks.Interfaces.RealInput h_sorptive_calcProp(final unit="J/kg")=
    sorptive.h if calculate_caloric_properties
    "Specific enthalpy of sorptive";
  Modelica.Blocks.Interfaces.RealInput h_sorptive_notCalcProp(final unit="J/kg")=
    -1 if not calculate_caloric_properties
    "Specific enthalpy of sorptive";
public
  Modelica.Blocks.Interfaces.RealOutput h_sorptive(final unit="J/kg")
    "Specific enthalpy of sorptive depending on calculation-approach"
    annotation(Dialog(tab = "General", group = "Outputs", enable = false));

initial equation
  //
  // Check if start values are required
  //
  if use_pInitial then
    p_adsorpt = pInitial;
  end if;

equation
  //
  // Connections required for correct usesage of conditional removed variables
  //
  connect(cp_sorptive,cp_sorptive_calcProp);
  connect(cp_sorptive,cp_sorptive_notCalcProp);
  connect(h_sorptive,h_sorptive_calcProp);
  connect(h_sorptive,h_sorptive_notCalcProp);

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Ellipse(
          extent={{-100,100},{100,-100}},
          lineColor={0,0,0},
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid), Text(
          extent={{-80,80},{80,-80}},
          lineColor={0,0,0},
          fillColor={217,67,180},
          fillPattern=FillPattern.Solid,
          textString="WP")}), Diagram(coordinateSystem(preserveAspectRatio=false),
        graphics={                                             Line(
          points={{0,20},{0,-20}},
          color={0,0,0},
          arrow={Arrow.Open,Arrow.Open}), Text(
          extent={{-20,10},{20,-10}},
          lineColor={0,0,0},
          textString="Equilibrium",
          origin={-10,0},
          rotation=90),
        Rectangle(extent={{-60,-30},{60,-60}}, lineColor={0,0,0}),
        Text(
          extent={{-60,-30},{60,-60}},
          lineColor={0,0,0},
          textString="Adsorbate")}));
end partialWorkingPair_Gas;
