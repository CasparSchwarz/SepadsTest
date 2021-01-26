within TransHeat.Components.Sensors.Fluid.BaseClasses;
partial model partialFlowSensor
  "Base model for all flow sensors"

  //
  // Definition of parameters
  //
  parameter Integer no_components = 1
    "Number of components"
    annotation (Dialog(tab="Media", group="General"),
                Evaluate=true,
                HideResult = true);

  parameter Boolean avoid_events = true
    "= true, if events are avoid by using noEvent()-operator"
    annotation (Dialog(tab = "Advanced", group = "Numerics"),
                Evaluate=true,
                HideResult = true);

  //
  // Definition of constants
  //
protected
  constant Internals.Types.MediaModel type_Media=
    Internals.Types.MediaModel.Modelica_VLE
    "Type required to check consistency of media models"
    annotation (HideResult=true);

  //
  // Definition of connectors
  //
public
  replaceable Connectors.BaseClasses.partialMediaConnector port_a(
    final no_components=no_components)
    "Inlet fluid port at design direction"
    annotation (Placement(transformation(extent={{-70,-10},{-50,10}})));
  replaceable Connectors.BaseClasses.partialMediaConnector port_b(
    final no_components=no_components)
    "Outlet fluid port at design direction"
    annotation (Placement(transformation(extent={{50,-10},{70,10}})));

  Modelica.Blocks.Interfaces.RealOutput value "
    Value measured by sensor"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,60})));
equation
  //
  // Connections
  //
  connect(port_a, port_b) annotation (Line(
      points={{-60,0},{60,0}},
      color={0,0,0},
      thickness=1));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-60,-60},
            {60,60}}), graphics={Ellipse(
          extent={{-60,60},{60,-60}},
          lineColor={0,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid)}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false, extent={{-60,-60},{60,60}})));
end partialFlowSensor;
