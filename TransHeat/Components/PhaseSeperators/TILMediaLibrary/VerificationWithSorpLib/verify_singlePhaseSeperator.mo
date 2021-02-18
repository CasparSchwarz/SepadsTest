within TransHeat.Components.PhaseSeperators.TILMediaLibrary.VerificationWithSorpLib;
model verify_singlePhaseSeperator
  "Model to verify single phase seperator"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  SinglePhaseSeperator singlePhaseSeperator_TH(
      nPorts_Liquid=1, nPorts_Vapor=1)
    "Phase seperator model" annotation (Placement(
        transformation(extent={{-60,-10},{-40,10}})));

  SorpLib.Components.Cells.VLEPhaseSeparator.VLEPhaseSeparator
    singlePhaseSeperator_SorpLib(
    volume=singlePhaseSeperator_TH.V,
    area=singlePhaseSeperator_TH.A,
    dInitial=singlePhaseSeperator_TH.rhoInitial,
    TInitial=singlePhaseSeperator_TH.TInitial,
    includeDefaultSummary=false,
    n=1,
    k=1)                         "Phase seperator model"
    annotation (Placement(transformation(extent={{54,-6},
            {46,6}})));

  //
  // Definition of boundaries
  //
  TIL.VLEFluidComponents.Boundaries.Boundary boundary(use_massFlowRateInput=
        true) annotation (Placement(transformation(extent={{36,20},{44,40}})));
  TIL.VLEFluidComponents.Boundaries.Boundary boundary1(hFixed=liquidSource.h,
      use_massFlowRateInput=true)
    annotation (Placement(transformation(extent={{36,-38},{44,-18}})));
protected
  inner TIL.SystemInformationManager sim(redeclare
      TILMedia.VLEFluidTypes.TILMedia_Water
      vleFluidType1)
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  Boundaries.Thermal.HeatSource heatSource(
    boundaryType=TransHeat.Internals.Types.BoundaryThermal.HeatFlow,
    use_QFlowInput=true,
    Q_flow=-250) "Heat source boundary" annotation (
      Placement(transformation(extent={{-20,-10},{-40,10}})));

  Boundaries.TILMediaLibrary.VLEBoundary
    liquidSource(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    use_mFlowInput=true,
    m_flow=-0.0001,
    h=0.5e6,
    T=303.15) "Liquid port boundary" annotation (
      Placement(transformation(extent={{-80,-40},{-60,-20}})));

  Boundaries.TILMediaLibrary.VLEBoundary      vaporPort(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    use_mFlowInput=true,
    m_flow=-0.0001,
    h=1e6,
    T=303.15) "Vapor port boundary" annotation (
      Placement(transformation(extent={{-80,20},{-60,40}})));

  Modelica.Blocks.Sources.Ramp input_heatFlow(
    height=-350,
    duration=250,
    startTime=250)
    "Input for heat flow"
    annotation (Placement(transformation(
        extent={{4,-4},{-4,4}},
        rotation=0,
        origin={-10,0})),  HideResult=true);
  Modelica.Blocks.Sources.Trapezoid input_liquidPort(
    amplitude=-0.0001,
    rising=250,
    width=400,
    falling=250,
    period=950,
    startTime=50) "Input for liquid port boundary"
    annotation (Placement(transformation(
        extent={{-4,-4},{4,4}},
        rotation=0,
        origin={-90,-30})), HideResult=true);
  Modelica.Blocks.Sources.Ramp input_vaporPort(
    height=0.0001,
    duration=250,
    startTime=500)
    "Input for vapor Port"
    annotation (Placement(transformation(
        extent={{-4,-4},{4,4}},
        rotation=0,
        origin={-90,30})), HideResult=true);

  Boundaries.Thermal.HeatSource heatSource1(
    boundaryType=TransHeat.Internals.Types.BoundaryThermal.HeatFlow,
    use_QFlowInput=true,
    Q_flow=-250) "Heat source boundary" annotation (
      Placement(transformation(extent={{10,10},{30,-10}})));
equation
  //
  // Connections
  //
  connect(heatSource.port, singlePhaseSeperator_TH.heatPort)
    annotation (Line(
      points={{-30,0},{-44,0}},
      color={238,46,47},
      thickness=1));
  connect(liquidSource.port, singlePhaseSeperator_TH.liquidPort[
    1]) annotation (Line(
      points={{-70,-30},{-50,-30},{-50,-9}},
      color={0,140,72},
      thickness=1));
  connect(vaporPort.port, singlePhaseSeperator_TH.vaporPort[
    1]) annotation (Line(
      points={{-70,30},{-50,30},{-50,8.8}},
      color={0,140,72},
      thickness=1));
  connect(input_heatFlow.y, heatSource.Q_flow_input)
    annotation (Line(points={{-14.4,0},{-22,0},{-22,-5},{
          -29,-5}},
                color={0,0,127}));
  connect(input_liquidPort.y, liquidSource.m_flow_input)
    annotation (Line(points={{-85.6,-30},{-80,-30},{-80,-26},
          {-71.2,-26}}, color={0,0,127}));
  connect(input_vaporPort.y, vaporPort.m_flow_input)
    annotation (Line(points={{-85.6,30},{-80,30},{-80,34},{-71.2,34}},
                       color={0,0,127}));

  //
  // Annotations
  //
  connect(input_vaporPort.y, boundary.m_flow_in) annotation (Line(points={{
          -85.6,30},{-80,30},{-80,40},{20,40},{20,32},{36,32},{36,32}}, color={
          0,0,127}));
  connect(boundary.port, singlePhaseSeperator_SorpLib.vleVapourPort[1])
    annotation (Line(
      points={{40,30},{50,30},{50,6}},
      color={153,204,0},
      thickness=0.5));
  connect(input_liquidPort.y, boundary1.m_flow_in) annotation (Line(points={{
          -85.6,-30},{-80,-30},{-80,-40},{20,-40},{20,-26},{36,-26}}, color={0,
          0,127}));
  connect(boundary1.port, singlePhaseSeperator_SorpLib.vleLiquidPort[1])
    annotation (Line(
      points={{40,-28},{50,-28},{50,-6}},
      color={153,204,0},
      thickness=0.5));
  connect(input_heatFlow.y, heatSource1.Q_flow_input) annotation (Line(points={
          {-14.4,0},{-22,0},{-22,10},{8,10},{8,5},{19,5}}, color={0,0,127}));
  connect(heatSource1.port, singlePhaseSeperator_SorpLib.heatPort) annotation (
      Line(
      points={{20,0},{46,0}},
      color={238,46,47},
      thickness=1));
  annotation (experiment(StopTime=1000), Documentation(revisions="<html>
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
end verify_singlePhaseSeperator;
