within TransHeat.WillBeRemoved.C_old.HeatExchangers.EvaporatorCondenser.Tester;
model Test_EvpCon_BA_LiqVap_SorpLib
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
    steadyStateContinuity=true,
    nPorts_Vapour=1,
    nPorts_Liquid=1)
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
    TInitial=298.15,
    nports=1,
    kports=1)
    "Model of a tube using finite volume approach for balancing"
    annotation (Placement(transformation(extent={{-10,-54},{10,-46}})));

protected
  Modelica.Blocks.Sources.Step stepVLEBounday_vapour1(
    height=-0.001,
    offset=0.001,
    startTime=50)
    "Vapour boundary"
    annotation (Placement(transformation(extent={{-6,-6},{6,6}},
        rotation=270,origin={0,90})));
  Modelica.Blocks.Sources.Step stepVLEBounday_liquid1(
    height=0.001,
    offset=-0.001,
    startTime=100)
    "Liquid boundary"
    annotation (Placement(transformation(extent={{-6,-6},{6,6}},
        rotation=90,origin={0,10})));

  Modelica.Blocks.Sources.Step stepVLEBounday_vapour2(
    height=-0.001,
    offset=0.001,
    startTime=50)
    "Vapour boundary"
    annotation (Placement(transformation(extent={{-6,-6},{6,6}},
        rotation=270,origin={0,-10})));
  Modelica.Blocks.Sources.Step stepVLEBounday_liquid2(
    height=0.001,
    offset=-0.001,
    startTime=100)
    "Liquid boundary"
    annotation (Placement(transformation(extent={{-6,-6},{6,6}},
        rotation=90,origin={0,-90})));

  //
  // Definition of boundaries
  //
protected
  TIL.LiquidComponents.Boundaries.Boundary boundary_inlet1(
    boundaryType="m_flow", m_flowFixed=0.001)
     "Boundary at inlet of fluid cell"
    annotation (Placement(transformation(extent={{-44,40},{-36,60}})));
  TIL.LiquidComponents.Boundaries.Boundary boundary_outlet1(
    boundaryType="p", TFixed=328.15)
    "Boundary at outlet of fluid cell"
    annotation (Placement(transformation(extent={{36,40},{44,60}})));

  TIL.LiquidComponents.Boundaries.Boundary boundary_inlet2(
    boundaryType="m_flow", m_flowFixed=0.001)
     "Boundary at inlet of fluid cell"
    annotation (Placement(transformation(extent={{-44,-60},{-36,-40}})));
  TIL.LiquidComponents.Boundaries.Boundary boundary_outlet2(
    boundaryType="p", TFixed=328.15)
    "Boundary at outlet of fluid cell"
    annotation (Placement(transformation(extent={{36,-60},{44,-40}})));

  TIL.VLEFluidComponents.Boundaries.Boundary boundaryA1(
    use_massFlowRateInput=true,
    streamVariablesInputType="h")
    "VLE boundary at working cell port A"
    annotation(Placement(transformation(extent={{-4,-10},{4,10}},
        rotation=90,
        origin={0,30})));
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryB1(
      streamVariablesInputType="h",
      use_massFlowRateInput=true)
    "VLE boundary at working cell port B"
    annotation(Placement(transformation(extent={{4,-10},{-4,10}},
        rotation=90,
        origin={0,70})));
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryA2(
    use_massFlowRateInput=true,
    streamVariablesInputType="h")
    "VLE boundary at working cell port A"
    annotation(Placement(transformation(extent={{-4,-10},{4,10}},
        rotation=90,
        origin={0,-70})));
  TIL.VLEFluidComponents.Boundaries.Boundary boundaryB2(
      streamVariablesInputType="h",
      use_massFlowRateInput=true)
    "VLE boundary at working cell port B"
    annotation(Placement(transformation(extent={{4,-10},{-4,10}},
        rotation=90,
        origin={0,-30})));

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
  connect(stepVLEBounday_liquid2.y, boundaryA2.m_flow_in) annotation (Line(
        points={{0,-83.4},{0,-78},{-2,-78},{-2,-74}}, color={0,0,127}));
  connect(boundaryB2.m_flow_in, stepVLEBounday_vapour2.y) annotation (Line(
        points={{-2,-26},{-2,-22},{0,-22},{0,-16.6}}, color={0,0,127}));
  connect(stepVLEBounday_liquid1.y, boundaryA1.m_flow_in) annotation (Line(
        points={{0,16.6},{0,22},{-2,22},{-2,26}}, color={0,0,127}));
  connect(stepVLEBounday_vapour1.y, boundaryB1.m_flow_in) annotation (Line(
        points={{0,83.4},{0,80},{-2,80},{-2,74}}, color={0,0,127}));
  connect(boundaryB1.port, EvpCon.vlePortVapour[1]) annotation (Line(
      points={{0,70},{0,56}},
      color={153,204,0},
      thickness=0.5));
  connect(EvpCon.vlePortLiquid[1], boundaryA1.port) annotation (Line(
      points={{0,44},{0,30}},
      color={153,204,0},
      thickness=0.5));
  connect(boundaryB2.port, EvpCon_SorpLib.vlePort_vapour[1]) annotation (Line(
      points={{0,-30},{0,-46.2}},
      color={153,204,0},
      thickness=0.5));
  connect(EvpCon_SorpLib.vlePort_liquid[1], boundaryA2.port) annotation (Line(
      points={{0,-53.8},{0,-70}},
      color={153,204,0},
      thickness=0.5));

  //
  // Annotations
  //
  annotation (experiment(StopTime=500));
end Test_EvpCon_BA_LiqVap_SorpLib;
