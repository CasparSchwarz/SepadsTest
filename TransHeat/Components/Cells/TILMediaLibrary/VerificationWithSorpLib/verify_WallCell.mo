within TransHeat.Components.Cells.TILMediaLibrary.VerificationWithSorpLib;
model verify_WallCell
  "Compare wall cell with wall cell implemented in original SorpLib"
  extends Modelica.Icons.Example;
  WallCell wallCell_TH(
    balancingWallElement=TransHeat.Internals.Types.BalancingWallElement.NoResistances,

    redeclare model HeatTransferModel_NS =
        TransportPhenomena.HeatTransfer.Wall.ConstantR (constantR=1e12),
    redeclare model HeatTransferModel_WE =
        TransportPhenomena.HeatTransfer.Wall.ConstantR (constantR=1e12),
    TInitial=323.15) "Wall cell implemented in library TransHeat"
    annotation (Placement(transformation(extent={{-10,40},{10,60}})));
  Boundaries.Thermal.HeatSource heatSource(boundaryType=TransHeat.Internals.Types.BoundaryThermal.HeatFlow)
    annotation (Placement(transformation(extent={{-50,40},{-30,60}})));
  Boundaries.Thermal.HeatSource heatSource1(boundaryType=TransHeat.Internals.Types.BoundaryThermal.HeatFlow,
      Q_flow=-250)
    annotation (Placement(transformation(extent={{30,40},{50,60}})));
  Boundaries.Thermal.HeatSource heatSource2(boundaryType=TransHeat.Internals.Types.BoundaryThermal.HeatFlow,
      Q_flow=75) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,80})));
  Boundaries.Thermal.HeatSource heatSource3(boundaryType=TransHeat.Internals.Types.BoundaryThermal.HeatFlow,
      Q_flow=-25) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,20})));
  SorpLib.Components.Cells.Wall.Wall wallCell_SorpLib(
    redeclare model WallMaterial = TILMedia.SolidTypes.TILMedia_Aluminum,
    volume=wallCell_TH.cellGeometry.volume,
    TInitial=wallCell_TH.TInitial) "Wall cell implemented in library SorpLib"
    annotation (Placement(transformation(extent={{-8,-54},{8,-46}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary(boundaryType="Q_flow",
      Q_flowFixed=25)
    annotation (Placement(transformation(extent={{-44,-56},{-36,-44}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1(boundaryType="Q_flow",
      Q_flowFixed=-250)
    annotation (Placement(transformation(extent={{36,-56},{44,-44}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2(boundaryType="Q_flow",
      Q_flowFixed=-25) annotation (Placement(transformation(
        extent={{-4,-6},{4,6}},
        rotation=90,
        origin={0,-80})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary3(boundaryType="Q_flow",
      Q_flowFixed=75) annotation (Placement(transformation(
        extent={{-4,-6},{4,6}},
        rotation=90,
        origin={0,-20})));
equation
  connect(heatSource.port, wallCell_TH.heatPort_W) annotation (Line(
      points={{-40,50},{-10,50}},
      color={238,46,47},
      thickness=1));
  connect(wallCell_TH.heatPort_E, heatSource1.port) annotation (Line(
      points={{10,50},{40,50}},
      color={238,46,47},
      thickness=1));
  connect(wallCell_TH.heatPort_N, heatSource2.port) annotation (Line(
      points={{0,60},{0,80}},
      color={238,46,47},
      thickness=1));
  connect(wallCell_TH.heatPort_S, heatSource3.port) annotation (Line(
      points={{0,40},{0,20}},
      color={238,46,47},
      thickness=1));
  connect(heatBoundary.heatPort, wallCell_SorpLib.heatPortD) annotation (Line(
      points={{-40,-50},{-7.8,-50}},
      color={204,0,0},
      thickness=0.5));
  connect(wallCell_SorpLib.heatPortC, heatBoundary1.heatPort) annotation (Line(
      points={{7.8,-50},{40,-50}},
      color={204,0,0},
      thickness=0.5));
  connect(heatBoundary2.heatPort, wallCell_SorpLib.heatPortA) annotation (Line(
      points={{0,-80},{0,-54}},
      color={204,0,0},
      thickness=0.5));
  connect(heatBoundary3.heatPort, wallCell_SorpLib.heatPortB) annotation (Line(
      points={{0,-20},{0,-46.2}},
      color={204,0,0},
      thickness=0.5));
end verify_WallCell;
