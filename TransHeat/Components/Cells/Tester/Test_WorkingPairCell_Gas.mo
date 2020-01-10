within TransHeat.Components.Cells.Tester;
model Test_WorkingPairCell_Gas
  "Model to test working pair cells using gas media models"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare  TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1,
      redeclare Media.TILMediaDefinitions.Gases.TILMedia_H2O gasType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  Modelica.Blocks.Sources.Step stepVLEBoundary1(
    height=-0.003,
    offset=0.003,
    startTime=200)
    annotation (Placement(transformation(extent={{-75,41},{-65,51}})));

  WorkingPair.WorkingPairCell workingPairCell(
    m_sorbent=5,
    xInitial=0.25,
    steadyStateContinuity=false,
    use_state_pT=true,
    redeclare model WorkingPair =
        Media.WorkingPair.SingleComponent.H2O_Zeolite5A_Wang (type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse))
    "Working pair cell"
    annotation (Placement(transformation(extent={{-10,34},{10,54}})));

protected
  HeatTransfers.HeatTransfer heatTransfer1(
    redeclare model HeatTransfer =
      HeatTransfers.HeatTransferPhenomena.ConstantAlphaA(constantAlphaA=100))
    "Heat transfer model for working pair cell"
    annotation (Placement(transformation(extent={{-10,-6},{10,6}},rotation=270,origin={0,68})));

  //
  // Definition of boundaries
  //
protected
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryA1(
    use_massFlowRateInput=true, streamVariablesInputType="T",
    TFixed=353.15)
    "VLE boundary at working cell port A"
    annotation(Placement(transformation(extent={{-44,34},{-36,54}})));
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryB1(
      streamVariablesInputType="h")
    "VLE boundary at working cell port B"
    annotation(Placement(transformation(extent={{36,34},{44,54}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
    Q_flowFixed=25,
    boundaryType="T",
    TFixed=433.15)
    "Heat boundary for working pair cell"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,84})));

public
  Modelica.Blocks.Sources.Step stepVLEBoundary2(
    height=-0.003,
    offset=0.003,
    startTime=200)
    annotation (Placement(transformation(extent={{-75,-79},{-65,-69}})));
  WorkingPair.WorkingPairCell_Gas workingPairCell1(
    m_sorbent=5,
    xInitial=0.25,
    steadyStateContinuity=false,
    redeclare model WorkingPair =
        Media.WorkingPair.SingleComponent.H2O_Zeolite5A_Wang_Gas (
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse))
    "Working pair cell"
    annotation (Placement(transformation(extent={{-10,-86},{10,-66}})));
protected
  HeatTransfers.HeatTransfer heatTransfer2(
    redeclare model HeatTransfer =
      HeatTransfers.HeatTransferPhenomena.ConstantAlphaA(constantAlphaA=100))
    "Heat transfer model for working pair cell"
    annotation (Placement(transformation(extent={{-10,-6},{10,6}},rotation=270,origin={0,-52})));
protected
  TIL.GasComponents.Boundaries.Boundary boundaryA2(
    use_massFlowRateInput=true, streamVariablesInputType="T",
    TFixed=353.15)
    "VLE boundary at working cell port A"
    annotation(Placement(transformation(extent={{-44,-86},{-36,-66}})));
  TIL.GasComponents.Boundaries.Boundary boundaryB2(streamVariablesInputType=
       "h")
    "VLE boundary at working cell port B"
    annotation(Placement(transformation(extent={{36,-86},{44,-66}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(
    Q_flowFixed=25,
    boundaryType="T",
    TFixed=433.15)
    "Heat boundary for working pair cell"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-36})));
public
  Modelica.Blocks.Sources.Step stepVLEBoundary3(
    height=-0.003,
    offset=0.003,
    startTime=200)
    annotation (Placement(transformation(extent={{-75,-19},{-65,-9}})));
  WorkingPair.WorkingPairCell workingPairCell2(
    m_sorbent=5,
    xInitial=0.25,
    steadyStateContinuity=false,
    use_state_pT=true,
    redeclare model WorkingPair =
        Media.WorkingPair.Testing.H2O_Zeolite5A_Wang_Test (type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse))
    "Working pair cell"
    annotation (Placement(transformation(extent={{-10,-26},{10,-6}})));
