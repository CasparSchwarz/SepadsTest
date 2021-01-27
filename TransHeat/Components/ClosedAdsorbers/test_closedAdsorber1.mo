within TransHeat.Components.ClosedAdsorbers;
model test_closedAdsorber1 "Model to test closed adsorber"
  extends Modelica.Icons.Example;
  ModelicaMediaLibrary.ClosedAdsorber closedAdsorber(
    no_cells_liquid=10,
    adsorberGeometry(length_hx=10),
    redeclare model HeatTransferModel_NS =
        Cells.TransportPhenomena.HeatTransfer.Wall.ConstantR (constantR=100),
    redeclare model HeatTransferModel_WE =
        Cells.TransportPhenomena.HeatTransfer.Wall.ConstantR (constantR=1e12),
    redeclare model PressureDropModel =
        HeatExchangers.TransportPhenomena.PressureDrop.Liquid.Konakov,
    redeclare model WorkingPair =
        TransHeat.Media.WorkingPair.SingleComponent.Modelica_VLE.H2O_AQSOAZ02_Goldsworthy
        (type_isotherm=Internals.Types.Isotherm.Inverse,
          type_SpecEnthalpySorptive=TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_VLE),

    pInitial_liquidCell_1=100000,
    pInitial_liquidCell_N=100000,
    TInitial_liquidCell_1=293.15,
    TInitial_liquidCell_N=293.15,
    TInitial_wallCell_1=293.15,
    TInitial_wallCell_N=293.15,
    TInitial_WPair=313.15,
    is_activelyCloseable=true,
    redeclare model MassTransfer_evaporator =
        MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf (r_sorbent=
            0.0007),
    redeclare model MassTransfer_condenser =
        MassTransfers.TransportPhenomena.LoadingDriven.dx_Glueckauf (r_sorbent=
            0.0007),
    xInitial_Wpair=0.2,
    massTransfer_evap_to_WPair(calculate_equilibriumPropertiesInternally=true),

    massTransfer_cond_to_WPair(calculate_equilibriumPropertiesInternally=true))
    annotation (Placement(transformation(extent={{-20,-20},{20,20}})));
  Boundaries.ModelicaMediaLibrary.VLEBoundary evaporatorBoundary(
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    p(displayUnit="kPa") = 10000,
    h=2.5e6,
    T=283.15) "Dummy boundary of evaporator" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-40})));
  Boundaries.ModelicaMediaLibrary.VLEBoundary evaporatorBoundary1(
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    use_pInput=true,
    p(displayUnit="kPa") = 10000,
    T=303.15) "Dummy boundary of evaporator" annotation (Placement(
        transformation(
        extent={{10,-10},{-10,10}},
        rotation=90,
        origin={0,40})));
  Boundaries.ModelicaMediaLibrary.LiquidBoundary liquidBoundary(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.MassFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-0.1,
    T=313.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    annotation (Placement(transformation(extent={{50,-30},{70,-10}})));
  Boundaries.ModelicaMediaLibrary.LiquidBoundary liquidBoundary1(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=1000000,
    m_flow=-0.1,
    T=313.15,
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater)
    annotation (Placement(transformation(extent={{50,10},{70,30}})));
  Modelica.Blocks.Sources.Constant statusValves(k=1) "Status of valves"
    annotation (Placement(transformation(extent={{-58,-14},{-38,6}})));
  SorpLib.Components.ClosedAdsorber.Adsorber adsorber(
    enableCasing=false,
    enableHeatPort=false,
    redeclare model WallMaterial_hx = TILMedia.SolidTypes.TILMedia_Aluminum,
    redeclare record TubeGeometry =
        SorpLib.Components.ClosedAdsorber.Geometry.TubeGeometry (wallThickness=
            0.001, length=10),
    nCells=10,
    massAdsorbent=2.5,
    redeclare model AdsorbentAdsorbateModel =
        SorpLib.Media.AdsorbentAdsorbate.AQSOAZ02WaterGoldsworthy,
    redeclare model PressureDropModel =
        TIL.LiquidComponents.Tubes.TransportPhenomena.PressureDrop.Konakov,
    redeclare model HeatTransferModel_HX =
        SorpLib.Components.HeatTransfer.HeatTransferPhenomena.ConstantAlphaA (
          constantAlphaA=100),
    redeclare model TubeSideHeatTransferModel =
        SorpLib.Internals.AdditionalTransferPhenomena.HeatTransfer_insideTube.SiederTate,

    includeDefaultSummary=true,
    xInitial=0.2,
    heatexchanger(redeclare model WallHeatConductionModel =
          TIL.LiquidComponents.Tubes.TransportPhenomena.WallHeatTransfer.ConstantR
          (constantR=100)),
    abortion=SorpLib.Internals.Types.Abortion.Off,
    characteristicCurve=SorpLib.Internals.Types.CharacteristicCurve.Classical,
    TInitial=313.15,
    hx_TInitialCell1=293.15,
    hx_TInitialCelln=293.15,
    hx_TInitialWall=293.15,
    TInitialCasing=313.15)
    "Model of closed adsorber"
    annotation (Placement(transformation(extent={{138,-96},{112,-76}})));
  inner TIL.SystemInformationManager sim(redeclare
      TILMedia.LiquidTypes.TILMedia_Water liquidType1, redeclare
      TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{156,-4},{176,16}})));
