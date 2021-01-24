within TransHeat.Components.Valves.ModelicaMediaLibrary.Tester;
model test_valve_constantFillingLevel
  "Model to test valve ensuring a constant filling level"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  VLEvalve_constantFillingLevel valve(fillingLevel=1 - 1/100*time)
    "Valve model"
    annotation (Placement(transformation(extent={{10,-10},{-10,10}})));
  Boundaries.ModelicaMediaLibrary.VLEBoundary    boundary_portA(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=100000) "Boundary for port A"
    annotation (Placement(transformation(extent={{-50,-10},{-30,10}})));
  Boundaries.ModelicaMediaLibrary.VLEBoundary    boundary_portB(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=150000) "Boundary for port B"
    annotation (Placement(transformation(extent={{30,-10},{50,10}})));

equation
  //
  // Connections
  //
  connect(boundary_portA.port, valve.port_a) annotation (Line(
      points={{-40,0},{-10,0}},
      color={0,140,72},
      thickness=1));
  connect(valve.port_b, boundary_portB.port) annotation (Line(
      points={{10,0},{40,0}},
      color={0,140,72},
      thickness=1));
end test_valve_constantFillingLevel;
