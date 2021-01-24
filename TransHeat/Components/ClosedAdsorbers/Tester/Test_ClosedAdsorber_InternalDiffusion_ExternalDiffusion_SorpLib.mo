within TransHeat.Components.ClosedAdsorbers.Tester;
model Test_ClosedAdsorber_InternalDiffusion_ExternalDiffusion_SorpLib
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
  ClosedAdsorber_InternalDiffusion closedAdsorber(
    nCells_liquid=10,
    enableHeatPort=false,
    redeclare model WallMaterial = TILMedia.SolidTypes.TILMedia_Aluminum,
    xInitial=0.1,
    adsorberGeometry(length_hx=10),
    nCells_wall=10,
    redeclare model WorkingPairHeatTransfer =
        HeatTransfers.HeatTransferPhenomena.ConstantAlphaA (constantAlphaA=100),
    redeclare model WallHeatTransferModel_WE =
        WillBeRemoved.Gas.Wall.ConstantR (
          constantR=1e12),
    redeclare model PressureDropModel =
        HeatExchangers.TransportPhenomena.PressureDrop.Liquid.ZeroPressureDrop,
    redeclare model TubeSideHeatTransferModel =
        HeatExchangers.TransportPhenomena.HeatTransfer.Liquid.SiederTate,
    balancingWallElement=TransHeat.Internals.Types.BalancingWallElement.NSandWE,
    redeclare model WallHeatTransferModel_NS =
        WillBeRemoved.Gas.Wall.ConstantR (
          constantR=100),
    is_activelyCloseable=true,
    redeclare model MassTransfer_portA =
        MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf (
                                                          r_sorbent=0.0007),
    redeclare model MassTransfer_portB =
        MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf (
                                                          r_sorbent=0.0007),
    nCells_sorbent=1,
    redeclare model WorkingPair_diffusion =
        WillBeRemoved.Media_RS.H2O_AQSOAZ02_Goldsworthy (
                                                    type_isotherm=TransHeat.Internals.Types.Isotherm.Classical,
          calculate_caloric_properties=false),
    use_state_pT=false,
    TInitial=303.15,
    TInitial_wallCell1=293.15,
    TInitial_wallCellN=293.15,
    TInitial_liquidCell1=293.15,
    TInitial_liquidCellN=293.15,
    redeclare model WorkingPair =
        WillBeRemoved.Media_RS.H2O_AQSOAZ02_Goldsworthy (
          type_isotherm=TransHeat.Internals.Types.Isotherm.Classical))
    "Model of closed adsorber"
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
    heatexchanger(redeclare model WallHeatConductionModel =
          TIL.LiquidComponents.Tubes.TransportPhenomena.WallHeatTransfer.ConstantR
          (constantR=100)),
    abortion=SorpLib.Internals.Types.Abortion.Off,
    characteristicCurve=SorpLib.Internals.Types.CharacteristicCurve.Classical,
    TInitial=303.15,
    hx_TInitialCell1=293.15,
    hx_TInitialCelln=293.15,
    hx_TInitialWall=293.15,
    TInitialCasing=303.15)
    "Model of closed adsorber"
    annotation (Placement(transformation(extent={{62,-12},{36,8}})));

