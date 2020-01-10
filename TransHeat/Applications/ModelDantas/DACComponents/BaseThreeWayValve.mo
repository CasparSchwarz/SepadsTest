within TransHeat.Applications.ModelDantas.DACComponents;
model BaseThreeWayValve
  "Partial model of a three-way valve"

  //
  // Definition of parameters
  //
  parameter TILMedia.GasTypes.BaseGas
    gasType = sim.gasType1 "Gas type"
    annotation (Dialog(tab="SIM", group="SIM"), choices(
                choice=sim.gasType1 "Gas 1 as defined in SIM",
                choice=sim.gasType2 "Gas 2 as defined in SIM",
                choice=sim.gasType3 "Gas 3 as defined in SIM"));

  parameter Modelica.SIunits.MassFlowRate m_flow_start=0.5
    "Start value for mass flow rate"
    annotation (Dialog(tab="Initialisation", group="Start Values"));

  //
  // Definition of TIL simulation manager
  //
protected
  outer TIL.SystemInformationManager sim
  "TIL system information manager"
    annotation (Placement(transformation(extent={{40,40},{60,60}},rotation=0),
                iconTransformation(extent={{90,-10},{110,10}})));

  //
  // Definition of connectors
  //
public
  TIL.Connectors.GasPort gasPort_a1(
    m_flow(final start=m_flow_start),
    final gasType=gasType)
    "First inlet gas port for design direction"
    annotation (Placement(transformation(extent={{-70,30},{-50,50}},  rotation=0),
                iconTransformation(extent={{-70,30},{-50,50}})));

  TIL.Connectors.GasPort gasPort_a2(
    m_flow(final start=m_flow_start),
    final gasType=gasType)
    "Second inlet gas port for design direction"
    annotation (Placement(transformation(extent={{-70,-50},{-50,-30}},rotation=0),
                iconTransformation(extent={{-70,-50},{-50,-30}})));

  TIL.Connectors.GasPort gasPort_b(
    m_flow(final start=-m_flow_start),
    final gasType=gasType)
    "Out gas port for design direction"
    annotation (Placement(transformation(extent={{50,-10},{70,10}},  rotation=0),
                iconTransformation(extent={{50,-10},{70,10}})));

  Modelica.Blocks.Interfaces.BooleanInput openValve
    "if open, port a1 and port b are connected; otherwise, port a2 and port b are connected"
     annotation (Placement(
        transformation(
        extent={{-8,-8},{8,8}},
        rotation=270,
        origin={8.88178e-016,60})));

equation
  //
  // Momentum balance
  //
  gasPort_b.p = smooth(1, if noEvent(openValve) then gasPort_a1.p else
    gasPort_a2.p)
      "Momentum balance: No pressure loss";

  //
  // Energy balance
  //
  gasPort_a1.h_outflow = inStream(gasPort_b.h_outflow)
    "Trivial definition: Flow direction if gas enters gas port b";
  gasPort_a2.h_outflow = inStream(gasPort_b.h_outflow)
    "Trivial definition: Flow direction if gas enters gas port b";

  gasPort_b.h_outflow = (inStream(gasPort_a2.h_outflow)*
    gasPort_a2.m_flow + inStream(gasPort_a1.h_outflow)*
    gasPort_a1.m_flow)/(gasPort_a2.m_flow + gasPort_a1.m_flow)
    "General energy balance: Flow enters gas ports a1 and a2";

  //
  // Mass balance
  //
  gasPort_b.m_flow + gasPort_a2.m_flow + gasPort_a1.m_flow = 0
    "General mass balance";
  gasPort_b.m_flow = smooth(1, if noEvent(openValve) then
    -gasPort_a1.m_flow else
    -gasPort_a2.m_flow)
    "Dependancy of mass flow at gas port b on valve position";

  gasPort_a1.xi_outflow = inStream(gasPort_b.xi_outflow)
    "Trivial definition: Flow direction if gas enters gas port b";
  gasPort_a2.xi_outflow = inStream(gasPort_b.xi_outflow)
    "Trivial definition: Flow direction if gas enters gas port b";

  gasPort_b.xi_outflow = smooth(1, if noEvent(openValve) then
    inStream(gasPort_a1.xi_outflow) else
    inStream(gasPort_a2.xi_outflow))
    "Balance of mixing ratios: Flow enters gas ports a1 and a2";

  annotation (Diagram(coordinateSystem(extent={{-60,-40},{60,60}})), Icon(
        coordinateSystem(extent={{-60,-40},{60,60}}), graphics={Polygon(
          points={{-60,60},{-60,20},{-20,0},{-60,-20},{-60,-60},{20,-20},{60,-20},
              {60,20},{20,20},{-60,60}},
          lineColor={0,0,0},
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid), Line(
          points={{-20,0},{20,-20}},
          color={0,0,0},
          thickness=1)}));
end BaseThreeWayValve;
