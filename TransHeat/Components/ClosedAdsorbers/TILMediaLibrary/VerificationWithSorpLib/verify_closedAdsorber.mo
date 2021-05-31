within TransHeat.Components.ClosedAdsorbers.TILMediaLibrary.VerificationWithSorpLib;
model verify_closedAdsorber "Model to test closed adsorber"
  extends Modelica.Icons.Example;

  //
  // Definition of models
  //
  ClosedAdsorber closedAdsorber(
    no_cells_liquid=20,
    adsorberGeometry(length_hx=10),
    redeclare model HeatTransfer_WPair_to_TubeWall =
        HeatTransfers.TransportPhenomena.Internal.General.ConstantAlphaA (
          constantAlphaA=150),
    redeclare model HeatTransferModel_NS =
        HeatTransfers.TransportPhenomena.Internal.Wall.LambdaCircular_GeometryBased,
    redeclare model HeatTransferModel_WE =
        HeatTransfers.TransportPhenomena.Internal.Wall.ConstantR (constantR=
            1e12),
    redeclare model HeatTransferModel_TubeSide =
        HeatTransfers.TransportPhenomena.External.LiquidTube.SiederTate,
    redeclare model PressureDropModel =
        Fittings.HydraulicResistors.TransportPhenomena.LiquidTube.Konakov,
    redeclare model WorkingPair =
        TransHeat.Media.WorkingPair.SingleComponent.Modelica_VLE.H2O_AQSOAZ02_Goldsworthy
        (type_isotherm=TransHeat.Internals.Types.Isotherm.Classical,
          type_SpecEnthalpySorptive=TransHeat.Internals.Types.SpecificEnthalpySorptive.Media_VLE),
    pInitial_liquidCell_1=1025000,
    pInitial_liquidCell_N=1000000,
    TInitial_liquidCell_1=293.15,
    TInitial_liquidCell_N=293.15,
    TInitial_wallCell_1=293.15,
    TInitial_wallCell_N=293.15,
    TInitial_WPair=313.15,
    is_activelyCloseable=false,
    is_flapValve=true,
    redeclare model MassTransfer_evaporator =
        MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf (r_sorbent=
            0.0007),
    redeclare model MassTransfer_condenser =
        MassTransfers.TransportPhenomena.LoadingDriven.Glueckauf (r_sorbent=
            0.0007),
    xInitial_Wpair=0.1,
    massTransfer_evap_to_WPair(each calculate_equilibriumPropertiesInternally=
          true),
    massTransfer_cond_to_WPair(each calculate_equilibriumPropertiesInternally=
          true)) "Model of the closed adsorber"
    annotation (Placement(transformation(extent={{-90,-20},{-50,20}})));

  //
  // Definition of boundaries
  //
  SorpLib.Components.ClosedAdsorber.Adsorber adsorber(
    enableCasing=false,
    enableHeatPort=false,
    redeclare model WallMaterial_hx = TILMedia.SolidTypes.TILMedia_Aluminum,
    redeclare record TubeGeometry =
        SorpLib.Components.ClosedAdsorber.Geometry.TubeGeometry (wallThickness=0.001,
          length=10),
    nCells=20,
    massAdsorbent=2.5,
    redeclare model AdsorbentAdsorbateModel =
        SorpLib.Media.AdsorbentAdsorbate.AQSOAZ02WaterGoldsworthy,
    redeclare model PressureDropModel =
        TIL.LiquidComponents.Tubes.TransportPhenomena.PressureDrop.Konakov,
    redeclare model HeatTransferModel_HX =
        SorpLib.Components.HeatTransfer.HeatTransferPhenomena.ConstantAlphaA (
          constantAlphaA=150),
    redeclare model TubeSideHeatTransferModel =
        SorpLib.Internals.AdditionalTransferPhenomena.HeatTransfer_insideTube.SiederTate,
    includeDefaultSummary=true,
    xInitial=0.1,
    abortion=SorpLib.Internals.Types.Abortion.Off,
    characteristicCurve=SorpLib.Internals.Types.CharacteristicCurve.Classical,
    TInitial=313.15,
    hx_TInitialCell1=293.15,
    hx_TInitialCelln=293.15,
    hx_TInitialWall=293.15,
    TInitialCasing=313.151)
    "Model of closed adsorber"
    annotation (Placement(transformation(extent={{82,-12},{56,8}})));

  inner TIL.SystemInformationManager sim(redeclare
      TILMedia.LiquidTypes.TILMedia_Water liquidType1, redeclare
      TILMedia.VLEFluidTypes.TILMedia_Water vleFluidType1)
    "System Information Manager"
    annotation (Placement(transformation(extent={{80,80},{100,100}})));