protected
  SorpLib.Components.MassTransfer.MassTransferDiffusion massTransferDiffusion_A(
    isClosable=true,
    redeclare model AdsorbentAdsorbate =
        SorpLib.Media.AdsorbentAdsorbate.AQSOAZ02WaterGoldsworthy,
    inputChoice="dx",
    abortion=SorpLib.Internals.Types.Abortion.Off,
    m_flowStart=1e-4,
    openingDirection=false,
    isFlap=false,
    pStart=100,
    redeclare model MassTransfer_diffusion_dx =
        SorpLib.Components.MassTransfer.MassTransferPhenomena.Glueckauf_dx (
        m_ads=2.5,
        D=1e-10,
        r=0.0007))
                  "Mass transport due to diffusion at port A" annotation (
      Placement(transformation(
        extent={{-16,10},{16,-10}},
        rotation=270,
        origin={50,28})));
  SorpLib.Components.MassTransfer.MassTransferDiffusion
    massTransferDiffusion_A1(
    isClosable=true,
    redeclare model AdsorbentAdsorbate =
        SorpLib.Media.AdsorbentAdsorbate.AQSOAZ02WaterGoldsworthy,
    inputChoice="dx",
    abortion=SorpLib.Internals.Types.Abortion.Off,
    m_flowStart=1e-4,
    openingDirection=true,
    isFlap=false,
    pStart=100,
    redeclare model MassTransfer_diffusion_dx =
        SorpLib.Components.MassTransfer.MassTransferPhenomena.Glueckauf_dx (
        m_ads=2.5,
        D=1e-10,
        r=0.0007))
                  "Mass transport due to diffusion at port A" annotation (
      Placement(transformation(
        extent={{16,10},{-16,-10}},
        rotation=270,
        origin={50,-30})));

  //
  // Definition of boundaries
  //
  Modelica.Blocks.Sources.RealExpression valveStatus1(y=1)
    "Indicator for valves"
    annotation (Placement(transformation(extent={{-100,-10},{-80,10}})));
  Modelica.Blocks.Sources.BooleanExpression valveStatus2(y=true)
    "Indicator for valves"
    annotation (Placement(transformation(extent={{100,-10},{80,10}})));

  Modelica.Blocks.Sources.Sine sine(
    amplitude=300,
    freqHz=1/100,
    offset=30000)
    "Inputsignal for pressure at port A"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=270,origin={0,82})));

  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryA1(
    boundaryType="p",
    pFixed(displayUnit="kPa") = 30000,
    use_pressureInput=true,
    use_massFlowRateInput=false)
    "Fluid boundary at port A"
    annotation(Placement(transformation(extent={{-4,-10},{4,10}},
        rotation=270,origin={-50,20})));
  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryB1(
    hFixed=2.5e6,
    boundaryType="p",
    pFixed(displayUnit="kPa") = 10000,
    use_pressureInput=false,
    use_massFlowRateInput=false)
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
    hFixed=2.5e6,
    pFixed(displayUnit="kPa") = 10000,
    use_massFlowRateInput=false,
    m_flowFixed=-0.001,
    boundaryType="p")
    "Fluid boundary at port B"
    annotation (Placement(transformation(extent={{-4,10},{4,-10}},
        rotation=90,origin={50,-50})));
  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryA2(
    pFixed(displayUnit="kPa") = 15000,
    use_pressureInput=true,
    use_massFlowRateInput=false,
    boundaryType="p")
    "Fluid boundary at port A"
    annotation(Placement(transformation(extent={{-4,-10},{4,10}},
        rotation=270,origin={50,50})));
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
  connect(liquidBoundaryA2.port, adsorber.liquidPortA) annotation (Line(
      points={{20,-20},{28,-20},{28,-6.2},{35,-6.2}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidBoundaryB2.port, adsorber.liquidPortB) annotation (Line(
      points={{20,20},{28,20},{28,2},{35,2}},
      color={0,170,238},
      thickness=0.5));
  connect(valveStatus1.y, closedAdsorber.activateMassTransfer_A) annotation (
      Line(points={{-79,0},{-72,0},{-72,8},{-60,8}}, color={255,127,0}));
  connect(valveStatus1.y, closedAdsorber.activateMassTransfer_B) annotation (
      Line(points={{-79,0},{-72,0},{-72,-8},{-60,-8}}, color={255,127,0}));
  connect(vleBoundaryA1.p_in, sine.y) annotation (Line(points={{-44,24},{-44,60},
          {0,60},{0,71}}, color={0,0,127}));
  connect(sine.y, vleBoundaryA2.p_in)
    annotation (Line(points={{0,71},{0,60},{56,60},{56,54}}, color={0,0,127}));
  connect(vleBoundaryA2.port, massTransferDiffusion_A.vlePortA) annotation (
      Line(
      points={{50,50},{50,42.56}},
      color={153,204,0},
      thickness=0.5));
  connect(massTransferDiffusion_A.vlePortB, adsorber.vlePortA) annotation (Line(
      points={{50,13.28},{50,10},{50,5.4},{48.8,5.4}},
      color={153,204,0},
      thickness=0.5));
  connect(adsorber.vlePortB, massTransferDiffusion_A1.vlePortB) annotation (
      Line(
      points={{48.8,-9},{48.8,-11.5},{50,-11.5},{50,-15.28}},
      color={153,204,0},
      thickness=0.5));
  connect(massTransferDiffusion_A1.vlePortA, vleBoundaryB2.port) annotation (
      Line(
      points={{50,-44.56},{50,-50}},
      color={153,204,0},
      thickness=0.5));
  connect(valveStatus2.y, massTransferDiffusion_A.open) annotation (Line(points={{79,0},{
          70,0},{70,28},{60.1667,28}},         color={255,0,255}));
  connect(valveStatus2.y, massTransferDiffusion_A1.open) annotation (Line(
        points={{79,0},{70,0},{70,-30},{60.1667,-30}}, color={255,0,255}));

  //
  // Annotations
  //
  annotation (experiment(StopTime=500), Diagram(graphics={Text(
          extent={{-100,-60},{100,-100}},
          lineColor={0,0,0},
          fillColor={255,153,0},
          fillPattern=FillPattern.Solid,
          textString="Reason for differences: Closed adsorber gets correct temperature as input 
(i.e., calculated by energy balance of adsorbate). SorpLib closed adsorber
gets wrong temperature (i.e., calculated by media model 
VLE_ph with h calculated by VLE_dT with d = d_liquid(T)).")}));
end Test_ClosedAdsorber_InternalDiffusion_ExternalDiffusion_SorpLib;
