within TransHeat.Components.PhaseSeperators;
model IdealVLEPhaseSeparator
  "Ideal phase VLE phase separator"

  //
  // Definition of parameters
  //
  parameter Integer nPorts_Vapour=0
    "Number of VLE ports for vapour"
    annotation (Dialog(connectorSizing=true));
  parameter Integer nPorts_Liquid=0
    "Number of VLE ports for liquid"
    annotation (Dialog(connectorSizing=true));

  parameter Modelica.SIunits.Volume volume = 0.005
    "Fluid volume (i.e. volume of component)"
    annotation(Dialog(group = "General", tab = "Geometry"));
  parameter Modelica.SIunits.Area area = 0.03
    "Base area of component"
    annotation(Dialog(group = "General", tab = "Geometry"));

  parameter Boolean fixed_startValues = true
    "= true, if fixed start values are assumed for state variables"
    annotation(Dialog(group = "General", tab = "Initialisation"));

  parameter Modelica.SIunits.Temperature TInitial = 298.15
    "Initial value for equilibrium temperature"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.Density dInitial = 600
    "Initial value for equilibrium density"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  parameter Boolean use_stateLimiter = true
    "= true, if specific enthalpy of vapour and liquid port is limited (i.e.
    vapour port is slightly overheated and liquid port is slightly supercooled)"
    annotation(Dialog(group = "Numerics", tab = "Advanced"));

  parameter Modelica.SIunits.SpecificEnthalpy dh = 10
    "Specific enthalpy used for superheating and supercooling"
    annotation(Dialog(tab = "Advanced", group = "Limits",
      enable = use_stateLimiter));

  parameter TILMedia.VLEFluidTypes.BaseVLEFluid
    vleType = sim.vleFluidType1
    "VLE type"
    annotation(Dialog(tab = "SIM", group = "SIM"),choices(
               choice = sim.vleFluidType1 "VLE 1 as defined in SIM",
               choice = sim.vleFluidType2 "VLE 2 as defined in SIM",
               choice = sim.vleFluidType3 "VLE 3 as defined in SIM"));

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
  TILMedia.VLEFluid_dT vleFluid(
    final vleFluidType=vleType,
    final d=d,
    final T=T,
    final interpolateTransportProperties=false,
    final computeSurfaceTension=false)
    "Fluid properties of ideal phase separator"
    annotation (Placement(transformation(extent={{-10,28},{10,48}})));

  //
  // Definition of connectors
  //
  TIL.Connectors.VLEFluidPort[nPorts_Vapour] vlePortVapour(
    each final vleFluidType=vleType,
    each final h_limit=-1e6)
    "VLE port for vapour"
    annotation (Placement(transformation(extent={{-10,80},{10,100}})));
  TIL.Connectors.VLEFluidPort[nPorts_Liquid] vlePortLiquid(
    each final vleFluidType=vleType,
    each final h_limit=-1e6)
    "VLE port for liquid"
    annotation (Placement(transformation(extent={{-10,-80},{10,-100}})));

  TIL.Connectors.HeatPort heatPort
    "Heat port"
  annotation (Placement(transformation(extent={{50,-10},{70,10}})));

  //
  // Definition of variables
  //
  Modelica.SIunits.Temperature T(start=TInitial, fixed=fixed_startValues)
    "Fluid temperature";
  Modelica.SIunits.Density d(start=dInitial, fixed=fixed_startValues)
    "Fluid density";

  Modelica.SIunits.SpecificEnergy u
    "Specific internal energy of fluid";
  Modelica.SIunits.InternalEnergy U
    "Internal energy of fluid";
  Real dudrho
    "Derivative of internal energy of fluid with respect to density";

  Real X
    "Vapour mass fraction";

  Modelica.SIunits.Length l
    "Height of liquid level";
  Real l_relative
    "Relative height of liquid level";

  Modelica.SIunits.Mass mass
    "Fluid mass";

equation
  //
  // Momentum balance
  //
  for i in 1:nPorts_Vapour loop
    vlePortVapour[i].p = vleFluid.p
      "Identical pressure for all ports";
    vlePortVapour[i].h_outflow = if use_stateLimiter then
      vleFluid.VLE.h_v + dh else vleFluid.VLE.h_v
      "Identical specific enthalpy for all ports: Superheat if required";
  end for;

  for i in 1:nPorts_Liquid loop
    vlePortLiquid[i].p = vleFluid.p
      "Identical pressure for all ports";
    vlePortLiquid[i].h_outflow = if use_stateLimiter then
      vleFluid.VLE.h_l - dh else vleFluid.VLE.h_l
      "Identical specific enthalpy for all ports: Supercool if required";
  end for;

  //
  // Mass balance
  //
  volume*der(d) = sum(vlePortVapour[:].m_flow) + sum(vlePortLiquid[:].m_flow)
    "General mass balance";

  mass = volume*d
    "Fluid mass in phase seperator";

  //
  // Energy balance
  //
  u*volume*der(d) + mass*vleFluid.cv*der(T) + mass*dudrho*der(d) =
    sum(vlePortVapour.m_flow.*noEvent(actualStream(vlePortVapour.h_outflow))) +
    sum(vlePortLiquid.m_flow.*noEvent(actualStream(vlePortLiquid.h_outflow))) +
    heatPort.Q_flow
    "General energy balance";

  dudrho = 1/d^2 * (-vleFluid.p + (vleFluid.VLE.h_v - vleFluid.VLE.h_l) /
    (1/vleFluid.VLE.d_v - 1/vleFluid.VLE.d_l))
    "Calculation of du/drho using Bridgeman table and Clausius-Clayperon equation";

  heatPort.T = T
    "Set temperature of heat port";

  u = vleFluid.h - vleFluid.p/vleFluid.d
    "Specific internal energy of fluid";
  U = mass*u
    "Internal energy of fluid";

  //
  // Calculation of geometric variables
  //
  X = (vleFluid.VLE.d_l-d)/d *
    vleFluid.VLE.d_v/(vleFluid.VLE.d_l-vleFluid.VLE.d_v)
    "Vapour mass fraction";

  l = (1 - X)*mass / (vleFluid.VLE.d_l*area)
    "Liquid filling height";
  l_relative = l/(volume/area)
    "Relativ liquid filling height";

  //
  // Annotations
  //
    annotation(Dialog(tab = "General", group = "Geometry"),
               Dialog(tab = "General", group = "Geometry"),
              Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Polygon(
          points={{-60,-12},{-60,8},{-40,-4},{-20,-4},{-6,2},{14,-8},{36,2},{50,
              0},{60,-8},{-60,-12}},
          lineColor={28,108,200},
          lineThickness=0.5,
          smooth=Smooth.Bezier,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-60,-4},{60,-90}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-60,90},{60,-90}},
          lineColor={0,0,0},
          lineThickness=0.5),
        Ellipse(
          extent={{-36,84},{-48,72}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-26,64},{-38,52}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-10,82},{-22,70}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-2,62},{-14,50}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{18,84},{6,72}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{26,66},{14,54}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{42,84},{30,72}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{52,70},{40,58}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-44,66},{-56,54}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-40,-2},{-40,-2},{-52,12},{-28,12},{-40,-2}},
          lineColor={0,0,0},
          lineThickness=0.5)}),                                  Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end IdealVLEPhaseSeparator;