protected
  Boundaries.TILMediaLibrary.VLEBoundary      evaporatorBoundary(
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    p(displayUnit="kPa") = 1227.6,
    h=2.5e6,
    T=283.15) "Dummy boundary of evaporator" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-70,-40})));
  Boundaries.TILMediaLibrary.VLEBoundary      condenserBoundary(
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    use_pInput=false,
    p(displayUnit="kPa") = 4246,
    T=303.15) "Dummy boundary of condenser" annotation (Placement(
        transformation(
        extent={{10,-10},{-10,10}},
        rotation=90,
        origin={-70,40})));
  Boundaries.TILMediaLibrary.LiquidBoundary      liquidBoundary(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.VolumeFlow,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.Temperature,
    m_flow=-0.1,
    V_flow(displayUnit="l/min") = -0.00016666666666667,
    use_TInput=true,
    T=313.15)
    annotation (Placement(transformation(extent={{-10,-30},{-30,-10}})));
  Boundaries.TILMediaLibrary.LiquidBoundary      liquidBoundary1(
    boundaryType_PF=TransHeat.Internals.Types.BoundaryPotentialFlow.Pressure,
    boundaryType_S=TransHeat.Internals.Types.BoundaryStream.SpecificEnthalpy,
    p=1000000,
    m_flow=-0.1,
    T=313.15)
    annotation (Placement(transformation(extent={{-30,10},{-10,30}})));
  Modelica.Blocks.Sources.Pulse temperatureInput(
    amplitude=60,
    period=1000,
    offset=273.15 + 30) "Temperature input for adsorber heat exchanger"
    annotation (Placement(transformation(extent={{10,-10},{-10,10}},
        rotation=90,
        origin={0,48})));

