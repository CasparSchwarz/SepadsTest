within TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.PlugFlowElements;
model PlugFlowHeatTransfer
  "Heat transfer for plug flow heat exchanger"

  //
  // Definition of inputs
  //
  input Real R(unit="(m.K)/W")
    "Thermal resistance from fluid to temperature boundary per unit length"
    annotation(Dialog(tab="General", group="Inputs"));

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Length d_hydraulic = 0.01
    "Hydraulic diameter of tube"
    annotation(Dialog(tab = "General", group="Geometry"));
  parameter Modelica.SIunits.Length length(min=0) = 1
    "Length of tube"
    annotation(Dialog(tab = "General", group="Geometry"));

  parameter TILMedia.LiquidTypes.BaseLiquid liquidType = sim.liquidType1
    "Liquid type"
    annotation (Dialog(tab = "SIM",group = "SIM"),choices(
                choice=sim.liquidType1 "Liquid 1 as defined in SIM",
                choice=sim.liquidType2 "Liquid 2 as defined in SIM",
                choice=sim.liquidType3 "Liquid 3 as defined in SIM"));

  parameter Boolean startDelay = false
    "= true, if initial delay is used for constant m_flow; otherwise, start from 0"
    annotation(Dialog(group = "General", tab = "Initialisation"));

  parameter Modelica.SIunits.MassFlowRate m_flowInitial = 1e-4
    "Start value for mass flow rate"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.Temperature TInitial=283.15
    "Initial value for liquid temperature"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  parameter Modelica.SIunits.MassFlowRate m_flow_small = 1e-4
    "Small mass flow rate for regularization of zero flow"
    annotation(Dialog(tab = "Advanced", group = "Numerics"));

  //
  // Definition of final parameters
  //
  final parameter Modelica.SIunits.Time tauInitial(fixed = false)
    "Start time of simulation";
  final parameter Modelica.SIunits.Time tauInitial_outlet(fixed = false)
    "Initial value of input time at outlet";

  //
  // Definition of outer variables
  //
  outer TILMedia.Internals.PropertyRecord fluidPropertiesReference
    "Fluid property record for calculation of fluid velocity";

  //
  // Definition of system information manager
  //
protected
  outer TIL.SystemInformationManager sim
    "System information manager"
     annotation(Placement(transformation(extent={{60,20},{80,40}},rotation=0)));

  //
  // Definition of media models
  //
public
  TILMedia.Liquid_ph liquidA(
    final p=portA.p,
    final h=inStream(portA.h_outflow),
    final xi=inStream(portA.xi_outflow),
    final liquidType=liquidType,
    final computeTransportProperties=false)
    "Fluid properties for instreaming fluid at port A"
    annotation (Placement(transformation(extent={{-40,10},{-20,30}},rotation=0)));

  TILMedia.Liquid_pT liquidB(
    final p=portB.p,
    final T=T_portB,
    final xi=inStream(portB.xi_outflow),
    final liquidType=liquidType,
    final computeTransportProperties=false)
    "Fluid properties for instreaming fluid at port B"
    annotation (Placement(transformation(extent={{20,10},{40,30}}, rotation=0)));

  //
  // Definition of connectors
  //
public
  TIL.Connectors.LiquidPort portA(
    final liquidType = liquidType,
    m_flow(final start = m_flowInitial))
    "Fluid portA"
    annotation(Placement(transformation(extent={{-90,-10},{-70,10}},
               rotation=0),iconTransformation(extent={{-90,-10},{-70,10}})));

  TIL.Connectors.LiquidPort portB(
    final liquidType = liquidType,
    m_flow(final start = -m_flowInitial))
    "Fluid portB"
    annotation(Placement(transformation(extent={{70,-10},{90,10}},rotation=0),
               iconTransformation(extent={{70,-10},{90,10}})));

  TIL.Connectors.HeatPort heatPort
    "Heat port between heat heat exchanger and sorbent"
    annotation(Placement(transformation(extent={{-10,10},{10,30}},rotation=0),
               iconTransformation(extent={{-10,10},{10,30}})));

  //
  // Definition of variables
  //
  Modelica.SIunits.Temperature T_portB(start=TInitial)
    "Temperature of fluid at portB";

  Real v(unit="1/s")
    "Normalised fluid velocity of medium in tube in 1/s";
  Real x(unit="1", start=0, fixed=true)
    "Nromalised spatial coordinate for spatialDistribution operator";

  Modelica.SIunits.Time tau
    "To adapt: Time delay at pipe level";
  Modelica.SIunits.Time time_out
    "To adapt: Flow direction output time";

  Modelica.SIunits.Time tau_char = R*C
    "To adapt: Characteristic delay time";
  Real C(unit="J/(K.m)") = Modelica.Constants.pi/4 * d_hydraulic^2 *
    fluidPropertiesReference.d * fluidPropertiesReference.cp
    "To adapt: Thermal capacity of fluid per unit length of pipe";

initial equation
  //
  // Calculation of initial times
  //
  tauInitial = time
    "Initial time of simulation";

  if (startDelay and (abs(portA.m_flow) > 1e-10*m_flow_small)) then
    tauInitial_outlet = min(-length/portA.m_flow *
      (fluidPropertiesReference.d*d_hydraulic^2/4*Modelica.Constants.pi), 0)
      "Calculation of time required to flow through tube";

  else
    tauInitial_outlet = 0
      "Calculation of time required to flow through tube: No mass flow rate";

  end if;

equation
  //
  // Calculation of geometriy parameters
  //
  v =  portA.m_flow / (fluidPropertiesReference.d * d_hydraulic^2/4 *
    Modelica.Constants.pi) / length
    "Calculation of normalised fluid velocity";
  der(x) = v
    "Calculation of nromalised spatial position depending on normalised fluid velocity";

  //
  // Momentum balance
  //
  portA.p = portB.p
      "No pressure loss";

  //
  // Mass balance
  //
  0 = portA.m_flow + portB.m_flow
    "No storage of mass";

  //
  // Energy balance:
  // Here we use spatial Distribution that leads to plug flow
  //
  portA.h_outflow = inStream(portB.h_outflow)
    "Tube works only for flow direction A-->B";
  portB.h_outflow = liquidB.h
    "Tube works only for flow direction A-->B: Calculation of enthalpy";

  T_portB = noEvent(max( 273.15, heatPort.T + (liquidA.T - heatPort.T) *
    Modelica.Math.exp(-tau/tau_char)))
    "Analytical solution for outlet temperature";

  heatPort.Q_flow = - Modelica.Fluid.Utilities.regStep(
    portA.m_flow,
    portA.m_flow*(liquidA.h - liquidB.h),
    0,
    m_flow_small)
    "Calculation of heat flow";

  //
  // To adapt: Transport delay calculation
  //
  tau = time - time_out
    "Time delay for transportation trough pipe";

  (, time_out) = spatialDistribution(
    time,
    0,
    x,
    true,
    {1.0},
    {tauInitial+tauInitial_outlet})
    "Plug flow";

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-80,-40},
            {80,40}}),                                          graphics={
        Rectangle(
          extent={{-80,20},{80,-20}},
          lineColor={0,0,0},
          lineThickness=1,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Line(
          points={{0,-14},{0,8}},
          color={238,46,47},
          thickness=1,
          arrow={Arrow.None,Arrow.Open})}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false, extent={{-80,-40},{80,40}})));
end PlugFlowHeatTransfer;
