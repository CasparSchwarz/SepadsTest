within TransHeat.Components.PhaseSeperators.TILMediaLibrary.Tester;
model test_binaryPhaseSeperator_GE_condensation
  "Tester for phase seperator of binary mixturing using GE model and depending on u_m, v_m, and z_m: Heat Port"
  extends test_binaryPhaseSeperator_GE;

  //
  // Definition of boundaries
  //
  Modelica.Blocks.Sources.Ramp rampHeatSource(
    offset=0,
    duration=1000,
    startTime=1000,
    height=3)
    "Ramp for heat flow of heat source" annotation (Placement(
        transformation(
        extent={{10,-10},{-10,10}},
        rotation=0,
        origin={88,0})));

  Boundaries.Thermal.HeatSource heatSource(
    boundaryType=TransHeat.Internals.Types.BoundaryThermal.HeatFlow,
    use_QFlowInput=true)
    "Heat boundary"
    annotation (Placement(transformation(extent={{-4,-6},{4,6}},
        rotation=180,
        origin={60,0})));

equation
  //
  // Connections
  //
  connect(phaseSeperator.heatPort, heatSource.port) annotation (Line(
      points={{12,0},{60,0}},
      color={238,46,47},
      thickness=1));
  connect(heatSource.Q_flow_input, rampHeatSource.y) annotation (Line(points={{60.4,
          3},{68.2,3},{68.2,0},{77,0}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=100000));
end test_binaryPhaseSeperator_GE_condensation;
