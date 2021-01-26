within TransHeat.Components.HeatExchangers.Recooler.ModelicaMediaLibrary.Tester;
model test_dryCooler "Model to test dry cooler"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  DryCooler dryCooler "Model of a simple dry cooler"
    annotation (Placement(transformation(extent={{-10,-4},{10,4}})));

  //
  // Definition of boundaries
  //
protected
  Modelica.Blocks.Sources.RealExpression relativeFanSpeed(y=1)
    "Input for relative fan speed (i.e., volume flow of air)" annotation (
      Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=-90,
        origin={0,-30})));

  Boundaries.ModelicaMediaLibrary.LiquidBoundary liquidBoundary_in(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-28.78/3600*1000/50,
    T=313.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Inlet boundary"
    annotation (Placement(transformation(extent={{-50,-10},{-30,10}})));

  Boundaries.ModelicaMediaLibrary.LiquidBoundary liquidBoundary_out(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-28.78/3600*1000/50,
    T=298.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Outlet boundary"
    annotation (Placement(transformation(extent={{30,-10},{50,10}})));

equation
  //
  // Connections
  //
  connect(liquidBoundary_in.port, dryCooler.port_a) annotation (Line(
      points={{-40,0},{-10,0}},
      color={28,108,200},
      thickness=1));
  connect(dryCooler.port_b, liquidBoundary_out.port) annotation (Line(
      points={{9.8,0},{40,0}},
      color={28,108,200},
      thickness=1));
  connect(relativeFanSpeed.y, dryCooler.relativeFanSpeed)
    annotation (Line(points={{0,-19},{0,-6}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=1000, __Dymola_Algorithm="Dassl"));
end test_dryCooler;
