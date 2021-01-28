within TransHeat.Components.PhaseSeperators.TILMediaLibrary.Tester;
model test_binaryPhaseSeperator_GE_vaporPorts
  "Tester for phase seperator of binary mixturing using GE model and depending on u_m, v_m, and z_m: Vapor Port"
  extends test_binaryPhaseSeperator_GE(phaseSeperator(nPorts_Vapor_comp1=1,
        nPorts_Vapor_comp2=1));

  //
  // Definition of parameters / models to define instreaming mixture
  //
  parameter Modelica.SIunits.Temperature T=313.15
    "Temperature of instreaming mixture";
  parameter Modelica.SIunits.MoleFraction[no_components-1] z_m_in = {0.437}
    "Molar fractions of independent components of instreaming mixture";

  final parameter Modelica.SIunits.MassFraction[no_components-1] w_m_in=
    {z_m_in[1] * M[1] / (z_m_in[1] * M[1] + (1-z_m_in[1]) * M[2])}
    "Mass fractions of independent components of instreaming mixture";

  //
  // Definition of media models
  //
  TILMedia.VLEFluid_dT component1_vap(
    final vleFluidType=vleFluidType1,
    final computeSurfaceTension=false,
    final T=T,
    final d=component1_vap.VLE.d_v)
    "Properties at saturated vapor line of first component"
    annotation (Placement(transformation(extent={{-100,60},{-80,80}})));
  TILMedia.VLEFluid_dT component2_vap(
    final vleFluidType=vleFluidType2,
    final computeSurfaceTension=false,
    final T=T,
    final d=component2_vap.VLE.d_v)
    "Properties at saturated vapor line of first component"
    annotation (Placement(transformation(extent={{80,58},{100,78}})));

  //
  // Definition of boundaries
  //
  Modelica.Blocks.Sources.RealExpression InflowingSpeificEnthalpy_comp1(y=
    component1_vap.VLE.h_v)
    "Inflowing specific enthalpy of component 1"
    annotation (Placement(transformation(extent={{-80,60},{-60,40}})));
  Modelica.Blocks.Sources.RealExpression InflowingSpeificEnthalpy_comp2(y=
    component2_vap.VLE.h_v)
    "Inflowing specific enthalpy of component 2"
    annotation (Placement(transformation(extent={{82,60},{62,40}})));

  Boundaries.TILMediaLibrary.VLEBoundary    vaporBoundary(
    no_components=1,
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    use_mFlowInput=false,
    use_xiInput=false,
    h=5170,
    m_flow=-2.06376e-08*w_m_in[1],
    use_hInput=true,
    Medium=vleFluidType1)
                     "Vapor boundary of component 1"
    annotation (Placement(transformation(extent={{-50,40},{-30,60}})));
  Boundaries.TILMediaLibrary.VLEBoundary    vaporBoundary2(
    no_components=1,
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    use_mFlowInput=false,
    use_xiInput=false,
    h=5170,
    m_flow=-2.06376e-08*(1 - w_m_in[1]),
    use_hInput=true,
    Medium=vleFluidType2)
                     "Vapor boundary of component 2"
    annotation (Placement(transformation(extent={{50,40},{30,60}})));

equation
  //
  // Connections
  //
  connect(InflowingSpeificEnthalpy_comp1.y, vaporBoundary.h_input) annotation (
      Line(points={{-59,50},{-50,50},{-50,46},{-41.2,46}}, color={0,0,127}));
  connect(InflowingSpeificEnthalpy_comp2.y, vaporBoundary2.h_input) annotation (
     Line(points={{61,50},{50,50},{50,46},{41.2,46}}, color={0,0,127}));
  connect(vaporBoundary.port, phaseSeperator.vaporPorts_comp1[1]) annotation (
      Line(
      points={{-40,50},{-6,50},{-6,17.6}},
      color={0,140,72},
      thickness=1));
  connect(phaseSeperator.vaporPorts_comp2[1], vaporBoundary2.port) annotation (
      Line(
      points={{6.4,17.6},{6.4,50},{40,50}},
      color={0,140,72},
      thickness=1));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=100000));
end test_binaryPhaseSeperator_GE_vaporPorts;
