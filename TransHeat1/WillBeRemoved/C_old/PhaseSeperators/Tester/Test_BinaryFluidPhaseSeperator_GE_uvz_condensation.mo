within TransHeat.WillBeRemoved.C_old.PhaseSeperators.Tester;
model Test_BinaryFluidPhaseSeperator_GE_uvz_condensation
  "Tester for phase seperator of binary mixturing using GE model and depending on u_m, v_m, and z_m: Heat Port"
  extends Test_BinaryFluidPhaseSeperator_GE_uvz;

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

  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary(
    boundaryType="Q_flow",
    use_heatFlowRateInput=true)
    "Heat boundary"
    annotation (Placement(transformation(extent={{-4,-6},{4,6}},
        rotation=180,
        origin={60,0})));

equation
  //
  // Connections
  //
  connect(heatBoundary.heatPort, phaseSeperator.heatPort) annotation (Line(
      points={{60,0},{12,0}},
      color={204,0,0},
      thickness=0.5));
  connect(heatBoundary.Q_flow_in, rampHeatSource.y)
    annotation (Line(points={{64,2},{70,2},{70,0},{77,0}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=100000));
end Test_BinaryFluidPhaseSeperator_GE_uvz_condensation;
