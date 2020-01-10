within TransHeat.Applications.ModelDantas.DACComponents;
model IdealChiller
  "Ideal chiller used for seperation of water from moist air"
  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Volume V_gas = Modelica.Constants.pi*(0.25)^2/4.0*1
    "Gas volume"
    annotation (Dialog(tab="General", group="Geometry"));

  parameter Modelica.SIunits.TemperatureDifference dT=3
    "Pinch temperature of the heat exchangers of the vapor compression chiller"
    annotation (Dialog(tab="General", group="COP calculation"));
  parameter Real eta_exergy=0.25
    "Exergetic efficiency of the vapor compression chiller"
    annotation (Dialog(tab="General", group="COP calculation"));

  parameter Modelica.SIunits.Pressure p_init = 1.013e5
    "Initial value for air pressure"
    annotation (Dialog(tab="Initialisation", group="Initial Values"));
  parameter Modelica.SIunits.Temperature T_init = 273.15
    "Initial value for air temperature"
    annotation (Dialog(tab="Initialisation", group="Initial Values"));
  parameter Modelica.SIunits.MassFraction[gasType.nc] mixingRatioInitial=
    gasType.defaultMixingRatio
    "Initial value for mixing ratio"
    annotation (Dialog(tab="Initialisation", group="Initial Values"));

  parameter Modelica.SIunits.MassFlowRate m_flow_start=0.1
    "Start value for mass flow rate"
    annotation (Dialog(tab="Initialisation", group="Start Values"));

  parameter TILMedia.GasTypes.BaseGas
    gasType = sim.gasType1 "Gas type"
    annotation (Dialog(tab="SIM", group="SIM"), choices(
                choice=sim.gasType1 "Gas 1 as defined in SIM",
                choice=sim.gasType2 "Gas 2 as defined in SIM",
                choice=sim.gasType3 "Gas 3 as defined in SIM"));

  //
  // Definition of final parameters
  //
  final parameter Real[size(xi,1), size(xi,1)] Id_xi = identity(size(xi,1))
    "Identity matrix required for component mass balances"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  //
  // Definition of TIL simulation manager
  //
protected
  outer TIL.SystemInformationManager sim
  "TIL system information manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}},
                                                                  rotation=0),
                iconTransformation(extent={{90,-10},{110,10}})));

  //
  // Definition of media models
  //
public
  TILMedia.Gas_ph gasProperties(
    final gasType=gasType,
    final p=p,
    final h=h,
    each final xi=xi,
    final computeTransportProperties=false)
    "Gas properties of the indoor volume"
    annotation (Placement(transformation(extent={{-10,-12},{10,8}}, rotation=0)));

  //
  // Definition of models
  //
  COP_chiller COP(dT=dT, eta_exergy=eta_exergy) "Calculate COP of chiller"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-50,70})));

  //
  // Definition of connectors
  //
  TIL.Connectors.GasPort gasPort_a(
    m_flow(final start=m_flow_start),
    final gasType=gasType) "Inlet gas port for design direction"
    annotation (Placement(transformation(extent={{-110,-10},{-90,10}}, rotation=0),
                iconTransformation(extent={{-110,-10},{-90,10}})));

  TIL.Connectors.GasPort gasPort_b(
    m_flow(final start=-m_flow_start),
    final gasType=gasType)
    "Outlet gas port for design direction"
    annotation (Placement(transformation(extent={{90,-10},{110,10}}, rotation=0),
                iconTransformation(extent={{90,-10},{110,10}})));

  TIL.Connectors.HeatPort heatPort
    "Heat port of ideal chiller"
    annotation (Placement(transformation(extent={{-10,90},{10,110}})));

  Modelica.Blocks.Interfaces.RealInput T_high
    "High temperature, i.e. temperature of the condenser"
    annotation (Placement(transformation(
          extent={{-8,-8},{8,8}},
          rotation=270,
          origin={-44,100})));

  Modelica.Blocks.Interfaces.RealInput T_low
    "Low temperature, i.e. temperature of the evaporator"
    annotation (Placement(transformation(
                extent={{-8,-8},{8,8}},
                rotation=270,
                origin={-56,100})));

  //
  // Definition of variables
  //
  Modelica.SIunits.Pressure p(start=p_init)
    "Pressure in gas cell";
  Modelica.SIunits.Density rho
    "Density of indoor volume";
  Modelica.SIunits.SpecificEnthalpy h(
    start=TILMedia.GasFunctions.specificEnthalpy_pTxi(
      gasType, p_init, T_init, mixingRatioInitial),
    final fixed = true)
    "Specific enthalpy of indoor volume";
  Modelica.SIunits.MassFraction xi[gasType.nc - 1](
    final start=mixingRatioInitial[1:end-1]/sum(mixingRatioInitial),
    final fixed = true)
    "Composition of indoor volume";

  Modelica.SIunits.Mass m_gas
    "Mass of indoor volume";
  Modelica.SIunits.MassFlowRate mdot_condensate
    "Mass flow of condensat";

  Modelica.SIunits.Power P_in
    "Power consumption of the chiller";
  Modelica.SIunits.Energy W_in(start=0, fixed=true)
    "Energy consumption of the chiller";

  Modelica.SIunits.HeatFlowRate Q_flow
    "Heat flow rate of chiller";
  Modelica.SIunits.Energy Q(start=0, fixed=true)
    "Cooling heat flow";
  Modelica.SIunits.Energy Q_latent(start=0, fixed=true)
    "Energy needed for condensation";

