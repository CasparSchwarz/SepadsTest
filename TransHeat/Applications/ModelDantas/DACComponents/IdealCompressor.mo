within TransHeat.Applications.ModelDantas.DACComponents;
model IdealCompressor "Ideal compressor using isentropic efficiency"
  //
  // Definition of parameters
  //
  parameter Real eta_isentropic=0.7
    "Isentropic efficiency of the compressor"
    annotation (Dialog(tab="General", group="Compressor"));
  parameter Real eta_mechanic=0.9
    "Mechanic efficiency of the compressor"
    annotation (Dialog(tab="General", group="Compressor"));
  input Modelica.SIunits.MassFlowRate m_flow_compressor=2
    "Mass flow rate of the compressor"
    annotation (Dialog(tab="General", group="Compressor"));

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
  TILMedia.Gas_ph gasProperties_a(
    final gasType=gasType,
    final computeTransportProperties=false,
    final h=inStream(gasPort_a.h_outflow),
    final p=gasPort_a.p,
    each final xi=inStream(gasPort_a.xi_outflow))
    "Gas properties at inlet of compressor" annotation (Placement(
        transformation(extent={{-90,20},{-70,40}}, rotation=0)));
  TILMedia.Gas_ps gasProperties_b_isentropic(
    final gasType=gasType,
    final computeTransportProperties=false,
    final s=gasProperties_a.s,
    final p=gasPort_b.p,
    each final xi=inStream(gasPort_a.xi_outflow))
    "Isentropic gas properties at outlet of compressor" annotation (Placement(
        transformation(extent={{72,20},{92,40}},   rotation=0)));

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

  //
  // Definition of variables
  //
  Modelica.SIunits.Power P_in
    "Power consumption of the compressor";
  Modelica.SIunits.Energy W_in(start=0, fixed=true)
    "Energy consumption of the compressor";

equation
  //
  // Mass balance
  //
  0 = gasPort_a.m_flow + gasPort_b.m_flow
    "Total steady-state mass balance";
  gasPort_a.m_flow = m_flow_compressor
    "Desired mass flow rate of compressor";

  gasPort_a.xi_outflow = inStream(gasPort_b.xi_outflow)
    "Trivial definition: Reverse design direction";
  gasPort_b.xi_outflow = inStream(gasPort_a.xi_outflow)
    "Trivial definition: Design direction";

  //
  // Energy balance
  //
  gasPort_a.h_outflow =  inStream(gasPort_b.h_outflow)
    "Trivial definition: Reverse design direction";
  gasPort_b.h_outflow =  (gasProperties_b_isentropic.h - gasProperties_a.h) /
    eta_isentropic + gasProperties_a.h
    "Trivial definition: Design direction";

  //
  // Integration of powers
  //
  P_in = m_flow_compressor * ((gasProperties_b_isentropic.h-gasProperties_a.h) /
    eta_isentropic) / eta_mechanic
    "Calcualating power";
  der(W_in) = P_in
    "Integrating power";

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Ellipse(
          extent={{80,80},{-80,-80}},
          lineColor={0,0,0},
          lineThickness=1),
        Line(
          points={{-20,78},{80,0}},
          color={0,0,0},
          thickness=1,
          arrow={Arrow.None,Arrow.Filled}),
        Line(
          points={{-20,-78},{80,0}},
          color={0,0,0},
          thickness=1,
          arrow={Arrow.None,Arrow.Filled})}),  Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end IdealCompressor;
