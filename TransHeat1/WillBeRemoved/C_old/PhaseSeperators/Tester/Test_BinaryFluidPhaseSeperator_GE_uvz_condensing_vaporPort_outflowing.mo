within TransHeat.WillBeRemoved.C_old.PhaseSeperators.Tester;
model Test_BinaryFluidPhaseSeperator_GE_uvz_condensing_vaporPort_outflowing
  "Tester for phase seperator of binary mixturing using GE model and depending on u_m, v_m, and z_m: Vapor Port"
  extends Test_BinaryFluidPhaseSeperator_GE_uvz;

  //
  // Definition of boundaries
  //
  TransHeat.WillBeRemoved.C_old.Boundaries.BinaryVLEBoundary vaporBoundary(
    no_components=no_components,
    vleFluidType1=vleFluidType1,
    vleFluidType2=vleFluidType2,
    M=M,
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
  connect(vaporBoundary.port, phaseSeperator.vaporPort) annotation (Line(
      points={{-40,40},{0,40},{0,18}},
      color={0,140,72},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=100000));
end Test_BinaryFluidPhaseSeperator_GE_uvz_condensing_vaporPort_outflowing;
