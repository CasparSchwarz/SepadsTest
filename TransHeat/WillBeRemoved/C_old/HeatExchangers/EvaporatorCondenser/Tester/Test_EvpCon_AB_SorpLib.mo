within TransHeat.WillBeRemoved.C_old.HeatExchangers.EvaporatorCondenser.Tester;
model Test_EvpCon_AB_SorpLib
  "Model to test evaporator/condenser model with equal discretisation"
  extends Modelica.Icons.Example;

  //
  // Definition of system information manager
  //
  inner TIL.SystemInformationManager sim(redeclare
    TILMedia.LiquidTypes.TILMedia_Water liquidType1, redeclare
      TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));

  //
  // Definition of models
  //
  VariableDisrectisation EvpCon(
    redeclare model WallMaterial = TILMedia.SolidTypes.TILMedia_Aluminum,
    redeclare model HeatTransferModel_WE =
        Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR (constantR=1e12),
    nCells_liquid=20,
    nCells_wall=20,
    evpConGeometry(length=10),
    redeclare model PressureDropModel =
        Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop,
    redeclare model VLESideHeatTransferModel =
        HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (constantAlphaA=250),
    balancingWallElement=TransHeat.Internals.Types.BalancingWallElement.NSandWE,
    redeclare model TubeSideHeatTransferModel =
        Liquid.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaA,
    redeclare model HeatTransferModel_NS =
        Liquid.TransportPhenomena.HeatTransfer.Wall.LambdaCircular_GeometryBased,
    TInitial_wallCell1=303.15,
    TInitial_wallCellN=303.15,
    TInitial_liquidCell1=283.15,
    TInitial_liquidCellN=283.15,
    steadyStateContinuity=true)
    "Model of a tube using finite volume approach for balancing"
    annotation (Placement(transformation(extent={{-10,44},{10,56}})));

  SorpLib.Components.EvpCond.EvpCond EvpCon_SorpLib(
    redeclare model TubeSideHeatTransferModel =
        TIL.LiquidComponents.Tubes.TransportPhenomena.HeatTransfer.ConstantAlphaA
        (constantAlphaA=25),
    nCells=20,
    enableCasing=false,
    redeclare record TubeGeometry =
        SorpLib.Components.EvpCond.Geometry.TubeGeometry (wallThickness=0.001,
          length=10),
    redeclare model WallMaterial_hx = TILMedia.SolidTypes.TILMedia_Aluminum,
    redeclare model VLESideHeatTransferModel =
        SorpLib.Components.HeatTransfer.HeatTransferPhenomena.ConstantAlphaA (
          constantAlphaA=250),
    includeDefaultSummary=false,
    generateEventsAtFlowReversal=false,
    hx_TInitialCell1(displayUnit="K") = 283.15,
    hx_TInitialCelln(displayUnit="K") = 283.15,
    hx_TInitialWall(displayUnit="K") = 303.15,
    freeVolume=0.005,
    basearea=0.03,
    dInitial=600,
    TInitial=298.15)
    "Model of a tube using finite volume approach for balancing"
    annotation (Placement(transformation(extent={{-10,-54},{10,-46}})));

  //
  // Definition of boundaries
  //
protected
  TIL.LiquidComponents.Boundaries.Boundary boundary_inlet1(
    boundaryType="m_flow",
     m_flowFixed=-0.001)
     "Boundary at inlet of fluid cell"
    annotation (Placement(transformation(extent={{-44,40},{-36,60}})));
  TIL.LiquidComponents.Boundaries.Boundary boundary_outlet1(
    boundaryType="p")
    "Boundary at outlet of fluid cell"
    annotation (Placement(transformation(extent={{36,40},{44,60}})));

  TIL.LiquidComponents.Boundaries.Boundary boundary_inlet2(
    boundaryType="m_flow",
     m_flowFixed=-0.001)
     "Boundary at inlet of fluid cell"
    annotation (Placement(transformation(extent={{-44,-60},{-36,-40}})));
  TIL.LiquidComponents.Boundaries.Boundary boundary_outlet2(
    boundaryType="p")
    "Boundary at outlet of fluid cell"
    annotation (Placement(transformation(extent={{36,-60},{44,-40}})));

equation
  //
  // Connections
  //
  connect(boundary_inlet1.port, EvpCon.portA) annotation (Line(
      points={{-40,50},{-10,50}},
      color={0,170,238},
      thickness=0.5));
  connect(EvpCon.portB, boundary_outlet1.port) annotation (Line(
      points={{10,50},{40,50}},
      color={0,170,238},
      thickness=0.5));
  connect(EvpCon_SorpLib.liquidPortA, boundary_inlet2.port) annotation (Line(
      points={{-10,-51},{-24,-51},{-24,-50},{-40,-50}},
      color={0,170,238},
      thickness=0.5));
  connect(EvpCon_SorpLib.liquidPortB, boundary_outlet2.port) annotation (Line(
      points={{10,-51},{24,-51},{24,-50},{40,-50}},
      color={0,170,238},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (experiment(StopTime=1000));
end Test_EvpCon_AB_SorpLib;
