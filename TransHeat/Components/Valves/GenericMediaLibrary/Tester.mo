within TransHeat.Components.Valves.GenericMediaLibrary;
package Tester "Package containing test models"
  extends Internals.ClassTypes.ApplicationPackage;
  model test_valve_constantFillingLevel
    "Model to test valve ensuring a constant filling level"
    extends Modelica.Icons.Example;

    //
    // Definition of models
    //
    valve_constantFillingLevel valve(fillingLevel=1 - 1/100*time) "Valve model"
      annotation (Placement(transformation(extent={{10,-10},{-10,10}})));
    Boundaries.GenericMediaLibrary.GenericBoundary boundary_portA(
      boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
      boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
      p=100000) "Boundary for port A"
      annotation (Placement(transformation(extent={{-50,-10},{-30,10}})));
    Boundaries.GenericMediaLibrary.GenericBoundary boundary_portB(
      boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
      boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
      p=150000) "Boundary for port B"
      annotation (Placement(transformation(extent={{30,-10},{50,10}})));

  equation
    //
    // Connections
    //
    connect(boundary_portB.port, valve.port_b) annotation (Line(
        points={{40,0},{10,0}},
        color={0,0,0},
        thickness=1));
    connect(valve.port_a, boundary_portA.port) annotation (Line(
        points={{-10,0},{-40,0}},
        color={0,0,0},
        thickness=1));
  end test_valve_constantFillingLevel;
end Tester;
