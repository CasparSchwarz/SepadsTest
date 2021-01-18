within TransHeat.WillBeRemoved.C_old.Cells.Tester;
model Test_LiquidCell_TIL_NotSteadyNotSteady_VariableMFlow
  "Model to test liquid cells: Non-steady-state balances"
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
  Liquid.LiquidCell SorpLibCell(
    redeclare model HeatTransferModel =
        TransportPhenomena.HeatTransfer.Liquid.ConstantAlpha (constantAlpha=
           5),
    steadyStateEnergy=false,
    steadyStateContinuity=false)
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
  Modelica.Blocks.Sources.Sine m_flow_input(
    amplitude=0.001,
    freqHz=1/500)
    "Input signal for mass flow"
    annotation (Placement(transformation(extent={{-90,-10},{-70,10}})));

  TIL.LiquidComponents.Boundaries.Boundary boundary_inlet1(
    boundaryType="m_flow",
     m_flowFixed=0.001,
    use_massFlowRateInput=true)
     "Boundary at inlet of fluid cell"
    annotation (Placement(transformation(extent={{-44,30},{-36,50}})));
  TIL.LiquidComponents.Boundaries.Boundary boundary_outlet1(
    boundaryType="p")
    "Boundary at outlet of fluid cell"
    annotation (Placement(transformation(extent={{36,30},{44,50}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
    boundaryType="Q_flow",
    Q_flowFixed=-100)
    "Heat source boundary of fluid cell"
    annotation (Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,60})));

  TIL.LiquidComponents.Boundaries.Boundary boundary_inlet2(
    boundaryType="m_flow",
    m_flowFixed=0.001,
    use_massFlowRateInput=true)
    "Boundary at inlet of fluid cell"
    annotation (Placement(transformation(extent={{-44,-50},{-36,-30}})));
  TIL.LiquidComponents.Boundaries.Boundary boundary_outlet2(
    boundaryType="p")
    "Boundary at outlet of fluid cell"
    annotation (Placement(transformation(extent={{36,-50},{44,-30}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(
    boundaryType="Q_flow",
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
public
  Real diff_T = SorpLibCell.T - TILCell.T
    "Difference of calculated liquid temperature";
  Real diff_wall_T = SorpLibCell.wallTemperature - TILCell.wallTemperature
    "Difference of calculated wall temperature";

  Real diff_m = SorpLibCell.mass - TILCell.mass
    "Difference of calculated mass";
  Real diff_m_flow_A = SorpLibCell.portA.m_flow - TILCell.portA.m_flow
    "Difference of calculated mass flow at port A";
  Real diff_m_flow_B = SorpLibCell.portB.m_flow - TILCell.portB.m_flow
    "Difference of calculated mass flow at port B";
  Real diff_m_flow_hydraulic = SorpLibCell.mdotHydraulic - TILCell.mdotHydraulic
    "Difference of calculated hydraulic mass flow";

  Real diff_Q_flow_hydraulic = SorpLibCell.QdotHydraulic - TILCell.QdotHydraulic
    "Difference of calculated hydraulic heat flow";

  Real diff_heatTransfer = SorpLibCell.heatTransfer.alphaA -
    TILCell.heatTransfer.alphaA
    "Difference of calculated heat transfer";
  Real diff_pressureDrop = SorpLibCell.pressureDrop.pressureDrop -
    TILCell.pressureDrop.pressureDrop
    "Difference of calculated pressure drop";

equation
  //
  // Connections
  //
  connect(boundary_inlet1.port,SorpLibCell. portA) annotation (Line(
      points={{-40,40},{-7,40}},
      color={0,170,238},
      thickness=0.5));
  connect(SorpLibCell.portB, boundary_outlet1.port) annotation (Line(
      points={{5,40},{40,40}},
      color={0,170,238},
      thickness=0.5));
  connect(heatBoundary1.heatPort,SorpLibCell. heatPort) annotation (Line(
      points={{0,60},{0,46}},
      color={204,0,0},
      thickness=0.5));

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

  connect(m_flow_input.y, boundary_inlet1.m_flow_in) annotation (Line(points={{-69,
          0},{-60,0},{-60,42},{-44,42}}, color={0,0,127}));
  connect(m_flow_input.y, boundary_inlet2.m_flow_in) annotation (Line(points={{-69,
          0},{-60,0},{-60,-38},{-44,-38}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=1000));
end Test_LiquidCell_TIL_NotSteadyNotSteady_VariableMFlow;
