within TransHeat.Components.Cells.TILMediaLibrary.VerificationWithTIL;
model verify_liquidCell_notSteadyNotSteady_variableInputs
  "Model to test liquid cells: Steady-state balances"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(redeclare
    TILMedia.LiquidTypes.TILMedia_Water liquidType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  LiquidCell SorpLibCell(
    singleStateVariable=true,
    TInitial=283.15,
    type_overallMassBalance=TransHeat.Internals.Types.BalanceEquations.Transient_FixedInitial,
    type_energyBalance=TransHeat.Internals.Types.BalanceEquations.Transient_FixedInitial,
    neglectTermVp=true)
    "Model of a liquid cell using finite volume approach for balancing"
    annotation (Placement(transformation(extent={{-10,30},{10,50}})));

  TIL.Cells.LiquidCell TILCell(
    liquidType=sim.liquidType1,
    cellGeometry(
      each final finHeatTransferAreaRatio=0,
      final length=tubeGeometry.length,
      final volume=tubeGeometry.innerVolume,
      final heatTransferArea=tubeGeometry.innerHeatTransferArea,
      each final hydraulicCrossSectionalArea=tubeGeometry.hydraulicCrossSectionalArea,
      each final nParallelHydraulicFlows=tubeGeometry.nParallelTubes),
    m_flowStart=1e-4,
    TStart=283.15,
    redeclare model HeatTransferModel =
      TIL.LiquidComponents.Tubes.TransportPhenomena.HeatTransfer.ConstantAlpha(constantAlpha=5),
    redeclare model PressureDropModel =
      TIL.LiquidComponents.Tubes.TransportPhenomena.PressureDrop.ZeroPressureDrop,
    steadyStateContinuity=false,
    steadyStateEnergyBalance=false)
    annotation (Placement(transformation(extent={{-10,-30},{10,-50}})));

  //
  // Definition of boundaries
  //
protected
  Boundaries.TILMediaLibrary.LiquidBoundary liquidBoundary(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    use_mFlowInput=true,
    T=298.15)
     "Boundary at inlet of fluid cell"
    annotation (Placement(transformation(extent={{-44,30},{-36,50}})));
  Boundaries.TILMediaLibrary.LiquidBoundary liquidBoundary1(
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    p=101300,
    T=298.15)
    "Boundary at outlet of fluid cell"
    annotation (Placement(transformation(extent={{36,30},{44,50}})));

  TIL.LiquidComponents.Boundaries.Boundary boundary_inlet2(
    boundaryType="m_flow",
    use_massFlowRateInput=true,
    m_flowFixed=0.001)
    "Boundary at inlet of fluid cell"
    annotation (Placement(transformation(extent={{-44,-50},{-36,-30}})));
  TIL.LiquidComponents.Boundaries.Boundary boundary_outlet2(
    boundaryType="p")
    "Boundary at outlet of fluid cell"
    annotation (Placement(transformation(extent={{36,-50},{44,-30}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(
    boundaryType="Q_flow",
    use_heatFlowRateInput=true,
    Q_flowFixed=-100)
    "Heat source boundary of fluid cell"
    annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-60})));

  //
  // Definition of geometry model for TIL cell
  //
  inner TIL.LiquidComponents.Tubes.Geometry.TubeGeometry tubeGeometry(
    wallThickness=0.001,
    length=1)
    "Tube geometry for TIL cell"
    annotation (Placement(transformation(extent={{-100,80},{-80,100}})));

  //
  // Definition of variables
  //
protected
  Modelica.Blocks.Sources.Sine m_flow_input(amplitude=0.001, freqHz=1/500)
    "Input signal for mass flow"
    annotation (Placement(transformation(extent={{-70,-22},{-50,-2}})));
protected
  Modelica.Blocks.Sources.Sine m_flow_input1(
    amplitude=50,
    freqHz=1/500,
    offset=-100)
    "Input signal for mass flow"
    annotation (Placement(transformation(extent={{-58,56},{-38,76}})));
public
  Real diff_T = SorpLibCell.T - TILCell.T
    "Difference of calculated liquid temperature";
  Real diff_wall_T = heatSource.port.T - TILCell.wallTemperature
    "Difference of calculated wall temperature";

  Real diff_m = SorpLibCell.mass - TILCell.mass
    "Difference of calculated mass";
  Real diff_m_flow_A = SorpLibCell.port_a.m_flow - TILCell.portA.m_flow
    "Difference of calculated mass flow at port A";
  Real diff_m_flow_B = SorpLibCell.port_b.m_flow - TILCell.portB.m_flow
    "Difference of calculated mass flow at port B";

  Boundaries.Thermal.HeatSource heatSource(
    boundaryType=TransHeat.Internals.Types.BoundaryThermal.HeatFlow,
    T=453.15,
    use_QFlowInput=true,
    Q_flow=-100)
                annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={40,90})));
  HeatTransfers.HeatTransfer heatTransfer1(redeclare model HeatTransfer =
        HeatTransfers.TransportPhenomena.Internal.General.ConstantAlphaA (
          constantAlphaA=5)) annotation (Placement(transformation(
        extent={{-10,-4},{10,4}},
        rotation=90,
        origin={40,74})));
equation
  //
  // Connections
  //

  connect(boundary_inlet2.port, TILCell.portA) annotation (Line(
      points={{-40,-40},{-10,-40}},
      color={0,170,238},
      thickness=0.5));
  connect(TILCell.portB, boundary_outlet2.port) annotation (Line(
      points={{10,-40},{40,-40}},
      color={0,170,238},
      thickness=0.5));
  connect(heatBoundary2.heatPort, TILCell.heatPort) annotation (Line(
      points={{0,-60},{0,-49.8}},
      color={204,0,0},
      thickness=0.5));

  //
  // Annotations
  //
  connect(SorpLibCell.port_b, liquidBoundary1.port) annotation (Line(
      points={{5.2,40},{40,40}},
      color={28,108,200},
      thickness=1));
  connect(liquidBoundary.port, SorpLibCell.port_a) annotation (Line(
      points={{-40,40},{-7,40}},
      color={28,108,200},
      thickness=1));
  connect(heatSource.port, heatTransfer1.heatPort_b[1]) annotation (Line(
      points={{40,90},{-14,90},{-14,6},{18,6},{18,84},{40,84}},
      color={238,46,47},
      thickness=1));
  connect(heatTransfer1.heatPort_a[1], SorpLibCell.heatPort) annotation (Line(
      points={{40,64},{20,64},{20,46},{0,46}},
      color={238,46,47},
      thickness=1));
  connect(m_flow_input.y, liquidBoundary.m_flow_input) annotation (Line(points={{-49,-12},
          {-44,-12},{-44,44},{-40.48,44}},         color={0,0,127}));
  connect(m_flow_input.y, boundary_inlet2.m_flow_in) annotation (Line(points={{-49,-12},
          {-46,-12},{-46,-38},{-44,-38}},          color={0,0,127}));
  connect(m_flow_input1.y, heatSource.Q_flow_input) annotation (Line(points={{-37,66},
          {4,66},{4,89},{45,89}},         color={0,0,127}));
  connect(m_flow_input1.y, heatBoundary2.Q_flow_in) annotation (Line(points={{
          -37,66},{-18,66},{-18,-64},{2,-64}}, color={0,0,127}));
  annotation (experiment(StopTime=1000), Documentation(revisions="<html>
<ul>
  <li>
  January 12, 2021, by Mirko Engelpracht:<br/>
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
end verify_liquidCell_notSteadyNotSteady_variableInputs;
