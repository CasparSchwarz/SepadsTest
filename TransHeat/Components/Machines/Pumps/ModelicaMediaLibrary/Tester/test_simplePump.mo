within TransHeat.Components.Machines.Pumps.ModelicaMediaLibrary.Tester;
model test_simplePump "Model to test simple pump model"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  SimplePump simplePump "Pump model"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

  //
  // Definition of boundaries
  //
protected
  Boundaries.ModelicaMediaLibrary.LiquidBoundary inletBoundary(
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    p=100000,
    T=363.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Inlet boundary"
    annotation (Placement(transformation(extent={{-70,-10},{-50,10}})));
  Boundaries.ModelicaMediaLibrary.LiquidBoundary outletBoundary(
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    p=150000,
    T=363.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    "Outlet boundary"
    annotation (Placement(transformation(extent={{50,-10},{70,10}})));

equation
  //
  // Connections
  //
  connect(inletBoundary.port, simplePump.port_a) annotation (Line(
      points={{-60,0},{-10,0}},
      color={28,108,200},
      thickness=1));
  connect(simplePump.port_b, outletBoundary.port) annotation (Line(
      points={{9.8,0},{60,0}},
      color={28,108,200},
      thickness=1));
end test_simplePump;
