within TransHeat.Components.PhaseSeperators.TILMediaLibrary.Tester;
model test_binaryPhaseSeperator_GE_liquidPort_outflowing
  "Tester for phase seperator of binary mixturing using GE model and depending on u_m, v_m, and z_m: Liquid Port"
  extends test_binaryPhaseSeperator_GE(phaseSeperator(nPorts_Liquid=1));

  //
  // Definition of boundaries
  //
  Boundaries.GenericMediaLibrary.GenericBoundary liquidBoundary(
    no_components=no_components,
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    use_mFlowInput=false,
    use_hInput=false,
    use_xiInput=false,
    xi={0.886632},
    h=5170,
    m_flow=2.06376e-05) "Liquid boundary"
    annotation (Placement(transformation(extent={{-50,-50},{-30,-30}})));

equation
  //
  // Connections
  //
  connect(liquidBoundary.port, phaseSeperator.liquidPort[1]) annotation (Line(
      points={{-40,-40},{0,-40},{0,-18}},
      color={0,0,0},
      thickness=1));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=100000));
end test_binaryPhaseSeperator_GE_liquidPort_outflowing;
