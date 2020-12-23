within TransHeat.WillBeRemoved.C_old.PhaseSeperators.Tester;
model Test_BinaryFluidPhaseSeperator_GE_uvz_condensing_liquidPort_outflowing
  "Tester for phase seperator of binary mixturing using GE model and depending on u_m, v_m, and z_m: Liquid Port"
  extends Test_BinaryFluidPhaseSeperator_GE_uvz;

  //
  // Definition of boundaries
  //
  TransHeat.WillBeRemoved.C_old.Boundaries.BinaryVLEBoundary liquidBoundary(
    no_components=no_components,
    vleFluidType1=vleFluidType1,
    vleFluidType2=vleFluidType2,
    M=M,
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
  connect(liquidBoundary.port, phaseSeperator.liquidPort) annotation (Line(
      points={{-40,-40},{0,-40},{0,-17.6}},
      color={0,140,72},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=100000));
end Test_BinaryFluidPhaseSeperator_GE_uvz_condensing_liquidPort_outflowing;
