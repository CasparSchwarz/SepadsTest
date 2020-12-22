within TransHeat.WillBeRemoved.C_old.HeatExchangers.Liquid.PlugFlowElements;
model PlugFlowElement
  "Cell using plug flow approach for liquid heat exchanger"

  //
  // Definition of parameters
  //
  parameter Modelica.SIunits.Length d_hydraulic = 0.01
    "Hydraulic diameter of tube"
    annotation(Dialog(tab = "General", group="Geometry"));
  parameter Modelica.SIunits.Length length(min=0) = 1
    "Length of tube"
    annotation(Dialog(tab = "General", group="Geometry"));
  parameter Modelica.SIunits.Area crossSectionalArea=
    Modelica.Constants.pi*(d_hydraulic/2)^2
    "Cross-sectional area of tube"
    annotation(Dialog(tab = "General", group="Geometry"));

  parameter TILMedia.LiquidTypes.BaseLiquid liquidType = sim.liquidType1
    "Liquid type"
    annotation (Dialog(tab = "SIM",group = "SIM"),choices(
                choice=sim.liquidType1 "Liquid 1 as defined in SIM",
                choice=sim.liquidType2 "Liquid 2 as defined in SIM",
                choice=sim.liquidType3 "Liquid 3 as defined in SIM"));

  parameter Modelica.SIunits.MassFlowRate m_flowInitial = 1e-4
    "Start value for mass flow rate"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.Temperature TInitial_inlet=283.15
    "Initial value for liquid temperature at inlet"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));
  parameter Modelica.SIunits.Temperature TInitial_outlet=303.15
    "Initial value for liquid temperature at outlet"
    annotation(Dialog(group = "Initialisation", tab = "Initialisation"));

  //
  // Definition of final parameters
  //
  final parameter Modelica.SIunits.SpecificEnthalpy hInitial_inlet=
    TILMedia.LiquidFunctions.specificEnthalpy_Txi(
      liquidType=liquidType,
      T=TInitial_inlet)
    "Initial value for specific enthalpy at inlet";
  final parameter Modelica.SIunits.SpecificEnthalpy hInitial_outlet=
    TILMedia.LiquidFunctions.specificEnthalpy_Txi(
      liquidType=liquidType,
      T=TInitial_outlet)
    "Initial value for specific enthalpy at outlet";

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

   //
   // Definition of variables
   //
  Modelica.SIunits.VolumeFlowRate V_flow=
    portA.m_flow/fluidPropertiesReference.d
    "Volume flow rate (i.e. positive when from portA to portB)";
  Modelica.SIunits.Velocity v
    "Fluid velocity of medium in tube (i.e. positive when  from portA to portB)";
  Modelica.SIunits.Length x(start=0, fixed=true)
    "Spatial coordinate for spatialDistribution operator";

equation
  //
  // Calculation of geometriy parameters
  //
  v = V_flow/crossSectionalArea
    "Calculation of fluid velocity";
  der(x) = v
    "Calculation of spatial position depending on fluid velocity";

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
  (portA.h_outflow, portB.h_outflow) = spatialDistribution(
    inStream(portA.h_outflow),
    inStream(portB.h_outflow),
    x/length,
    noEvent(v >= 0),
    {0.0, 1.0},
    {hInitial_inlet, hInitial_outlet})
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
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-40,0},{40,0}},
          color={0,0,0},
          thickness=1,
          arrow={Arrow.None,Arrow.Open})}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false, extent={{-80,-40},{80,40}})));
end PlugFlowElement;
