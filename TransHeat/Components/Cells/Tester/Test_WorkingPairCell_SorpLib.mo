within TransHeat.Components.Cells.Tester;
model Test_WorkingPairCell_SorpLib
  "Model to test working pair cells"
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
        Media.WorkingPair.SingleComponent.H2O_AQSOAZ02_Goldsworthy (
          type_AdsorptionEnthalpy=Internals.Types.AdsorptionEnthalpy.Bonding,
          type_isotherm=TransHeat.Internals.Types.Isotherm.Inverse),
    nPorts_B=1)
    "Working pair cell"
    annotation (Placement(transformation(extent={{-10,40},{10,60}})));

  SorpLib.Components.Cells.Adsorbent.Adsorbent SorpLibWorkingPair(
    redeclare model AdsorbentAdsorbateModel =
        SorpLib.Media.AdsorbentAdsorbate.AQSOAZ02WaterGoldsworthy,
    includeDefaultSummary=false,
    massAdsorbent=5,
    xInitial=0.25,
    abortion=SorpLib.Internals.Types.Abortion.Off,
    TInitial=298.15,
    characteristicCurve=SorpLib.Internals.Types.CharacteristicCurve.Inverse)
    "Working pair cell"
    annotation (Placement(transformation(extent={{-8,-60},{12,-40}})));

protected
  Modelica.Blocks.Sources.Step stepVLEBoundary1(
    height=-0.003,
    offset=0.003,
    startTime=200)
    "Step for input mass flow rate"
    annotation (Placement(transformation(extent={{-75,-5},{-65,5}})));

  SorpLib.Components.HeatTransfer.HeatTransfer heatTransfer2(
    redeclare model HeatTransfer =
        SorpLib.Components.HeatTransfer.HeatTransferPhenomena.ConstantAlphaA (
          constantAlphaA=100)) "Heat transfer model for working pair cell"
    annotation (Placement(transformation(extent={{-8,-4},{8,4}},rotation=270,origin={0,-26})));

  HeatTransfers.HeatTransfer heatTransfer1(
    redeclare model HeatTransfer =
      HeatTransfers.HeatTransferPhenomena.ConstantAlphaA(constantAlphaA=100))
    "Heat transfer model for working pair cell"
    annotation (Placement(transformation(extent={{-10,-6},{10,6}},rotation=270,origin={0,74})));

  //
  // Definition of boundaries
  //
protected
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryA1(
    use_massFlowRateInput=true) "VLE boundary at working cell port A"
    annotation(Placement(transformation(extent={{-44,40},{-36,60}})));
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryB1(
    hFixed=2538000) "VLE boundary at working cell port B"
    annotation(Placement(transformation(extent={{36,40},{44,60}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(
    Q_flowFixed=25,
    boundaryType="T",
    TFixed=433.15)
    "Heat boundary for working pair cell"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,90})));

  TIL.VLEFluidComponents.Boundaries.Boundary boundaryA2(
    use_massFlowRateInput=true) "VLE boundary at working cell port A"
    annotation(Placement(transformation(extent={{-44,-60},{-36,-40}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(
    Q_flowFixed=25,
    boundaryType="T",
    TFixed=433.15)
    "Heat boundary for working pair cell"
    annotation(Placement(transformation(extent={{-4,-6},{4,6}},rotation=90,origin={0,-10})));
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryB2(
    hFixed=2538000)
    "VLE boundary at working cell port B"
    annotation(Placement(transformation(extent={{36,-60},{44,-40}})));

  //
  // Definition of variables
  //
public
  Real diff_p = workingPairCell.p - SorpLibWorkingPair.p
    "Difference of equilibrium pressure";
  Real diff_T = workingPairCell.T - SorpLibWorkingPair.T
    "Difference of equilibrium temperature";
  Real diff_x = workingPairCell.x - SorpLibWorkingPair.x
    "Difference of equilibrium loading";

equation
  //
  // Connections
  //
  connect(heatBoundary1.heatPort, heatTransfer1.heatPortA[1]) annotation (Line(
      points={{0,90},{0,84}},
      color={204,0,0},
      thickness=0.5));
  connect(boundaryA1.port, workingPairCell.vlePortA) annotation (Line(
      points={{-40,50},{-7,50}},
      color={153,204,0},
      thickness=0.5));
  connect(boundaryB1.port, workingPairCell.vlePortB[1]) annotation (Line(
      points={{40,50},{5,50}},
      color={153,204,0},
      thickness=0.5));
  connect(boundaryA2.port, SorpLibWorkingPair.vlePortA) annotation (Line(
      points={{-40,-50},{-5.2,-50}},
      color={153,204,0},
      thickness=0.5));
  connect(heatTransfer1.heatPortB[1], workingPairCell.heatPortB) annotation (
      Line(
      points={{0,64},{0,56}},
      color={204,0,0},
      thickness=0.5));
  connect(boundaryB2.port, SorpLibWorkingPair.vlePortB) annotation (Line(
      points={{40,-50},{9.2,-50}},
      color={153,204,0},
      thickness=0.5));
  connect(stepVLEBoundary1.y, boundaryA1.m_flow_in) annotation (Line(points={{-64.5,
          0},{-60,0},{-60,52},{-44,52}}, color={0,0,127}));
  connect(stepVLEBoundary1.y, boundaryA2.m_flow_in) annotation (Line(points={{-64.5,
          0},{-60,0},{-60,-48},{-44,-48}}, color={0,0,127}));
  connect(heatBoundary2.heatPort, heatTransfer2.heatPortA) annotation (Line(
      points={{0,-10},{0,-18}},
      color={204,0,0},
      thickness=0.5));
  connect(heatTransfer2.heatPortB[1], SorpLibWorkingPair.heatPortB) annotation (
     Line(
      points={{0,-34},{2,-34},{2,-44}},
      color={204,0,0},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (experiment(StopTime=1000));
end Test_WorkingPairCell_SorpLib;