protected
  HeatTransfers.HeatTransfer heatTransfer3(
    redeclare model HeatTransfer =
      HeatTransfers.HeatTransferPhenomena.ConstantAlphaA(constantAlphaA=100))
    "Heat transfer model for working pair cell"
    annotation (Placement(transformation(extent={{-10,-6},{10,6}},rotation=270,origin={0,8})));
protected
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryA3(
    use_massFlowRateInput=true, streamVariablesInputType="T",
    TFixed=353.15)
    "VLE boundary at working cell port A"
    annotation(Placement(transformation(extent={{-44,-26},{-36,-6}})));
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryB3(
      streamVariablesInputType="h")
    "VLE boundary at working cell port B"
    annotation(Placement(transformation(extent={{36,-26},{44,-6}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary3(
    Q_flowFixed=25,
    boundaryType="T",
    TFixed=433.15)
    "Heat boundary for working pair cell"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,24})));

equation
  //
  // Connections
  //
  connect(heatBoundary1.heatPort, heatTransfer1.heatPortA[1]) annotation (Line(
      points={{0,84},{0,78}},
      color={204,0,0},
      thickness=0.5));
  connect(boundaryA1.port, workingPairCell.vlePortA) annotation (Line(
      points={{-40,44},{-7,44}},
      color={153,204,0},
      thickness=0.5));
  connect(boundaryB1.port, workingPairCell.vlePortB) annotation (Line(
      points={{40,44},{5,44}},
      color={153,204,0},
      thickness=0.5));
  connect(heatTransfer1.heatPortB[1], workingPairCell.heatPortB) annotation (
      Line(
      points={{0,58},{0,50}},
      color={204,0,0},
      thickness=0.5));
  connect(stepVLEBoundary1.y, boundaryA1.m_flow_in) annotation (Line(points={{-64.5,
          46},{-44,46}},                 color={0,0,127}));

  //
  // Annotations
  //
  connect(heatBoundary2.heatPort,heatTransfer2. heatPortA[1]) annotation (Line(
      points={{0,-36},{0,-42}},
      color={204,0,0},
      thickness=0.5));
  connect(stepVLEBoundary2.y,boundaryA2. m_flow_in) annotation (Line(points={{-64.5,
          -74},{-44,-74}},               color={0,0,127}));
  connect(boundaryA2.port, workingPairCell1.gasPortA) annotation (Line(
      points={{-40,-76},{-7,-76}},
      color={255,153,0},
      thickness=0.5));
  connect(workingPairCell1.gasPortB, boundaryB2.port) annotation (Line(
      points={{5,-76},{40,-76}},
      color={255,153,0},
      thickness=0.5));
  connect(heatTransfer2.heatPortB[1], workingPairCell1.heatPortB)
    annotation (Line(
      points={{0,-62},{0,-70}},
      color={204,0,0},
      thickness=0.5));
  connect(heatBoundary3.heatPort,heatTransfer3. heatPortA[1]) annotation (Line(
      points={{0,24},{0,18}},
      color={204,0,0},
      thickness=0.5));
  connect(boundaryA3.port, workingPairCell2.vlePortA) annotation (Line(
      points={{-40,-16},{-7,-16}},
      color={153,204,0},
      thickness=0.5));
  connect(boundaryB3.port, workingPairCell2.vlePortB) annotation (Line(
      points={{40,-16},{5,-16}},
      color={153,204,0},
      thickness=0.5));
  connect(heatTransfer3.heatPortB[1], workingPairCell2.heatPortB) annotation (
      Line(
      points={{0,-2},{0,-10}},
      color={204,0,0},
      thickness=0.5));
  connect(stepVLEBoundary3.y,boundaryA3. m_flow_in) annotation (Line(points={{-64.5,
          -14},{-44,-14}},               color={0,0,127}));
  annotation (experiment(StopTime=1000));
end Test_WorkingPairCell_Gas;
