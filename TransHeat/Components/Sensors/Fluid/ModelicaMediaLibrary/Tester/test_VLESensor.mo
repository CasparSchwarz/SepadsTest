within TransHeat.Components.Sensors.Fluid.ModelicaMediaLibrary.Tester;
model test_VLESensor "Model to test VLE sensors"
  extends Modelica.Icons.Example;

  //
  // Definition of sensor models
  //
  VLE_MassFlowRate sensor_m_flow "Mass flow sensor"
    annotation (Placement(transformation(extent={{-56,-6},{-44,6}})));
  VLE_SpecificEnthalpy specificEnthalpy_sensor
    "Sensor to measure specific enthalpy"
    annotation (Placement(transformation(extent={{-36,-6},{-24,6}})));

  //
  // Definition of bounadaries
  //
protected
  Boundaries.ModelicaMediaLibrary.VLEBoundary designInlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
    m_flow=-0.15,
    h=400e3) "Design inlet boundary"
    annotation (Placement(transformation(extent={{-90,-10},{-70,10}})));
  Boundaries.ModelicaMediaLibrary.VLEBoundary designOutlet(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    m_flow=-0.15,
    h=200e3) "Design outlet boundary"
    annotation (Placement(transformation(extent={{70,-10},{90,10}})));

equation
  //
  // Connections
  //
  connect(designInlet.port, sensor_m_flow.port_a) annotation (Line(
      points={{-80,0},{-56,0}},
      color={0,140,72},
      thickness=1));
  connect(sensor_m_flow.port_b, specificEnthalpy_sensor.port_a) annotation (
      Line(
      points={{-44,0},{-36,0}},
      color={0,140,72},
      thickness=1));
  connect(specificEnthalpy_sensor.port_b, designOutlet.port) annotation (Line(
      points={{-24,0},{80,0}},
      color={0,140,72},
      thickness=1));
end test_VLESensor;