equation
  //
  // Getting gas properties
  //
  rho = gasProperties.d
    "Connection of density with gas properties";

  //
  // Mass balance
  //
  0 = gasPort_a.m_flow + gasPort_b.m_flow - mdot_condensate
    "Total steady-state mass balance";

  gasPort_a.xi_outflow = xi
    "Trivial definition: Reverse design direction";
  gasPort_b.xi_outflow = xi
    "Trivial definition: Design direction";

  der(xi) = 1/m_gas*(
    gasPort_a.m_flow*noEvent(actualStream(gasPort_a.xi_outflow)) - gasPort_a.m_flow*xi +
    gasPort_b.m_flow*noEvent(actualStream(gasPort_b.xi_outflow)) - gasPort_b.m_flow*xi -
    mdot_condensate*(Id_xi[1,:]-xi))
    "Component mass balances";

  m_gas = V_gas*rho
    "Mass of chiller volume";

  //
  // Energy balance
  //
  gasPort_a.h_outflow =  h
    "Trivial definition: Reverse design direction";
  gasPort_b.h_outflow =  h
    "Trivial definition: Design direction";

  der(h) =1/m_gas*(
    gasPort_a.m_flow*noEvent(actualStream(gasPort_a.h_outflow)) - gasPort_a.m_flow*h +
    gasPort_b.m_flow*noEvent(actualStream(gasPort_b.h_outflow)) - gasPort_b.m_flow*h -
    mdot_condensate*((gasProperties.h_i[1]-gasProperties.delta_hv) - h) +
    Q_flow)
    "Total energy balance";

  //
  // Calculate heat flow rate
  //
  heatPort.Q_flow = Q_flow
     "Heat flow rate of chiller";
  heatPort.T = gasProperties.T
     "Temperature of chiller";

  //
  // Momentum balance
  //
  p = gasPort_a.p
    "Definition of pressure in chiller";
  gasPort_a.p - gasPort_b.p = 0
    "Momentum balance: No pressure loss";

  //
  // Calculation of condensat
  //
   mdot_condensate = max(0,gasPort_a.m_flow*(inStream(gasPort_a.xi_outflow[1])-gasProperties.xi_s))
     "Mass flow rate of condensat not depending on flow direction: A --> B";
//    mdot_condensate = noEvent(Modelica.Fluid.Utilities.regStep(
//      gasPort_a.m_flow,
//      max(0,gasPort_a.m_flow*(inStream(gasPort_a.xi_outflow[1])-gasProperties.xi_s)),
//      max(0,gasPort_b.m_flow*(inStream(gasPort_b.xi_outflow[1])-gasProperties.xi_s)),
//      1e-6))
//      "Mass flow rate of condensat depending on flow direction";

  //
  // Integration of powers and heat flows
  //
  P_in = Q_flow/COP.COP
    "Calcualating power depending on heat flow and COP of the chiller";
  der(W_in) = P_in
    "Integrating power";

  der(Q) = Q_flow
    "Integrating cooling heat flow";
  der(Q_latent) = mdot_condensate*gasProperties.delta_hv
    "Integrating energy needed for condensation assuming ideal constant
    evaporation enthalpy";

  connect(T_high, COP.T_high) annotation (Line(points={{-44,100},{-44,90},{-44,
          80},{-45,80}}, color={0,0,127}));
  connect(T_low, COP.T_low)
    annotation (Line(points={{-56,100},{-56,80},{-55,80}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
                             Rectangle(
          extent={{-100,40},{100,-40}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
          Line(
          points={{-64,-80},{-64,32},{-34,-20},{-14,32},{6,-20},{26,32},{46,-20},
              {66,32},{66,-80}},
          color={0,0,255},
          thickness=1),
        Line(
          points={{0,-40},{0,-100}},
          color={0,0,0},
          arrow={Arrow.None,Arrow.Filled},
          thickness=1)}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end IdealChiller;