protected
  Modelica.Blocks.Sources.Sine sine(
    amplitude=300,
    freqHz=1/100,
    offset=10000)
    "Inputsignal for pressure at port A"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=270,origin={60,70})));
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
        origin={126,-56})));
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
        origin={126,-114})));
  Modelica.Blocks.Sources.BooleanExpression valveStatus2(y=true)
    "Indicator for valves"
    annotation (Placement(transformation(extent={{176,-94},{156,-74}})));
  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryB2(
    streamVariablesInputType="T",
    hFixed=2.5e6,
    TFixed=283.15,
    pFixed(displayUnit="kPa") = 10000,
    use_massFlowRateInput=false,
    m_flowFixed=-0.001,
    boundaryType="p")
    "Fluid boundary at port B"
    annotation (Placement(transformation(extent={{-4,10},{4,-10}},
        rotation=90,origin={126,-134})));
  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryA2(
    streamVariablesInputType="T",
    TFixed=303.15,
    pFixed(displayUnit="kPa") = 15000,
    use_pressureInput=true,
    use_massFlowRateInput=false,
    boundaryType="p")
    "Fluid boundary at port A"
    annotation(Placement(transformation(extent={{-4,-10},{4,10}},
        rotation=270,origin={126,-34})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryB2(boundaryType="p",
      pFixed=1000000)
    "Fluid properties at liquid port B"
    annotation (Placement(transformation(extent={{92,-74},{100,-54}})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryA2(m_flowFixed=-0.1,
      TFixed=313.15)
    "Fluid properties at liquid port A"
    annotation (Placement(transformation(extent={{92,-94},{100,-114}})));
equation
  connect(evaporatorBoundary.port, closedAdsorber.VLE_evaporator) annotation (
      Line(
      points={{0,-40},{0,-20}},
      color={0,140,72},
      thickness=1));
  connect(evaporatorBoundary1.port, closedAdsorber.VLE_condenser) annotation (
      Line(
      points={{0,40},{0,20}},
      color={0,140,72},
      thickness=1));
  connect(evaporatorBoundary1.p_input, sine.y) annotation (Line(points={{-7,41.2},
          {-7,54},{60,54},{60,59}},      color={0,0,127}));
  connect(closedAdsorber.liquid_a, liquidBoundary.port) annotation (Line(
      points={{20,-8},{40,-8},{40,-20},{60,-20}},
      color={28,108,200},
      thickness=1));
  connect(liquidBoundary1.port, closedAdsorber.liquid_b) annotation (Line(
      points={{60,20},{40,20},{40,8.4},{20,8.4}},
      color={28,108,200},
      thickness=1));
  connect(statusValves.y, closedAdsorber.statusValveCondenser)
    annotation (Line(points={{-37,-4},{-20,-4}}, color={0,0,127}));
  connect(statusValves.y, closedAdsorber.statusValveEvaporator) annotation (
      Line(points={{-37,-4},{-28,-4},{-28,-10},{-20,-10}}, color={0,0,127}));
  connect(liquidBoundaryA2.port,adsorber. liquidPortA) annotation (Line(
      points={{96,-104},{104,-104},{104,-90.2},{111,-90.2}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidBoundaryB2.port,adsorber. liquidPortB) annotation (Line(
      points={{96,-64},{104,-64},{104,-82},{111,-82}},
      color={0,170,238},
      thickness=0.5));
  connect(vleBoundaryA2.port,massTransferDiffusion_A. vlePortA) annotation (
      Line(
      points={{126,-34},{126,-41.44}},
      color={153,204,0},
      thickness=0.5));
  connect(massTransferDiffusion_A.vlePortB,adsorber. vlePortA) annotation (Line(
      points={{126,-70.72},{126,-78.6},{124.8,-78.6}},
      color={153,204,0},
      thickness=0.5));
  connect(adsorber.vlePortB,massTransferDiffusion_A1. vlePortB) annotation (
      Line(
      points={{124.8,-93},{124.8,-95.5},{126,-95.5},{126,-99.28}},
      color={153,204,0},
      thickness=0.5));
  connect(massTransferDiffusion_A1.vlePortA,vleBoundaryB2. port) annotation (
      Line(
      points={{126,-128.56},{126,-134}},
      color={153,204,0},
      thickness=0.5));
  connect(valveStatus2.y,massTransferDiffusion_A. open) annotation (Line(points={{155,-84},
          {146,-84},{146,-56},{136.167,-56}},  color={255,0,255}));
  connect(valveStatus2.y,massTransferDiffusion_A1. open) annotation (Line(
        points={{155,-84},{146,-84},{146,-114},{136.167,-114}},
                                                       color={255,0,255}));
  connect(sine.y, vleBoundaryA2.p_in) annotation (Line(points={{60,59},{96,59},
          {96,-30},{132,-30}}, color={0,0,127}));
  annotation (experiment(StopTime=500, __Dymola_Algorithm="Dassl"));
end test_closedAdsorber1;
