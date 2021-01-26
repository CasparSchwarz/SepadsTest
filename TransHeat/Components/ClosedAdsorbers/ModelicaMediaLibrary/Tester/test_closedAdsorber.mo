within TransHeat.Components.ClosedAdsorbers.ModelicaMediaLibrary.Tester;
model test_closedAdsorber "Model to test closed adsorber"
  extends Modelica.Icons.Example;
  ClosedAdsorber closedAdsorber(
    no_cells_liquid=20,
    adsorberGeometry(length_hx=7),
    redeclare model PressureDropModel =
        HeatExchangers.TransportPhenomena.PressureDrop.Liquid.Konakov,
    is_activelyCloseable=true)
    annotation (Placement(transformation(extent={{-80,-20},{-40,20}})));
  Boundaries.ModelicaMediaLibrary.VLEBoundary evaporatorBoundary(
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    p(displayUnit="kPa") = 10000,
    T=363.15) "Dummy boundary of evaporator" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-60,-40})));
  Boundaries.ModelicaMediaLibrary.VLEBoundary evaporatorBoundary1(
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    use_pInput=true,
    p(displayUnit="kPa") = 10000,
    T=303.15) "Dummy boundary of evaporator" annotation (Placement(
        transformation(
        extent={{10,-10},{-10,10}},
        rotation=90,
        origin={-60,40})));
  Boundaries.ModelicaMediaLibrary.LiquidBoundary liquidBoundary(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-0.1,
    T=313.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    annotation (Placement(transformation(extent={{-10,-30},{10,-10}})));
  Boundaries.ModelicaMediaLibrary.LiquidBoundary liquidBoundary1(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    p=1000000,
    m_flow=-0.1,
    T=313.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    annotation (Placement(transformation(extent={{-10,10},{10,30}})));
  Modelica.Blocks.Sources.Constant const(k=1)
    annotation (Placement(transformation(extent={{-118,-14},{-98,6}})));
protected
  Modelica.Blocks.Sources.Sine sine(
    amplitude=300,
    freqHz=1/100,
    offset=30000)
    "Inputsignal for pressure at port A"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=270,origin={0,70})));
equation
  connect(evaporatorBoundary.port, closedAdsorber.VLE_evaporator) annotation (
      Line(
      points={{-60,-40},{-60,-20}},
      color={0,140,72},
      thickness=1));
  connect(evaporatorBoundary1.port, closedAdsorber.VLE_condenser) annotation (
      Line(
      points={{-60,40},{-60,20}},
      color={0,140,72},
      thickness=1));
  connect(evaporatorBoundary1.p_input, sine.y) annotation (Line(points={{-67,
          41.2},{-67,54},{0,54},{0,59}}, color={0,0,127}));
  connect(closedAdsorber.liquid_a, liquidBoundary.port) annotation (Line(
      points={{-40,-8},{-20,-8},{-20,-20},{0,-20}},
      color={28,108,200},
      thickness=1));
  connect(liquidBoundary1.port, closedAdsorber.liquid_b) annotation (Line(
      points={{0,20},{-20,20},{-20,8.4},{-40,8.4}},
      color={28,108,200},
      thickness=1));
  connect(const.y, closedAdsorber.statusValveCondenser)
    annotation (Line(points={{-97,-4},{-80,-4}}, color={0,0,127}));
  connect(const.y, closedAdsorber.statusValveEvaporator) annotation (Line(
        points={{-97,-4},{-88,-4},{-88,-10},{-80,-10}}, color={0,0,127}));
end test_closedAdsorber;
