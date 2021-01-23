within TransHeat.Components.PhaseSeperators.Tester;
model
  Test_BinaryFluidPhaseSeperator_GE_uvz_condensing_vaporPort_inflowingIndividual
  "Tester for phase seperator of binary mixturing using GE model and depending on u_m, v_m, and z_m: Vapor Port"
  extends TILMediaLibrary.Tester.test_binaryPhaseSeperator_GE(
                                                       phaseSeperator(
        nPorts_vaporPort_comp1=1, nPorts_vaporPort_comp2=1));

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

  TransHeat.WillBeRemoved.BinaryVLEBoundary vaporBoundary(
    no_components=1,
    vleFluidType1=vleFluidType1,
    vleFluidType2=vleFluidType2,
    M={M[1]},
    use_mFlowInput=false,
    use_xiInput=false,
    h=5170,
    m_flow=-2.06376e-08*w_m_in[1],
    use_hInput=true) "Vapor boundary of component 1"
    annotation (Placement(transformation(extent={{-50,40},{-30,60}})));
  TransHeat.WillBeRemoved.BinaryVLEBoundary vaporBoundary2(
    no_components=1,
    vleFluidType1=vleFluidType1,
    vleFluidType2=vleFluidType2,
    M={M[2]},
    use_mFlowInput=false,
    use_xiInput=false,
    h=5170,
    m_flow=-2.06376e-08*(1 - w_m_in[1]),
    use_hInput=true) "Vapor boundary of component 2"
    annotation (Placement(transformation(extent={{50,40},{30,60}})));

equation
  //
  // Connections
  //
  connect(InflowingSpeificEnthalpy_comp1.y, vaporBoundary.h_input) annotation (
      Line(points={{-59,50},{-50,50},{-50,47},{-41.2,47}}, color={0,0,127}));
  connect(InflowingSpeificEnthalpy_comp2.y, vaporBoundary2.h_input) annotation (
     Line(points={{61,50},{50,50},{50,47},{41.2,47}}, color={0,0,127}));
  connect(vaporBoundary.port, phaseSeperator.vaporPorts_comp1[1]) annotation (
      Line(
      points={{-40,50},{-6,50},{-6,17.6}},
      color={0,140,72},
      thickness=0.5));
  connect(vaporBoundary2.port, phaseSeperator.vaporPorts_comp2[1]) annotation (
      Line(
      points={{40,50},{6.4,50},{6.4,17.6}},
      color={0,140,72},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=100000));
end
  Test_BinaryFluidPhaseSeperator_GE_uvz_condensing_vaporPort_inflowingIndividual;
