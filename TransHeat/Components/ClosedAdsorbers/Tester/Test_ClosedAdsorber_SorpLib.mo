within TransHeat.Components.ClosedAdsorbers.Tester;
model Test_ClosedAdsorber_SorpLib
  "Test and compare closed adsorber model with SorpLib model"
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
  ClosedAdsorber closedAdsorber(
    nCells_liquid=10,
    enableHeatPort=false,
    redeclare model WallMaterial = TILMedia.SolidTypes.TILMedia_Aluminum,
    xInitial=0.1,
    adsorberGeometry(length_hx=10),
    nCells_wall=10,
    redeclare model WorkingPairHeatTransfer =
        HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (constantAlphaA=100),

    redeclare model WallHeatTransferModel_WE =
        HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR (
          constantR=1e12),
    redeclare model PressureDropModel =
        HeatExchangers.Liquid.TransportPhenomena.PressureDrop.ZeroPressureDrop,

    redeclare model TubeSideHeatTransferModel =
        HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Liquid.SiederTate,

    redeclare model WorkingPair =
        Media.WorkingPair.WillBeRemovedSoon.H2O_AQSOAZ02_Goldsworthy (
          type_isotherm=Internals.Types.Isotherm.Classical),
    balancingWallElement=Internals.Types.BalancingWallElement.NSandWE,
    redeclare model WallHeatTransferModel_NS =
        HeatExchangers.Liquid.TransportPhenomena.HeatTransfer.Wall.ConstantR (
          constantR=100),
    nCells_sorbent=1,
    TInitial=303.15,
    TInitial_wallCell1=293.15,
    TInitial_wallCellN=293.15,
    TInitial_liquidCell1=293.15,
    TInitial_liquidCellN=293.15) "Model of closed adsorber"
    annotation (Placement(transformation(extent={{-60,-10},{-40,10}})));

  SorpLib.Components.ClosedAdsorber.Adsorber adsorber(
    enableCasing=false,
    enableHeatPort=false,
    redeclare model WallMaterial_hx = TILMedia.SolidTypes.TILMedia_Aluminum,
    redeclare record TubeGeometry =
        SorpLib.Components.ClosedAdsorber.Geometry.TubeGeometry (wallThickness=0.001,
          length=10),
    nCells=10,
    massAdsorbent=2.5,
    redeclare model AdsorbentAdsorbateModel =
        SorpLib.Media.AdsorbentAdsorbate.AQSOAZ02WaterGoldsworthy,
    redeclare model PressureDropModel =
      TIL.LiquidComponents.Tubes.TransportPhenomena.PressureDrop.ZeroPressureDrop,
    redeclare model HeatTransferModel_HX =
        SorpLib.Components.HeatTransfer.HeatTransferPhenomena.ConstantAlphaA (
          constantAlphaA=100),
    redeclare model TubeSideHeatTransferModel =
      SorpLib.Internals.AdditionalTransferPhenomena.HeatTransfer_insideTube.SiederTate,
    includeDefaultSummary=false,
    xInitial=0.1,
  characteristicCurve=SorpLib.Internals.Types.CharacteristicCurve.Classical,
  TInitial=303.15,
  hx_TInitialCell1=293.15,
  hx_TInitialCelln=293.15,
  hx_TInitialWall=293.15,
  TInitialCasing=303.15,
  heatexchanger(redeclare model WallHeatConductionModel =
        TIL.LiquidComponents.Tubes.TransportPhenomena.WallHeatTransfer.ConstantR
          (
         constantR=100)))
    "Model of closed adsorber"
    annotation (Placement(transformation(extent={{62,-12},{36,8}})));

  //
  // Definition of boundaries
  //
