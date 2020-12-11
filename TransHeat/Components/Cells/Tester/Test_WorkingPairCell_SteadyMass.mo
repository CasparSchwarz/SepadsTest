within TransHeat.Components.Cells.Tester;
model Test_WorkingPairCell_SteadyMass "Model to test working pair cells"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(
    redeclare  TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  WorkingPair.WorkingPairCell workingPairCell(
    m_sorbent=5,
    xInitial=0.25,
    use_state_pT=false,
    redeclare model WorkingPair =
        Media.WorkingPair.WillBeRemovedSoon.H2O_AQSOAZ02_Goldsworthy (
          type_isotherm=Internals.Types.Isotherm.Classical,
          type_AdsorptionEnthalpy=Internals.Types.AdsorptionEnthalpy.Bonding),
    steadyStateContinuity=true,
    nPorts_B=1) "Working pair cell"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

protected
  HeatTransfers.HeatTransfer heatTransfer1(
    redeclare model HeatTransfer =
      HeatTransfers.HeatTransferPhenomena.ConstantAlphaA(constantAlphaA=100))
    "Heat transfer model for working pair cell"
    annotation (Placement(transformation(extent={{-10,-6},{10,6}},rotation=270,origin={0,24})));

  Modelica.Blocks.Sources.Step stepVLEBoundary1(
    height=-0.003,
    offset=0.003,
    startTime=200)
    "Step for input mass flow rate"
    annotation (Placement(transformation(extent={{-75,-3},{-65,7}})));

  //
  // Definition of boundaries
  //
protected
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryA1(
    use_massFlowRateInput=true)
    "VLE boundary at working cell port A"
    annotation(Placement(transformation(extent={{-44,-10},{-36,10}})));
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryB1(
    hFixed=2538000)
    "VLE boundary at working cell port B"
    annotation(Placement(transformation(extent={{36,-10},{44,10}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
    Q_flowFixed=25,
    boundaryType="T",
    TFixed=433.15)
    "Heat boundary for working pair cell"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,40})));

equation
  //
  // Connections
  //
  connect(heatBoundary1.heatPort, heatTransfer1.heatPortA[1]) annotation (Line(
      points={{0,40},{0,34}},
      color={204,0,0},
      thickness=0.5));
  connect(boundaryA1.port, workingPairCell.vlePortA) annotation (Line(
      points={{-40,0},{-7,0}},
      color={153,204,0},
      thickness=0.5));
  connect(boundaryB1.port, workingPairCell.vlePortB[1]) annotation (Line(
      points={{40,0},{5,0}},
      color={153,204,0},
      thickness=0.5));
  connect(heatTransfer1.heatPortB[1], workingPairCell.heatPortB) annotation (
      Line(
      points={{0,14},{0,6}},
      color={204,0,0},
      thickness=0.5));
  connect(stepVLEBoundary1.y, boundaryA1.m_flow_in) annotation (Line(points={{-64.5,2},
          {-44,2}},                      color={0,0,127}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=1000));
end Test_WorkingPairCell_SteadyMass;