protected
  SorpLib.Components.MassTransfer.MassTransferDiffusion massTransferDiffusion_A(
    isClosable=false,
    redeclare model AdsorbentAdsorbate =
        SorpLib.Media.AdsorbentAdsorbate.AQSOAZ02WaterGoldsworthy,
    inputChoice="dx",
    abortion=SorpLib.Internals.Types.Abortion.Off,
    m_flowStart=1e-4,
    openingDirection=false,
    isFlap=true,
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
        origin={70,28})));
  SorpLib.Components.MassTransfer.MassTransferDiffusion
    massTransferDiffusion_A1(
    isClosable=false,
    redeclare model AdsorbentAdsorbate =
        SorpLib.Media.AdsorbentAdsorbate.AQSOAZ02WaterGoldsworthy,
    inputChoice="dx",
    abortion=SorpLib.Internals.Types.Abortion.Off,
    m_flowStart=1e-4,
    openingDirection=true,
    isFlap=true,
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
        origin={70,-30})));
  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryB2(
    streamVariablesInputType="T",
    hFixed=2.5e6,
    TFixed=283.15,
    pFixed(displayUnit="kPa") = 1227.6,
    use_massFlowRateInput=false,
    m_flowFixed=-0.001,
    boundaryType="p")
    "Fluid boundary at port B"
    annotation (Placement(transformation(extent={{-4,10},{4,-10}},
        rotation=90,origin={70,-50})));
  TIL.VLEFluidComponents.Boundaries.Boundary vleBoundaryA2(
    streamVariablesInputType="T",
    TFixed=303.15,
    pFixed(displayUnit="kPa") = 4246,
    use_pressureInput=false,
    use_massFlowRateInput=false,
    boundaryType="p")
    "Fluid boundary at port A"
    annotation(Placement(transformation(extent={{-4,-10},{4,10}},
        rotation=270,origin={70,50})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryB2(
    boundaryType="p",
    pFixed=1000000,
    TFixed=313.15)
    "Fluid properties at liquid port B"
    annotation (Placement(transformation(extent={{16,10},{24,30}})));
  TIL.LiquidComponents.Boundaries.Boundary liquidBoundaryA2(
    boundaryType="V_flow",
    m_flowFixed=-0.1,
    V_flowFixed(displayUnit="l/min") = -0.00016666666666667,
    use_temperatureInput=true,
    TFixed=313.15)
    "Fluid properties at liquid port A"
    annotation (Placement(transformation(extent={{14,-10},{22,-30}})));
equation
  //
  // Connections
  //
  connect(evaporatorBoundary.port, closedAdsorber.VLE_evaporator) annotation (
      Line(
      points={{-70,-40},{-70,-20}},
      color={0,140,72},
      thickness=1));
  connect(condenserBoundary.port, closedAdsorber.VLE_condenser) annotation (
      Line(
      points={{-70,40},{-70,20}},
      color={0,140,72},
      thickness=1));
  connect(closedAdsorber.liquid_a, liquidBoundary.port) annotation (Line(
      points={{-50,-8},{-40,-8},{-40,-20},{-20,-20}},
      color={28,108,200},
      thickness=1));
  connect(liquidBoundary1.port, closedAdsorber.liquid_b) annotation (Line(
      points={{-20,20},{-40,20},{-40,8.4},{-50,8.4}},
      color={28,108,200},
      thickness=1));

  //
  // Annotations
  //
  connect(liquidBoundary.T_input, temperatureInput.y) annotation (Line(points={{-18.8,
          -27},{-18.8,-27.5},{-6.66134e-16,-27.5},{-6.66134e-16,37}},
                                                     color={0,0,127}));
  connect(liquidBoundaryA2.port,adsorber. liquidPortA) annotation (Line(
      points={{18,-20},{40,-20},{40,-6.2},{55,-6.2}},
      color={0,170,238},
      thickness=0.5));
  connect(liquidBoundaryB2.port,adsorber. liquidPortB) annotation (Line(
      points={{20,20},{40,20},{40,2},{55,2}},
      color={0,170,238},
      thickness=0.5));
  connect(vleBoundaryA2.port,massTransferDiffusion_A. vlePortA) annotation (
      Line(
      points={{70,50},{70,42.56}},
      color={153,204,0},
      thickness=0.5));
  connect(massTransferDiffusion_A.vlePortB,adsorber. vlePortA) annotation (Line(
      points={{70,13.28},{70,5.4},{68.8,5.4}},
      color={153,204,0},
      thickness=0.5));
  connect(adsorber.vlePortB,massTransferDiffusion_A1. vlePortB) annotation (
      Line(
      points={{68.8,-9},{68.8,-11.5},{70,-11.5},{70,-15.28}},
      color={153,204,0},
      thickness=0.5));
  connect(massTransferDiffusion_A1.vlePortA,vleBoundaryB2. port) annotation (
      Line(
      points={{70,-44.56},{70,-50}},
      color={153,204,0},
      thickness=0.5));
  connect(temperatureInput.y, liquidBoundaryA2.T_in) annotation (Line(points={{
          -6.66134e-16,37},{-6.66134e-16,-18},{14,-18}},
                                        color={0,0,127}));
  annotation (experiment(StopTime=5000), Documentation(revisions="<html>
<ul>
  <li>
  January 19, 2021, by Mirko Engelpracht:<br/>
  First implementation.
  </li>
</ul>
</html>", info="<html>
<p>
A short introduction.
</p>
<h4>Main equations</h4>
<p>
xxx
</p>
<h4>Assumptions and limitations</h4>
<p>
xxx
</p>
<h4>Typical use and important parameters</h4>
<p>
xxx
</p>
<h4>Options</h4>
<p>
xxx
</p>
<h4>Dynamics</h4>
<p>
Describe which states and dynamics are present in the model
and which parameters may be used to influence them.
This need not be added in partial classes.
</p>
<h4>Validation</h4>
<p>
Describe whether the validation was done using
analytical validation, comparative model validation
or empirical validation.
</p>
<h4>Implementation</h4>
<p>
xxx
</p>
<h4>References</h4>
<p>
xxx
</p>
</html>"));
end verify_closedAdsorber;