protected
  Modelica.Blocks.Sources.Step stepVLEBounday_vapour1(
    height=-0.001,
    offset=0.001,
    startTime=50)
    "Mass flow rate at vapour phase"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=270,origin={0,50})));
  Modelica.Blocks.Sources.Step stepVLEBounday_liquid1(
    height=0.001,
    offset=-0.001,
    startTime=100)
    "Mass flow rate at liquid phase"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=90,origin={0,-50})));

  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryA1(
    pFixed(displayUnit="kPa") = 15000,
    boundaryType="m_flow",
    use_massFlowRateInput=true)
    "Fluid boundary at port A"
    annotation(Placement(transformation(extent={{-4,-10},{4,10}},
        rotation=270,origin={-50,20})));
  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryB1(
    pFixed(displayUnit="kPa") = 15000,
    boundaryType="m_flow",
    use_massFlowRateInput=true,
    hFixed=2.5e6)
    "Fluid boundary at port B"
    annotation (Placement(transformation(extent={{-4,10},{4,-10}},
        rotation=90,origin={-50,-20})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryB1(
    boundaryType="p")
    "Fluid properties at liquid port B"
    annotation (Placement(transformation(extent={{-24,10},{-16,30}})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryA1(
    m_flowFixed=-0.1,
    TFixed=313.15)
    "Fluid properties at liquid port A"
    annotation (Placement(transformation(extent={{-24,-10},{-16,-30}})));

  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryB2(
    pFixed(displayUnit="kPa") = 15000,
    boundaryType="m_flow",
    use_massFlowRateInput=true,
    hFixed=2.5e6)
    "Fluid boundary at port B"
    annotation (Placement(transformation(extent={{-4,10},{4,-10}},
        rotation=90,origin={50,-24})));
  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryA2(
    pFixed(displayUnit="kPa") = 15000,
    boundaryType="m_flow",
    use_massFlowRateInput=true)
    "Fluid boundary at port A"
    annotation(Placement(transformation(extent={{-4,-10},{4,10}},
        rotation=270,origin={50,20})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryB2(
    boundaryType="p")
    "Fluid properties at liquid port B"
    annotation (Placement(transformation(extent={{16,10},{24,30}})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryA2(
    m_flowFixed=-0.1,
    TFixed=313.15)
    "Fluid properties at liquid port A"
    annotation (Placement(transformation(extent={{16,-10},{24,-30}})));

  //
  // Definition of variables
  //
public
  Modelica.SIunits.Pressure diff_p=
    closedAdsorber.workingPairCell[1].p - adsorber.adsorbent.p
    "Difference of equilibrium pressure";
  Modelica.SIunits.TemperatureDifference diff_T=
    closedAdsorber.workingPairCell[1].T - (adsorber.adsorbent.T)
    "Difference of equilibrium temperature";
  Real diff_x(unit="kg/kg")=
    closedAdsorber.workingPairCell[1].x - adsorber.adsorbent.x
    "Difference of equilibrium loading";

equation
  //
  // Connections
  //
  connect(vleBoundaryA1.port, closedAdsorber.vlePortA) annotation (Line(
      points={{-50,20},{-50,10}},
      color={153,204,0},
      thickness=0.5));
  connect(closedAdsorber.vlePortB, vleBoundaryB1.port) annotation (Line(
      points={{-50,-10},{-50,-20}},
      color={153,204,0},
      thickness=0.5));
  connect(liquidBoundaryB1.port, closedAdsorber.liquidPortB) annotation (Line(
      points={{-20,20},{-30,20},{-30,4},{-40,4}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidBoundaryA1.port, closedAdsorber.liquidPortA) annotation (Line(
      points={{-20,-20},{-30,-20},{-30,-4},{-40,-4}},
      color={0,170,238},
      thickness=0.5));
  connect(stepVLEBounday_vapour1.y, vleBoundaryA1.m_flow_in) annotation (Line(
        points={{-1.9984e-015,39},{-1.9984e-015,32},{-48,32},{-48,24}},
                                                      color={0,0,127}));
  connect(stepVLEBounday_liquid1.y, vleBoundaryB1.m_flow_in) annotation (Line(
        points={{8.88178e-016,-39},{8.88178e-016,-32},{-48,-32},{-48,-24}},
                                                          color={0,0,127}));
  connect(liquidBoundaryA2.port, adsorber.liquidPortA) annotation (Line(
      points={{20,-20},{28,-20},{28,-6.2},{35,-6.2}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidBoundaryB2.port, adsorber.liquidPortB) annotation (Line(
      points={{20,20},{28,20},{28,2},{35,2}},
      color={0,170,238},
      thickness=0.5));
  connect(vleBoundaryB2.port, adsorber.vlePortB) annotation (Line(
      points={{50,-24},{50,-16},{50,-9},{48.8,-9}},
      color={153,204,0},
      thickness=0.5));
  connect(vleBoundaryA2.port, adsorber.vlePortA) annotation (Line(
      points={{50,20},{50,12},{50,5.4},{48.8,5.4}},
      color={153,204,0},
      thickness=0.5));
  connect(stepVLEBounday_vapour1.y, vleBoundaryA2.m_flow_in)
    annotation (Line(points={{0,39},{0,32},{52,32},{52,24}}, color={0,0,127}));
  connect(stepVLEBounday_liquid1.y, vleBoundaryB2.m_flow_in) annotation (Line(
        points={{0,-39},{0,-32},{52,-32},{52,-28}}, color={0,0,127}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=500));
end Test_ClosedAdsorber_SorpLib;
