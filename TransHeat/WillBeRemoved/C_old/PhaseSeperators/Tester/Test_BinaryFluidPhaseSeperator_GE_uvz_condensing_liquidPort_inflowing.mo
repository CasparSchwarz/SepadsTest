within TransHeat.WillBeRemoved.C_old.PhaseSeperators.Tester;
model Test_BinaryFluidPhaseSeperator_GE_uvz_condensing_liquidPort_inflowing
  "Tester for phase seperator of binary mixturing using GE model and depending on u_m, v_m, and z_m: Liquid Port"
  extends
    Test_BinaryFluidPhaseSeperator_GE_uvz_condensing_liquidPort_outflowing(
      liquidBoundary(
      use_hInput=true,
      m_flow=-5.06376e-05,
      xi=w_m_in));

  //
  // Definition of parameters / models to define instreaming mixture
  //
  parameter Modelica.SIunits.Temperature T=313.15
    "Temperature of instreaming mixture";
  parameter Modelica.SIunits.MoleFraction[no_components-1] z_m_in = {0.78}
    "Molar fractions of independent components of instreaming mixture";

  final parameter Modelica.SIunits.MassFraction[no_components-1] w_m_in=
    {z_m_in[1] * M[1] / (z_m_in[1] * M[1] + (1-z_m_in[1]) * M[2])}
    "Mass fractions of independent components of instreaming mixture";

  //
  // Definition of media models
  //
  TILMedia.VLEFluid_dT component1_liq(
    final vleFluidType=vleFluidType1,
    final computeSurfaceTension=false,
    final d=component1_liq.VLE.d_l,
    final T=T)
    "Properties at saturated liquid line of first component"
    annotation (Placement(transformation(extent={{-100,-40},{-80,-20}})));
  TILMedia.VLEFluid_dT component2_liq(
    final vleFluidType=vleFluidType2,
    final computeSurfaceTension=false,
    final d=component2_liq.VLE.d_l,
    final T=T)
    "Properties at saturated liquid line of first component"
    annotation (Placement(transformation(extent={{-100,-80},{-80,-60}})));

  //
  // Definition of boundaries
  //
  Modelica.Blocks.Sources.RealExpression InflowingSpeificEnthalpy(
    y=(z_m_in[1]*component1_liq.VLE.h_l*M[1] + (1-z_m_in[1]) *
    component2_liq.VLE.h_l*M[2]) / (z_m_in[1]*M[1] + (1 - z_m_in[1])*M[2]))
    "Inflowing specific enthalpy"
    annotation (Placement(transformation(extent={{-80,-60},{-60,-40}})));

equation
  //
  // Connections
  //
  connect(InflowingSpeificEnthalpy.y, liquidBoundary.h_input) annotation (Line(
        points={{-59,-50},{-50,-50},{-50,-43},{-41.2,-43}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=100000));
end Test_BinaryFluidPhaseSeperator_GE_uvz_condensing_liquidPort_inflowing;
