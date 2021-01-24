within TransHeat.Components.HeatExchangers.Liquid.Tester;
model Test_Tube_TIL_SameDiscretisation_BA
  "Model to test tube model with equal discretisation"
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
  ModelicaMediaLibrary.VariableDisrectisation SorpLibTube(
    redeclare model WallMaterial = TILMedia.SolidTypes.TILMedia_Aluminum,
    tubeGeometry(length=10),
    redeclare model TubeSideHeatTransferModel =
        TransHeat.Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaA,

    balancingWallElement=Internals.Types.BalancingWallElement.NSandWE,
    redeclare model HeatTransferModel_NS = WillBeRemoved.Gas.Wall.ConstantR,
    redeclare model HeatTransferModel_WE = WillBeRemoved.Gas.Wall.ConstantR (
          constantR=1e12),
    nCells_liquid=20,
    nCells_wall=20,
    TInitial_wallCell1=303.15,
    TInitial_wallCellN=303.15,
    TInitial_liquidCell1=283.15,
    TInitial_liquidCellN=283.15)
    "Model of a tube using finite volume approach for balancing"
    annotation (Placement(transformation(extent={{-10,40},{10,60}})));

  TIL.LiquidComponents.Tubes.Tube TILTube(
    tubeGeometry(wallThickness=0.001, length=10),
    redeclare model TubeSideHeatTransferModel =
        TIL.LiquidComponents.Tubes.TransportPhenomena.HeatTransfer.ConstantAlphaA
        (constantAlphaA=25),
    redeclare model WallMaterial = TILMedia.SolidTypes.TILMedia_Aluminum,
    enableHeatPorts=true,
    initLiquid="linearTemperatureDistribution",
    redeclare model WallHeatConductionModel =
        TIL.LiquidComponents.Tubes.TransportPhenomena.WallHeatTransfer.ConstantR
        (constantR=25),
    nCells=20,
    TInitialWall=303.15,
    TInitialLiquid_Cell1=283.15,
    TInitialLiquid_CellN=283.15)
    "Model of a tube using finite volume approach for balancing"
    annotation (Placement(transformation(extent={{-8,-52},{8,-48}})));

  //
  // Definition of boundaries
  //
protected
  TIL.LiquidComponents.Boundaries.Boundary boundary_inlet1(
    boundaryType="m_flow", m_flowFixed=0.001)
     "Boundary at inlet of fluid cell"
    annotation (Placement(transformation(extent={{-44,40},{-36,60}})));
  TIL.LiquidComponents.Boundaries.Boundary boundary_outlet1(
    boundaryType="p")
    "Boundary at outlet of fluid cell"
    annotation (Placement(transformation(extent={{36,40},{44,60}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1[20](
    Q_flowFixed=-100,
    boundaryType="T",
    TFixed=373.15) "Heat source boundary of fluid cell" annotation (
      Placement(transformation(
        extent={{-4,-6},{4,6}},
        rotation=90,
        origin={0,70})));

  TIL.LiquidComponents.Boundaries.Boundary boundary_inlet2(
    boundaryType="m_flow", m_flowFixed=0.001)
     "Boundary at inlet of fluid cell"
    annotation (Placement(transformation(extent={{-44,-60},{-36,-40}})));
  TIL.LiquidComponents.Boundaries.Boundary boundary_outlet2(
    boundaryType="p")
    "Boundary at outlet of fluid cell"
    annotation (Placement(transformation(extent={{36,-60},{44,-40}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2[20](
    Q_flowFixed=-100,
    boundaryType="T",
    TFixed=373.15) "Heat source boundary of fluid cell" annotation (
      Placement(transformation(
        extent={{-4,-6},{4,6}},
        rotation=90,
        origin={0,-40})));

equation
  //
  // Connections
  //
  connect(boundary_inlet1.port,SorpLibTube. portA) annotation (Line(
      points={{-40,50},{-10,50}},
      color={0,170,238},
      thickness=0.5));
  connect(SorpLibTube.portB, boundary_outlet1.port) annotation (Line(
      points={{10,50},{40,50}},
      color={0,170,238},
      thickness=0.5));
  connect(heatBoundary1.heatPort,SorpLibTube. heatPort) annotation (Line(
      points={{0,70},{0,55}},
      color={204,0,0},
      thickness=0.5));
  connect(boundary_inlet2.port, TILTube.portA) annotation (Line(
      points={{-40,-50},{-8,-50}},
      color={0,170,238},
      thickness=0.5));
  connect(TILTube.portB, boundary_outlet2.port) annotation (Line(
      points={{8,-50},{40,-50}},
      color={0,170,238},
      thickness=0.5));
  connect(heatBoundary2.heatPort, TILTube.heatPort) annotation (Line(
      points={{0,-40},{0,-48}},
      color={204,0,0},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (experiment(StopTime=1000));
end Test_Tube_TIL_SameDiscretisation_BA;
