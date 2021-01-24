within TransHeat.Components.HeatExchangers.Liquid.Tester;
model Test_Tube_FineteVolumePlugFlow_HeatTransfer_AB
  "Model to compare plug flow model with finite volume model"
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
  ModelicaMediaLibrary.VariableDisrectisation FiniteVolumeHX(
    redeclare model WallMaterial = TILMedia.SolidTypes.TILMedia_Aluminum,
    redeclare model HeatTransferModel_WE = WillBeRemoved.Gas.Wall.ConstantR (
          constantR=1e12),
    redeclare model PressureDropModel =
        TransHeat.Components.HeatExchangers.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,

    liquidType=sim.liquidType1,
    redeclare model TubeSideHeatTransferModel =
        TransHeat.Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaA
        (constantAlphaA=1500),
    fixed_startValues=true,
    redeclare model HeatTransferModel_NS = WillBeRemoved.Gas.Wall.ConstantR (
          constantR=1e12),
    balancingWallElement=TransHeat.Internals.Types.BalancingWallElement.NoResistances,

    nCells_wall=150,
    nCells_liquid=150,
    tubeGeometry(length=4.67),
    TInitial_wallCell1=323.15,
    TInitial_wallCellN=323.15,
    TInitial_liquidCell1=298.15,
    TInitial_liquidCellN=298.15,
    steadyStateContinuity=true)
    "Model of a tube using finite volume approach for balancing"
    annotation (Placement(transformation(extent={{-10,40},{10,60}})));

  PlugFlow PlugFlowHX(
    redeclare model WallMaterial = TILMedia.SolidTypes.TILMedia_Aluminum,
    calcPropertiesReference="dynamicInletOutlet",
    liquidType=sim.liquidType1,
    redeclare model TubeSideHeatTransferModel =
        TransHeat.Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaAPlugFlow
        (constantAlphaA=1500),
    redeclare model SorbentSideHeatTransferModel =
        TransHeat.Components.HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.ConstantAlphaAPlugFlow
        (constantAlphaA=1e12),
    TInitial_liquidInlet=298.15,
    TInitial_liquidOutlet=298.15,
    tubeGeometry(length=4.67)) "Model of a tube using plug-flow approach"
    annotation (Placement(transformation(extent={{-10,-58},{10,-42}})));

  Modelica.Blocks.Sources.Step stepInletTemperature(
    offset=25 + 273.15,
    startTime=500,
    height=125)    "Change of inlet temperature"
    annotation (Placement(transformation(extent={{-100,-10},{-80,10}})));

  //
  // Definition of boundaries
  //
protected
  TIL.LiquidComponents.Boundaries.Boundary boundary_inlet1(
    boundaryType="m_flow",
    use_massFlowRateInput=false,
    use_temperatureInput=true,
    m_flowFixed=-0.136)
     "Boundary at inlet of fluid cell"
    annotation (Placement(transformation(extent={{-44,40},{-36,60}})));
  TIL.LiquidComponents.Boundaries.Boundary boundary_outlet1(
    boundaryType="p")
    "Boundary at outlet of fluid cell"
    annotation (Placement(transformation(extent={{36,40},{44,60}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary1[150](
    Q_flowFixed=-100,
    boundaryType="T",
    TFixed=323.15) "Heat source boundary of fluid cell" annotation (Placement(
        transformation(
        extent={{-4,-6},{4,6}},
        rotation=90,
        origin={0,70})));

  TIL.LiquidComponents.Boundaries.Boundary boundary_inlet2(
    boundaryType="m_flow",
    use_temperatureInput=true,
    m_flowFixed=-0.136)
     "Boundary at inlet of fluid cell"
    annotation (Placement(transformation(extent={{-44,-60},{-36,-40}})));
  TIL.LiquidComponents.Boundaries.Boundary boundary_outlet2(
    boundaryType="p")
    "Boundary at outlet of fluid cell"
    annotation (Placement(transformation(extent={{36,-60},{44,-40}})));
  TIL.OtherComponents.Thermal.HeatBoundary heatBoundary2[1](
    Q_flowFixed=-100*100,
    boundaryType="T",
    TFixed=323.15) "Heat source boundary of fluid cell" annotation (Placement(
        transformation(
        extent={{-4,-6},{4,6}},
        rotation=90,
        origin={0,-40})));

  //
  // Definition of variables
  //
public
  Real Q_finVol(start=0, fixed=true)
    "Heat flow of finite-volume heat exchanger";
  Real Q_plugFlow(start=0, fixed=true)
    "Heat flow of plug-flow heat exchanger";

  Real AverageDifference = (Q_finVol-Q_plugFlow) / max(Q_finVol,1)
    "Average difference between heat exchanger approaches: Based on finite-volume
     approach";

equation
  //
  // Calculate heat flows
  //
  der(Q_finVol) = FiniteVolumeHX.portA.m_flow *
    (FiniteVolumeHX.liquidA.h-FiniteVolumeHX.liquidB.h)
    "Heat flow of finite-volume heat exchanger";
  der(Q_plugFlow) = PlugFlowHX.portA.m_flow *
    (PlugFlowHX.liquidA.h-PlugFlowHX.liquidB.h)
    "Heat flow of plug-flow heat exchanger";

  //
  // Connections
  //
  connect(boundary_inlet1.port, FiniteVolumeHX.portA) annotation (Line(
      points={{-40,50},{-10,50}},
      color={0,170,238},
      thickness=0.5));
  connect(FiniteVolumeHX.portB, boundary_outlet1.port) annotation (Line(
      points={{10,50},{40,50}},
      color={0,170,238},
      thickness=0.5));
  connect(boundary_inlet2.port, PlugFlowHX.portA) annotation (Line(
      points={{-40,-50},{-10,-50}},
      color={0,170,238},
      thickness=0.5));
  connect(PlugFlowHX.portB, boundary_outlet2.port) annotation (Line(
      points={{10,-50},{40,-50}},
      color={0,170,238},
      thickness=0.5));
  connect(heatBoundary1.heatPort, FiniteVolumeHX.heatPort) annotation (Line(
      points={{0,70},{0,55}},
      color={204,0,0},
      thickness=0.5));
  connect(heatBoundary2[1].heatPort, PlugFlowHX.heatPort) annotation (Line(
      points={{0,-40},{0,-46}},
      color={204,0,0},
      thickness=0.5));
  connect(stepInletTemperature.y, boundary_inlet1.T_in) annotation (Line(points=
         {{-79,0},{-60,0},{-60,48},{-44,48}}, color={0,0,127}));
  connect(stepInletTemperature.y, boundary_inlet2.T_in) annotation (Line(points=
         {{-79,0},{-60,0},{-60,-52},{-44,-52}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=1000));
end Test_Tube_FineteVolumePlugFlow_HeatTransfer_AB;
