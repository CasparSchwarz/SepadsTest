within TransHeat.Components.Cells.Tester;
model Test_WorkingPairCell_Gas
  "Model to test working pair cells using gas media models"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare  TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1, redeclare
      Media.TILMediaDefinition.Gas.TILMedia_H2O gasType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  WorkingPair.WorkingPairCell workingPairCell(
    m_sorbent=5,
    xInitial=0.25,
    steadyStateContinuity=false,
    use_state_pT=true,
    redeclare model WorkingPair =
        Media.WorkingPair.WillBeRemovedSoon.H2O_Zeolite5A_Wang (type_isotherm=
            TransHeat.Internals.Types.Isotherm.Inverse),
    nPorts_B=1) "Working pair cell"
    annotation (Placement(transformation(extent={{-10,30},{10,50}})));

  WorkingPair.WorkingPairCell_Gas workingPairCell1(
    m_sorbent=5,
    xInitial=0.25,
    steadyStateContinuity=false,
    redeclare model WorkingPair =
        Media.WorkingPair.WillBeRemovedSoon.H2O_Zeolite5A_Wang_Gas (
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse))
    "Working pair cell"
    annotation (Placement(transformation(extent={{-10,-70},{10,-50}})));

protected
  HeatTransfers.HeatTransfer heatTransfer1(
    redeclare model HeatTransfer =
      HeatTransfers.HeatTransferPhenomena.ConstantAlphaA(constantAlphaA=100))
    "Heat transfer model for working pair cell"
    annotation (Placement(transformation(extent={{-10,-6},{10,6}},rotation=270,origin={0,64})));

  HeatTransfers.HeatTransfer heatTransfer2(
    redeclare model HeatTransfer =
      HeatTransfers.HeatTransferPhenomena.ConstantAlphaA(constantAlphaA=100))
    "Heat transfer model for working pair cell"
    annotation (Placement(transformation(extent={{-10,-6},{10,6}},rotation=270,origin={0,-36})));

  Modelica.Blocks.Sources.Step stepVLEBoundary1(
    height=-0.003,
    offset=0.003,
    startTime=200)
    "Step for input mass flow rate"
    annotation (Placement(transformation(extent={{-75,37},{-65,47}})));

  Modelica.Blocks.Sources.Step stepVLEBoundary2(
    height=-0.003,
    offset=0.003,
    startTime=200)
    "Step for input mass flow rate"
    annotation (Placement(transformation(extent={{-75,-63},{-65,-53}})));

  //
  // Definition of boundaries
  //
protected
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryA1(
    use_massFlowRateInput=true, streamVariablesInputType="T",
    TFixed=353.15)
    "VLE boundary at working cell port A"
    annotation(Placement(transformation(extent={{-44,30},{-36,50}})));
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryB1(
      streamVariablesInputType="h")
    "VLE boundary at working cell port B"
    annotation(Placement(transformation(extent={{36,30},{44,50}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
    Q_flowFixed=25,
    boundaryType="T",
    TFixed=433.15)
    "Heat boundary for working pair cell"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,80})));

  TIL.GasComponents.Boundaries.Boundary boundaryA2(
    use_massFlowRateInput=true, streamVariablesInputType="T",
    TFixed=353.15)
    "VLE boundary at working cell port A"
    annotation(Placement(transformation(extent={{-44,-70},{-36,-50}})));
  TIL.GasComponents.Boundaries.Boundary boundaryB2(streamVariablesInputType=
       "h")
    "VLE boundary at working cell port B"
    annotation(Placement(transformation(extent={{36,-70},{44,-50}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(
    Q_flowFixed=25,
    boundaryType="T",
    TFixed=433.15)
    "Heat boundary for working pair cell"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-20})));

equation
  //
  // Connections
  //
  connect(heatBoundary1.heatPort, heatTransfer1.heatPortA[1]) annotation (Line(
      points={{0,80},{0,74}},
      color={204,0,0},
      thickness=0.5));
  connect(boundaryA1.port, workingPairCell.vlePortA) annotation (Line(
      points={{-40,40},{-7,40}},
      color={153,204,0},
      thickness=0.5));
  connect(boundaryB1.port, workingPairCell.vlePortB[1]) annotation (Line(
      points={{40,40},{5,40}},
      color={153,204,0},
      thickness=0.5));
  connect(heatTransfer1.heatPortB[1], workingPairCell.heatPortB) annotation (
      Line(
      points={{0,54},{0,46}},
      color={204,0,0},
      thickness=0.5));
  connect(stepVLEBoundary1.y, boundaryA1.m_flow_in) annotation (Line(points={{-64.5,
          42},{-44,42}},                 color={0,0,127}));
  connect(heatBoundary2.heatPort,heatTransfer2. heatPortA[1]) annotation (Line(
      points={{0,-20},{0,-26}},
      color={204,0,0},
      thickness=0.5));
  connect(stepVLEBoundary2.y,boundaryA2. m_flow_in) annotation (Line(points={{-64.5,
          -58},{-44,-58}},               color={0,0,127}));
  connect(boundaryA2.port, workingPairCell1.gasPortA) annotation (Line(
      points={{-40,-60},{-7,-60}},
      color={255,153,0},
      thickness=0.5));
  connect(workingPairCell1.gasPortB, boundaryB2.port) annotation (Line(
      points={{5,-60},{40,-60}},
      color={255,153,0},
      thickness=0.5));
  connect(heatTransfer2.heatPortB[1], workingPairCell1.heatPortB)
    annotation (Line(
      points={{0,-46},{0,-54}},
      color={204,0,0},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (experiment(StopTime=1000));
end Test_WorkingPairCell_Gas;
