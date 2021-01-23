within TransHeat.Components.PhaseSeperators.TILMediaLibrary.Tester;
model test_binaryPhaseSeperator_GE_vaporPort_outflowing
  "Tester for phase seperator of binary mixturing using GE model and depending on u_m, v_m, and z_m: Vapor Port"
  extends test_binaryPhaseSeperator_GE(phaseSeperator(
        use_stateLimiter=false,
        nPorts_Vapor=1));

  //
  // Definition of boundaries
  //
  Boundaries.GenericMediaLibrary.GenericBoundary vaporBoundary(
    no_components=no_components,
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    use_mFlowInput=false,
    use_hInput=false,
    use_xiInput=false,
    xi={0.886632},
    h=5170,
    m_flow=2.06376e-06) "Vapor boundary"
    annotation (Placement(transformation(extent={{-50,30},{-30,50}})));

equation
  //
  // Connections
  //
  connect(vaporBoundary.port, phaseSeperator.vaporPort[1]) annotation (Line(
      points={{-40,40},{0,40},{0,17.6}},
      color={0,0,0},
      thickness=1));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=100000));
end test_binaryPhaseSeperator_GE_vaporPort_outflowing;
