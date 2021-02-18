within TransHeat.Components.PhaseSeperators.TILMediaLibrary.Tester;
model test_binaryPhaseSeperator_GE_vaporPort_inflowing
  "Tester for phase seperator of binary mixturing using GE model and depending on u_m, v_m, and z_m: Vapor Port"
  extends test_binaryPhaseSeperator_GE_vaporPort_outflowing(
    vaporBoundary(
      boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
      boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
                  use_hInput=true,
                  m_flow=-2.06376e-08,
                  xi=w_m_in));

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

  // Definition of media models
  //
  TILMedia.VLEFluid_dT component1_vap(
    final vleFluidType=vleFluidType1,
    final computeSurfaceTension=false,
    final T=T,
    final d=component1_vap.VLE.d_v)
    "Properties at saturated vapor line of first component"
    annotation (Placement(transformation(extent={{-100,50},{-80,70}})));
  TILMedia.VLEFluid_dT component2_vap(
    final vleFluidType=vleFluidType2,
    final computeSurfaceTension=false,
    final T=T,
    final d=component2_vap.VLE.d_v)
    "Properties at saturated vapor line of first component"
    annotation (Placement(transformation(extent={{-100,10},{-80,30}})));

  Modelica.Blocks.Sources.RealExpression InflowingSpeificEnthalpy(
    y=(z_m_in[1]*component1_vap.VLE.h_v*M[1] +
    (1-z_m_in[1])*component2_vap.VLE.h_v*M[2]) /
    (z_m_in[1]*M[1] + (1 - z_m_in[1])*M[2]))
    "Inflowing specific enthalpy"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));

equation
  //
  // Connections
  //
  connect(InflowingSpeificEnthalpy.y, vaporBoundary.h_input) annotation (Line(
        points={{-59,40},{-50,40},{-50,36},{-41.2,36}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(StopTime=100000),
    Documentation(revisions="<html>
<ul>
  <li>
  January 13, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
xxx
</p>
<h4>Assumptions and limitations</h4>
<p>
xxx
</p>
<h4>Typical use and important parameters</h4>
<p>
xxx
</p>
<h4>Options</h4>
<p>
xxx
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>Implementation</h4>
<p>
xxx
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end test_binaryPhaseSeperator_GE_vaporPort_inflowing;
